"""Quiz Service Port - defines the interface for quiz operations"""

from abc import ABC, abstractmethod
from typing import List, Optional

from src.models import Question, QuizSession


class QuizServicePort(ABC):
    """
    Port (interface) for Quiz Service

    Responsibilities:
    - Generate quiz sessions with filtered questions
    - Evaluate answers
    - Track quiz progress
    - Generate quiz recommendations
    """

    @abstractmethod
    def create_quiz_session(
        self,
        count: int = 20,
        domain: Optional[str] = None,
        topic: Optional[str] = None,
        difficulty: Optional[str] = None,
        random_order: bool = True,
    ) -> QuizSession:
        """
        Create a new quiz session with specified filters

        Args:
            count: Number of questions
            domain: Filter by exam domain (development, security, etc.)
            topic: Filter by topic (lambda, dynamodb, etc.)
            difficulty: Filter by difficulty (easy, medium, hard)
            random_order: Randomize question order

        Returns:
            QuizSession object with selected questions
        """
        pass

    @abstractmethod
    def get_question(self, question_id: str) -> Optional[Question]:
        """
        Get a specific question by ID

        Args:
            question_id: Unique question identifier

        Returns:
            Question object or None if not found
        """
        pass

    @abstractmethod
    def submit_answer(self, session_id: str, question_id: str, answer: str) -> dict:
        """
        Submit an answer and get immediate feedback

        Args:
            session_id: Quiz session identifier
            question_id: Question being answered
            answer: User's answer (A, B, C, or D)

        Returns:
            Dict with is_correct, explanation, and score update
        """
        pass

    @abstractmethod
    def complete_session(self, session_id: str) -> dict:
        """
        Complete a quiz session and return final results

        Args:
            session_id: Quiz session identifier

        Returns:
            Dict with final score, accuracy, time taken, and recommendations
        """
        pass

    @abstractmethod
    def get_session_summary(self, session_id: str) -> dict:
        """
        Get current session summary without completing it

        Args:
            session_id: Quiz session identifier

        Returns:
            Dict with current progress and statistics
        """
        pass

    @abstractmethod
    def get_review_questions(self, limit: int = 20) -> List[Question]:
        """
        Get questions that were previously answered incorrectly

        Args:
            limit: Maximum number of questions to return

        Returns:
            List of Question objects for review
        """
        pass

    @abstractmethod
    def get_available_topics(self, domain: Optional[str] = None) -> List[str]:
        """
        Get list of available topics, optionally filtered by domain

        Args:
            domain: Optional domain filter

        Returns:
            List of topic names
        """
        pass
