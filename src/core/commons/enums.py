"""Domain Enums

Type-safe enumerations for domain concepts.
"""

from enum import Enum


class Difficulty(str, Enum):
    """Question difficulty levels"""

    EASY = "easy"
    MEDIUM = "medium"
    HARD = "hard"

    @classmethod
    def from_str(cls, value: str) -> "Difficulty":
        """Convert string to Difficulty enum"""
        try:
            return cls(value.lower())
        except ValueError:
            return cls.MEDIUM


class Domain(str, Enum):
    """AWS Exam domains"""

    DEVELOPMENT = "development"
    SECURITY = "security"
    DEPLOYMENT = "deployment"
    OPTIMIZATION = "optimization"

    @classmethod
    def all(cls) -> list[str]:
        """Get all domain values"""
        return [d.value for d in cls]

    @classmethod
    def get_weight(cls, domain: str) -> float:
        """Get exam weight percentage for domain"""
        weights = {
            cls.DEVELOPMENT.value: 0.32,
            cls.SECURITY.value: 0.26,
            cls.DEPLOYMENT.value: 0.24,
            cls.OPTIMIZATION.value: 0.18,
        }
        return weights.get(domain, 0.0)


class QuizStatus(str, Enum):
    """Quiz session status"""

    ACTIVE = "active"
    COMPLETED = "completed"
    ABANDONED = "abandoned"


class FlashcardRating(str, Enum):
    """User rating for flashcard review"""

    AGAIN = "again"  # Did not remember
    HARD = "hard"  # Remembered with difficulty
    GOOD = "good"  # Remembered correctly
    EASY = "easy"  # Very easy to remember
