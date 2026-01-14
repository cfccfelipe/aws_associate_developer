"""
Flashcard Views - Clean MVC Pattern

Views handle HTTP requests/responses and delegate to services.
Views are thin - they parse requests into DTOs and call services.

MVC Architecture:
- Models: Domain entities (Flashcard, Question, etc.)
- Views: This file - handle HTTP, use DTOs, delegate to services
- Controllers: Application Services - orchestrate business logic
- Templates: flashcards/templates/ - presentation layer
"""

from django.core.paginator import Paginator
from django.shortcuts import redirect, render
from django.views.decorators.http import require_http_methods

from .schemas import BrowseFlashcardsRequest, ReviewCardRequest
from .services import FlashcardApplicationService

# Initialize service (in production, use dependency injection)
flashcard_service = FlashcardApplicationService()


def flashcard_home(request):
    """Flashcard home page with statistics"""
    # Delegate to service
    stats = flashcard_service.get_flashcard_stats()

    context = {
        "title": "Flashcards - Spaced Repetition Study",
        **stats.to_dict(),
    }
    return render(request, "flashcards/home.html", context)


@require_http_methods(["GET", "POST", "HEAD"])
def study_flashcards(request):
    """Study flashcards with spaced repetition (US2)"""
    if request.method == "POST":
        # Parse request → DTO
        try:
            request_dto = ReviewCardRequest.from_request(request)
        except ValueError as e:
            context = {
                "error": str(e),
                "title": "Study Flashcards - Error",
            }
            return render(request, "flashcards/study.html", context)

        try:
            # Delegate to service
            flashcard_service.review_card(request_dto)

            # Redirect to load next card
            return redirect("flashcards:study")

        except Exception as e:
            context = {
                "error": f"Error reviewing card: {e}",
                "title": "Study Flashcards - Error",
            }
            return render(request, "flashcards/study.html", context)

    # GET: Load next due flashcard
    card_dto = flashcard_service.get_next_due_card()

    if not card_dto:
        # No cards due - show completion message
        context = {
            "no_cards": True,
            "title": "Study Flashcards - All Caught Up!",
            "message": "Great work! No flashcards are due for review right now.",
        }
        return render(request, "flashcards/study.html", context)

    # Get total due cards count
    total_due = flashcard_service.get_total_due_cards()

    context = {
        "card": card_dto.to_dict(),
        "cards_remaining": total_due,
        "title": "Study Flashcards",
    }
    return render(request, "flashcards/study.html", context)


def browse_flashcards(request):
    """Browse all flashcards with filtering, search, and pagination (US3)"""
    # Parse request → DTO
    request_dto = BrowseFlashcardsRequest.from_request(request)

    # Delegate to service
    response_dto = flashcard_service.browse_flashcards(request_dto)

    # Paginate results (20 per page)
    flashcards_dict_list = [card.to_dict() for card in response_dto.flashcards]
    paginator = Paginator(flashcards_dict_list, response_dto.per_page)
    page_obj = paginator.get_page(response_dto.page)

    context = {
        "page_obj": page_obj,
        "domains": response_dto.domains,
        "current_domain": request_dto.domain or "",
        "current_search": request_dto.search or "",
        "current_sort": request_dto.sort_by,
        "title": "Browse Flashcards",
    }
    return render(request, "flashcards/browse.html", context)


def flashcard_detail(request, card_id):
    """View detailed information about a specific flashcard (US3)"""
    # Delegate to service
    card_dto = flashcard_service.get_flashcard_by_id(card_id)

    if not card_dto:
        context = {"error": "Flashcard not found", "title": "Error"}
        return render(request, "flashcards/detail.html", context, status=404)

    context = {
        "card": card_dto.to_dict(),
        "title": f"Flashcard: {card_dto.domain}",
    }
    return render(request, "flashcards/detail.html", context)


