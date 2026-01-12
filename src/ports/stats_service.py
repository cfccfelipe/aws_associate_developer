"""Statistics Service Port - defines the interface for stats and analytics"""

from abc import ABC, abstractmethod
from typing import List

from src.models import UserStats


class StatsServicePort(ABC):
    """
    Port (interface) for Statistics Service

    Responsibilities:
    - Track user performance across all activities
    - Generate analytics and insights
    - Identify weak areas
    - Provide progress tracking
    """

    @abstractmethod
    def get_overall_stats(self) -> UserStats:
        """
        Get overall user statistics

        Returns:
            UserStats object with comprehensive statistics
        """
        pass

    @abstractmethod
    def get_domain_stats(self, domain: str) -> dict:
        """
        Get statistics for a specific exam domain

        Args:
            domain: Exam domain (development, security, deployment, optimization)

        Returns:
            Dict with total, correct, accuracy, and trend data
        """
        pass

    @abstractmethod
    def get_topic_stats(self, topic: str) -> dict:
        """
        Get statistics for a specific topic

        Args:
            topic: Topic name (lambda, dynamodb, etc.)

        Returns:
            Dict with performance metrics for the topic
        """
        pass

    @abstractmethod
    def get_weak_areas(
        self, threshold: float = 70.0, min_attempts: int = 3
    ) -> List[dict]:
        """
        Identify topics/domains where user needs improvement

        Args:
            threshold: Accuracy percentage threshold
            min_attempts: Minimum attempts needed to be considered

        Returns:
            List of dicts with area name, accuracy, and recommendation
        """
        pass

    @abstractmethod
    def get_progress_over_time(
        self, days: int = 7, granularity: str = "day"
    ) -> List[dict]:
        """
        Get performance trend over time

        Args:
            days: Number of days to look back
            granularity: 'day' or 'session'

        Returns:
            List of dicts with date, attempts, accuracy
        """
        pass

    @abstractmethod
    def get_study_time_stats(self) -> dict:
        """
        Get statistics about study time and habits

        Returns:
            Dict with total time, average session length, streak data
        """
        pass

    @abstractmethod
    def get_exam_readiness_score(self) -> dict:
        """
        Calculate overall exam readiness score

        Returns:
            Dict with score (0-100), breakdown by domain, and recommendations
        """
        pass

    @abstractmethod
    def get_comparison_stats(self) -> dict:
        """
        Get comparative statistics (performance vs expected for exam)

        Returns:
            Dict comparing user performance to exam weightings and benchmarks
        """
        pass

    @abstractmethod
    def record_study_session(
        self, session_type: str, duration_minutes: int, items_covered: int
    ):
        """
        Record a study session for time tracking

        Args:
            session_type: 'quiz', 'flashcard', 'reading'
            duration_minutes: Length of session
            items_covered: Number of questions/cards/pages covered
        """
        pass

    @abstractmethod
    def export_stats(self, format: str = "json") -> str:
        """
        Export statistics in specified format

        Args:
            format: 'json', 'csv', or 'markdown'

        Returns:
            Exported data as string
        """
        pass
