"""
DTOs/Schemas for Flashcards Application

Data Transfer Objects to decouple web layer from domain layer.
These schemas validate and structure data between views and services.
"""

from dataclasses import dataclass, field
from datetime import datetime
from typing import Any


@dataclass
class ReviewCardRequest:
    """Request schema for reviewing a flashcard"""

    card_id: str
    quality: int  # SM-2 quality rating (0-5)

    @classmethod
    def from_request(cls, request) -> "ReviewCardRequest":
        """Create from Django request"""
        card_id = request.POST.get("card_id", "")
        quality_str = request.POST.get("quality", "0")

        try:
            quality = int(quality_str)
            if not 0 <= quality <= 5:
                raise ValueError("Quality must be between 0 and 5")
        except ValueError as e:
            raise ValueError(f"Invalid quality rating: {e}") from e

        return cls(card_id=card_id, quality=quality)


@dataclass
class BrowseFlashcardsRequest:
    """Request schema for browsing flashcards"""

    domain: str | None = None
    search: str | None = None
    sort_by: str = "next_review"  # 'next_review' or 'domain'
    page: int = 1

    @classmethod
    def from_request(cls, request) -> "BrowseFlashcardsRequest":
        """Create from Django request"""
        domain = request.GET.get("domain") or None
        search = request.GET.get("search") or None
        sort_by = request.GET.get("sort", "next_review")
        page_str = request.GET.get("page", "1")

        try:
            page = int(page_str)
        except ValueError:
            page = 1

        return cls(
            domain=domain,
            search=search,
            sort_by=sort_by,
            page=page,
        )


@dataclass
class FlashcardResponse:
    """Response schema for a single flashcard"""

    card_id: str
    front: str
    back: str
    domain: str
    next_review: datetime
    ease_factor: float
    interval_days: int
    review_count: int
    topics: list[str] | None = None

    def to_dict(self) -> dict[str, Any]:
        """Convert to dictionary for JSON serialization"""
        return {
            "card_id": self.card_id,
            "front": self.front,
            "back": self.back,
            "domain": self.domain,
            "next_review": self.next_review.isoformat()
            if isinstance(self.next_review, datetime)
            else self.next_review,
            "ease_factor": self.ease_factor,
            "interval_days": self.interval_days,
            "review_count": self.review_count,
            "topics": self.topics or [],
        }


@dataclass
class FlashcardStatsResponse:
    """Response schema for flashcard statistics"""

    total_cards: int
    cards_due: int
    cards_mastered: int
    study_streak: int

    def to_dict(self) -> dict[str, Any]:
        """Convert to dictionary for JSON serialization"""
        return {
            "total_cards": self.total_cards,
            "cards_due": self.cards_due,
            "cards_mastered": self.cards_mastered,
            "study_streak": self.study_streak,
        }


@dataclass
class BrowseFlashcardsResponse:
    """Response schema for browse flashcards view"""

    flashcards: list[FlashcardResponse]
    domains: list[str]
    total_count: int
    page: int
    per_page: int = 20

    @property
    def total_pages(self) -> int:
        """Calculate total pages"""
        return (self.total_count + self.per_page - 1) // self.per_page

    def to_dict(self) -> dict[str, Any]:
        """Convert to dictionary for JSON serialization"""
        return {
            "flashcards": [card.to_dict() for card in self.flashcards],
            "domains": self.domains,
            "total_count": self.total_count,
            "page": self.page,
            "per_page": self.per_page,
            "total_pages": self.total_pages,
        }


@dataclass
class DomainStatsResponse:
    """Response schema for domain-level statistics"""

    domain: str
    total: int
    reviewed: int
    struggling: int
    learning: int
    progressing: int
    mastered: int
    avg_ease: float
    mastery_percent: float
    quiz_attempts: int
    quiz_correct: int
    quiz_accuracy: float
    quiz_questions: int

    def to_dict(self) -> dict[str, Any]:
        """Convert to dictionary for JSON serialization"""
        return {
            "domain": self.domain,
            "total": self.total,
            "reviewed": self.reviewed,
            "struggling": self.struggling,
            "learning": self.learning,
            "progressing": self.progressing,
            "mastered": self.mastered,
            "avg_ease": self.avg_ease,
            "mastery_percent": self.mastery_percent,
            "quiz_attempts": self.quiz_attempts,
            "quiz_correct": self.quiz_correct,
            "quiz_accuracy": self.quiz_accuracy,
            "quiz_questions": self.quiz_questions,
        }


@dataclass
class ProgressDashboardResponse:
    """Response schema for progress dashboard"""

    total_cards: int
    cards_reviewed_ever: int
    cards_due_today: int
    cards_reviewed_7d: int
    cards_reviewed_today: int
    avg_ease_factor: float
    total_quiz_attempts: int
    correct_quiz_answers: int
    quiz_attempts_today: int
    quiz_accuracy: float
    progress_levels: dict[str, int]
    domain_stats: list[DomainStatsResponse]
    calendar_data: list[dict[str, Any]]
    recommendations: list[dict[str, Any]]
    questions_due: int = 0
    total_questions: int = 0
    questions_reviewed: int = 0
    cards_studied_percent: float = 0
    avg_cards_per_day: float = 0
    questions_answered_percent: float = 0
    avg_questions_per_day: float = 0
    questions_due_today: int = 0
    question_progress: dict[str, int] = field(default_factory=dict)
    quiz_accuracy_today: float = 0
    correct_quiz_answers_today: int = 0

    def to_dict(self) -> dict[str, Any]:
        """Convert to dictionary for JSON serialization"""
        return {
            "total_cards": self.total_cards,
            "cards_reviewed_ever": self.cards_reviewed_ever,
            "cards_due_today": self.cards_due_today,
            "cards_reviewed_7d": self.cards_reviewed_7d,
            "cards_reviewed_today": self.cards_reviewed_today,
            "avg_ease_factor": self.avg_ease_factor,
            "total_quiz_attempts": self.total_quiz_attempts,
            "correct_quiz_answers": self.correct_quiz_answers,
            "quiz_attempts_today": self.quiz_attempts_today,
            "quiz_accuracy": self.quiz_accuracy,
            "progress_levels": self.progress_levels,
            "domain_stats": [stat.to_dict() for stat in self.domain_stats],
            "calendar_data": self.calendar_data,
            "recommendations": self.recommendations,
            "questions_due": self.questions_due,
            "total_questions": self.total_questions,
            "questions_reviewed": self.questions_reviewed,
            "questions_due_today": self.questions_due_today,
            "question_progress": self.question_progress,
            "cards_studied_percent": self.cards_studied_percent,
            "avg_cards_per_day": self.avg_cards_per_day,
            "questions_answered_percent": self.questions_answered_percent,
            "avg_questions_per_day": self.avg_questions_per_day,
            "quiz_accuracy_today": self.quiz_accuracy_today,
            "correct_quiz_answers_today": self.correct_quiz_answers_today,
        }
