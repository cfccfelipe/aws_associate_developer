"""
Adapters (Infrastructure Layer)

This package contains concrete implementations of the ports (interfaces).
Adapters connect the application to external systems and services.

Structure:
- repositories/: Data access implementations
- services/: Business logic implementations
"""

from .repositories.json_question_repository import JSONQuestionRepository
from .repositories.postgres_question_repository import PostgreSQLQuestionRepository
from .services.flashcard_service_impl import FlashcardServiceImpl
from .services.quiz_service_impl import QuizServiceImpl
from .services.stats_service_impl import StatsServiceImpl

__all__ = [
    "JSONQuestionRepository",
    "PostgreSQLQuestionRepository",
    "QuizServiceImpl",
    "FlashcardServiceImpl",
    "StatsServiceImpl",
]
