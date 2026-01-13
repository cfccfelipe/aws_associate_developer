"""Flashcard views"""

from django.shortcuts import render


def flashcard_home(request):
    """Flashcard home page"""
    context = {
        "title": "Flashcards - Spaced Repetition Study",
    }
    return render(request, "flashcards/home.html", context)


def study_flashcards(request):
    """Study flashcards session"""
    context = {
        "title": "Study Session",
    }
    return render(request, "flashcards/study.html", context)
