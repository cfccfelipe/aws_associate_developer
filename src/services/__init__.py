"""
Services (Application Layer)

Business logic and use cases that implement ports (interfaces).

Following SOLID principles:
- Single Responsibility: Each service handles one domain
- Dependency Inversion: Depend on abstractions (ports), not concretions
"""

from .flashcard_service_impl import FlashcardServiceImpl
from .quiz_service_impl import QuizServiceImpl
from .stats_service_impl import StatsServiceImpl

__all__ = [
    "QuizServiceImpl",
    "FlashcardServiceImpl",
    "StatsServiceImpl",
]
