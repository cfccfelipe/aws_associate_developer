"""
Unit Tests for StatsService Weak Areas Calculation

Constitutional Principle I: Test-Driven Development (TDD)
- Write tests FIRST before implementation
- Tests define the expected behavior
- RED → GREEN → REFACTOR

Test Coverage:
- Weak areas calculation (< 60% accuracy, >= 3 attempts)
- Mastered areas calculation (>= 80% accuracy, >= 5 attempts)
- Domain and topic accuracy calculations
- Minimum attempts thresholds
- Edge cases (no attempts, exactly at threshold, etc.)
"""

from datetime import datetime
from unittest.mock import Mock

import pytest

from core.commons.constants import (
    MASTERED_AREA_ACCURACY_THRESHOLD,
    MIN_ATTEMPTS_FOR_CLASSIFICATION,
    MIN_ATTEMPTS_FOR_MASTERY,
    WEAK_AREA_ACCURACY_THRESHOLD,
)
from core.domains.question_attempt import QuestionAttempt
from core.services.stats_service_impl import StatsServiceImpl


class TestCalculateWeakAreas:
    """Test weak areas identification (< 60% accuracy, >= 3 attempts)"""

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
        service = StatsServiceImpl(
            question_repository=mock_question_repository,
            flashcard_service=mock_flashcard_service,
            attempt_repository=mock_attempt_repository,
        )
        return service

    def _create_attempt(
        self,
        attempt_id: str,
        user_id: int,
        question_id: str,
        domain: str,
        topic: str,
        is_correct: bool,
        timestamp: datetime | None = None,
    ) -> QuestionAttempt:
        """Helper to create question attempt"""
        if timestamp is None:
            timestamp = datetime.now()

        return QuestionAttempt(
            attempt_id=attempt_id,
            user_id=user_id,
            question_id=question_id,
            domain=domain,
            topic=topic,
            is_correct=is_correct,
            answer_given="A",
            time_spent_seconds=30.0,
            timestamp=timestamp.isoformat(),
        )

    def test_identify_weak_domain_below_threshold_sufficient_attempts(
        self, stats_service, mock_attempt_repository
    ):
        """
        Test identifying weak domain:
        - Lambda domain: 2 correct / 5 attempts = 40% accuracy (< 60%)
        - >= 3 attempts requirement met
        - Should be classified as WEAK
        """
        # Arrange: 2 correct, 3 incorrect = 40% accuracy
        attempts = [
            self._create_attempt("a1", 0, "q1", "Lambda", "basics", is_correct=True),
            self._create_attempt("a2", 0, "q2", "Lambda", "basics", is_correct=True),
            self._create_attempt("a3", 0, "q3", "Lambda", "basics", is_correct=False),
            self._create_attempt("a4", 0, "q4", "Lambda", "advanced", is_correct=False),
            self._create_attempt("a5", 0, "q5", "Lambda", "advanced", is_correct=False),
        ]
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        weak_areas = stats_service.get_weak_areas(
            user_id=0,
            threshold=WEAK_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_CLASSIFICATION,
        )

        # Assert
        assert len(weak_areas) == 1
        assert weak_areas[0]["type"] == "domain"
        assert weak_areas[0]["name"] == "Lambda"
        assert weak_areas[0]["accuracy"] == 0.4  # 40%
        assert weak_areas[0]["attempts"] == 5
        assert weak_areas[0]["correct"] == 2
        assert "recommendation" in weak_areas[0]

    def test_exclude_domain_with_insufficient_attempts(self, stats_service, mock_attempt_repository):
        """
        Test excluding domain with < 3 attempts:
        - DynamoDB: 0 correct / 2 attempts = 0% accuracy
        - < 3 attempts requirement NOT met
        - Should NOT be classified as weak (insufficient data)
        """
        # Arrange: Only 2 attempts (below minimum)
        attempts = [
            self._create_attempt("a1", 0, "q1", "DynamoDB", "tables", is_correct=False),
            self._create_attempt("a2", 0, "q2", "DynamoDB", "indexes", is_correct=False),
        ]
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        weak_areas = stats_service.get_weak_areas(
            user_id=0,
            threshold=WEAK_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_CLASSIFICATION,
        )

        # Assert: Should be empty (insufficient attempts)
        assert len(weak_areas) == 0

    def test_exclude_domain_above_threshold(self, stats_service, mock_attempt_repository):
        """
        Test excluding domain above 60% threshold:
        - API Gateway: 4 correct / 5 attempts = 80% accuracy
        - >= 3 attempts requirement met
        - Accuracy >= 60% threshold
        - Should NOT be classified as weak
        """
        # Arrange: 80% accuracy (above threshold)
        attempts = [
            self._create_attempt("a1", 0, "q1", "API Gateway", "REST", is_correct=True),
            self._create_attempt("a2", 0, "q2", "API Gateway", "REST", is_correct=True),
            self._create_attempt("a3", 0, "q3", "API Gateway", "WebSocket", is_correct=True),
            self._create_attempt("a4", 0, "q4", "API Gateway", "WebSocket", is_correct=True),
            self._create_attempt("a5", 0, "q5", "API Gateway", "auth", is_correct=False),
        ]
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        weak_areas = stats_service.get_weak_areas(
            user_id=0,
            threshold=WEAK_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_CLASSIFICATION,
        )

        # Assert: Should be empty (above threshold)
        assert len(weak_areas) == 0

    def test_identify_weak_topic_below_threshold(self, stats_service, mock_attempt_repository):
        """
        Test identifying weak topic:
        - Lambda/concurrency: 1 correct / 4 attempts = 25% accuracy
        - >= 3 attempts requirement met
        - Should be classified as WEAK topic
        """
        # Arrange: Weak topic within strong domain
        attempts = [
            # Lambda overall: 8/10 = 80% (NOT weak)
            self._create_attempt("a1", 0, "q1", "Lambda", "basics", is_correct=True),
            self._create_attempt("a2", 0, "q2", "Lambda", "basics", is_correct=True),
            self._create_attempt("a3", 0, "q3", "Lambda", "layers", is_correct=True),
            self._create_attempt("a4", 0, "q4", "Lambda", "layers", is_correct=True),
            self._create_attempt("a5", 0, "q5", "Lambda", "layers", is_correct=True),
            self._create_attempt("a6", 0, "q6", "Lambda", "layers", is_correct=True),
            # Lambda/concurrency: 1/4 = 25% (WEAK topic)
            self._create_attempt("a7", 0, "q7", "Lambda", "concurrency", is_correct=True),
            self._create_attempt("a8", 0, "q8", "Lambda", "concurrency", is_correct=False),
            self._create_attempt("a9", 0, "q9", "Lambda", "concurrency", is_correct=False),
            self._create_attempt("a10", 0, "q10", "Lambda", "concurrency", is_correct=False),
        ]
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        weak_areas = stats_service.get_weak_areas(
            user_id=0,
            threshold=WEAK_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_CLASSIFICATION,
        )

        # Assert: Should find weak topic
        assert len(weak_areas) >= 1
        weak_topic = next(
            (area for area in weak_areas if area["type"] == "topic" and area["name"] == "concurrency"),
            None,
        )
        assert weak_topic is not None
        assert weak_topic["domain"] == "Lambda"
        assert weak_topic["accuracy"] == 0.25  # 25%
        assert weak_topic["attempts"] == 4

    def test_identify_multiple_weak_areas(self, stats_service, mock_attempt_repository):
        """
        Test identifying multiple weak areas:
        - Lambda domain: 1/5 = 20% (weak domain)
        - DynamoDB/GSI: 1/4 = 25% (weak topic)
        - DynamoDB overall: 3/6 = 50% (weak domain)
        """
        # Arrange: Multiple weak areas
        attempts = [
            # Lambda: 1/5 = 20% (WEAK domain)
            self._create_attempt("a1", 0, "q1", "Lambda", "basics", is_correct=True),
            self._create_attempt("a2", 0, "q2", "Lambda", "basics", is_correct=False),
            self._create_attempt("a3", 0, "q3", "Lambda", "layers", is_correct=False),
            self._create_attempt("a4", 0, "q4", "Lambda", "concurrency", is_correct=False),
            self._create_attempt("a5", 0, "q5", "Lambda", "concurrency", is_correct=False),
            # DynamoDB: 3/6 = 50% (WEAK domain)
            self._create_attempt("a6", 0, "q6", "DynamoDB", "tables", is_correct=True),
            self._create_attempt("a7", 0, "q7", "DynamoDB", "tables", is_correct=True),
            # DynamoDB/GSI: 1/4 = 25% (WEAK topic within weak domain)
            self._create_attempt("a8", 0, "q8", "DynamoDB", "GSI", is_correct=True),
            self._create_attempt("a9", 0, "q9", "DynamoDB", "GSI", is_correct=False),
            self._create_attempt("a10", 0, "q10", "DynamoDB", "GSI", is_correct=False),
            self._create_attempt("a11", 0, "q11", "DynamoDB", "GSI", is_correct=False),
        ]
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        weak_areas = stats_service.get_weak_areas(
            user_id=0,
            threshold=WEAK_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_CLASSIFICATION,
        )

        # Assert: Should find 3 weak areas (2 domains + 1 topic)
        assert len(weak_areas) >= 3

        # Check weak domains
        lambda_domain = next(
            (area for area in weak_areas if area["type"] == "domain" and area["name"] == "Lambda"),
            None,
        )
        assert lambda_domain is not None
        assert lambda_domain["accuracy"] == 0.2

        dynamodb_domain = next(
            (area for area in weak_areas if area["type"] == "domain" and area["name"] == "DynamoDB"),
            None,
        )
        assert dynamodb_domain is not None
        assert dynamodb_domain["accuracy"] == 0.5

        # Check weak topic
        gsi_topic = next(
            (area for area in weak_areas if area["type"] == "topic" and area["name"] == "GSI"),
            None,
        )
        assert gsi_topic is not None
        assert gsi_topic["accuracy"] == 0.25

    def test_exactly_at_threshold_not_weak(self, stats_service, mock_attempt_repository):
        """
        Test domain exactly at 60% threshold:
        - S3: 3 correct / 5 attempts = 60% accuracy (EXACTLY at threshold)
        - Should NOT be classified as weak (>= threshold means NOT weak)
        """
        # Arrange: Exactly 60% accuracy
        attempts = [
            self._create_attempt("a1", 0, "q1", "S3", "buckets", is_correct=True),
            self._create_attempt("a2", 0, "q2", "S3", "buckets", is_correct=True),
            self._create_attempt("a3", 0, "q3", "S3", "buckets", is_correct=True),
            self._create_attempt("a4", 0, "q4", "S3", "versioning", is_correct=False),
            self._create_attempt("a5", 0, "q5", "S3", "versioning", is_correct=False),
        ]
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        weak_areas = stats_service.get_weak_areas(
            user_id=0,
            threshold=WEAK_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_CLASSIFICATION,
        )

        # Assert: Should be empty (exactly at threshold = NOT weak)
        assert len(weak_areas) == 0

    def test_exactly_minimum_attempts_is_included(self, stats_service, mock_attempt_repository):
        """
        Test domain with exactly 3 attempts (minimum threshold):
        - CloudWatch: 1 correct / 3 attempts = 33% accuracy
        - Exactly 3 attempts (>= MIN_ATTEMPTS_FOR_CLASSIFICATION)
        - Should be classified as WEAK
        """
        # Arrange: Exactly 3 attempts
        attempts = [
            self._create_attempt("a1", 0, "q1", "CloudWatch", "logs", is_correct=True),
            self._create_attempt("a2", 0, "q2", "CloudWatch", "metrics", is_correct=False),
            self._create_attempt("a3", 0, "q3", "CloudWatch", "alarms", is_correct=False),
        ]
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        weak_areas = stats_service.get_weak_areas(
            user_id=0,
            threshold=WEAK_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_CLASSIFICATION,
        )

        # Assert: Should find 1 weak area (minimum attempts met)
        assert len(weak_areas) == 1
        assert weak_areas[0]["name"] == "CloudWatch"
        assert weak_areas[0]["attempts"] == 3
        assert weak_areas[0]["accuracy"] == pytest.approx(0.333, rel=0.01)

    def test_no_attempts_returns_empty_list(self, stats_service, mock_attempt_repository):
        """
        Test user with no question attempts:
        - Should return empty list (no data to analyze)
        """
        # Arrange: No attempts
        mock_attempt_repository.get_by_user.return_value = []

        # Act
        weak_areas = stats_service.get_weak_areas(
            user_id=0,
            threshold=WEAK_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_CLASSIFICATION,
        )

        # Assert: Should be empty
        assert len(weak_areas) == 0

    def test_weak_areas_sorted_by_accuracy_ascending(self, stats_service, mock_attempt_repository):
        """
        Test weak areas are sorted by accuracy (worst first):
        - Lambda: 1/5 = 20% (worst)
        - DynamoDB: 2/5 = 40%
        - S3: 3/6 = 50% (best of weak areas)
        """
        # Arrange: Multiple weak areas with different accuracies
        attempts = [
            # Lambda: 20%
            *[
                self._create_attempt(f"a{i}", 0, f"q{i}", "Lambda", "basics", is_correct=(i == 1))
                for i in range(1, 6)
            ],
            # DynamoDB: 40%
            *[
                self._create_attempt(f"b{i}", 0, f"q{i + 10}", "DynamoDB", "tables", is_correct=(i <= 2))
                for i in range(1, 6)
            ],
            # S3: 50%
            *[
                self._create_attempt(f"c{i}", 0, f"q{i + 20}", "S3", "buckets", is_correct=(i <= 3))
                for i in range(1, 7)
            ],
        ]
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        weak_areas = stats_service.get_weak_areas(
            user_id=0,
            threshold=WEAK_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_CLASSIFICATION,
        )

        # Assert: Should be sorted by accuracy (ascending)
        domains = [area for area in weak_areas if area["type"] == "domain"]
        assert len(domains) >= 3
        assert domains[0]["accuracy"] < domains[1]["accuracy"] < domains[2]["accuracy"]
        assert domains[0]["name"] == "Lambda"
        assert domains[2]["name"] == "S3"


