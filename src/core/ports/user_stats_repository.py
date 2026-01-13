"""User Stats Repository Port

Interface for user statistics persistence operations.
"""

from abc import ABC, abstractmethod

from ..domains import UserStats


class UserStatsRepositoryPort(ABC):
    """
    Port (interface) for UserStats Repository

    Manages user performance statistics and progress tracking.
    """

    # ========================================================================
    # CREATE/UPDATE Operations (Upsert pattern for stats)
    # ========================================================================

    @abstractmethod
    def save(self, stats: UserStats) -> UserStats:
        """
        Save or update user statistics

        Args:
            stats: UserStats object to save

        Returns:
            Saved UserStats
        """
        pass

    # ========================================================================
    # READ Operations
    # ========================================================================

    @abstractmethod
    def get_by_user_id(self, user_id: int = 0) -> UserStats | None:
        """
        Get statistics for a user

        Args:
            user_id: User identifier (default 0 for single-user)

        Returns:
            UserStats or None if not found
        """
        pass

    @abstractmethod
    def get_or_create(self, user_id: int = 0) -> UserStats:
        """
        Get stats for user, creating if doesn't exist

        Args:
            user_id: User identifier

        Returns:
            UserStats object (never None)
        """
        pass

    # ========================================================================
    # UPDATE Operations
    # ========================================================================

    @abstractmethod
    def record_attempt(
        self,
        user_id: int,
        question_id: str,
        domain: str,
        topic: str | None,
        is_correct: bool,
        time_spent: float | None = None,
    ) -> UserStats:
        """
        Record a question attempt

        Args:
            user_id: User identifier
            question_id: Question identifier
            domain: Question domain
            topic: Optional topic
            is_correct: Whether answer was correct
            time_spent: Optional time spent (seconds)

        Returns:
            Updated UserStats
        """
        pass

    @abstractmethod
    def add_session(self, user_id: int, session_id: str) -> UserStats:
        """
        Add session to user's history

        Args:
            user_id: User identifier
            session_id: Session identifier

        Returns:
            Updated UserStats
        """
        pass

    @abstractmethod
    def update_domain_stats(
        self,
        user_id: int,
        domain: str,
        total: int,
        correct: int,
    ) -> UserStats:
        """
        Update domain-specific statistics

        Args:
            user_id: User identifier
            domain: Domain name
            total: Total attempts to add
            correct: Correct answers to add

        Returns:
            Updated UserStats
        """
        pass

    @abstractmethod
    def update_topic_stats(
        self,
        user_id: int,
        topic: str,
        total: int,
        correct: int,
    ) -> UserStats:
        """
        Update topic-specific statistics

        Args:
            user_id: User identifier
            topic: Topic name
            total: Total attempts to add
            correct: Correct answers to add

        Returns:
            Updated UserStats
        """
        pass

    # ========================================================================
    # DELETE Operations
    # ========================================================================

    @abstractmethod
    def delete(self, user_id: int) -> bool:
        """
        Delete user statistics

        Args:
            user_id: User identifier

        Returns:
            True if deleted, False if not found
        """
        pass

    @abstractmethod
    def reset_stats(self, user_id: int) -> UserStats:
        """
        Reset all statistics for a user

        Args:
            user_id: User identifier

        Returns:
            Reset UserStats object
        """
        pass

    # ========================================================================
    # QUERY Operations
    # ========================================================================

    @abstractmethod
    def get_domain_performance(self, user_id: int) -> dict[str, dict]:
        """
        Get performance breakdown by domain

        Args:
            user_id: User identifier

        Returns:
            Dict mapping domain to {total, correct, accuracy}
        """
        pass

    @abstractmethod
    def get_topic_performance(self, user_id: int) -> dict[str, dict]:
        """
        Get performance breakdown by topic

        Args:
            user_id: User identifier

        Returns:
            Dict mapping topic to {total, correct, accuracy}
        """
        pass

    @abstractmethod
    def get_weak_areas(self, user_id: int, threshold: float = 60.0) -> list[dict]:
        """
        Get domains/topics below accuracy threshold

        Args:
            user_id: User identifier
            threshold: Accuracy percentage threshold

        Returns:
            List of weak areas with details
        """
        pass

    @abstractmethod
    def get_mastered_areas(self, user_id: int, threshold: float = 80.0) -> list[dict]:
        """
        Get domains/topics above mastery threshold

        Args:
            user_id: User identifier
            threshold: Accuracy percentage threshold

        Returns:
            List of mastered areas with details
        """
        pass
