"""
Views for the main application
"""

from django.shortcuts import render

from infrastructure.database.database_session_manager import DatabaseSessionManager


def home(request):
    """Home page with dynamic statistics"""
    db_manager = DatabaseSessionManager()

    try:
        with db_manager.cursor(commit=False) as cur:
            # Get total flashcards count
            cur.execute("SELECT COUNT(*) as count FROM flashcards")
            flashcard_count = cur.fetchone()["count"]

            # Get total questions count
            cur.execute("SELECT COUNT(*) as count FROM questions")
            question_count = cur.fetchone()["count"]
    except Exception:
        # Fallback to default values if database is not available
        flashcard_count = 447
        question_count = 337

    context = {
        "flashcard_count": flashcard_count,
        "question_count": question_count,
    }

    return render(request, "home.html", context)
