"""
Quiz Views - Clean MVC Pattern

Views handle HTTP requests/responses and delegate to services.
Views are thin - they parse requests into DTOs and call services.

MVC Architecture:
- Models: Domain entities (Question, QuizSession, etc.)
- Views: This file - handle HTTP, use DTOs, delegate to services
- Controllers: Application Services - orchestrate business logic
- Templates: quiz/templates/ - presentation layer
"""

from django.http import JsonResponse
from django.shortcuts import redirect, render
from django.views.decorators.http import require_http_methods

from .schemas import GetTopicsRequest, StartQuizRequest, SubmitAnswerRequest
from .services import QuizApplicationService, QuizStatisticsService

# Initialize services (in production, use dependency injection)
quiz_service = QuizApplicationService()
stats_service = QuizStatisticsService()


def index(request):
    """Quiz home page - shows available quizzes"""
    context = {
        "domains": quiz_service.get_available_domains(),
        "title": "AWS Developer Associate Practice Quizzes",
    }
    return render(request, "quiz/index.html", context)


@require_http_methods(["GET", "POST"])
def start_quiz(request):
    """Start a new quiz session"""
    # For now, use anonymous user (user_id=1) if not authenticated
    user_id = request.user.id if request.user.is_authenticated else 1

    if request.method == "POST":
        # Parse request → DTO
        request_dto = StartQuizRequest.from_request(request, user_id=user_id)

        # Delegate to service
        response_dto = quiz_service.start_quiz(request_dto)

        # Store in session and redirect
        request.session["quiz_session"] = response_dto.to_dict()
        return redirect("quiz:question", question_num=1)

    # GET request - show quiz setup form
    context = {
        "domains": quiz_service.get_available_domains(),
        "topics": quiz_service.get_available_topics(),
    }
    return render(request, "quiz/start.html", context)


def quiz_question(request, question_num):
    """Display a specific question in the quiz"""
    session_data = request.session.get("quiz_session")

    if not session_data:
        return redirect("quiz:start")

    if question_num > len(session_data["questions"]):
        return redirect("quiz:results", session_id=session_data["session_id"])

    question = session_data["questions"][question_num - 1]

    # Initialize score tracking if not present
    if "score" not in session_data:
        session_data["score"] = 0
        request.session["quiz_session"] = session_data

    context = {
        "question": question,
        "question_num": question_num,
        "total_questions": session_data["total_questions"],
        "session_id": session_data["session_id"],
        "current_score": session_data.get("score", 0),
    }
    return render(request, "quiz/question.html", context)


@require_http_methods(["POST"])
def submit_answer(request):
    """Submit answer for a question (AJAX endpoint)"""
    # Use anonymous user if not authenticated
    user_id = request.user.id if request.user.is_authenticated else 1

    # Parse request into DTO
    request_dto = SubmitAnswerRequest.from_request(request, user_id=user_id)

    # Delegate to service
    response_dto = quiz_service.submit_answer(request_dto)

    # Update score in session if correct
    if response_dto.is_correct:
        session_data = request.session.get("quiz_session", {})
        session_data["score"] = session_data.get("score", 0) + 1
        request.session["quiz_session"] = session_data

    # Return JSON response
    return JsonResponse(response_dto.to_dict())


def quiz_results(request, session_id):
    """Display quiz results"""
    # Get quiz data from session
    session_data = request.session.get("quiz_session", {})

    if not session_data or session_data.get("session_id") != session_id:
        return redirect("quiz:index")

    total_questions = session_data.get("total_questions", 0)
    score = session_data.get("score", 0)
    percentage = round((score / total_questions * 100) if total_questions > 0 else 0, 1)

    # Build results context
    context = {
        "results": {
            "score": score,
            "total": total_questions,
            "correct": score,
            "incorrect": total_questions - score,
            "percentage": percentage,
            "domain": session_data.get("domain"),
            "topics": session_data.get("topics", []),
            "time_taken": None,
            "performance_message": f"You scored {percentage}%! "
            + ("Excellent work!" if percentage >= 80 else "Good job!" if percentage >= 60 else "Keep practicing!"),
        },
        "session_id": session_id,
    }

    # Persist quiz session to database before clearing
    try:
        from datetime import datetime

        from core.commons.enums import QuizStatus
        from core.domains.session import QuizSession
        from infrastructure.dependencies import get_session_repository

        user_id = request.user.id if request.user.is_authenticated else 1
        session_repo = get_session_repository()

        # Create QuizSession domain object
        quiz_session = QuizSession(
            session_id=session_id,
            user_id=user_id,
            domain=session_data.get("domain"),
            topics=session_data.get("topics", []),
            difficulty=session_data.get("difficulty"),
            total_questions=total_questions,
            correct_answers=score,
            status=QuizStatus.COMPLETED,
            questions_attempted=[q["id"] for q in session_data.get("questions", [])],
            end_time=datetime.now().isoformat(),
        )

        # Save to database
        session_repo.create_session(quiz_session)
    except Exception as e:
        # Log error but don't fail the request
        print(f"Error persisting quiz session: {e}")

    # Clear the session
    if "quiz_session" in request.session:
        del request.session["quiz_session"]

    return render(request, "quiz/results.html", context)