def progress_dashboard(request):
    """Display learning progress and statistics (US4)"""
    from datetime import datetime, timedelta

    from psycopg2.extras import DictCursor

    from infrastructure.database.database_session_manager import DatabaseSessionManager

    session_manager = DatabaseSessionManager()

    try:
        with session_manager.cursor(commit=False, cursor_factory=DictCursor) as cur:
            # === FLASHCARD STATISTICS ===
            # Total flashcards
            cur.execute("SELECT COUNT(*) as count FROM flashcards")
            total_cards = cur.fetchone()["count"]

            # Cards reviewed (ever)
            cur.execute("SELECT COUNT(*) as count FROM flashcards WHERE review_count > 0")
            cards_reviewed_ever = cur.fetchone()["count"]

            # Cards due today
            cur.execute("SELECT COUNT(*) as count FROM flashcards WHERE next_review <= CURRENT_TIMESTAMP")
            cards_due_today = cur.fetchone()["count"]

            # Cards reviewed in last 7 days
            seven_days_ago = datetime.now() - timedelta(days=7)
            cur.execute("SELECT COUNT(*) as count FROM flashcards WHERE last_reviewed >= %s", (seven_days_ago,))
            cards_reviewed_7d = cur.fetchone()["count"]

            # Cards reviewed today
            cur.execute("SELECT COUNT(*) as count FROM flashcards WHERE DATE(last_reviewed) = CURRENT_DATE")
            cards_reviewed_today = cur.fetchone()["count"]

            # Average ease factor
            cur.execute("SELECT AVG(ease_factor) as avg_ease FROM flashcards WHERE review_count > 0")
            result = cur.fetchone()
            avg_ease_factor = result["avg_ease"] if result and result["avg_ease"] else 2.5

            # === QUIZ STATISTICS ===
            cur.execute("SELECT COUNT(*) as count FROM question_attempts")
            total_quiz_attempts = cur.fetchone()["count"]

            cur.execute("SELECT COUNT(*) as count FROM question_attempts WHERE is_correct = true")
            correct_quiz_answers = cur.fetchone()["count"]

            cur.execute("SELECT COUNT(*) as count FROM question_attempts WHERE DATE(timestamp) = CURRENT_DATE")
            quiz_attempts_today = cur.fetchone()["count"]

            quiz_accuracy = (correct_quiz_answers / total_quiz_attempts * 100) if total_quiz_attempts > 0 else 0

            # Cards by progress level (repetitions)
            cur.execute("""
                SELECT
                    COUNT(*) FILTER (WHERE repetitions = 0 AND review_count > 0) as struggling,
                    COUNT(*) FILTER (WHERE repetitions = 1) as learning,
                    COUNT(*) FILTER (WHERE repetitions = 2) as progressing,
                    COUNT(*) FILTER (WHERE repetitions >= 3) as mastered
                FROM flashcards
            """)
            progress_levels = cur.fetchone()

            # Per-domain breakdown with normalized domain names
            # Domain mapping: Flashcards "Troubleshooting and Optimization" → Questions "Optimization"
            cur.execute(
                """SELECT
                          f.domain,
                          COUNT(f.*) as total,
                          COUNT(f.*) FILTER (WHERE f.review_count > 0) as reviewed,
                          COUNT(f.*) FILTER (WHERE f.repetitions = 0 AND f.review_count > 0) as struggling,
                          COUNT(f.*) FILTER (WHERE f.repetitions = 1) as learning,
                          COUNT(f.*) FILTER (WHERE f.repetitions = 2) as progressing,
                          COUNT(f.*) FILTER (WHERE f.repetitions >= 3) as mastered,
                          AVG(f.ease_factor) as avg_ease,
                          (
                              SELECT COUNT(*) FROM question_attempts qa
                              WHERE qa.domain = CASE
                                  WHEN f.domain = 'Troubleshooting and Optimization' THEN 'Optimization'
                                  ELSE f.domain
                              END
                          ) as quiz_attempts,
                          (
                              SELECT COUNT(*) FROM question_attempts qa
                              WHERE qa.domain = CASE
                                  WHEN f.domain = 'Troubleshooting and Optimization' THEN 'Optimization'
                                  ELSE f.domain
                              END
                              AND qa.is_correct = true
                          ) as quiz_correct,
                          (
                              SELECT COUNT(*) FROM questions qs
                              WHERE qs.domain = CASE
                                  WHEN f.domain = 'Troubleshooting and Optimization' THEN 'Optimization'
                                  ELSE f.domain
                              END
                          ) as quiz_questions
                   FROM flashcards f
                   GROUP BY f.domain
                   ORDER BY f.domain"""
            )
            domain_stats = []
            for row in cur.fetchall():
                quiz_acc = (row["quiz_correct"] / row["quiz_attempts"] * 100) if row["quiz_attempts"] > 0 else 0
                domain_stats.append(
                    {
                        "domain": row["domain"],
                        "total": row["total"],
                        "reviewed": row["reviewed"],
                        "struggling": row["struggling"],
                        "learning": row["learning"],
                        "progressing": row["progressing"],
                        "mastered": row["mastered"],
                        "avg_ease": row["avg_ease"] if row["avg_ease"] else 2.5,
                        "mastery_percent": (row["mastered"] / row["total"] * 100) if row["total"] > 0 else 0,
                        "quiz_attempts": row["quiz_attempts"],
                        "quiz_correct": row["quiz_correct"],
                        "quiz_accuracy": quiz_acc,
                        "quiz_questions": row["quiz_questions"],
                    }
                )

            # Upcoming review calendar (next 30 days)
            cur.execute(
                """SELECT DATE(next_review) as review_date, COUNT(*) as card_count
                   FROM flashcards
                   WHERE next_review BETWEEN CURRENT_DATE AND CURRENT_DATE + INTERVAL '30 days'
                   GROUP BY DATE(next_review)
                   ORDER BY DATE(next_review)
                   LIMIT 30"""
            )
            calendar_data = []
            for row in cur.fetchall():
                calendar_data.append({"date": row[0], "count": row[1]})

            # Study recommendations (domains with most due cards)
            cur.execute(
                """SELECT domain, COUNT(*) as due_count
                   FROM flashcards
                   WHERE next_review <= CURRENT_TIMESTAMP
                   GROUP BY domain
                   ORDER BY due_count DESC
                   LIMIT 3"""
            )
            recommendations = []
            for row in cur.fetchall():
                if row["due_count"] > 0:
                    recommendations.append({"domain": row["domain"], "due_count": row["due_count"]})

    except Exception as e:
        # Fallback to empty stats - log the error
        import traceback

        print(f"ERROR in progress_dashboard: {e}")
        print(traceback.format_exc())
        total_cards = 0
        cards_reviewed_ever = 0
        cards_due_today = 0
        cards_reviewed_7d = 0
        cards_reviewed_today = 0
        avg_ease_factor = 2.5
        total_quiz_attempts = 0
        correct_quiz_answers = 0
        quiz_attempts_today = 0
        quiz_accuracy = 0
        progress_levels = {"struggling": 0, "learning": 0, "progressing": 0, "mastered": 0}
        domain_stats = []
        calendar_data = []
        recommendations = []

    context = {
        "title": "Learning Progress",
        "total_cards": total_cards,
        "cards_reviewed_ever": cards_reviewed_ever,
        "cards_due_today": cards_due_today,
        "cards_reviewed_7d": cards_reviewed_7d,
        "cards_reviewed_today": cards_reviewed_today,
        "avg_ease_factor": avg_ease_factor,
        "total_quiz_attempts": total_quiz_attempts,
        "correct_quiz_answers": correct_quiz_answers,
        "quiz_attempts_today": quiz_attempts_today,
        "quiz_accuracy": quiz_accuracy,
        "progress_levels": progress_levels,
        "domain_stats": domain_stats,
        "calendar_data": calendar_data,
        "recommendations": recommendations,
    }
    return render(request, "flashcards/progress.html", context)
