"""Flashcard views"""

from django.core.paginator import Paginator
from django.shortcuts import redirect, render
from django.views.decorators.http import require_http_methods


def flashcard_home(request):
    """Flashcard home page with statistics"""
    from psycopg2.extras import DictCursor

    from infrastructure.database.database_session_manager import DatabaseSessionManager

    session_manager = DatabaseSessionManager()

    # Get flashcard statistics
    try:
        with session_manager.cursor(commit=False, cursor_factory=DictCursor) as cur:
            # Total cards
            cur.execute("SELECT COUNT(*) as count FROM flashcards")
            total_cards = cur.fetchone()["count"]

            # Cards due for review today
            cur.execute("SELECT COUNT(*) as count FROM flashcards WHERE next_review <= CURRENT_TIMESTAMP")
            cards_due = cur.fetchone()["count"]

            # Mastered cards (reviewed 5+ times with interval > 30 days)
            cur.execute("SELECT COUNT(*) as count FROM flashcards WHERE review_count >= 5 AND interval_days > 30")
            cards_mastered = cur.fetchone()["count"]

            # Study streak (simplified - just check if reviewed today)
            cur.execute(
                """SELECT COUNT(DISTINCT DATE(next_review)) as count
                   FROM flashcards
                   WHERE review_count > 0"""
            )
            result = cur.fetchone()
            study_streak = result["count"] if result else 0

    except Exception:
        total_cards = 0
        cards_due = 0
        cards_mastered = 0
        study_streak = 0

    context = {
        "title": "Flashcards - Spaced Repetition Study",
        "total_cards": total_cards,
        "cards_due": cards_due,
        "cards_mastered": cards_mastered,
        "study_streak": study_streak,
    }
    return render(request, "flashcards/home.html", context)


@require_http_methods(["GET", "POST", "HEAD"])
def study_flashcards(request):
    """Study flashcards with spaced repetition (US2)"""
    from core.services.flashcard_service_impl import FlashcardServiceImpl
    from infrastructure.adapters.repositories.postgres_flashcard_repository import PostgreSQLFlashcardRepository
    from infrastructure.adapters.repositories.postgres_question_repository import PostgreSQLQuestionRepository
    from infrastructure.database.database_session_manager import DatabaseSessionManager

    # Initialize flashcard service
    session_manager = DatabaseSessionManager()
    flashcard_repo = PostgreSQLFlashcardRepository(session_manager)
    question_repo = PostgreSQLQuestionRepository(session_manager)
    flashcard_service = FlashcardServiceImpl(flashcard_repo, question_repo)

    if request.method == "POST":
        # Handle review submission
        card_id = request.POST.get("card_id")
        quality_str = request.POST.get("quality")

        if not card_id or quality_str is None:
            context = {
                "error": "Missing card_id or quality rating",
                "title": "Study Flashcards - Error",
            }
            return render(request, "flashcards/study.html", context)

        try:
            quality = int(quality_str)
            if quality < 0 or quality > 5:
                raise ValueError("Quality must be 0-5")

            # Review the card using SM-2 algorithm
            flashcard_service.review_card(card_id, quality)

            # Redirect to load next card
            return redirect("flashcards:study")

        except (ValueError, Exception) as e:
            context = {
                "error": f"Invalid quality rating: {e}",
                "title": "Study Flashcards - Error",
            }
            return render(request, "flashcards/study.html", context)

    # GET: Load next due flashcard
    due_cards = flashcard_service.get_due_cards(limit=1)

    if not due_cards:
        # No cards due - show completion message
        context = {
            "no_cards": True,
            "title": "Study Flashcards - All Caught Up!",
            "message": "Great work! No flashcards are due for review right now.",
        }
        return render(request, "flashcards/study.html", context)

    # Show the next due card
    card = due_cards[0]

    # Get accurate count of all due cards from database
    from infrastructure.database.database_session_manager import DatabaseSessionManager

    db_manager = DatabaseSessionManager()
    with db_manager.cursor(commit=False) as cur:
        cur.execute("SELECT COUNT(*) as count FROM flashcards WHERE next_review <= CURRENT_TIMESTAMP")
        total_due = cur.fetchone()["count"]

    context = {
        "card": card,
        "cards_remaining": total_due,
        "title": "Study Flashcards",
    }
    return render(request, "flashcards/study.html", context)


