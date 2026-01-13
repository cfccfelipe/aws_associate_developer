"""
Unit Tests for QuestionAttempt Entity

Tests the QuestionAttempt domain entity following TDD principles.
These tests are fast (no database) and focus on business logic.
"""

from datetime import datetime

from src.core.domains import QuestionAttempt


class TestQuestionAttemptCreation:
    """Test QuestionAttempt entity creation and initialization"""

    def test_create_attempt_with_all_fields(self):
        """Create attempt with all fields specified"""
        attempt = QuestionAttempt(
            attempt_id="test_001",
            question_id="q_001",
            user_id=0,
            answer_given="A",
            is_correct=True,
            domain="Lambda",
            topic="Event Sources",
            time_spent_seconds=45.5,
            timestamp="2026-01-12T10:30:00",
        )

        assert attempt.attempt_id == "test_001"
        assert attempt.question_id == "q_001"
        assert attempt.user_id == 0
        assert attempt.answer_given == "A"
        assert attempt.is_correct is True
        assert attempt.domain == "Lambda"
        assert attempt.topic == "Event Sources"
        assert attempt.time_spent_seconds == 45.5
        assert attempt.timestamp == "2026-01-12T10:30:00"

    def test_create_attempt_with_defaults(self):
        """Create attempt with optional fields"""
        attempt = QuestionAttempt(
            attempt_id="test_002",
            question_id="q_002",
            user_id=0,
            answer_given="B",
            is_correct=False,
            domain="DynamoDB",
            topic=None,
        )

        # Should have auto-generated timestamp
        assert attempt.timestamp is not None
        assert attempt.time_spent_seconds is None
        assert attempt.topic is None

    def test_create_attempt_auto_timestamp(self):
        """Timestamp should be auto-generated if not provided"""
        attempt = QuestionAttempt(
            attempt_id="test_003",
            question_id="q_003",
            user_id=0,
            answer_given="C",
            is_correct=True,
            domain="S3",
            topic="Buckets",
        )

        # Verify timestamp is recent (within last few seconds)
        timestamp = datetime.fromisoformat(attempt.timestamp)
        now = datetime.now()
        time_diff = (now - timestamp).total_seconds()
        assert time_diff < 5  # Within 5 seconds


class TestQuestionAttemptAccuracy:
    """Test accuracy property calculation"""

    def test_accuracy_when_correct(self):
        """Correct answer should return 100.0 accuracy"""
        attempt = QuestionAttempt(
            attempt_id="test_004",
            question_id="q_004",
            user_id=0,
            answer_given="D",
            is_correct=True,
            domain="Lambda",
            topic="Permissions",
        )

        assert attempt.accuracy == 100.0

    def test_accuracy_when_incorrect(self):
        """Incorrect answer should return 0.0 accuracy"""
        attempt = QuestionAttempt(
            attempt_id="test_005",
            question_id="q_005",
            user_id=0,
            answer_given="A",
            is_correct=False,
            domain="DynamoDB",
            topic="Indexes",
        )

        assert attempt.accuracy == 0.0


class TestQuestionAttemptMatching:
    """Test domain and topic matching methods"""

    def test_matches_domain_true(self):
        """Should match when domain is same"""
        attempt = QuestionAttempt(
            attempt_id="test_006",
            question_id="q_006",
            user_id=0,
            answer_given="B",
            is_correct=True,
            domain="Lambda",
            topic="Configuration",
        )

        assert attempt.matches_domain("Lambda") is True

    def test_matches_domain_false(self):
        """Should not match when domain is different"""
        attempt = QuestionAttempt(
            attempt_id="test_007",
            question_id="q_007",
            user_id=0,
            answer_given="C",
            is_correct=False,
            domain="Lambda",
            topic="Configuration",
        )

        assert attempt.matches_domain("DynamoDB") is False

    def test_matches_domain_case_sensitive(self):
        """Domain matching should be case-sensitive"""
        attempt = QuestionAttempt(
            attempt_id="test_008",
            question_id="q_008",
            user_id=0,
            answer_given="A",
            is_correct=True,
            domain="Lambda",
            topic="Triggers",
        )

        assert attempt.matches_domain("lambda") is False
        assert attempt.matches_domain("LAMBDA") is False

    def test_matches_topic_true(self):
        """Should match when topic is same"""
        attempt = QuestionAttempt(
            attempt_id="test_009",
            question_id="q_009",
            user_id=0,
            answer_given="D",
            is_correct=True,
            domain="Lambda",
            topic="Event Sources",
        )

        assert attempt.matches_topic("Event Sources") is True

    def test_matches_topic_false(self):
        """Should not match when topic is different"""
        attempt = QuestionAttempt(
            attempt_id="test_010",
            question_id="q_010",
            user_id=0,
            answer_given="B",
            is_correct=False,
            domain="Lambda",
            topic="Event Sources",
        )

        assert attempt.matches_topic("Permissions") is False

    def test_matches_topic_none(self):
        """Should handle None topic gracefully"""
        attempt = QuestionAttempt(
            attempt_id="test_011",
            question_id="q_011",
            user_id=0,
            answer_given="C",
            is_correct=True,
            domain="S3",
            topic=None,
        )

        assert attempt.matches_topic("Buckets") is False
        assert attempt.matches_topic(None) is True