def dashboard(request):
    """User quiz dashboard with statistics"""
    # Use anonymous user if not authenticated
    user_id = request.user.id if request.user.is_authenticated else 1

    # Delegate to service
    response_dto = stats_service.get_dashboard_data(user_id)

    # Render template with DTO data
    context = {
        "stats": response_dto.to_dict(),
        "title": "My Quiz Dashboard",
    }
    return render(request, "quiz/dashboard.html", context)


# API Endpoints for AJAX calls


@require_http_methods(["GET"])
def api_topics(request):
    """Get available topics for a domain (AJAX)"""
    # Parse request into DTO
    request_dto = GetTopicsRequest.from_request(request)

    # Delegate to service
    topics = quiz_service.get_available_topics(request_dto.domain)

    return JsonResponse({"topics": topics})


@require_http_methods(["GET"])
def api_statistics(request):
    """Get user statistics (AJAX)"""
    # Use anonymous user if not authenticated
    user_id = request.user.id if request.user.is_authenticated else 1

    # Delegate to service
    response_dto = stats_service.get_dashboard_data(user_id)

    return JsonResponse(response_dto.to_dict())


@require_http_methods(["GET"])
def api_stats(request):
    """
    GET /api/stats - Get overall user performance statistics

    Returns comprehensive stats including:
    - Overall accuracy
    - Domain performance
    - Topic performance
    - Study time metrics
    """
    from infrastructure.dependencies import get_stats_service

    # Use anonymous user (user_id=0) if not authenticated
    user_id = request.user.id if request.user.is_authenticated else 0

    # Get stats service with attempt repository
    stats_svc = get_stats_service()

    # Get overall stats (legacy method for now)
    overall_stats = stats_svc.get_overall_stats()

    return JsonResponse(
        {
            "user_id": user_id,
            "overall_accuracy": overall_stats.get("overall_accuracy", 0),
            "total_attempts": overall_stats.get("total_attempts", 0),
            "total_correct": overall_stats.get("total_correct", 0),
            "domains": overall_stats.get("domains", {}),
            "topics": overall_stats.get("topics", {}),
            "study_streak_days": overall_stats.get("study_streak_days", 0),
        }
    )


@require_http_methods(["GET"])
def api_weak_areas(request):
    """
    GET /api/stats/weak-areas - Get areas where user needs improvement

    Query Parameters:
    - threshold: Accuracy threshold (default: 0.60 = 60%)
    - min_attempts: Minimum attempts required (default: 3)

    Returns list of weak areas (< 60% accuracy, >= 3 attempts) with:
    - type: 'domain' or 'topic'
    - name: Area name
    - accuracy: Current accuracy (0.0 to 1.0)
    - attempts: Total attempts
    - recommendation: Suggested action
    """
    from infrastructure.dependencies import get_stats_service

    # Use anonymous user (user_id=0) if not authenticated
    user_id = request.user.id if request.user.is_authenticated else 0

    # Parse query parameters
    threshold = float(request.GET.get("threshold", 0.60))
    min_attempts = int(request.GET.get("min_attempts", 3))

    # Get stats service with attempt repository
    stats_svc = get_stats_service()

    # Get weak areas
    weak_areas = stats_svc.get_weak_areas(user_id=user_id, threshold=threshold, min_attempts=min_attempts)

    return JsonResponse(
        {
            "user_id": user_id,
            "threshold": threshold,
            "min_attempts": min_attempts,
            "weak_areas": weak_areas,
            "count": len(weak_areas),
        }
    )


