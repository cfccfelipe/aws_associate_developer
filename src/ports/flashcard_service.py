"""Flashcard Service Port - defines the interface for flashcard operations"""

from abc import ABC, abstractmethod
from typing import List, Optional

from src.models import FlashCard


class FlashcardServicePort(ABC):
    """
    Port (interface) for Flashcard Service

    Responsibilities:
    - Manage flashcard deck
    - Implement spaced repetition algorithm
    - Track flashcard progress
    - Generate study recommendations
    """

    @abstractmethod
    def get_due_cards(
        self, category: Optional[str] = None, limit: int = 20
    ) -> List[FlashCard]:
        """
        Get flashcards that are due for review

        Args:
            category: Optional category filter (lambda, dynamodb, security, etc.)
            limit: Maximum number of cards to return

        Returns:
            List of FlashCard objects due for review
        """
        pass

    @abstractmethod
    def get_card(self, card_id: str) -> Optional[FlashCard]:
        """
        Get a specific flashcard by ID

        Args:
            card_id: Unique card identifier

        Returns:
            FlashCard object or None if not found
        """
        pass

    @abstractmethod
    def review_card(
        self, card_id: str, was_correct: bool, confidence_level: Optional[int] = None
    ) -> FlashCard:
        """
        Record a flashcard review and update spaced repetition schedule

        Args:
            card_id: Card being reviewed
            was_correct: Whether user answered correctly
            confidence_level: Optional 1-5 confidence rating

        Returns:
            Updated FlashCard object with new review schedule
        """
        pass

    @abstractmethod
    def get_categories(self) -> List[str]:
        """
        Get list of all flashcard categories

        Returns:
            List of category names
        """
        pass

    @abstractmethod
    def get_category_stats(self, category: str) -> dict:
        """
        Get statistics for a specific category

        Args:
            category: Category name

        Returns:
            Dict with total cards, mastered, learning, new counts
        """
        pass

    @abstractmethod
    def get_study_recommendations(self) -> dict:
        """
        Get personalized study recommendations based on progress

        Returns:
            Dict with recommended categories, due counts, and weak areas
        """
        pass

    @abstractmethod
    def reset_card_progress(self, card_id: str) -> FlashCard:
        """
        Reset a card's progress (useful for re-learning)

        Args:
            card_id: Card to reset

        Returns:
            Reset FlashCard object
        """
        pass

    @abstractmethod
    def create_custom_card(self, category: str, front: str, back: str) -> FlashCard:
        """
        Create a custom flashcard

        Args:
            category: Card category
            front: Question/prompt side
            back: Answer/explanation side

        Returns:
            Newly created FlashCard object
        """
        pass
