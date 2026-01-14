"""
DTOs/Schemas for Flashcards Application

Data Transfer Objects to decouple web layer from domain layer.
These schemas validate and structure data between views and services.
"""

from dataclasses import dataclass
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