@require_http_methods(["GET"])
def api_mastered_areas(request):
    """
    GET /api/stats/mastered-areas - Get areas user has mastered

    Query Parameters:
    - threshold: Accuracy threshold (default: 0.80 = 80%)
    - min_attempts: Minimum attempts required (default: 5)

    Returns list of mastered areas (>= 80% accuracy, >= 5 attempts) with:
    - type: 'domain' or 'topic'
    - name: Area name
    - accuracy: Current accuracy (0.0 to 1.0)
    - attempts: Total attempts
    """
    from infrastructure.dependencies import get_stats_service

    # Use anonymous user (user_id=0) if not authenticated
    user_id = request.user.id if request.user.is_authenticated else 0

    # Parse query parameters
    threshold = float(request.GET.get("threshold", 0.80))
    min_attempts = int(request.GET.get("min_attempts", 5))

    # Get stats service with attempt repository
    stats_svc = get_stats_service()

    # Get mastered areas
    mastered_areas = stats_svc.get_mastered_areas(user_id=user_id, threshold=threshold, min_attempts=min_attempts)

    return JsonResponse(
        {
            "user_id": user_id,
            "threshold": threshold,
            "min_attempts": min_attempts,
            "mastered_areas": mastered_areas,
            "count": len(mastered_areas),
        }
    )


@require_http_methods(["GET"])
def api_weak_topics(request):
    """
    GET /api/stats/topics/weak - Get topics where user needs improvement (topics only)

    Query Parameters:
    - threshold: Accuracy threshold (default: 0.70 = 70%)
    - min_attempts: Minimum attempts required (default: 5)

    Returns list of weak topics (< 70% accuracy, >= 5 attempts) with:
    - type: 'topic'
    - name: Topic name
    - domain: Parent domain name
    - accuracy: Current accuracy (0.0 to 1.0)
    - attempts: Total attempts
    - correct: Correct attempts
    - recommendation: Suggested action
    """
    from infrastructure.dependencies import get_stats_service

    # Use anonymous user (user_id=0) if not authenticated
    user_id = request.user.id if request.user.is_authenticated else 0

    # Parse query parameters
    threshold = float(request.GET.get("threshold", 0.70))
    min_attempts = int(request.GET.get("min_attempts", 5))

    # Get stats service with attempt repository
    stats_svc = get_stats_service()

    # Get weak topics
    weak_topics = stats_svc.get_weak_topics(user_id=user_id, threshold=threshold, min_attempts=min_attempts)

    return JsonResponse(
        {
            "user_id": user_id,
            "threshold": threshold,
            "min_attempts": min_attempts,
            "weak_topics": weak_topics,
            "count": len(weak_topics),
        }
    )


@require_http_methods(["GET"])
def api_mastered_topics(request):
    """
    GET /api/stats/topics/mastered - Get topics user has mastered (topics only)

    Query Parameters:
    - threshold: Accuracy threshold (default: 0.85 = 85%)
    - min_attempts: Minimum attempts required (default: 10)

    Returns list of mastered topics (>= 85% accuracy, >= 10 attempts) with:
    - type: 'topic'
    - name: Topic name
    - domain: Parent domain name
    - accuracy: Current accuracy (0.0 to 1.0)
    - attempts: Total attempts
    - correct: Correct attempts
    """
    from infrastructure.dependencies import get_stats_service

    # Use anonymous user (user_id=0) if not authenticated
    user_id = request.user.id if request.user.is_authenticated else 0

    # Parse query parameters
    threshold = float(request.GET.get("threshold", 0.85))
    min_attempts = int(request.GET.get("min_attempts", 10))

    # Get stats service with attempt repository
    stats_svc = get_stats_service()

    # Get mastered topics
    mastered_topics = stats_svc.get_mastered_topics(
        user_id=user_id, threshold=threshold, min_attempts=min_attempts
    )

    return JsonResponse(
        {
            "user_id": user_id,
            "threshold": threshold,
            "min_attempts": min_attempts,
            "mastered_topics": mastered_topics,
            "count": len(mastered_topics),
        }
    )


