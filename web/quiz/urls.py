"""URL configuration for quiz app"""

from django.urls import path

from . import views

app_name = "quiz"

urlpatterns = [
    # Web views
    path("", views.quiz_web_home, name="home"),
    path("session/", views.quiz_session, name="session"),
    path("results/<str:session_id>/", views.quiz_results, name="results"),
    # API endpoints
    path("api/", views.quiz_home, name="api_home"),
    path("api/domains/", views.domains_list, name="domains"),
    path("api/topics/", views.topics_list, name="topics"),
    path("api/start/", views.start_quiz, name="start"),
    path("api/question/<str:question_id>/", views.get_question, name="question"),
    path("api/submit/", views.submit_answer, name="submit"),
]
