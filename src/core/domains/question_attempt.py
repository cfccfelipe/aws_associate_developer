"""Question Attempt Domain Entity

Represents a single attempt at answering a question by a learner.
This entity tracks individual attempts for audit trail and analytics.
"""

from dataclasses import asdict, dataclass
from datetime import datetime


@dataclass
class QuestionAttempt:
    """Represents a single question attempt by a user"""

    attempt_id: str
    question_id: str
    user_id: int
    answer_given: str
    is_correct: bool
    domain: str  # Denormalized for analytics
    topic: str | None  # Denormalized for analytics
    time_spent_seconds: float | None = None
    timestamp: str | None = None  # ISO format

    def __post_init__(self):
        """Set default timestamp if not provided"""
        if self.timestamp is None:
            self.timestamp = datetime.now().isoformat()

    def to_dict(self) -> dict:
        """Convert to dictionary"""
        return asdict(self)

    @classmethod
    def from_dict(cls, data: dict) -> "QuestionAttempt":
        """Create QuestionAttempt from dictionary"""
        return cls(**data)

    @property
    def accuracy(self) -> float:
        """Get accuracy as percentage (100 or 0)"""
        return 100.0 if self.is_correct else 0.0

    def matches_domain(self, domain: str) -> bool:
        """Check if attempt is for given domain (case-sensitive)"""
        return self.domain == domain

    def matches_topic(self, topic: str | None) -> bool:
        """Check if attempt is for given topic (case-sensitive)"""
        if self.topic is None and topic is None:
            return True
        if self.topic is None or topic is None:
            return False
        return self.topic == topic
