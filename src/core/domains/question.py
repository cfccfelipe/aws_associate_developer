"""Question Domain Entity

Represents a single exam question with all its attributes and spaced repetition logic.
"""

from dataclasses import asdict, dataclass, field
from datetime import datetime, timedelta

from core.commons.enums import Difficulty


@dataclass
class Question:
    """Represents a single exam question with SM-2 spaced repetition"""

    id: str
    domain: str
    question_text: str
    options: dict[str, str]  # A: text, B: text, etc.
    correct_answer: str
    explanation: str
    incorrect_explanations: dict[str, str] = field(default_factory=dict)
    difficulty: str = Difficulty.MEDIUM.value
    topic: str | None = None
    tags: list[str] = field(default_factory=list)
    service: str | None = None

    # SM-2 Algorithm fields for spaced repetition
    ease_factor: float = 2.5  # Difficulty multiplier (1.3-4.0 range, default 2.5)
    interval_days: int = 0  # Days until next review
    repetitions: int = 0  # Number of consecutive successful reviews
    last_reviewed: str | None = None  # ISO timestamp
    next_review: str | None = None  # ISO timestamp when question becomes due
    review_count: int = 0  # Total number of times answered
    correct_count: int = 0  # Total number of correct answers

    def to_dict(self):
        """Convert to dictionary"""
        return asdict(self)

    @classmethod
    def from_dict(cls, data: dict) -> "Question":
        """Create Question from dictionary"""
        return cls(**data)

    @property
    def difficulty_enum(self) -> Difficulty:
        """Get difficulty as enum"""
        return Difficulty.from_str(self.difficulty)

    def is_correct(self, answer: str) -> bool:
        """Check if the provided answer is correct"""
        return answer.upper() == self.correct_answer.upper()

    def get_explanation_for(self, answer: str) -> str:
        """Get explanation for a specific answer"""
        if self.is_correct(answer):
            return self.explanation
        return self.incorrect_explanations.get(answer.upper(), "No explanation available")

    def review(self, is_correct: bool) -> None:
        """
        Update question based on answer correctness using SM-2 algorithm.

        Similar to flashcard SM-2 implementation but adapted for quiz context:
        - Correct answers: Advance through spaced repetition schedule
        - Incorrect answers: Reset to beginning with short review interval

        Args:
            is_correct: Whether the answer was correct

        SM-2 Implementation:
        - Incorrect: Reset repetitions=0, interval=1 day
        - Correct first time: interval=1 day, repetitions=1
        - Correct second time: interval=6 days, repetitions=2
        - Correct subsequent: interval *= ease_factor, repetitions++
        - Ease factor adjusts based on performance (1.3 minimum)
        """
        now = datetime.now()
        self.last_reviewed = now.isoformat()
        self.review_count += 1

        if is_correct:
            self.correct_count += 1

            # SM-2: Advance through schedule
            if self.repetitions == 0:
                # First successful review: 1 day
                self.interval_days = 1
                self.repetitions = 1
                self.ease_factor = min(self.ease_factor + 0.1, 4.0)  # Reward
            elif self.repetitions == 1:
                # Second successful review: 6 days
                self.interval_days = 6
                self.repetitions = 2
                self.ease_factor = min(self.ease_factor + 0.1, 4.0)
            else:
                # Subsequent reviews: multiply by ease factor
                self.interval_days = int(self.interval_days * self.ease_factor)
                self.repetitions += 1
                self.ease_factor = min(self.ease_factor + 0.05, 4.0)
        else:
            # Incorrect: Reset to beginning but keep some ease factor penalty
            self.repetitions = 0
            self.interval_days = 1  # Review tomorrow
            self.ease_factor = max(self.ease_factor - 0.2, 1.3)  # Penalize but don't go too low

        # Set next review date
        next_review_date = now + timedelta(days=self.interval_days)
        self.next_review = next_review_date.isoformat()

    def is_due(self) -> bool:
        """Check if question is due for review"""
        if self.next_review is None:
            return True  # Never reviewed, should be available
        return datetime.fromisoformat(self.next_review) <= datetime.now()

    @property
    def accuracy(self) -> float:
        """Calculate answer accuracy percentage"""
        if self.review_count == 0:
            return 0.0
        return (self.correct_count / self.review_count) * 100