class TestCalculateMasteredAreas:
    """Test mastered areas identification (>= 80% accuracy, >= 5 attempts)"""

    @pytest.fixture
    def mock_question_repository(self):
        return Mock()

    @pytest.fixture
    def mock_flashcard_service(self):
        return Mock()

    @pytest.fixture
    def mock_attempt_repository(self):
        return Mock()

    @pytest.fixture
    def stats_service(self, mock_question_repository, mock_flashcard_service, mock_attempt_repository):
        service = StatsServiceImpl(
            question_repository=mock_question_repository,
            flashcard_service=mock_flashcard_service,
            attempt_repository=mock_attempt_repository,
        )
        return service

    def _create_attempt(
        self,
        attempt_id: str,
        user_id: int,
        question_id: str,
        domain: str,
        topic: str,
        is_correct: bool,
        timestamp: datetime | None = None,
    ) -> QuestionAttempt:
        """Helper to create question attempt"""
        if timestamp is None:
            timestamp = datetime.now()

        return QuestionAttempt(
            attempt_id=attempt_id,
            user_id=user_id,
            question_id=question_id,
            domain=domain,
            topic=topic,
            is_correct=is_correct,
            answer_given="A",
            time_spent_seconds=30.0,
            timestamp=timestamp.isoformat(),
        )

    def test_identify_mastered_domain_above_threshold_sufficient_attempts(
        self, stats_service, mock_attempt_repository
    ):
        """
        Test identifying mastered domain:
        - Lambda: 9 correct / 10 attempts = 90% accuracy (>= 80%)
        - >= 5 attempts requirement met
        - Should be classified as MASTERED
        """
        # Arrange: 90% accuracy with 10 attempts
        attempts = [
            *[
                self._create_attempt(f"a{i}", 0, f"q{i}", "Lambda", "basics", is_correct=(i != 5))
                for i in range(1, 11)
            ],
        ]
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        mastered_areas = stats_service.get_mastered_areas(
            user_id=0,
            threshold=MASTERED_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_MASTERY,
        )

        # Assert
        assert len(mastered_areas) >= 1
        # Find the domain (not topic)
        lambda_domain = next(
            (area for area in mastered_areas if area["type"] == "domain" and area["name"] == "Lambda"),
            None,
        )
        assert lambda_domain is not None
        assert lambda_domain["accuracy"] == 0.9
        assert lambda_domain["attempts"] == 10

    def test_exclude_domain_with_insufficient_attempts_for_mastery(self, stats_service, mock_attempt_repository):
        """
        Test excluding domain with < 5 attempts:
        - DynamoDB: 4 correct / 4 attempts = 100% accuracy
        - < 5 attempts requirement NOT met for mastery
        - Should NOT be classified as mastered (insufficient attempts)
        """
        # Arrange: Only 4 attempts (below minimum for mastery)
        attempts = [
            self._create_attempt("a1", 0, "q1", "DynamoDB", "tables", is_correct=True),
            self._create_attempt("a2", 0, "q2", "DynamoDB", "tables", is_correct=True),
            self._create_attempt("a3", 0, "q3", "DynamoDB", "indexes", is_correct=True),
            self._create_attempt("a4", 0, "q4", "DynamoDB", "indexes", is_correct=True),
        ]
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        mastered_areas = stats_service.get_mastered_areas(
            user_id=0,
            threshold=MASTERED_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_MASTERY,
        )

        # Assert: Should be empty (insufficient attempts for mastery)
        assert len(mastered_areas) == 0

    def test_exclude_domain_below_mastery_threshold(self, stats_service, mock_attempt_repository):
        """
        Test excluding domain below 80% threshold:
        - API Gateway: 4 correct / 6 attempts = 67% accuracy
        - >= 5 attempts requirement met
        - Accuracy < 80% threshold
        - Should NOT be classified as mastered
        """
        # Arrange: 67% accuracy (below threshold)
        attempts = [
            *[
                self._create_attempt(f"a{i}", 0, f"q{i}", "API Gateway", "REST", is_correct=(i <= 4))
                for i in range(1, 7)
            ],
        ]
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        mastered_areas = stats_service.get_mastered_areas(
            user_id=0,
            threshold=MASTERED_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_MASTERY,
        )

        # Assert: Should be empty (below threshold)
        assert len(mastered_areas) == 0

    def test_exactly_at_mastery_threshold_is_mastered(self, stats_service, mock_attempt_repository):
        """
        Test domain exactly at 80% threshold:
        - S3: 4 correct / 5 attempts = 80% accuracy (EXACTLY at threshold)
        - Should be classified as MASTERED (>= threshold means mastered)
        """
        # Arrange: Exactly 80% accuracy
        attempts = [
            *[
                self._create_attempt(f"a{i}", 0, f"q{i}", "S3", "buckets", is_correct=(i <= 4))
                for i in range(1, 6)
            ],
        ]
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        mastered_areas = stats_service.get_mastered_areas(
            user_id=0,
            threshold=MASTERED_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_MASTERY,
        )

        # Assert: Should find 1 mastered area (exactly at threshold = mastered)
        assert len(mastered_areas) >= 1
        s3_domain = next(
            (area for area in mastered_areas if area["type"] == "domain" and area["name"] == "S3"),
            None,
        )
        assert s3_domain is not None
        assert s3_domain["accuracy"] == 0.8

    def test_identify_mastered_topic(self, stats_service, mock_attempt_repository):
        """
        Test identifying mastered topic:
        - Lambda/layers: 5 correct / 5 attempts = 100% accuracy
        - >= 5 attempts requirement met
        - Should be classified as MASTERED topic
        """
        # Arrange: Perfect topic within strong domain
        attempts = [
            # Lambda overall: 8/10 = 80% (mastered)
            self._create_attempt("a1", 0, "q1", "Lambda", "basics", is_correct=True),
            self._create_attempt("a2", 0, "q2", "Lambda", "basics", is_correct=True),
            self._create_attempt("a3", 0, "q3", "Lambda", "basics", is_correct=True),
            self._create_attempt("a4", 0, "q4", "Lambda", "concurrency", is_correct=False),
            self._create_attempt("a5", 0, "q5", "Lambda", "concurrency", is_correct=False),
            # Lambda/layers: 5/5 = 100% (MASTERED topic)
            self._create_attempt("a6", 0, "q6", "Lambda", "layers", is_correct=True),
            self._create_attempt("a7", 0, "q7", "Lambda", "layers", is_correct=True),
            self._create_attempt("a8", 0, "q8", "Lambda", "layers", is_correct=True),
            self._create_attempt("a9", 0, "q9", "Lambda", "layers", is_correct=True),
            self._create_attempt("a10", 0, "q10", "Lambda", "layers", is_correct=True),
        ]
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        mastered_areas = stats_service.get_mastered_areas(
            user_id=0,
            threshold=MASTERED_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_MASTERY,
        )

        # Assert: Should find mastered topic
        assert len(mastered_areas) >= 2  # Domain + Topic
        layers_topic = next(
            (area for area in mastered_areas if area["type"] == "topic" and area["name"] == "layers"),
            None,
        )
        assert layers_topic is not None
        assert layers_topic["domain"] == "Lambda"
        assert layers_topic["accuracy"] == 1.0
        assert layers_topic["attempts"] == 5

    def test_mastered_areas_sorted_by_accuracy_descending(self, stats_service, mock_attempt_repository):
        """
        Test mastered areas are sorted by accuracy (best first):
        - Lambda: 10/10 = 100% (best)
        - DynamoDB: 9/10 = 90%
        - S3: 8/10 = 80% (lowest mastered)
        """
        # Arrange: Multiple mastered areas
        attempts = [
            # Lambda: 100%
            *[
                self._create_attempt(f"a{i}", 0, f"q{i}", "Lambda", "basics", is_correct=True)
                for i in range(1, 11)
            ],
            # DynamoDB: 90%
            *[
                self._create_attempt(f"b{i}", 0, f"q{i + 10}", "DynamoDB", "tables", is_correct=(i != 10))
                for i in range(1, 11)
            ],
            # S3: 80%
            *[
                self._create_attempt(f"c{i}", 0, f"q{i + 20}", "S3", "buckets", is_correct=(i <= 8))
                for i in range(1, 11)
            ],
        ]
        mock_attempt_repository.get_by_user.return_value = attempts

        # Act
        mastered_areas = stats_service.get_mastered_areas(
            user_id=0,
            threshold=MASTERED_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_MASTERY,
        )

        # Assert: Should be sorted by accuracy (descending)
        domains = [area for area in mastered_areas if area["type"] == "domain"]
        assert len(domains) == 3
        assert domains[0]["accuracy"] > domains[1]["accuracy"] > domains[2]["accuracy"]
        assert domains[0]["name"] == "Lambda"
        assert domains[2]["name"] == "S3"
