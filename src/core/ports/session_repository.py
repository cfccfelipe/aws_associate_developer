"""Session Repository Port

Interface for quiz session persistence operations.
"""

from abc import ABC, abstractmethod

from ..domains import QuizSession


class SessionRepositoryPort(ABC):
    """
    Port (interface) for QuizSession Repository

    Manages quiz session storage, retrieval, and history.
    """

    # ========================================================================
    # CREATE Operations
    # ========================================================================

    @abstractmethod
    def create_session(self, session: QuizSession) -> QuizSession:
        """
        Create a new quiz session

        Args:
            session: QuizSession object

        Returns:
            Created session with generated ID if needed
        """
        pass

    # ========================================================================
    # READ Operations
    # ========================================================================

    @abstractmethod
    def get_by_id(self, session_id: str) -> QuizSession | None:
        """
        Get session by ID

        Args:
            session_id: Session identifier

        Returns:
            QuizSession or None if not found
        """
        pass

    @abstractmethod
    def get_all(self, user_id: int = 0, limit: int | None = None) -> list[QuizSession]:
        """
        Get all sessions for a user

        Args:
            user_id: User identifier
            limit: Maximum number to return

        Returns:
            List of QuizSession objects (most recent first)
        """
        pass

    @abstractmethod
    def get_active(self, user_id: int = 0) -> QuizSession | None:
        """
        Get active session for a user

        Args:
            user_id: User identifier

        Returns:
            Active QuizSession or None
        """
        pass

    @abstractmethod
    def get_by_status(
        self,
        status: str,
        user_id: int = 0,
        limit: int | None = None,
    ) -> list[QuizSession]:
        """
        Get sessions by status

        Args:
            status: Session status (active, completed, abandoned)
            user_id: User identifier
            limit: Maximum number to return

        Returns:
            List of QuizSession objects
        """
        pass

    @abstractmethod
    def get_by_domain(
        self,
        domain: str,
        user_id: int = 0,
        limit: int | None = None,
    ) -> list[QuizSession]:
        """
        Get sessions for a specific domain

        Args:
            domain: Exam domain
            user_id: User identifier
            limit: Maximum number to return

        Returns:
            List of QuizSession objects
        """
        pass

    # ========================================================================
    # UPDATE Operations
    # ========================================================================

    @abstractmethod
    def update_session(self, session: QuizSession) -> QuizSession:
        """
        Update session data

        Args:
            session: QuizSession with updated data

        Returns:
            Updated QuizSession
        """
        pass

    @abstractmethod
    def record_answer(
        self,
        session_id: str,
        question_id: str,
        user_answer: str,
        is_correct: bool,
        time_spent: float | None = None,
    ) -> QuizSession:
        """
        Record a user answer in the session

        Args:
            session_id: Session identifier
            question_id: Question identifier
            user_answer: User's selected answer
            is_correct: Whether answer was correct
            time_spent: Optional time spent on question (seconds)

        Returns:
            Updated QuizSession
        """
        pass

    @abstractmethod
    def complete_session(self, session_id: str) -> QuizSession:
        """
        Mark session as completed

        Args:
            session_id: Session identifier

        Returns:
            Completed QuizSession
        """
        pass

    # ========================================================================
    # DELETE Operations
    # ========================================================================

    @abstractmethod
    def delete_session(self, session_id: str) -> bool:
        """
        Delete a session

        Args:
            session_id: Session identifier

        Returns:
            True if deleted, False if not found
        """
        pass

    @abstractmethod
    def delete_old_sessions(
        self,
        user_id: int = 0,
        older_than_days: int = 90,
    ) -> int:
        """
        Delete sessions older than specified days

        Args:
            user_id: User identifier
            older_than_days: Age threshold in days

        Returns:
            Number of sessions deleted
        """
        pass

    # ========================================================================
    # QUERY Operations
    # ========================================================================

    @abstractmethod
    def count(self, user_id: int = 0, status: str | None = None) -> int:
        """
        Count sessions

        Args:
            user_id: User identifier
            status: Optional status filter

        Returns:
            Count of sessions
        """
        pass

    @abstractmethod
    def get_stats(self, user_id: int = 0) -> dict:
        """
        Get session statistics

        Args:
            user_id: User identifier

        Returns:
            Dict with statistics:
            - total_sessions: Total count
            - completed: Completed count
            - average_score: Average score percentage
            - by_domain: Performance per domain
            - recent_trend: Recent performance trend
        """
        pass
