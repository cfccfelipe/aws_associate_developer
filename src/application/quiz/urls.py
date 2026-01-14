"""URL configuration for quiz app"""

from django.urls import path

from . import views

app_name = "quiz"

urlpatterns = [
    # Web views
    path("", views.index, name="home"),
    path("start/", views.start_quiz, name="start"),
    path("question/<int:question_num>/", views.quiz_question, name="question"),
    path("results/<str:session_id>/", views.quiz_results, name="results"),
    # Dashboard redirects to consolidated flashcard progress
    path("dashboard/", views.dashboard_redirect, name="dashboard"),
    # API endpoints
    path("api/topics/", views.api_topics, name="api_topics"),
    path("api/statistics/", views.api_statistics, name="api_statistics"),
    path("api/submit/", views.submit_answer, name="submit"),
    # Stats API endpoints (User Story 1: Performance Tracking)
    path("api/stats/", views.api_stats, name="api_stats"),
    path("api/stats/weak-areas/", views.api_weak_areas, name="api_weak_areas"),
    path("api/stats/mastered-areas/", views.api_mastered_areas, name="api_mastered_areas"),
    # Topic-level stats API endpoints (User Story 4: Weak/Mastered Topic Identification)
    path("api/stats/topics/weak/", views.api_weak_topics, name="api_weak_topics"),
    path("api/stats/topics/mastered/", views.api_mastered_topics, name="api_mastered_topics"),
    # History and trends API endpoints (User Story 5: Session History & Progress Trends)
    path("api/stats/history/", views.api_session_history, name="api_session_history"),
    path("api/stats/trends/", views.api_progress_trends, name="api_progress_trends"),
    # Flashcard API endpoints (User Story 2: Spaced Repetition)
    path("api/flashcards/", views.api_flashcards, name="api_flashcards"),
    path("api/flashcards/<str:card_id>/review/", views.api_flashcard_review, name="api_flashcard_review"),
    # Session management API endpoints (User Story 3: Quiz Session Management)
    path("api/sessions/<str:session_id>/answer/", views.submit_session_answer, name="api_session_answer"),
    path("api/sessions/<str:session_id>/complete/", views.complete_session, name="api_session_complete"),
    path("api/sessions/<str:session_id>/abandon/", views.abandon_session, name="api_session_abandon"),
]
