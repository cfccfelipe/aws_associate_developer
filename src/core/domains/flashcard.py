"""Flashcard domain model"""

from dataclasses import asdict, dataclass
from datetime import datetime, timedelta


@dataclass
class FlashCard:
    """Represents a flashcard for spaced repetition using SM-2 algorithm

    SM-2 (SuperMemo 2) Algorithm:
    - Quality scale: 0-5 (0-2 = fail/reset, 3-5 = pass/advance)
    - First repetition: 1 day
    - Second repetition: 6 days
    - Subsequent: interval * ease_factor
    - Ease factor: starts at 2.5, adjusts based on quality

    References:
    - https://www.supermemo.com/en/archives1990-2015/english/ol/sm2
    """

    id: str
    category: str
    front: str  # Question/prompt
    back: str  # Answer/explanation
    difficulty: int = 0  # 0 = new, 1 = learning, 2 = mastered (legacy)
    last_reviewed: str | None = None
    next_review: str | None = None
    review_count: int = 0
    correct_count: int = 0

    # SM-2 Algorithm fields
    ease_factor: float = 2.5  # Difficulty multiplier (2.0-4.0 range, default 2.5)
    interval_days: int = 0  # Days until next review
    repetitions: int = 0  # Number of successful reviews in a row

    def to_dict(self):
        return asdict(self)

    @classmethod
    def from_dict(cls, data: dict) -> "FlashCard":
        """Create FlashCard from dictionary"""
        return cls(**data)

    def review(self, quality: int) -> None:
        """Update flashcard based on review quality using SM-2 algorithm

        Args:
            quality: Quality of recall (0-5 scale)
                0 = Complete blackout (no recall)
                1 = Incorrect response, but correct seemed familiar
                2 = Incorrect response, but correct seemed easy to recall
                3 = Correct response, but required significant effort
                4 = Correct response with hesitation
                5 = Perfect response (immediate recall)

        SM-2 Algorithm Implementation:
        - Quality < 3: Reset to beginning (repetitions=0, interval=1)
        - Quality >= 3: Advance in schedule
            - First repetition (0→1): 1 day
            - Second repetition (1→2): 6 days
            - Subsequent: previous_interval * ease_factor
        - Ease factor adjusts based on quality:
            EF' = EF + (0.1 - (5-q) * (0.08 + (5-q) * 0.02))
            Minimum EF = 1.3 (prevents intervals from shrinking too much)
        """
        # Update timestamps
        now = datetime.now()
        self.last_reviewed = now.isoformat()
        self.review_count += 1

        # SM-2: Calculate new interval based on quality
        if quality < 3:
            # Failed: Reset to beginning
            self.repetitions = 0
            self.interval_days = 1
        else:
            # Passed: Advance through schedule
            if self.repetitions == 0:
                # First successful review
                self.interval_days = 1
            elif self.repetitions == 1:
                # Second successful review
                self.interval_days = 6
            else:
                # Subsequent reviews: multiply by ease factor
                self.interval_days = round(self.interval_days * self.ease_factor)

            self.repetitions += 1
            self.correct_count += 1

        # SM-2: Update ease factor based on quality
        # EF' = EF + (0.1 - (5-q) * (0.08 + (5-q) * 0.02))
        quality_factor = 5 - quality
        self.ease_factor += 0.1 - quality_factor * (0.08 + quality_factor * 0.02)

        # Enforce minimum ease factor of 1.3 (SM-2 constraint)
        self.ease_factor = max(1.3, self.ease_factor)

        # Calculate next review date
        self.next_review = (now + timedelta(days=self.interval_days)).isoformat()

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
