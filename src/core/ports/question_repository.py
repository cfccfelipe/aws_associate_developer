"""Question Repository Port - defines the interface for question data access

This port follows CRUD operations pattern for question management.
"""

from abc import ABC, abstractmethod

from ..domains import Question


class QuestionRepositoryPort(ABC):
    """
    Port (interface) for Question Repository

    Follows CRUD pattern:
    - Create: add_question, save_questions
    - Read: get_by_id, get_all, get_by_domain, etc.
    - Update: update_question
    - Delete: delete_question, delete_all

    Additional operations:
    - Query with filters
    - Bulk operations
    - Statistics
    """

    # ========================================================================
    # CREATE Operations
    # ========================================================================

    @abstractmethod
    def add_question(self, question: Question) -> Question:
        """
        Add a single question to the repository

        Args:
            question: Question object to add

        Returns:
            The added Question object (may include generated ID)

        Raises:
            ValueError: If question with same ID already exists
        """
        pass

    @abstractmethod
    def add_questions(self, questions: list[Question]) -> int:
        """
        Add multiple questions in bulk

        Args:
            questions: List of Question objects to add

        Returns:
            Number of questions successfully added

        Raises:
            ValueError: If any question ID already exists
        """
        pass

    # ========================================================================
    # READ Operations
    # ========================================================================

    @abstractmethod
    def get_by_id(self, question_id: str) -> Question | None:
        """
        Get a specific question by ID

        Args:
            question_id: Unique question identifier

        Returns:
            Question object or None if not found
        """
        pass

    @abstractmethod
    def get_all(self) -> list[Question]:
        """
        Get all questions from the repository

        Returns:
            List of all Question objects
        """
        pass

    @abstractmethod
    def get_by_domain(self, domain: str) -> list[Question]:
        """
        Get all questions for a specific domain

        Args:
            domain: Exam domain name (development, security, etc.)

        Returns:
            List of Question objects in that domain
        """
        pass

    @abstractmethod
    def get_by_topic(self, topic: str) -> list[Question]:
        """
        Get all questions for a specific topic

        Args:
            topic: Topic name (Lambda, DynamoDB, etc.)

        Returns:
            List of Question objects for that topic
        """
        pass

    @abstractmethod
    def get_by_topics(self, topics: list[str]) -> list[Question]:
        """
        Get questions matching any of the specified topics

        Args:
            topics: List of topic names

        Returns:
            List of Question objects matching any topic
        """
        pass

    @abstractmethod
    def get_by_difficulty(self, difficulty: str) -> list[Question]:
        """
        Get all questions of a specific difficulty

        Args:
            difficulty: Difficulty level (easy, medium, hard)

        Returns:
            List of Question objects with that difficulty
        """
        pass

    @abstractmethod
    def get_by_service(self, service: str) -> list[Question]:
        """
        Get all questions about a specific AWS service

        Args:
            service: AWS service name (Lambda, DynamoDB, etc.)

        Returns:
            List of Question objects about that service
        """
        pass

    @abstractmethod
    def get_with_filters(
        self,
        domain: str | None = None,
        topics: list[str] | None = None,
        difficulty: str | None = None,
        service: str | None = None,
        tags: list[str] | None = None,
        limit: int | None = None,
        shuffle: bool = False,
    ) -> list[Question]:
        """
        Get questions matching multiple filters

        Args:
            domain: Optional domain filter
            topics: Optional list of topics (OR condition)
            difficulty: Optional difficulty filter
            service: Optional AWS service filter
            tags: Optional list of tags (AND condition)
            limit: Maximum number of questions to return
            shuffle: Whether to randomize the order

        Returns:
            List of Question objects matching all filters
        """
        pass

    @abstractmethod
    def exists(self, question_id: str) -> bool:
        """
        Check if a question exists

        Args:
            question_id: Question ID to check

        Returns:
            True if question exists, False otherwise
        """
        pass

    # ========================================================================
    # UPDATE Operations
    # ========================================================================

    @abstractmethod
    def update_question(self, question: Question) -> Question:
        """
        Update an existing question

        Args:
            question: Question object with updated data

        Returns:
            Updated Question object

        Raises:
            ValueError: If question doesn't exist
        """
        pass

    @abstractmethod
    def save_questions(self, questions: list[Question]) -> int:
        """
        Save/update multiple questions (upsert operation)

        Args:
            questions: List of Question objects to save

        Returns:
            Number of questions saved/updated
        """
        pass

    # ========================================================================
    # DELETE Operations
    # ========================================================================

    @abstractmethod
    def delete_question(self, question_id: str) -> bool:
        """
        Delete a question by ID

        Args:
            question_id: ID of question to delete

        Returns:
            True if deleted, False if not found
        """
        pass

    @abstractmethod
    def delete_by_domain(self, domain: str) -> int:
        """
        Delete all questions in a domain

        Args:
            domain: Domain name

        Returns:
            Number of questions deleted
        """
        pass

    @abstractmethod
    def delete_all(self) -> int:
        """
        Delete all questions

        Returns:
            Number of questions deleted
        """
        pass

    # ========================================================================
    # QUERY Operations (Metadata)
    # ========================================================================

    @abstractmethod
    def count(self, domain: str | None = None, difficulty: str | None = None) -> int:
        """
        Count questions matching optional filters

        Args:
            domain: Optional domain filter
            difficulty: Optional difficulty filter

        Returns:
            Count of matching questions
        """
        pass

    @abstractmethod
    def get_all_domains(self) -> list[str]:
        """
        Get list of all available domains

        Returns:
            List of unique domain names
        """
        pass

    @abstractmethod
    def get_all_topics(self, domain: str | None = None) -> list[str]:
        """
        Get list of all available topics

        Args:
            domain: Optional domain filter

        Returns:
            List of unique topic names
        """
        pass

    @abstractmethod
    def get_all_services(self) -> list[str]:
        """
        Get list of all AWS services covered

        Returns:
            List of unique service names
        """
        pass

    @abstractmethod
    def get_stats(self) -> dict:
        """
        Get repository statistics

        Returns:
            Dict with:
            - total: Total question count
            - by_domain: Count per domain
            - by_difficulty: Count per difficulty
            - by_topic: Count per topic
        """
        pass

    # ========================================================================
    # BULK Operations
    # ========================================================================

    @abstractmethod
    def reload_from_source(self) -> int:
        """
        Reload questions from source (markdown files, etc.)

        Returns:
            Number of questions loaded

        Note: Implementation-specific. May not apply to all repositories.
        """
        pass

    @abstractmethod
    def clear_and_reload(self, questions: list[Question]) -> int:
        """
        Clear all questions and reload with new set

        Args:
            questions: New questions to load

        Returns:
            Number of questions loaded
        """
        pass
