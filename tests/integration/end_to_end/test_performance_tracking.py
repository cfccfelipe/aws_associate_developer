"""
End-to-End Integration Tests for Performance Tracking (User Story 1)

Constitutional Principle I: Test-Driven Development (TDD)
- E2E tests verify complete user workflows
- Tests multiple system layers working together
- Validates business requirements end-to-end

Test Scenarios:
- T024: Answer 10 questions across 3 domains, verify weak/mastered areas
- T025: Verify minimum attempts threshold (< 3 excluded, < 5 for mastery)
"""

from datetime import datetime

import pytest

from core.commons.constants import (
    MASTERED_AREA_ACCURACY_THRESHOLD,
    MIN_ATTEMPTS_FOR_CLASSIFICATION,
    MIN_ATTEMPTS_FOR_MASTERY,
    WEAK_AREA_ACCURACY_THRESHOLD,
)
from core.domains.question_attempt import QuestionAttempt


@pytest.mark.integration
class TestPerformanceTracking:
    """E2E tests for User Story 1: Track Question Attempts and Performance"""

    @pytest.fixture
    def attempt_repository(self, db_connection):
        """Get real PostgreSQL attempt repository"""
        from infrastructure.dependencies import get_question_attempt_repository

        return get_question_attempt_repository()

    @pytest.fixture
    def stats_service(self, db_connection):
        """Get real stats service with all dependencies"""
        from infrastructure.dependencies import get_stats_service

        return get_stats_service()

    def _create_and_record_attempt(
        self,
        repository,
        attempt_id: str,
        user_id: int,
        question_id: str,
        domain: str,
        topic: str,
        is_correct: bool,
    ) -> QuestionAttempt:
        """Helper to create and record a question attempt"""
        attempt = QuestionAttempt(
            attempt_id=attempt_id,
            user_id=user_id,
            question_id=question_id,
            domain=domain,
            topic=topic,
            is_correct=is_correct,
            answer_given="A",
            time_spent_seconds=30.0,
            timestamp=datetime.now().isoformat(),
        )
        repository.record_attempt(attempt)
        return attempt

    def test_answer_10_questions_verify_weak_and_mastered_areas(
        self, attempt_repository, stats_service, db_connection
    ):
        """
        T024: E2E Test - Answer 10 questions across 3 domains

        Scenario:
        - User answers 10 questions across Lambda, DynamoDB, S3
        - Lambda: 2/5 = 40% (WEAK - below 60%)
        - DynamoDB: 5/5 = 100% (MASTERED - above 80%)
        - S3: 0/0 = N/A (insufficient attempts)

        Expected:
        - Weak areas should include Lambda domain
        - Mastered areas should include DynamoDB domain
        - S3 should not appear (only 0 attempts)
        - Accuracy percentages should be calculated correctly
        """
        user_id = 99  # Test user

        # Lambda: 2 correct / 5 attempts = 40% (WEAK)
        self._create_and_record_attempt(
            attempt_repository, "e2e_1", user_id, "q1", "Lambda", "basics", is_correct=True
        )
        self._create_and_record_attempt(
            attempt_repository, "e2e_2", user_id, "q2", "Lambda", "basics", is_correct=True
        )
        self._create_and_record_attempt(
            attempt_repository, "e2e_3", user_id, "q3", "Lambda", "layers", is_correct=False
        )
        self._create_and_record_attempt(
            attempt_repository, "e2e_4", user_id, "q4", "Lambda", "concurrency", is_correct=False
        )
        self._create_and_record_attempt(
            attempt_repository, "e2e_5", user_id, "q5", "Lambda", "concurrency", is_correct=False
        )

        # DynamoDB: 5 correct / 5 attempts = 100% (MASTERED)
        self._create_and_record_attempt(
            attempt_repository, "e2e_6", user_id, "q6", "DynamoDB", "tables", is_correct=True
        )
        self._create_and_record_attempt(
            attempt_repository, "e2e_7", user_id, "q7", "DynamoDB", "tables", is_correct=True
        )
        self._create_and_record_attempt(
            attempt_repository, "e2e_8", user_id, "q8", "DynamoDB", "indexes", is_correct=True
        )
        self._create_and_record_attempt(
            attempt_repository, "e2e_9", user_id, "q9", "DynamoDB", "streams", is_correct=True
        )
        self._create_and_record_attempt(
            attempt_repository, "e2e_10", user_id, "q10", "DynamoDB", "streams", is_correct=True
        )

        # Verify weak areas
        weak_areas = stats_service.get_weak_areas(
            user_id=user_id,
            threshold=WEAK_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_CLASSIFICATION,
        )

        # Assert Lambda is identified as weak
        lambda_weak = next(
            (area for area in weak_areas if area["type"] == "domain" and area["name"] == "Lambda"),
            None,
        )
        assert lambda_weak is not None, "Lambda should be identified as weak area"
        assert lambda_weak["accuracy"] == 0.4, f"Lambda accuracy should be 0.4, got {lambda_weak['accuracy']}"
        assert lambda_weak["attempts"] == 5, f"Lambda attempts should be 5, got {lambda_weak['attempts']}"
        assert lambda_weak["correct"] == 2, f"Lambda correct should be 2, got {lambda_weak['correct']}"
        assert "recommendation" in lambda_weak

        # Verify mastered areas
        mastered_areas = stats_service.get_mastered_areas(
            user_id=user_id,
            threshold=MASTERED_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_MASTERY,
        )

        # Assert DynamoDB is identified as mastered
        dynamodb_mastered = next(
            (area for area in mastered_areas if area["type"] == "domain" and area["name"] == "DynamoDB"),
            None,
        )
        assert dynamodb_mastered is not None, "DynamoDB should be identified as mastered"
        assert dynamodb_mastered["accuracy"] == 1.0, (
            f"DynamoDB accuracy should be 1.0, got {dynamodb_mastered['accuracy']}"
        )
        assert dynamodb_mastered["attempts"] == 5, (
            f"DynamoDB attempts should be 5, got {dynamodb_mastered['attempts']}"
        )
        assert dynamodb_mastered["correct"] == 5, (
            f"DynamoDB correct should be 5, got {dynamodb_mastered['correct']}"
        )

        # Verify S3 doesn't appear anywhere (no attempts)
        s3_weak = next(
            (area for area in weak_areas if area.get("name") == "S3"),
            None,
        )
        assert s3_weak is None, "S3 should not appear in weak areas (no attempts)"

        s3_mastered = next(
            (area for area in mastered_areas if area.get("name") == "S3"),
            None,
        )
        assert s3_mastered is None, "S3 should not appear in mastered areas (no attempts)"

    def test_minimum_attempts_threshold_exclusion(self, attempt_repository, stats_service, db_connection):
        """
        T025: E2E Test - Verify minimum attempts threshold

        Scenario:
        - CloudWatch: 0/2 = 0% but only 2 attempts (< 3 minimum)
        - API Gateway: 2/3 = 67% with exactly 3 attempts (>= 3 minimum)
        - S3: 3/4 = 75% with 4 attempts (>= 3 but < 5 for mastery)
        - EC2: 5/5 = 100% with exactly 5 attempts (>= 5 for mastery)

        Expected:
        - CloudWatch: NOT in weak areas (insufficient attempts)
        - API Gateway: IN weak areas (meets 3 attempt minimum, below 60%)
        - S3: NOT in mastered areas (< 5 attempts for mastery)
        - EC2: IN mastered areas (meets 5 attempt minimum, 100% accuracy)
        """
        user_id = 100  # Different test user

        # CloudWatch: 0/2 = 0% (INSUFFICIENT ATTEMPTS - should be excluded)
        self._create_and_record_attempt(
            attempt_repository, "t25_1", user_id, "q1", "CloudWatch", "logs", is_correct=False
        )
        self._create_and_record_attempt(
            attempt_repository, "t25_2", user_id, "q2", "CloudWatch", "metrics", is_correct=False
        )

        # API Gateway: 0/3 = 0% (WEAK - exactly at minimum)
        self._create_and_record_attempt(
            attempt_repository, "t25_3", user_id, "q3", "API Gateway", "REST", is_correct=False
        )
        self._create_and_record_attempt(
            attempt_repository, "t25_4", user_id, "q4", "API Gateway", "REST", is_correct=False
        )
        self._create_and_record_attempt(
            attempt_repository, "t25_5", user_id, "q5", "API Gateway", "WebSocket", is_correct=False
        )

        # S3: 3/4 = 75% (below mastery threshold of 5 attempts)
        self._create_and_record_attempt(
            attempt_repository, "t25_6", user_id, "q6", "S3", "buckets", is_correct=True
        )
        self._create_and_record_attempt(
            attempt_repository, "t25_7", user_id, "q7", "S3", "buckets", is_correct=True
        )
        self._create_and_record_attempt(
            attempt_repository, "t25_8", user_id, "q8", "S3", "versioning", is_correct=True
        )
        self._create_and_record_attempt(
            attempt_repository, "t25_9", user_id, "q9", "S3", "versioning", is_correct=False
        )

        # EC2: 5/5 = 100% (MASTERED - exactly at mastery minimum)
        for i in range(5):
            self._create_and_record_attempt(
                attempt_repository,
                f"t25_{10 + i}",
                user_id,
                f"q{10 + i}",
                "EC2",
                "instances",
                is_correct=True,
            )

        # Verify weak areas
        weak_areas = stats_service.get_weak_areas(
            user_id=user_id,
            threshold=WEAK_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_CLASSIFICATION,
        )

        # CloudWatch should NOT appear (only 2 attempts < 3 minimum)
        cloudwatch = next(
            (area for area in weak_areas if area.get("name") == "CloudWatch"),
            None,
        )
        assert cloudwatch is None, "CloudWatch should not appear (only 2 attempts, need >= 3)"

        # API Gateway SHOULD appear (exactly 3 attempts = minimum)
        api_gateway = next(
            (area for area in weak_areas if area["type"] == "domain" and area["name"] == "API Gateway"),
            None,
        )
        assert api_gateway is not None, "API Gateway should appear (exactly 3 attempts)"
        assert api_gateway["attempts"] == 3
        assert api_gateway["accuracy"] == 0.0

        # Verify mastered areas
        mastered_areas = stats_service.get_mastered_areas(
            user_id=user_id,
            threshold=MASTERED_AREA_ACCURACY_THRESHOLD,
            min_attempts=MIN_ATTEMPTS_FOR_MASTERY,
        )

        # S3 should NOT appear in mastered (only 4 attempts < 5 minimum for mastery)
        s3_mastered = next(
            (area for area in mastered_areas if area.get("name") == "S3"),
            None,
        )
        assert s3_mastered is None, "S3 should not appear in mastered (only 4 attempts, need >= 5)"

        # EC2 SHOULD appear in mastered (exactly 5 attempts = minimum for mastery)
        ec2_mastered = next(
            (area for area in mastered_areas if area["type"] == "domain" and area["name"] == "EC2"),
            None,
        )
        assert ec2_mastered is not None, "EC2 should appear in mastered (exactly 5 attempts)"
        assert ec2_mastered["attempts"] == 5
        assert ec2_mastered["accuracy"] == 1.0

    def test_topic_level_weak_and_mastered_detection(self, attempt_repository, stats_service, db_connection):
        """
        Additional E2E Test - Topic-level performance tracking

        Scenario:
        - Lambda domain overall: 8/15 = 53% (weak)
        - Lambda/concurrency topic: 1/5 = 20% (very weak topic)
        - Lambda/layers topic: 5/5 = 100% (mastered topic)

        Expected:
        - Both Lambda domain and Lambda/concurrency topic in weak areas
        - Lambda/layers topic in mastered areas
        - Demonstrates granular tracking at topic level
        """
        user_id = 101  # Another test user

        # Lambda/basics: 2/5 = 40%
        for i in range(5):
            self._create_and_record_attempt(
                attempt_repository,
                f"topic_1_{i}",
                user_id,
                f"q{i}",
                "Lambda",
                "basics",
                is_correct=(i < 2),
            )

        # Lambda/concurrency: 1/5 = 20% (WEAK TOPIC)
        for i in range(5):
            self._create_and_record_attempt(
                attempt_repository,
                f"topic_2_{i}",
                user_id,
                f"q{i + 5}",
                "Lambda",
                "concurrency",
                is_correct=(i == 0),
            )

        # Lambda/layers: 5/5 = 100% (MASTERED TOPIC)
        for i in range(5):
            self._create_and_record_attempt(
                attempt_repository,
                f"topic_3_{i}",
                user_id,
                f"q{i + 10}",
                "Lambda",
                "layers",
                is_correct=True,
            )

        # Verify weak areas include both domain and specific weak topic
        weak_areas = stats_service.get_weak_areas(user_id=user_id)

        # Lambda domain should be weak (overall 53%)
        lambda_domain = next(
            (area for area in weak_areas if area["type"] == "domain" and area["name"] == "Lambda"),
            None,
        )
        assert lambda_domain is not None
        assert lambda_domain["accuracy"] == pytest.approx(8 / 15, rel=0.01)

        # concurrency topic should be weak (20%)
        concurrency_topic = next(
            (area for area in weak_areas if area["type"] == "topic" and area["name"] == "concurrency"),
            None,
        )
        assert concurrency_topic is not None
        assert concurrency_topic["accuracy"] == 0.2
        assert concurrency_topic["domain"] == "Lambda"

        # Verify mastered areas include the strong topic
        mastered_areas = stats_service.get_mastered_areas(user_id=user_id)

        # layers topic should be mastered (100%)
        layers_topic = next(
            (area for area in mastered_areas if area["type"] == "topic" and area["name"] == "layers"),
            None,
        )
        assert layers_topic is not None
        assert layers_topic["accuracy"] == 1.0
        assert layers_topic["domain"] == "Lambda"