@require_http_methods(["GET"])
def api_session_history(request):
    """
    GET /api/stats/history - Get user's session history with study streak

    Query Parameters:
    - limit: Maximum number of sessions to return (default: 50)

    Returns:
    - study_streak: Current consecutive study days
    - total_sessions: Total completed sessions
    - sessions: List of recent sessions with details
    """
    from infrastructure.dependencies import get_stats_service

    # Use anonymous user (user_id=0) if not authenticated
    user_id = request.user.id if request.user.is_authenticated else 0

    # Parse query parameters
    limit = int(request.GET.get("limit", 50))

    # Get stats service
    stats_svc = get_stats_service()

    # Calculate study streak
    study_streak = stats_svc.calculate_study_streak(user_id=user_id)

    # Get session history (use progress trend which returns session details)
    sessions = stats_svc.get_progress_trend(user_id=user_id, limit=limit)

    return JsonResponse(
        {
            "user_id": user_id,
            "study_streak_days": study_streak,
            "total_sessions": len(sessions),
            "sessions": sessions,
        }
    )


@require_http_methods(["GET"])
def api_progress_trends(request):
    """
    GET /api/stats/trends - Get progress trend data for visualization

    Query Parameters:
    - domain: Filter by domain (optional)
    - limit: Maximum number of data points (default: 30)

    Returns chronological trend data showing performance over time:
    - user_id: User ID
    - domain_filter: Applied domain filter (if any)
    - data_points: Number of sessions in trend
    - trend: List of session results ordered chronologically
      - session_id: Session ID
      - date: Session date
      - domain: Domain name
      - total_questions: Total questions
      - correct_answers: Correct answers
      - accuracy: Accuracy (0.0 to 1.0)
    """
    from infrastructure.dependencies import get_stats_service

    # Use anonymous user (user_id=0) if not authenticated
    user_id = request.user.id if request.user.is_authenticated else 0

    # Parse query parameters
    domain = request.GET.get("domain")
    limit = int(request.GET.get("limit", 30))

    # Get stats service
    stats_svc = get_stats_service()

    # Get progress trend
    trend = stats_svc.get_progress_trend(user_id=user_id, domain=domain, limit=limit)

    return JsonResponse(
        {
            "user_id": user_id,
            "domain_filter": domain,
            "data_points": len(trend),
            "trend": trend,
        }
    )


# ============================================================================
# FLASHCARD API ENDPOINTS (User Story 2: Spaced Repetition)
# ============================================================================


@require_http_methods(["GET"])
def api_flashcards(request):
    """
    GET /api/flashcards - Get flashcards due for review

    Query Parameters:
    - domain: Filter by domain (optional)
    - limit: Maximum number of cards to return (default: 20)

    Returns list of flashcards due for review with SM-2 schedule info:
    - id: Flashcard ID
    - category: Domain/category
    - front: Question/prompt
    - back: Answer/explanation
    - interval_days: Current interval in days
    - repetitions: Successful reviews in a row
    - ease_factor: SM-2 ease factor
    - next_review: Next review datetime
    - review_count: Total reviews
    """
    from infrastructure.dependencies import get_flashcard_service

    # Parse query parameters
    domain = request.GET.get("domain", None)
    limit = int(request.GET.get("limit", 20))

    # Get flashcard service
    flashcard_svc = get_flashcard_service()

    # Get due cards
    due_cards = flashcard_svc.get_due_cards(domain=domain, limit=limit)

    # Convert to JSON-serializable format
    cards_data = [card.to_dict() for card in due_cards]

    return JsonResponse(
        {
            "domain": domain,
            "limit": limit,
            "cards": cards_data,
            "count": len(cards_data),
        }
    )


@require_http_methods(["POST"])
def api_flashcard_review(request, card_id: str):
    """
    POST /api/flashcards/{card_id}/review - Record flashcard review

    Request Body (JSON):
    - quality: Quality of recall (0-5 scale)
        0 = Complete blackout
        1 = Incorrect, but familiar
        2 = Incorrect, but easy to recall
        3 = Correct with significant effort
        4 = Correct with hesitation
        5 = Perfect response

    Returns updated flashcard with new SM-2 schedule:
    - id: Flashcard ID
    - interval_days: New interval in days
    - repetitions: Successful reviews in a row (0 if failed)
    - ease_factor: Updated ease factor
    - next_review: Next review datetime
    """
    import json

    from infrastructure.dependencies import get_flashcard_service

    try:
        # Parse request body
        body = json.loads(request.body)
        quality = body.get("quality")

        if quality is None:
            return JsonResponse(
                {"error": "Missing required field: quality"},
                status=400,
            )

        if not isinstance(quality, int) or quality < 0 or quality > 5:
            return JsonResponse(
                {"error": "Quality must be an integer between 0 and 5"},
                status=400,
            )

        # Get flashcard service
        flashcard_svc = get_flashcard_service()

        # Review card
        updated_card = flashcard_svc.review_card(card_id=card_id, quality=quality)

        # Return updated card
        return JsonResponse(
            {
                "card": updated_card.to_dict(),
                "message": f"Review recorded with quality {quality}",
            }
        )

    except ValueError as e:
        return JsonResponse({"error": str(e)}, status=404)
    except json.JSONDecodeError:
        return JsonResponse({"error": "Invalid JSON in request body"}, status=400)
    except Exception as e:
        return JsonResponse({"error": f"Internal server error: {str(e)}"}, status=500)


