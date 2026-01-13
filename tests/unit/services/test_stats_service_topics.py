"""
Unit Tests for Topic-Level Statistics (User Story 4)

Constitutional Principle I: Test-Driven Development (TDD)
- Tests for get_weak_topics() and get_mastered_topics()
- Validates topic-level classification with minimum attempt thresholds
- Ensures domain-level stats are excluded

Test Scenarios:
- T051: Test weak topics identification (<70% accuracy, min 5 attempts)
- T053: Test mastered topics identification (≥85% accuracy, min 10 attempts)
"""

from unittest.mock import Mock

import pytest

from core.domains.question_attempt import QuestionAttempt
from core.services.stats_service_impl import StatsServiceImpl


class TestStatsServiceWeakTopics:
    """Unit tests for get_weak_topics() method"""

    @pytest.fixture
    def mock_question_repository(self):
        """Mock question repository"""
        return Mock()

    @pytest.fixture
    def mock_flashcard_service(self):
        """Mock flashcard service"""
        return Mock()

    @pytest.fixture
    def mock_attempt_repository(self):
        """Mock question attempt repository"""
        return Mock()

    @pytest.fixture
    def stats_service(self, mock_question_repository, mock_flashcard_service, mock_attempt_repository):
        """Create stats service with mocked dependencies"""
        return StatsServiceImpl(
            question_repository=mock_question_repository,
            flashcard_service=mock_flashcard_service,
            attempt_repository=mock_attempt_repository,
        )

    def _create_attempts(self, topic: str, domain: str, correct: int, total: int) -> list[QuestionAttempt]:
        """Helper to create question attempts for a topic"""
        attempts = []
        for i in range(total):
            is_correct = i < correct
            attempt = QuestionAttempt(
                attempt_id=f"attempt_{topic}_{i}",
                question_id=f"q_{topic}_{i}",
                user_id=1,
                answer_given="A",
                is_correct=is_correct,
                domain=domain,
                topic=topic,
                time_spent_seconds=10.0,
                timestamp="2026-01-12T10:00:00",
            )
            attempts.append(attempt)
        return attempts

    def test_get_weak_topics_identifies_below_threshold(self, stats_service, mock_attempt_repository):
        """
        get_weak_topics() should identify topics with <70% accuracy

        Given: Topic with 5 attempts, 2 correct (40% accuracy)
        When: Call get_weak_topics() with default threshold (70%)
        Then: Topic appears in weak topics list
        """
        # Arrange: Create topic with 40% accuracy (below 70% threshold)
        attempts = self._create_attempts("SQS", "Integration", correct=2, total=5)
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        weak_topics = stats_service.get_weak_topics(user_id=1)

        # Assert
        assert len(weak_topics) == 1
        assert weak_topics[0]["name"] == "SQS"
        assert weak_topics[0]["type"] == "topic"
        assert weak_topics[0]["domain"] == "Integration"
        assert weak_topics[0]["accuracy"] == 0.4  # 2/5
        assert weak_topics[0]["attempts"] == 5
        assert weak_topics[0]["correct"] == 2

    def test_get_weak_topics_excludes_above_threshold(self, stats_service, mock_attempt_repository):
        """
        get_weak_topics() should exclude topics with ≥70% accuracy

        Given: Topic with 5 attempts, 4 correct (80% accuracy)
        When: Call get_weak_topics()
        Then: Topic does NOT appear in weak topics list
        """
        # Arrange: Create topic with 80% accuracy (above 70% threshold)
        attempts = self._create_attempts("Lambda", "Compute", correct=4, total=5)
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        weak_topics = stats_service.get_weak_topics(user_id=1)

        # Assert
        assert len(weak_topics) == 0

    def test_get_weak_topics_respects_minimum_attempts_threshold(self, stats_service, mock_attempt_repository):
        """
        get_weak_topics() should require minimum 5 attempts

        Given: Topic with only 4 attempts, 1 correct (25% accuracy - would be weak)
        When: Call get_weak_topics()
        Then: Topic does NOT appear (insufficient attempts)
        """
        # Arrange: Create topic with 4 attempts (below 5 minimum)
        attempts = self._create_attempts("SNS", "Integration", correct=1, total=4)
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        weak_topics = stats_service.get_weak_topics(user_id=1)

        # Assert
        assert len(weak_topics) == 0  # Excluded due to insufficient attempts

    def test_get_weak_topics_sorts_by_accuracy_worst_first(self, stats_service, mock_attempt_repository):
        """
        get_weak_topics() should sort results by accuracy (worst first)

        Given: Multiple weak topics with different accuracies
        When: Call get_weak_topics()
        Then: Results sorted with worst accuracy first
        """
        # Arrange: Create multiple weak topics
        attempts = []
        # SQS: 40% accuracy (2/5)
        attempts.extend(self._create_attempts("SQS", "Integration", correct=2, total=5))
        # SNS: 60% accuracy (3/5)
        attempts.extend(self._create_attempts("SNS", "Integration", correct=3, total=5))
        # EventBridge: 20% accuracy (1/5)
        attempts.extend(self._create_attempts("EventBridge", "Integration", correct=1, total=5))

        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        weak_topics = stats_service.get_weak_topics(user_id=1)

        # Assert
        assert len(weak_topics) == 3
        assert weak_topics[0]["name"] == "EventBridge"  # 20% worst
        assert weak_topics[0]["accuracy"] == 0.2
        assert weak_topics[1]["name"] == "SQS"  # 40% second worst
        assert weak_topics[1]["accuracy"] == 0.4
        assert weak_topics[2]["name"] == "SNS"  # 60% least bad
        assert weak_topics[2]["accuracy"] == 0.6

    def test_get_weak_topics_with_custom_threshold(self, stats_service, mock_attempt_repository):
        """
        get_weak_topics() should accept custom threshold parameter

        Given: Topic with 75% accuracy
        When: Call get_weak_topics(threshold=0.80)
        Then: Topic appears as weak (below 80%)
        """
        # Arrange: Create topic with 75% accuracy
        attempts = self._create_attempts("EC2", "Compute", correct=15, total=20)
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        weak_topics = stats_service.get_weak_topics(user_id=1, threshold=0.80)

        # Assert
        assert len(weak_topics) == 1
        assert weak_topics[0]["name"] == "EC2"
        assert weak_topics[0]["accuracy"] == 0.75

    def test_get_weak_topics_includes_recommendation(self, stats_service, mock_attempt_repository):
        """
        get_weak_topics() should include actionable recommendation

        Given: Weak topic
        When: Call get_weak_topics()
        Then: Result includes recommendation string
        """
        # Arrange
        attempts = self._create_attempts("SQS", "Integration", correct=2, total=5)
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        weak_topics = stats_service.get_weak_topics(user_id=1)

        # Assert
        assert "recommendation" in weak_topics[0]
        assert "SQS" in weak_topics[0]["recommendation"]
        assert "Integration" in weak_topics[0]["recommendation"]

    def test_get_weak_topics_excludes_domains(self, stats_service, mock_attempt_repository):
        """
        get_weak_topics() should return only topics, not domains

        Given: Multiple attempts creating weak domain and weak topic
        When: Call get_weak_topics()
        Then: Only topics returned, no domain-level entries
        """
        # Arrange: Create weak topic
        attempts = self._create_attempts("SQS", "Integration", correct=2, total=5)
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        weak_topics = stats_service.get_weak_topics(user_id=1)

        # Assert
        assert all(t["type"] == "topic" for t in weak_topics)
        assert all("domain" in t for t in weak_topics)  # Topics have domain field


