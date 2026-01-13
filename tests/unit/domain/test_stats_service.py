"""
Unit Tests for Statistics Service Implementation

Tests statistics calculation and aggregation logic.

Run with: pytest tests/unit/domain/test_stats_service.py -v
"""

from unittest.mock import Mock

import pytest

from core.domains.stats import DomainStats, TopicStats
from core.domains.user_stats import UserStats
from core.services.stats_service_impl import StatsServiceImpl


class TestStatsServiceImpl:
    """Test statistics service business logic"""

    def setup_method(self):
        """Set up test fixtures"""
        self.mock_repository = Mock()
        self.mock_flashcard_service = Mock()
        self.service = StatsServiceImpl(self.mock_repository, self.mock_flashcard_service)

    def test_create_new_user_stats(self):
        """Test creating new user statistics"""
        # Act
        stats = self.service.create_user_stats(user_id=1)

        # Assert
        assert isinstance(stats, UserStats)
        assert stats.user_id == 1
        assert stats.total_questions_attempted == 0
        assert stats.correct_answers == 0
        assert stats.overall_accuracy == 0.0

    def test_calculate_domain_stats(self):
        """Test calculating domain statistics"""
        # Arrange
        user_stats = UserStats(user_id=1)
        user_stats.add_attempt("q1", "development", "Lambda", True, "A")
        user_stats.add_attempt("q2", "development", "API Gateway", False, "B")
        user_stats.add_attempt("q3", "development", "DynamoDB", True, "C")

        # Act
        domain_stats = self.service.calculate_domain_stats(user_stats, "development")

        # Assert
        assert isinstance(domain_stats, DomainStats)
        assert domain_stats.domain == "development"
        assert domain_stats.total == 3
        assert domain_stats.correct == 2
        assert domain_stats.accuracy == pytest.approx(66.67, rel=0.01)

    def test_calculate_topic_stats(self):
        """Test calculating topic statistics"""
        # Arrange
        user_stats = UserStats(user_id=1)
        user_stats.add_attempt("q1", "development", "Lambda", True, "A")
        user_stats.add_attempt("q2", "development", "Lambda", True, "B")
        user_stats.add_attempt("q3", "development", "Lambda", False, "C")

        # Act
        topic_stats = self.service.calculate_topic_stats(user_stats, "Lambda")

        # Assert
        assert isinstance(topic_stats, TopicStats)
        assert topic_stats.topic == "Lambda"
        assert topic_stats.total == 3
        assert topic_stats.correct == 2
        assert topic_stats.accuracy == pytest.approx(66.67, rel=0.01)

    def test_get_weak_topics(self):
        """Test identifying weak topics"""
        # Arrange
        user_stats = UserStats(user_id=1)
        # Add Lambda attempts (weak - 33%)
        user_stats.add_attempt("q1", "dev", "Lambda", False, "A")
        user_stats.add_attempt("q2", "dev", "Lambda", True, "B")
        user_stats.add_attempt("q3", "dev", "Lambda", False, "C")

        # Add DynamoDB attempts (strong - 100%)
        user_stats.add_attempt("q4", "dev", "DynamoDB", True, "A")
        user_stats.add_attempt("q5", "dev", "DynamoDB", True, "B")
        user_stats.add_attempt("q6", "dev", "DynamoDB", True, "C")

        # Act
        weak_topics = user_stats.get_weak_topics(threshold=60.0)

        # Assert
        assert len(weak_topics) == 1
        assert weak_topics[0][0] == "Lambda"
        assert weak_topics[0][1] < 60.0

    def test_get_strong_topics(self):
        """Test identifying strong topics"""
        # Arrange
        user_stats = UserStats(user_id=1)
        # Add Lambda attempts (weak - 33%)
        user_stats.add_attempt("q1", "dev", "Lambda", False, "A")
        user_stats.add_attempt("q2", "dev", "Lambda", True, "B")
        user_stats.add_attempt("q3", "dev", "Lambda", False, "C")

        # Add DynamoDB attempts (strong - 100%)
        user_stats.add_attempt("q4", "dev", "DynamoDB", True, "A")
        user_stats.add_attempt("q5", "dev", "DynamoDB", True, "B")
        user_stats.add_attempt("q6", "dev", "DynamoDB", True, "C")

        # Act
        strong_topics = user_stats.get_strong_topics(threshold=80.0)

        # Assert
        assert len(strong_topics) == 1
        assert strong_topics[0][0] == "DynamoDB"
        assert strong_topics[0][1] >= 80.0

    def test_overall_accuracy_calculation(self):
        """Test overall accuracy calculation"""
        # Arrange
        user_stats = UserStats(user_id=1)
        user_stats.add_attempt("q1", "dev", "Lambda", True, "A")
        user_stats.add_attempt("q2", "dev", "Lambda", True, "B")
        user_stats.add_attempt("q3", "dev", "Lambda", False, "C")
        user_stats.add_attempt("q4", "dev", "Lambda", True, "D")

        # Act
        accuracy = user_stats.overall_accuracy

        # Assert
        assert accuracy == 75.0  # 3 out of 4 correct

    def test_domain_accuracy_calculation(self):
        """Test domain-specific accuracy"""
        # Arrange
        user_stats = UserStats(user_id=1)
        user_stats.add_attempt("q1", "development", "Lambda", True, "A")
        user_stats.add_attempt("q2", "security", "IAM", False, "B")
        user_stats.add_attempt("q3", "development", "DynamoDB", True, "C")

        # Act
        dev_accuracy = user_stats.get_domain_accuracy("development")
        sec_accuracy = user_stats.get_domain_accuracy("security")

        # Assert
        assert dev_accuracy == 100.0  # 2 out of 2
        assert sec_accuracy == 0.0  # 0 out of 1

    def test_empty_stats(self):
        """Test stats with no attempts"""
        # Arrange
        user_stats = UserStats(user_id=1)

        # Act & Assert
        assert user_stats.overall_accuracy == 0.0
        assert user_stats.get_domain_accuracy("any_domain") == 0.0
        assert user_stats.get_topic_accuracy("any_topic") == 0.0
        assert len(user_stats.get_weak_topics()) == 0
        assert len(user_stats.get_strong_topics()) == 0

    def test_session_tracking(self):
        """Test session tracking in user stats"""
        # Arrange
        user_stats = UserStats(user_id=1)

        # Act
        user_stats.add_session("session_1")
        user_stats.add_session("session_2")
        user_stats.add_session("session_1")  # Duplicate

        # Assert
        assert len(user_stats.sessions) == 2  # No duplicates
        assert "session_1" in user_stats.sessions
        assert "session_2" in user_stats.sessions
