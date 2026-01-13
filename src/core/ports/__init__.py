"""Domain Ports (Interfaces)

Ports define interfaces that adapters must implement.
This follows the Hexagonal Architecture pattern.

Repository Ports (Data Access):
- QuestionRepositoryPort: Question entity persistence
- FlashcardRepositoryPort: Flashcard entity persistence
- SessionRepositoryPort: QuizSession entity persistence
- UserStatsRepositoryPort: UserStats entity persistence

Service Ports (Business Logic):
- QuizServicePort: Quiz management operations
- StatsServicePort: Statistics and analytics
- FlashcardServicePort: Spaced repetition learning
"""

# Repository Ports
from .flashcard_repository import FlashcardRepositoryPort

# Service Ports
from .flashcard_service import FlashcardServicePort
from .question_attempt_repository import QuestionAttemptRepositoryPort
from .question_repository import QuestionRepositoryPort
from .quiz_service import QuizServicePort
from .session_repository import SessionRepositoryPort
from .stats_service import StatsServicePort
from .user_stats_repository import UserStatsRepositoryPort

__all__ = [
    # Repository Ports
    "QuestionRepositoryPort",
    "QuestionAttemptRepositoryPort",
    "FlashcardRepositoryPort",
    "SessionRepositoryPort",
    "UserStatsRepositoryPort",
    # Service Ports
    "QuizServicePort",
    "StatsServicePort",
    "FlashcardServicePort",
]
