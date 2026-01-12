"""Flashcard domain model"""

from dataclasses import asdict, dataclass
from datetime import datetime, timedelta
from typing import Optional


@dataclass
class FlashCard:
    """Represents a flashcard for spaced repetition"""

    id: str
    category: str
    front: str  # Question/prompt
    back: str  # Answer/explanation
    difficulty: int = 0  # 0 = new, 1 = learning, 2 = mastered
    last_reviewed: Optional[str] = None
    next_review: Optional[str] = None
    review_count: int = 0
    correct_count: int = 0

    def to_dict(self):
        return asdict(self)

    @classmethod
    def from_dict(cls, data: dict) -> "FlashCard":
        """Create FlashCard from dictionary"""
        return cls(**data)

    def mark_correct(self):
        """Update card after correct answer"""
        self.correct_count += 1
        self.review_count += 1
        self.last_reviewed = datetime.now().isoformat()

        # Spaced repetition intervals
        if self.difficulty == 0:  # New card
            self.difficulty = 1
            days = 1
        elif self.difficulty == 1:  # Learning
            if self.correct_count >= 2:
                self.difficulty = 2
            days = 3
        else:  # Mastered
            days = 7

        self.next_review = (datetime.now() + timedelta(days=days)).isoformat()

    def mark_incorrect(self):
        """Update card after incorrect answer"""
        self.review_count += 1
        self.last_reviewed = datetime.now().isoformat()
        self.difficulty = max(0, self.difficulty - 1)  # Demote card
        self.next_review = datetime.now().isoformat()  # Review immediately

    def is_due(self) -> bool:
        """Check if card is due for review"""
        if self.next_review is None:
            return True
        return datetime.fromisoformat(self.next_review) <= datetime.now()
