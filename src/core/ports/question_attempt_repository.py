"""Question Attempt Repository Port

Defines the interface for question attempt persistence and querying.
Follows CRUD pattern with additional analytics queries.
"""

from abc import ABC, abstractmethod

from core.domains.question_attempt import QuestionAttempt


class QuestionAttemptRepositoryPort(ABC):
    """
    Port (interface) for QuestionAttempt Repository

    Provides persistence for individual question attempts with
    support for audit trail and analytics queries.
    """

    # ========================================================================
    # CREATE Operations
    # ========================================================================

    @abstractmethod
    def record_attempt(self, attempt: QuestionAttempt) -> QuestionAttempt:
        """
        Record a single question attempt

        Args:
            attempt: QuestionAttempt to record

        Returns:
            The recorded QuestionAttempt with any generated fields

        Raises:
            ValueError: If attempt_id already exists
        """
        pass

    @abstractmethod
    def record_attempts(self, attempts: list[QuestionAttempt]) -> int:
        """
        Record multiple attempts in bulk

        Args:
            attempts: List of QuestionAttempt objects

        Returns:
            Number of attempts successfully recorded
        """
        pass

    # ========================================================================
    # READ Operations
    # ========================================================================

    @abstractmethod
    def get_by_id(self, attempt_id: str) -> QuestionAttempt | None:
        """
        Get attempt by ID

        Args:
            attempt_id: Unique attempt identifier

        Returns:
            QuestionAttempt if found, None otherwise
        """
        pass

    @abstractmethod
    def get_by_user(self, user_id: int, limit: int = 50, offset: int = 0) -> list[QuestionAttempt]:
        """
        Get all attempts for a user

        Args:
            user_id: User identifier
            limit: Maximum number of attempts to return
            offset: Number of attempts to skip (pagination)

        Returns:
            List of QuestionAttempt objects ordered by timestamp DESC
        """
        pass

    @abstractmethod
    def get_by_question(self, question_id: str) -> list[QuestionAttempt]:
        """
        Get all attempts for a specific question

        Args:
            question_id: Question identifier

        Returns:
            List of QuestionAttempt objects for this question
        """
        pass

    @abstractmethod
    def get_by_domain(self, user_id: int, domain: str, limit: int | None = None) -> list[QuestionAttempt]:
        """
        Get attempts for a specific domain

        Args:
            user_id: User identifier
            domain: Domain name (e.g., "Lambda", "DynamoDB")
            limit: Maximum attempts to return (None for all)

        Returns:
            List of QuestionAttempt objects for this domain
        """
        pass

    @abstractmethod
    def get_by_topic(self, user_id: int, topic: str, limit: int | None = None) -> list[QuestionAttempt]:
        """
        Get attempts for a specific topic

        Args:
            user_id: User identifier
            topic: Topic name
            limit: Maximum attempts to return (None for all)

        Returns:
            List of QuestionAttempt objects for this topic
        """
        pass

    # ========================================================================
    # QUERY Operations
    # ========================================================================

    @abstractmethod
    def get_recent_attempts(self, user_id: int, days: int = 7, limit: int = 100) -> list[QuestionAttempt]:
        """
        Get recent attempts within specified days

        Args:
            user_id: User identifier
            days: Number of days to look back
            limit: Maximum attempts to return

        Returns:
            List of QuestionAttempt objects from last N days
        """
        pass

    @abstractmethod
    def get_incorrect_attempts(self, user_id: int, limit: int | None = None) -> list[QuestionAttempt]:
        """
        Get all incorrect attempts for a user

        Args:
            user_id: User identifier
            limit: Maximum attempts to return (None for all)

        Returns:
            List of QuestionAttempt objects where is_correct=False
        """
        pass

    @abstractmethod
    def get_correct_attempts(self, user_id: int, limit: int | None = None) -> list[QuestionAttempt]:
        """
        Get all correct attempts for a user

        Args:
            user_id: User identifier
            limit: Maximum attempts to return (None for all)

        Returns:
            List of QuestionAttempt objects where is_correct=True
        """
        pass

    # ========================================================================
    # COUNT Operations
    # ========================================================================

    @abstractmethod
    def count_attempts(self, user_id: int, domain: str | None = None, topic: str | None = None) -> int:
        """
        Count attempts with optional filters

        Args:
            user_id: User identifier
            domain: Filter by domain (optional)
            topic: Filter by topic (optional)

        Returns:
            Number of attempts matching criteria
        """
        pass

    @abstractmethod
    def count_correct(self, user_id: int, domain: str | None = None, topic: str | None = None) -> int:
        """
        Count correct attempts with optional filters

        Args:
            user_id: User identifier
            domain: Filter by domain (optional)
            topic: Filter by topic (optional)

        Returns:
            Number of correct attempts matching criteria
        """
        pass

    # ========================================================================
    # STATS Operations
    # ========================================================================

    @abstractmethod
    def get_accuracy_by_domain(self, user_id: int) -> dict[str, dict]:
        """
        Calculate accuracy percentage by domain

        Args:
            user_id: User identifier

        Returns:
            Dict mapping domain -> {total, correct, accuracy}
            Example: {"Lambda": {"total": 10, "correct": 8, "accuracy": 80.0}}
        """
        pass

    @abstractmethod
    def get_accuracy_by_topic(self, user_id: int) -> dict[str, dict]:
        """
        Calculate accuracy percentage by topic

        Args:
            user_id: User identifier

        Returns:
            Dict mapping topic -> {total, correct, accuracy}
        """
        pass

    @abstractmethod
    def get_domains_with_attempts(self, user_id: int) -> list[str]:
        """
        Get list of domains where user has attempts

        Args:
            user_id: User identifier

        Returns:
            List of domain names
        """
        pass

    @abstractmethod
    def get_topics_with_attempts(self, user_id: int) -> list[str]:
        """
        Get list of topics where user has attempts

        Args:
            user_id: User identifier

        Returns:
            List of topic names (non-null)
        """
        pass

    # ========================================================================
    # DELETE Operations (Optional - for testing/admin)
    # ========================================================================

    @abstractmethod
    def delete_attempt(self, attempt_id: str) -> bool:
        """
        Delete a specific attempt (admin/testing only)

        Args:
            attempt_id: Attempt identifier

        Returns:
            True if deleted, False if not found
        """
        pass

    @abstractmethod
    def delete_user_attempts(self, user_id: int) -> int:
        """
        Delete all attempts for a user (admin/testing only)

        Args:
            user_id: User identifier

        Returns:
            Number of attempts deleted
        """
        pass
