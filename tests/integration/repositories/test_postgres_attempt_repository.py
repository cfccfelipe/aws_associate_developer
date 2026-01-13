"""Integration Tests for PostgreSQL QuestionAttempt Repository

Tests the actual PostgreSQL database operations for question attempts.
Uses real database connection from conftest.py fixtures.

Constitutional Principle: TDD - Tests written BEFORE implementation
"""

from datetime import datetime, timedelta

import pytest

from src.core.domains.question_attempt import QuestionAttempt
from src.infrastructure.adapters.repositories.postgres_attempt_repository import (
    PostgreSQLQuestionAttemptRepository,
)


@pytest.mark.integration
class TestRecordAttempt:
    """Test CREATE operations for question attempts"""

    def test_record_single_attempt(self, db_connection, clean_database):
        """Should record a single attempt and return with all fields"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)
        attempt = QuestionAttempt(
            attempt_id="test_001",
            question_id="q_001",
            user_id=1,
            answer_given="A",
            is_correct=True,
            domain="Lambda",
            topic="Triggers",
            time_spent_seconds=45.5,
        )

        # When
        result = repo.record_attempt(attempt)

        # Then
        assert result.attempt_id == "test_001"
        assert result.question_id == "q_001"
        assert result.user_id == 1
        assert result.is_correct is True
        assert result.domain == "Lambda"
        assert result.topic == "Triggers"
        assert result.time_spent_seconds == 45.5
        assert result.timestamp is not None

    def test_record_attempt_duplicate_id_raises_error(self, db_connection, clean_database):
        """Should raise ValueError when attempt_id already exists"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)
        attempt1 = QuestionAttempt(
            attempt_id="duplicate_001",
            question_id="q_001",
            user_id=1,
            answer_given="A",
            is_correct=True,
            domain="Lambda",
            topic="Triggers",
        )
        repo.record_attempt(attempt1)

        # Attempt to record same ID again
        attempt2 = QuestionAttempt(
            attempt_id="duplicate_001",  # Same ID
            question_id="q_002",
            user_id=1,
            answer_given="B",
            is_correct=False,
            domain="S3",
            topic="Buckets",
        )

        # Then
        with pytest.raises(ValueError, match="attempt_id already exists"):
            repo.record_attempt(attempt2)

    def test_record_multiple_attempts_bulk(self, db_connection, clean_database):
        """Should record multiple attempts in bulk operation"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)
        attempts = [
            QuestionAttempt(
                attempt_id=f"bulk_{i}",
                question_id=f"q_{i}",
                user_id=1,
                answer_given="A",
                is_correct=(i % 2 == 0),  # Alternate correct/incorrect
                domain="Lambda",
                topic="Triggers",
            )
            for i in range(5)
        ]

        # When
        count = repo.record_attempts(attempts)

        # Then
        assert count == 5


@pytest.mark.integration
class TestGetAttempts:
    """Test READ operations for question attempts"""

    def test_get_by_id_found(self, db_connection, clean_database):
        """Should retrieve attempt by ID"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)
        attempt = QuestionAttempt(
            attempt_id="find_me",
            question_id="q_001",
            user_id=1,
            answer_given="A",
            is_correct=True,
            domain="Lambda",
            topic="Triggers",
        )
        repo.record_attempt(attempt)

        # When
        found = repo.get_by_id("find_me")

        # Then
        assert found is not None
        assert found.attempt_id == "find_me"
        assert found.question_id == "q_001"
        assert found.domain == "Lambda"

    def test_get_by_id_not_found(self, db_connection, clean_database):
        """Should return None when attempt not found"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # When
        found = repo.get_by_id("non_existent")

        # Then
        assert found is None

    def test_get_by_user(self, db_connection, clean_database):
        """Should retrieve all attempts for a user"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # User 1: 3 attempts
        for i in range(3):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"user1_{i}",
                    question_id=f"q_{i}",
                    user_id=1,
                    answer_given="A",
                    is_correct=True,
                    domain="Lambda",
                    topic="Triggers",
                )
            )

        # User 2: 2 attempts
        for i in range(2):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"user2_{i}",
                    question_id=f"q_{i}",
                    user_id=2,
                    answer_given="B",
                    is_correct=False,
                    domain="S3",
                    topic="Buckets",
                )
            )

        # When
        user1_attempts = repo.get_by_user(user_id=1)

        # Then
        assert len(user1_attempts) == 3
        assert all(a.user_id == 1 for a in user1_attempts)

    def test_get_by_user_with_pagination(self, db_connection, clean_database):
        """Should support pagination with limit and offset"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # Create 10 attempts
        for i in range(10):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"page_{i}",
                    question_id=f"q_{i}",
                    user_id=1,
                    answer_given="A",
                    is_correct=True,
                    domain="Lambda",
                    topic="Triggers",
                )
            )

        # When
        first_page = repo.get_by_user(user_id=1, limit=5, offset=0)
        second_page = repo.get_by_user(user_id=1, limit=5, offset=5)

        # Then
        assert len(first_page) == 5
        assert len(second_page) == 5

    def test_get_by_question(self, db_connection, clean_database):
        """Should retrieve all attempts for a specific question"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # Question q_target: 3 attempts by different users
        for i in range(3):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"attempt_{i}",
                    question_id="q_target",
                    user_id=i + 1,
                    answer_given="A",
                    is_correct=True,
                    domain="Lambda",
                    topic="Triggers",
                )
            )

        # Different question
        repo.record_attempt(
            QuestionAttempt(
                attempt_id="other",
                question_id="q_other",
                user_id=1,
                answer_given="B",
                is_correct=False,
                domain="S3",
                topic="Buckets",
            )
        )

        # When
        question_attempts = repo.get_by_question("q_target")

        # Then
        assert len(question_attempts) == 3
        assert all(a.question_id == "q_target" for a in question_attempts)

    def test_get_by_domain(self, db_connection, clean_database):
        """Should retrieve attempts filtered by domain"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # Lambda domain: 3 attempts
        for i in range(3):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"lambda_{i}",
                    question_id=f"q_{i}",
                    user_id=1,
                    answer_given="A",
                    is_correct=True,
                    domain="Lambda",
                    topic="Triggers",
                )
            )

        # S3 domain: 2 attempts
        for i in range(2):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"s3_{i}",
                    question_id=f"q_{i}",
                    user_id=1,
                    answer_given="B",
                    is_correct=False,
                    domain="S3",
                    topic="Buckets",
                )
            )

        # When
        lambda_attempts = repo.get_by_domain(user_id=1, domain="Lambda")

        # Then
        assert len(lambda_attempts) == 3
        assert all(a.domain == "Lambda" for a in lambda_attempts)

    def test_get_by_topic(self, db_connection, clean_database):
        """Should retrieve attempts filtered by topic"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # Triggers topic: 2 attempts
        for i in range(2):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"triggers_{i}",
                    question_id=f"q_{i}",
                    user_id=1,
                    answer_given="A",
                    is_correct=True,
                    domain="Lambda",
                    topic="Triggers",
                )
            )

        # Layers topic: 1 attempt
        repo.record_attempt(
            QuestionAttempt(
                attempt_id="layers_1",
                question_id="q_3",
                user_id=1,
                answer_given="B",
                is_correct=False,
                domain="Lambda",
                topic="Layers",
            )
        )

        # When
        triggers_attempts = repo.get_by_topic(user_id=1, topic="Triggers")

        # Then
        assert len(triggers_attempts) == 2
        assert all(a.topic == "Triggers" for a in triggers_attempts)