def browse_flashcards(request):
    """Browse all flashcards with filtering, search, and pagination (US3)"""
    from infrastructure.database.database_session_manager import DatabaseSessionManager

    session_manager = DatabaseSessionManager()

    # Get filter parameters
    domain_filter = request.GET.get("domain", "")
    search_query = request.GET.get("search", "")
    sort_by = request.GET.get("sort", "next_review")  # default: urgency
    page_number = request.GET.get("page", 1)

    # Build SQL query
    base_query = "SELECT card_id, domain, front, back, next_review, ease_factor, interval_days, review_count FROM flashcards WHERE 1=1"
    params = []

    # Apply domain filter
    if domain_filter:
        base_query += " AND domain = %s"
        params.append(domain_filter)

    # Apply search filter
    if search_query:
        base_query += " AND (front ILIKE %s OR back ILIKE %s)"
        params.append(f"%{search_query}%")
        params.append(f"%{search_query}%")

    # Apply sorting
    if sort_by == "domain":
        base_query += " ORDER BY domain ASC, next_review ASC"
    else:  # next_review (urgency)
        base_query += " ORDER BY next_review ASC"

    try:
        with session_manager.cursor(commit=False) as cur:
            cur.execute(base_query, params)
            flashcards = cur.fetchall()

            # RealDictCursor returns dicts, so flashcards is already a list of dicts
            cards_list = flashcards

            # Get unique domains for filter dropdown
            cur.execute("SELECT DISTINCT domain FROM flashcards ORDER BY domain")
            domains = [row["domain"] for row in cur.fetchall()]

    except Exception:
        cards_list = []
        domains = []

    # Paginate results (20 per page)
    paginator = Paginator(cards_list, 20)
    page_obj = paginator.get_page(page_number)

    context = {
        "page_obj": page_obj,
        "domains": domains,
        "current_domain": domain_filter,
        "current_search": search_query,
        "current_sort": sort_by,
        "title": "Browse Flashcards",
    }
    return render(request, "flashcards/browse.html", context)


def flashcard_detail(request, card_id):
    """View detailed information about a specific flashcard (US3)"""
    from infrastructure.database.database_session_manager import DatabaseSessionManager

    session_manager = DatabaseSessionManager()

    try:
        with session_manager.cursor(commit=False) as cur:
            cur.execute(
                """SELECT card_id, domain, topics, front, back, ease_factor,
                          interval_days, review_count, repetitions, last_reviewed, next_review
                   FROM flashcards WHERE card_id = %s""",
                (card_id,),
            )
            row = cur.fetchone()

            if not row:
                context = {"error": "Flashcard not found", "title": "Error"}
                return render(request, "flashcards/detail.html", context, status=404)

            # RealDictCursor returns dict, so row is already a dict
            card = dict(row)  # Convert to regular dict for template

    except Exception as e:
        context = {"error": f"Error loading flashcard: {e}", "title": "Error"}
        return render(request, "flashcards/detail.html", context, status=500)

    context = {"card": card, "title": f"Flashcard: {card['domain']}"}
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

            # Per-domain breakdown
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
                          (SELECT COUNT(*) FROM question_attempts qa WHERE qa.domain = f.domain) as quiz_attempts,
                          (SELECT COUNT(*) FROM question_attempts qa WHERE qa.domain = f.domain AND qa.is_correct = true) as quiz_correct,
                          (SELECT COUNT(*) FROM questions qs WHERE qs.domain = f.domain) as quiz_questions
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