@require_http_methods(["POST"])
def submit_session_answer(request, session_id):
    """
    Submit an answer for a question in a quiz session

    POST /api/sessions/{session_id}/answer
    Body: {
        "question_id": str,
        "answer_given": str (A/B/C/D),
        "time_spent_seconds": float (optional)
    }

    Returns:
    - is_correct: bool
    - correct_answer: str
    - explanation: str
    - domain: str
    - topics: list[str]
    """
    import json

    from infrastructure.dependencies import get_quiz_service

    try:
        # Parse request body
        body = json.loads(request.body)
        question_id = body.get("question_id")
        answer_given = body.get("answer_given")
        time_spent_seconds = body.get("time_spent_seconds", 0.0)

        if not question_id:
            return JsonResponse(
                {"error": "Missing required field: question_id"},
                status=400,
            )

        if not answer_given:
            return JsonResponse(
                {"error": "Missing required field: answer_given"},
                status=400,
            )

        # Get quiz service
        quiz_svc = get_quiz_service()

        # Get active session
        session = quiz_svc.get_active_session(session_id)
        if not session:
            return JsonResponse({"error": f"Session {session_id} not found"}, status=404)

        # Submit answer
        result = quiz_svc.submit_answer(
            session=session,
            question_id=question_id,
            answer_given=answer_given,
            time_spent_seconds=time_spent_seconds,
        )

        return JsonResponse(
            {
                "result": result,
                "message": "Answer submitted successfully",
            }
        )

    except ValueError as e:
        return JsonResponse({"error": str(e)}, status=400)
    except json.JSONDecodeError:
        return JsonResponse({"error": "Invalid JSON in request body"}, status=400)
    except Exception as e:
        return JsonResponse({"error": f"Internal server error: {str(e)}"}, status=500)


@require_http_methods(["POST"])
def complete_session(request, session_id):
    """
    Complete a quiz session

    POST /api/sessions/{session_id}/complete

    Returns comprehensive session results:
    - session_id: str
    - status: "completed"
    - domain: str
    - topics: list[str]
    - difficulty: str
    - total_questions: int
    - correct_answers: int
    - score_percentage: float
    - start_time: str
    - end_time: str
    """
    from infrastructure.dependencies import get_quiz_service

    try:
        # Get quiz service
        quiz_svc = get_quiz_service()

        # Get active session
        session = quiz_svc.get_active_session(session_id)
        if not session:
            return JsonResponse({"error": f"Session {session_id} not found"}, status=404)

        # Complete session
        result = quiz_svc.complete_session(session)

        return JsonResponse(
            {
                "result": result,
                "message": "Session completed successfully",
            }
        )

    except ValueError as e:
        return JsonResponse({"error": str(e)}, status=400)
    except Exception as e:
        return JsonResponse({"error": f"Internal server error: {str(e)}"}, status=500)


@require_http_methods(["POST"])
def abandon_session(request, session_id):
    """
    Abandon a quiz session (quit before completing)

    POST /api/sessions/{session_id}/abandon

    Returns partial session results:
    - session_id: str
    - status: "abandoned"
    - domain: str
    - total_questions: int
    - correct_answers: int
    - score_percentage: float
    - start_time: str
    - end_time: str
    """
    from infrastructure.dependencies import get_quiz_service

    try:
        # Get quiz service
        quiz_svc = get_quiz_service()

        # Get active session
        session = quiz_svc.get_active_session(session_id)
        if not session:
            return JsonResponse({"error": f"Session {session_id} not found"}, status=404)

        # Abandon session
        result = quiz_svc.abandon_session(session)

        return JsonResponse(
            {
                "result": result,
                "message": "Session abandoned",
            }
        )

    except ValueError as e:
        return JsonResponse({"error": str(e)}, status=400)
    except Exception as e:
        return JsonResponse({"error": f"Internal server error: {str(e)}"}, status=500)