@pytest.mark.integration
class TestQueryAttempts:
    """Test QUERY operations for question attempts"""

    def test_get_recent_attempts(self, db_connection, clean_database):
        """Should retrieve attempts from last N days"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # Recent attempt (today)
        recent = QuestionAttempt(
            attempt_id="recent_1",
            question_id="q_001",
            user_id=1,
            answer_given="A",
            is_correct=True,
            domain="Lambda",
            topic="Triggers",
            timestamp=datetime.now().isoformat(),
        )
        repo.record_attempt(recent)

        # Old attempt (10 days ago) - manually insert to set old timestamp
        old_timestamp = (datetime.now() - timedelta(days=10)).isoformat()
        old = QuestionAttempt(
            attempt_id="old_1",
            question_id="q_002",
            user_id=1,
            answer_given="B",
            is_correct=False,
            domain="S3",
            topic="Buckets",
            timestamp=old_timestamp,
        )
        repo.record_attempt(old)

        # When
        recent_attempts = repo.get_recent_attempts(user_id=1, days=7)

        # Then
        assert len(recent_attempts) == 1
        assert recent_attempts[0].attempt_id == "recent_1"

    def test_get_incorrect_attempts(self, db_connection, clean_database):
        """Should retrieve only incorrect attempts"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # 2 correct, 3 incorrect
        for i in range(2):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"correct_{i}",
                    question_id=f"q_{i}",
                    user_id=1,
                    answer_given="A",
                    is_correct=True,
                    domain="Lambda",
                    topic="Triggers",
                )
            )

        for i in range(3):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"incorrect_{i}",
                    question_id=f"q_{i + 2}",
                    user_id=1,
                    answer_given="B",
                    is_correct=False,
                    domain="S3",
                    topic="Buckets",
                )
            )

        # When
        incorrect = repo.get_incorrect_attempts(user_id=1)

        # Then
        assert len(incorrect) == 3
        assert all(a.is_correct is False for a in incorrect)

    def test_get_correct_attempts(self, db_connection, clean_database):
        """Should retrieve only correct attempts"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # 3 correct, 2 incorrect
        for i in range(3):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"correct_{i}",
                    question_id=f"q_{i}",
                    user_id=1,
                    answer_given="A",
                    is_correct=True,
                    domain="Lambda",
                    topic="Triggers",
                )
            )

        for i in range(2):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"incorrect_{i}",
                    question_id=f"q_{i + 3}",
                    user_id=1,
                    answer_given="B",
                    is_correct=False,
                    domain="S3",
                    topic="Buckets",
                )
            )

        # When
        correct = repo.get_correct_attempts(user_id=1)

        # Then
        assert len(correct) == 3
        assert all(a.is_correct is True for a in correct)


@pytest.mark.integration
class TestCountOperations:
    """Test COUNT operations for question attempts"""

    def test_count_all_attempts(self, db_connection, clean_database):
        """Should count all attempts for user"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        for i in range(5):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"attempt_{i}",
                    question_id=f"q_{i}",
                    user_id=1,
                    answer_given="A",
                    is_correct=True,
                    domain="Lambda",
                    topic="Triggers",
                )
            )

        # When
        count = repo.count_attempts(user_id=1)

        # Then
        assert count == 5

    def test_count_attempts_by_domain(self, db_connection, clean_database):
        """Should count attempts filtered by domain"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # Lambda: 3 attempts
        for i in range(3):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"lambda_{i}",
                    question_id=f"q_{i}",
                    user_id=1,
                    answer_given="A",
                    is_correct=True,
                    domain="Lambda",
                    topic="Triggers",
                )
            )

        # S3: 2 attempts
        for i in range(2):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"s3_{i}",
                    question_id=f"q_{i + 3}",
                    user_id=1,
                    answer_given="B",
                    is_correct=False,
                    domain="S3",
                    topic="Buckets",
                )
            )

        # When
        lambda_count = repo.count_attempts(user_id=1, domain="Lambda")

        # Then
        assert lambda_count == 3

    def test_count_attempts_by_topic(self, db_connection, clean_database):
        """Should count attempts filtered by topic"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # Triggers: 2 attempts
        for i in range(2):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"triggers_{i}",
                    question_id=f"q_{i}",
                    user_id=1,
                    answer_given="A",
                    is_correct=True,
                    domain="Lambda",
                    topic="Triggers",
                )
            )

        # Layers: 1 attempt
        repo.record_attempt(
            QuestionAttempt(
                attempt_id="layers_1",
                question_id="q_3",
                user_id=1,
                answer_given="B",
                is_correct=False,
                domain="Lambda",
                topic="Layers",
            )
        )

        # When
        triggers_count = repo.count_attempts(user_id=1, topic="Triggers")

        # Then
        assert triggers_count == 2

    def test_count_correct_attempts(self, db_connection, clean_database):
        """Should count only correct attempts"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # 3 correct
        for i in range(3):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"correct_{i}",
                    question_id=f"q_{i}",
                    user_id=1,
                    answer_given="A",
                    is_correct=True,
                    domain="Lambda",
                    topic="Triggers",
                )
            )

        # 2 incorrect
        for i in range(2):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"incorrect_{i}",
                    question_id=f"q_{i + 3}",
                    user_id=1,
                    answer_given="B",
                    is_correct=False,
                    domain="Lambda",
                    topic="Triggers",
                )
            )

        # When
        correct_count = repo.count_correct(user_id=1, domain="Lambda")

        # Then
        assert correct_count == 3


@pytest.mark.integration
class TestStatsOperations:
    """Test STATS operations for question attempts"""

    def test_get_accuracy_by_domain(self, db_connection, clean_database):
        """Should calculate accuracy percentage by domain"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # Lambda: 8/10 correct (80%)
        for i in range(10):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"lambda_{i}",
                    question_id=f"q_{i}",
                    user_id=1,
                    answer_given="A",
                    is_correct=(i < 8),  # First 8 correct
                    domain="Lambda",
                    topic="Triggers",
                )
            )

        # S3: 5/10 correct (50%)
        for i in range(10):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"s3_{i}",
                    question_id=f"q_{i + 10}",
                    user_id=1,
                    answer_given="B",
                    is_correct=(i < 5),  # First 5 correct
                    domain="S3",
                    topic="Buckets",
                )
            )

        # When
        accuracy = repo.get_accuracy_by_domain(user_id=1)

        # Then
        assert "Lambda" in accuracy
        assert accuracy["Lambda"]["total"] == 10
        assert accuracy["Lambda"]["correct"] == 8
        assert accuracy["Lambda"]["accuracy"] == 80.0

        assert "S3" in accuracy
        assert accuracy["S3"]["total"] == 10
        assert accuracy["S3"]["correct"] == 5
        assert accuracy["S3"]["accuracy"] == 50.0

    def test_get_accuracy_by_topic(self, db_connection, clean_database):
        """Should calculate accuracy percentage by topic"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # Triggers: 6/10 correct (60%)
        for i in range(10):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"triggers_{i}",
                    question_id=f"q_{i}",
                    user_id=1,
                    answer_given="A",
                    is_correct=(i < 6),
                    domain="Lambda",
                    topic="Triggers",
                )
            )

        # When
        accuracy = repo.get_accuracy_by_topic(user_id=1)

        # Then
        assert "Triggers" in accuracy
        assert accuracy["Triggers"]["total"] == 10
        assert accuracy["Triggers"]["correct"] == 6
        assert accuracy["Triggers"]["accuracy"] == 60.0

    def test_get_domains_with_attempts(self, db_connection, clean_database):
        """Should list all domains where user has attempts"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        repo.record_attempt(
            QuestionAttempt(
                attempt_id="lambda_1",
                question_id="q_001",
                user_id=1,
                answer_given="A",
                is_correct=True,
                domain="Lambda",
                topic="Triggers",
            )
        )

        repo.record_attempt(
            QuestionAttempt(
                attempt_id="s3_1",
                question_id="q_002",
                user_id=1,
                answer_given="B",
                is_correct=False,
                domain="S3",
                topic="Buckets",
            )
        )

        repo.record_attempt(
            QuestionAttempt(
                attempt_id="dynamo_1",
                question_id="q_003",
                user_id=1,
                answer_given="C",
                is_correct=True,
                domain="DynamoDB",
                topic="Tables",
            )
        )

        # When
        domains = repo.get_domains_with_attempts(user_id=1)

        # Then
        assert len(domains) == 3
        assert "Lambda" in domains
        assert "S3" in domains
        assert "DynamoDB" in domains

    def test_get_topics_with_attempts(self, db_connection, clean_database):
        """Should list all topics where user has attempts"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        repo.record_attempt(
            QuestionAttempt(
                attempt_id="triggers_1",
                question_id="q_001",
                user_id=1,
                answer_given="A",
                is_correct=True,
                domain="Lambda",
                topic="Triggers",
            )
        )

        repo.record_attempt(
            QuestionAttempt(
                attempt_id="buckets_1",
                question_id="q_002",
                user_id=1,
                answer_given="B",
                is_correct=False,
                domain="S3",
                topic="Buckets",
            )
        )

        repo.record_attempt(
            QuestionAttempt(
                attempt_id="layers_1",
                question_id="q_003",
                user_id=1,
                answer_given="C",
                is_correct=True,
                domain="Lambda",
                topic="Layers",
            )
        )

        # When
        topics = repo.get_topics_with_attempts(user_id=1)

        # Then
        assert len(topics) == 3
        assert "Triggers" in topics
        assert "Buckets" in topics
        assert "Layers" in topics


@pytest.mark.integration
class TestDeleteOperations:
    """Test DELETE operations for question attempts"""

    def test_delete_attempt_by_id(self, db_connection, clean_database):
        """Should delete specific attempt"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)
        attempt = QuestionAttempt(
            attempt_id="delete_me",
            question_id="q_001",
            user_id=1,
            answer_given="A",
            is_correct=True,
            domain="Lambda",
            topic="Triggers",
        )
        repo.record_attempt(attempt)

        # When
        deleted = repo.delete_attempt("delete_me")

        # Then
        assert deleted is True
        assert repo.get_by_id("delete_me") is None

    def test_delete_attempt_not_found(self, db_connection, clean_database):
        """Should return False when deleting non-existent attempt"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # When
        deleted = repo.delete_attempt("non_existent")

        # Then
        assert deleted is False

    def test_delete_user_attempts(self, db_connection, clean_database):
        """Should delete all attempts for a user"""
        # Given
        repo = PostgreSQLQuestionAttemptRepository(db_connection)

        # User 1: 3 attempts
        for i in range(3):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"user1_{i}",
                    question_id=f"q_{i}",
                    user_id=1,
                    answer_given="A",
                    is_correct=True,
                    domain="Lambda",
                    topic="Triggers",
                )
            )

        # User 2: 2 attempts
        for i in range(2):
            repo.record_attempt(
                QuestionAttempt(
                    attempt_id=f"user2_{i}",
                    question_id=f"q_{i}",
                    user_id=2,
                    answer_given="B",
                    is_correct=False,
                    domain="S3",
                    topic="Buckets",
                )
            )

        # When
        deleted_count = repo.delete_user_attempts(user_id=1)

        # Then
        assert deleted_count == 3
        assert len(repo.get_by_user(user_id=1)) == 0
        assert len(repo.get_by_user(user_id=2)) == 2  # User 2 unaffected
