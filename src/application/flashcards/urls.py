"""URL configuration for flashcards app"""

from django.urls import path

from . import views

app_name = "flashcards"

urlpatterns = [
    path("", views.flashcard_home, name="home"),
    path("study/", views.study_flashcards, name="study"),
]
