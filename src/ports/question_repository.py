"""Question Repository Port - defines the interface for question data access"""

from abc import ABC, abstractmethod

from src.models import Question


class QuestionRepositoryPort(ABC):
    """
    Port (interface) for Question Repository

    Responsibilities:
    - Load and persist questions
    - Query questions with filters
    - Manage question database
    """

    @abstractmethod
    def get_all_questions(self) -> list[Question]:
        """
        Get all questions from the repository

        Returns:
            List of all Question objects
        """
        pass

    @abstractmethod
    def get_question_by_id(self, question_id: str) -> Question | None:
        """
        Get a specific question by ID

        Args:
            question_id: Unique question identifier

        Returns:
            Question object or None if not found
        """
        pass

    @abstractmethod
    def get_questions_by_domain(self, domain: str) -> list[Question]:
        """
        Get all questions for a specific domain

        Args:
            domain: Exam domain name

        Returns:
            List of Question objects in that domain
        """
        pass

    @abstractmethod
    def get_questions_by_topic(self, topic: str) -> list[Question]:
        """
        Get all questions for a specific topic

        Args:
            topic: Topic name

        Returns:
            List of Question objects for that topic
        """
        pass

    @abstractmethod
    def get_questions_by_filters(
        self,
        domain: str | None = None,
        topic: str | None = None,
        difficulty: str | None = None,
        tags: list[str] | None = None,
        service: str | None = None,
        limit: int | None = None,
        shuffle: bool = False,
    ) -> list[Question]:
        """
        Get questions matching multiple filters

        Args:
            domain: Optional domain filter
            topic: Optional topic filter
            difficulty: Optional difficulty filter
            tags: Optional list of tags
            service: Optional AWS service filter
            limit: Maximum number of questions to return
            shuffle: Whether to randomize the order

        Returns:
            List of Question objects matching all filters
        """
        pass

    @abstractmethod
    def get_question_count(self, domain: str | None = None, topic: str | None = None) -> int:
        """
        Count questions matching optional filters

        Args:
            domain: Optional domain filter
            topic: Optional topic filter

        Returns:
            Count of matching questions
        """
        pass

    @abstractmethod
    def get_all_domains(self) -> list[str]:
        """
        Get list of all available domains

        Returns:
            List of domain names
        """
        pass

    @abstractmethod
    def get_all_topics(self, domain: str | None = None) -> list[str]:
        """
        Get list of all available topics

        Args:
            domain: Optional domain filter

        Returns:
            List of topic names
        """
        pass

    @abstractmethod
    def get_all_services(self) -> list[str]:
        """
        Get list of all AWS services covered in questions

        Returns:
            List of service names
        """
        pass

    @abstractmethod
    def save_questions(self, questions: list[Question]):
        """
        Save/update questions in the repository

        Args:
            questions: List of Question objects to save
        """
        pass

    @abstractmethod
    def reload_from_source(self) -> int:
        """
        Reload questions from the source (markdown files)

        Returns:
            Number of questions loaded
        """
        pass

    @abstractmethod
    def get_repository_stats(self) -> dict:
        """
        Get statistics about the question repository

        Returns:
            Dict with total questions, breakdown by domain/topic/difficulty
        """
        pass
