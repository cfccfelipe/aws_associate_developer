"""URL configuration for flashcards app"""

from django.urls import path

from . import views

app_name = "flashcards"

urlpatterns = [
    path("", views.flashcard_home, name="home"),
    path("study/", views.study_flashcards, name="study"),
    path("browse/", views.browse_flashcards, name="browse"),
    path("progress/", views.progress_dashboard, name="progress"),
    path("detail/<str:card_id>/", views.flashcard_detail, name="detail"),
]