class TestStatsServiceMasteredTopics:
    """Unit tests for get_mastered_topics() method"""

    @pytest.fixture
    def mock_question_repository(self):
        """Mock question repository"""
        return Mock()

    @pytest.fixture
    def mock_flashcard_service(self):
        """Mock flashcard service"""
        return Mock()

    @pytest.fixture
    def mock_attempt_repository(self):
        """Mock question attempt repository"""
        return Mock()

    @pytest.fixture
    def stats_service(self, mock_question_repository, mock_flashcard_service, mock_attempt_repository):
        """Create stats service with mocked dependencies"""
        return StatsServiceImpl(
            question_repository=mock_question_repository,
            flashcard_service=mock_flashcard_service,
            attempt_repository=mock_attempt_repository,
        )

    def _create_attempts(self, topic: str, domain: str, correct: int, total: int) -> list[QuestionAttempt]:
        """Helper to create question attempts for a topic"""
        attempts = []
        for i in range(total):
            is_correct = i < correct
            attempt = QuestionAttempt(
                attempt_id=f"attempt_{topic}_{i}",
                question_id=f"q_{topic}_{i}",
                user_id=1,
                answer_given="A",
                is_correct=is_correct,
                domain=domain,
                topic=topic,
                time_spent_seconds=10.0,
                timestamp="2026-01-12T10:00:00",
            )
            attempts.append(attempt)
        return attempts

    def test_get_mastered_topics_identifies_above_threshold(self, stats_service, mock_attempt_repository):
        """
        get_mastered_topics() should identify topics with ≥85% accuracy

        Given: Topic with 10 attempts, 9 correct (90% accuracy)
        When: Call get_mastered_topics() with default threshold (85%)
        Then: Topic appears in mastered topics list
        """
        # Arrange: Create topic with 90% accuracy (above 85% threshold)
        attempts = self._create_attempts("IAM", "Security", correct=9, total=10)
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        mastered_topics = stats_service.get_mastered_topics(user_id=1)

        # Assert
        assert len(mastered_topics) == 1
        assert mastered_topics[0]["name"] == "IAM"
        assert mastered_topics[0]["type"] == "topic"
        assert mastered_topics[0]["domain"] == "Security"
        assert mastered_topics[0]["accuracy"] == 0.9  # 9/10
        assert mastered_topics[0]["attempts"] == 10
        assert mastered_topics[0]["correct"] == 9

    def test_get_mastered_topics_excludes_below_threshold(self, stats_service, mock_attempt_repository):
        """
        get_mastered_topics() should exclude topics with <85% accuracy

        Given: Topic with 10 attempts, 8 correct (80% accuracy)
        When: Call get_mastered_topics()
        Then: Topic does NOT appear in mastered topics list
        """
        # Arrange: Create topic with 80% accuracy (below 85% threshold)
        attempts = self._create_attempts("EC2", "Compute", correct=8, total=10)
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        mastered_topics = stats_service.get_mastered_topics(user_id=1)

        # Assert
        assert len(mastered_topics) == 0

    def test_get_mastered_topics_respects_minimum_attempts_threshold(self, stats_service, mock_attempt_repository):
        """
        get_mastered_topics() should require minimum 10 attempts

        Given: Topic with only 9 attempts, 9 correct (100% accuracy - would be mastered)
        When: Call get_mastered_topics()
        Then: Topic does NOT appear (insufficient attempts)
        """
        # Arrange: Create topic with 9 attempts (below 10 minimum)
        attempts = self._create_attempts("Lambda", "Compute", correct=9, total=9)
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        mastered_topics = stats_service.get_mastered_topics(user_id=1)

        # Assert
        assert len(mastered_topics) == 0  # Excluded due to insufficient attempts

    def test_get_mastered_topics_sorts_by_accuracy_best_first(self, stats_service, mock_attempt_repository):
        """
        get_mastered_topics() should sort results by accuracy (best first)

        Given: Multiple mastered topics with different accuracies
        When: Call get_mastered_topics()
        Then: Results sorted with best accuracy first
        """
        # Arrange: Create multiple mastered topics
        attempts = []
        # IAM: 90% accuracy (9/10)
        attempts.extend(self._create_attempts("IAM", "Security", correct=9, total=10))
        # CloudWatch: 85% accuracy (17/20)
        attempts.extend(self._create_attempts("CloudWatch", "Monitoring", correct=17, total=20))
        # Lambda: 95% accuracy (19/20)
        attempts.extend(self._create_attempts("Lambda", "Compute", correct=19, total=20))

        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        mastered_topics = stats_service.get_mastered_topics(user_id=1)

        # Assert
        assert len(mastered_topics) == 3
        assert mastered_topics[0]["name"] == "Lambda"  # 95% best
        assert mastered_topics[0]["accuracy"] == 0.95
        assert mastered_topics[1]["name"] == "IAM"  # 90% second best
        assert mastered_topics[1]["accuracy"] == 0.9
        assert mastered_topics[2]["name"] == "CloudWatch"  # 85% least strong
        assert mastered_topics[2]["accuracy"] == 0.85

    def test_get_mastered_topics_with_custom_threshold(self, stats_service, mock_attempt_repository):
        """
        get_mastered_topics() should accept custom threshold parameter

        Given: Topic with 88% accuracy
        When: Call get_mastered_topics(threshold=0.90)
        Then: Topic does NOT appear (below 90%)
        """
        # Arrange: Create topic with 88% accuracy
        attempts = self._create_attempts("S3", "Storage", correct=22, total=25)
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        mastered_topics = stats_service.get_mastered_topics(user_id=1, threshold=0.90)

        # Assert
        assert len(mastered_topics) == 0

    def test_get_mastered_topics_with_custom_min_attempts(self, stats_service, mock_attempt_repository):
        """
        get_mastered_topics() should accept custom min_attempts parameter

        Given: Topic with 8 attempts, 100% accuracy
        When: Call get_mastered_topics(min_attempts=5)
        Then: Topic appears as mastered
        """
        # Arrange: Create topic with 8 attempts, 100% accuracy
        attempts = self._create_attempts("DynamoDB", "Database", correct=8, total=8)
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        mastered_topics = stats_service.get_mastered_topics(user_id=1, min_attempts=5)

        # Assert
        assert len(mastered_topics) == 1
        assert mastered_topics[0]["name"] == "DynamoDB"
        assert mastered_topics[0]["accuracy"] == 1.0

    def test_get_mastered_topics_excludes_domains(self, stats_service, mock_attempt_repository):
        """
        get_mastered_topics() should return only topics, not domains

        Given: Multiple attempts creating mastered domain and mastered topic
        When: Call get_mastered_topics()
        Then: Only topics returned, no domain-level entries
        """
        # Arrange: Create mastered topic
        attempts = self._create_attempts("IAM", "Security", correct=9, total=10)
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        mastered_topics = stats_service.get_mastered_topics(user_id=1)

        # Assert
        assert all(t["type"] == "topic" for t in mastered_topics)
        assert all("domain" in t for t in mastered_topics)  # Topics have domain field
