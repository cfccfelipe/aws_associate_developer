"""Port interfaces for the application"""

from .flashcard_service import FlashcardServicePort
from .question_repository import QuestionRepositoryPort
from .quiz_service import QuizServicePort
from .stats_service import StatsServicePort

__all__ = [
    "QuizServicePort",
    "FlashcardServicePort",
    "StatsServicePort",
    "QuestionRepositoryPort",
]