class TestQuestionAttemptSerialization:
    """Test to_dict() and from_dict() methods"""

    def test_to_dict_converts_correctly(self):
        """to_dict() should return all fields as dictionary"""
        attempt = QuestionAttempt(
            attempt_id="test_012",
            question_id="q_012",
            user_id=0,
            answer_given="A",
            is_correct=True,
            domain="Lambda",
            topic="Configuration",
            time_spent_seconds=30.0,
            timestamp="2026-01-12T11:00:00",
        )

        result = attempt.to_dict()

        assert result["attempt_id"] == "test_012"
        assert result["question_id"] == "q_012"
        assert result["user_id"] == 0
        assert result["answer_given"] == "A"
        assert result["is_correct"] is True
        assert result["domain"] == "Lambda"
        assert result["topic"] == "Configuration"
        assert result["time_spent_seconds"] == 30.0
        assert result["timestamp"] == "2026-01-12T11:00:00"

    def test_from_dict_creates_entity(self):
        """from_dict() should create QuestionAttempt from dictionary"""
        data = {
            "attempt_id": "test_013",
            "question_id": "q_013",
            "user_id": 0,
            "answer_given": "B",
            "is_correct": False,
            "domain": "DynamoDB",
            "topic": "Streams",
            "time_spent_seconds": 60.0,
            "timestamp": "2026-01-12T12:00:00",
        }

        attempt = QuestionAttempt.from_dict(data)

        assert attempt.attempt_id == "test_013"
        assert attempt.question_id == "q_013"
        assert attempt.user_id == 0
        assert attempt.answer_given == "B"
        assert attempt.is_correct is False
        assert attempt.domain == "DynamoDB"
        assert attempt.topic == "Streams"
        assert attempt.time_spent_seconds == 60.0
        assert attempt.timestamp == "2026-01-12T12:00:00"

    def test_to_dict_from_dict_roundtrip(self):
        """Converting to dict and back should preserve all data"""
        original = QuestionAttempt(
            attempt_id="test_014",
            question_id="q_014",
            user_id=0,
            answer_given="C",
            is_correct=True,
            domain="S3",
            topic="Versioning",
            time_spent_seconds=25.5,
            timestamp="2026-01-12T13:00:00",
        )

        # Convert to dict and back
        data = original.to_dict()
        restored = QuestionAttempt.from_dict(data)

        # Verify all fields match
        assert restored.attempt_id == original.attempt_id
        assert restored.question_id == original.question_id
        assert restored.user_id == original.user_id
        assert restored.answer_given == original.answer_given
        assert restored.is_correct == original.is_correct
        assert restored.domain == original.domain
        assert restored.topic == original.topic
        assert restored.time_spent_seconds == original.time_spent_seconds
        assert restored.timestamp == original.timestamp


class TestQuestionAttemptEdgeCases:
    """Test edge cases and boundary conditions"""

    def test_zero_time_spent(self):
        """Should handle zero time spent"""
        attempt = QuestionAttempt(
            attempt_id="test_015",
            question_id="q_015",
            user_id=0,
            answer_given="D",
            is_correct=True,
            domain="Lambda",
            topic="Permissions",
            time_spent_seconds=0.0,
        )

        assert attempt.time_spent_seconds == 0.0

    def test_very_long_time_spent(self):
        """Should handle very long time spent (e.g., 1 hour)"""
        attempt = QuestionAttempt(
            attempt_id="test_016",
            question_id="q_016",
            user_id=0,
            answer_given="A",
            is_correct=False,
            domain="DynamoDB",
            topic="Performance",
            time_spent_seconds=3600.0,  # 1 hour
        )

        assert attempt.time_spent_seconds == 3600.0

    def test_empty_topic(self):
        """Should handle empty string topic"""
        attempt = QuestionAttempt(
            attempt_id="test_017",
            question_id="q_017",
            user_id=0,
            answer_given="B",
            is_correct=True,
            domain="S3",
            topic="",
        )

        assert attempt.topic == ""

    def test_special_characters_in_domain(self):
        """Should handle special characters in domain"""
        attempt = QuestionAttempt(
            attempt_id="test_018",
            question_id="q_018",
            user_id=0,
            answer_given="C",
            is_correct=True,
            domain="API Gateway",  # Space in domain
            topic="REST APIs",
        )

        assert attempt.domain == "API Gateway"
        assert attempt.matches_domain("API Gateway") is True
