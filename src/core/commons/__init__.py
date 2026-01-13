"""Domain Commons - Constants, Enums, and Configuration

⚠️  IMPORTANT: Configuration Location
====================================

This module (domain/commons/) contains ALL domain configuration:
- Business constants (DOMAINS, thresholds, intervals)
- Type-safe enumerations (Difficulty, QuizStatus, etc.)
- Default settings for quiz behavior

Why configuration belongs in domain/commons:
1. Domain-driven: These are business rules, not infrastructure config
2. Framework-independent: Can be used without Django/Flask
3. Type-safe: Enums provide compile-time checking
4. Testable: Easy to mock in tests
5. Centralized: Single source of truth

Production Migration:
-------------------
For production, consider:
- Database-backed configuration (domains, topics, settings tables)
- Feature flags (AWS AppConfig, LaunchDarkly)
- Admin interface for business users
- Configuration versioning and audit trail
- Caching layer (Redis) for performance

See constants.py for detailed migration notes.
"""

from .constants import (
    DEFAULT_DIFFICULTY,
    DEFAULT_QUIZ_SIZE,
    DIFFICULTY_LEVELS,
    DOMAINS,
    FLASHCARD_EASE_FACTOR,
    FLASHCARD_INTERVALS,
    MASTERY_THRESHOLD,
    MAX_QUIZ_SIZE,
    MIN_ATTEMPTS_FOR_STATS,
    MIN_QUIZ_SIZE,
    WEAK_THRESHOLD,
)
from .enums import Difficulty, Domain, FlashcardRating, QuizStatus
from .exceptions import (
    ConfigurationError,
    DuplicateEntityError,
    EntityNotFoundError,
    InsufficientDataError,
    InvalidStateError,
    LearningSystemException,
    RepositoryError,
    ValidationError,
)

__all__ = [
    # Domain Configuration
    "DOMAINS",
    "DIFFICULTY_LEVELS",
    # Quiz Settings
    "DEFAULT_QUIZ_SIZE",
    "DEFAULT_DIFFICULTY",
    "MIN_QUIZ_SIZE",
    "MAX_QUIZ_SIZE",
    # Flashcard Settings
    "FLASHCARD_INTERVALS",
    "FLASHCARD_EASE_FACTOR",
    # Statistics Thresholds
    "MASTERY_THRESHOLD",
    "WEAK_THRESHOLD",
    "MIN_ATTEMPTS_FOR_STATS",
    # Type-safe Enums
    "Difficulty",
    "Domain",
    "QuizStatus",
    "FlashcardRating",
    # Exceptions
    "LearningSystemException",
    "EntityNotFoundError",
    "ValidationError",
    "InsufficientDataError",
    "DuplicateEntityError",
    "InvalidStateError",
    "RepositoryError",
    "ConfigurationError",
]
