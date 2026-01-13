"""Flashcard Repository Port

Interface for flashcard persistence operations.
"""

from abc import ABC, abstractmethod
from datetime import datetime

from ..domains import FlashCard


class FlashcardRepositoryPort(ABC):
    """
    Port (interface) for Flashcard Repository

    Manages flashcard storage, retrieval, and spaced repetition scheduling.
    """

    # ========================================================================
    # CREATE Operations
    # ========================================================================

    @abstractmethod
    def add_flashcard(self, flashcard: FlashCard) -> FlashCard:
        """
        Add a new flashcard

        Args:
            flashcard: FlashCard object to add

        Returns:
            Added FlashCard with generated ID if needed
        """
        pass

    @abstractmethod
    def add_flashcards(self, flashcards: list[FlashCard]) -> int:
        """
        Add multiple flashcards in bulk

        Args:
            flashcards: List of FlashCard objects

        Returns:
            Number of flashcards added
        """
        pass

    # ========================================================================
    # READ Operations
    # ========================================================================

    @abstractmethod
    def get_by_id(self, flashcard_id: str) -> FlashCard | None:
        """
        Get flashcard by ID

        Args:
            flashcard_id: Flashcard identifier

        Returns:
            FlashCard or None if not found
        """
        pass

    @abstractmethod
    def get_all(self, user_id: int = 0) -> list[FlashCard]:
        """
        Get all flashcards for a user

        Args:
            user_id: User identifier (default 0 for single-user)

        Returns:
            List of all FlashCard objects
        """
        pass

    @abstractmethod
    def get_due_for_review(
        self,
        user_id: int = 0,
        limit: int | None = None,
    ) -> list[FlashCard]:
        """
        Get flashcards due for review

        Args:
            user_id: User identifier
            limit: Maximum number to return

        Returns:
            List of FlashCard objects due for review
        """
        pass

    @abstractmethod
    def get_by_domain(self, domain: str, user_id: int = 0) -> list[FlashCard]:
        """
        Get flashcards for a specific domain

        Args:
            domain: Exam domain
            user_id: User identifier

        Returns:
            List of FlashCard objects in that domain
        """
        pass

    @abstractmethod
    def get_by_topic(self, topic: str, user_id: int = 0) -> list[FlashCard]:
        """
        Get flashcards for a specific topic

        Args:
            topic: Topic name
            user_id: User identifier

        Returns:
            List of FlashCard objects for that topic
        """
        pass

    # ========================================================================
    # UPDATE Operations
    # ========================================================================

    @abstractmethod
    def update_flashcard(self, flashcard: FlashCard) -> FlashCard:
        """
        Update an existing flashcard

        Args:
            flashcard: FlashCard with updated data

        Returns:
            Updated FlashCard
        """
        pass

    @abstractmethod
    def record_review(
        self,
        flashcard_id: str,
        rating: str,
        next_review: datetime,
        ease_factor: float,
        repetitions: int,
    ) -> FlashCard:
        """
        Record a flashcard review and update scheduling

        Args:
            flashcard_id: Flashcard identifier
            rating: User rating (again, hard, good, easy)
            next_review: Next scheduled review date
            ease_factor: Updated ease factor
            repetitions: Updated repetition count

        Returns:
            Updated FlashCard
        """
        pass

    # ========================================================================
    # DELETE Operations
    # ========================================================================

    @abstractmethod
    def delete_flashcard(self, flashcard_id: str) -> bool:
        """
        Delete a flashcard

        Args:
            flashcard_id: Flashcard identifier

        Returns:
            True if deleted, False if not found
        """
        pass

    @abstractmethod
    def delete_by_domain(self, domain: str, user_id: int = 0) -> int:
        """
        Delete all flashcards in a domain for a user

        Args:
            domain: Domain name
            user_id: User identifier

        Returns:
            Number of flashcards deleted
        """
        pass

    # ========================================================================
    # QUERY Operations
    # ========================================================================

    @abstractmethod
    def count(self, user_id: int = 0, domain: str | None = None) -> int:
        """
        Count flashcards

        Args:
            user_id: User identifier
            domain: Optional domain filter

        Returns:
            Count of flashcards
        """
        pass

    @abstractmethod
    def get_stats(self, user_id: int = 0) -> dict:
        """
        Get flashcard statistics

        Args:
            user_id: User identifier

        Returns:
            Dict with statistics:
            - total: Total flashcard count
            - mastered: Count of mastered cards
            - learning: Count of cards in learning
            - due: Count of cards due for review
            - by_domain: Count per domain
        """
        pass
