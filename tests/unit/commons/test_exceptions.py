"""
Unit Tests for Custom Exceptions (Phase 9 - T073)

Tests domain-specific exceptions for proper error handling and messaging.
"""

import pytest

from src.core.commons.exceptions import (
    ConfigurationError,
    DuplicateEntityError,
    EntityNotFoundError,
    InsufficientDataError,
    InvalidStateError,
    LearningSystemException,
    RepositoryError,
    ValidationError,
)


class TestLearningSystemException:
    """Tests for base exception class"""

    def test_exception_with_message_only(self):
        """Base exception should store message"""
        error = LearningSystemException("Something went wrong")
        assert str(error) == "Something went wrong"
        assert error.message == "Something went wrong"
        assert error.details == {}

    def test_exception_with_details(self):
        """Base exception should include details in string representation"""
        error = LearningSystemException("Error occurred", {"user_id": 123, "action": "save"})
        error_str = str(error)
        assert "Error occurred" in error_str
        assert "user_id=123" in error_str
        assert "action=save" in error_str


class TestEntityNotFoundError:
    """Tests for entity not found exception"""

    def test_entity_not_found_with_string_id(self):
        """Should format message with entity type and ID"""
        error = EntityNotFoundError("Question", "dev_001")
        assert "Question" in str(error)
        assert "dev_001" in str(error)
        assert "not found" in str(error)
        assert error.entity_type == "Question"
        assert error.entity_id == "dev_001"

    def test_entity_not_found_with_numeric_id(self):
        """Should handle numeric entity IDs"""
        error = EntityNotFoundError("QuizSession", 456)
        assert "QuizSession" in str(error)
        assert "456" in str(error)
        assert error.entity_id == 456

    def test_entity_not_found_with_details(self):
        """Should include additional details"""
        error = EntityNotFoundError("FlashCard", "fc_123", {"user_id": 789})
        assert "FlashCard" in str(error)
        assert "fc_123" in str(error)
        assert error.details["user_id"] == 789


class TestValidationError:
    """Tests for validation error exception"""

    def test_validation_error_basic(self):
        """Should format validation error with field and reason"""
        error = ValidationError("answer", "X", "Must be A, B, C, or D")
        assert "answer" in str(error)
        assert "Must be A, B, C, or D" in str(error)
        assert error.field == "answer"
        assert error.value == "X"
        assert error.reason == "Must be A, B, C, or D"

    def test_validation_error_with_numeric_value(self):
        """Should handle numeric values"""
        error = ValidationError("threshold", 150, "Must be between 0 and 100")
        assert "threshold" in str(error)
        assert error.value == 150
        assert "0 and 100" in error.reason

    def test_validation_error_stores_invalid_value_in_details(self):
        """Should store invalid value in details"""
        error = ValidationError("difficulty", "super_hard", "Invalid difficulty level")
        assert error.details["field"] == "difficulty"
        assert error.details["invalid_value"] == "super_hard"


class TestInsufficientDataError:
    """Tests for insufficient data exception"""

    def test_insufficient_data_basic(self):
        """Should format message with operation and counts"""
        error = InsufficientDataError("calculate_statistics", 10, 3)
        error_str = str(error)
        assert "calculate_statistics" in error_str
        assert "requires 10" in error_str
        assert "only 3" in error_str
        assert error.operation == "calculate_statistics"
        assert error.required == 10
        assert error.actual == 3

    def test_insufficient_data_zero_actual(self):
        """Should handle zero actual data"""
        error = InsufficientDataError("identify_weak_topics", 5, 0)
        assert error.required == 5
        assert error.actual == 0
        assert "0" in str(error)

    def test_insufficient_data_stores_counts_in_details(self):
        """Should store operation details"""
        error = InsufficientDataError("spaced_repetition", 1, 0)
        assert error.details["operation"] == "spaced_repetition"
        assert error.details["required"] == 1
        assert error.details["actual"] == 0


class TestDuplicateEntityError:
    """Tests for duplicate entity exception"""

    def test_duplicate_entity_basic(self):
        """Should format message for duplicate entity"""
        error = DuplicateEntityError("Question", "sec_042")
        assert "Question" in str(error)
        assert "sec_042" in str(error)
        assert "already exists" in str(error)
        assert error.entity_type == "Question"
        assert error.entity_id == "sec_042"

    def test_duplicate_entity_with_numeric_id(self):
        """Should handle numeric IDs"""
        error = DuplicateEntityError("QuestionAttempt", 999)
        assert error.entity_id == 999
        assert "999" in str(error)


class TestInvalidStateError:
    """Tests for invalid state exception"""

    def test_invalid_state_basic(self):
        """Should format message with state and operation"""
        error = InvalidStateError("QuizSession", "COMPLETED", "submit_answer")
        error_str = str(error)
        assert "QuizSession" in error_str
        assert "COMPLETED" in error_str
        assert "submit_answer" in error_str
        assert error.entity_type == "QuizSession"
        assert error.current_state == "COMPLETED"
        assert error.attempted_operation == "submit_answer"

    def test_invalid_state_stores_all_fields_in_details(self):
        """Should store state information in details"""
        error = InvalidStateError("QuizSession", "ABANDONED", "complete")
        assert error.details["entity_type"] == "QuizSession"
        assert error.details["current_state"] == "ABANDONED"
        assert error.details["attempted_operation"] == "complete"


class TestRepositoryError:
    """Tests for repository error exception"""

    def test_repository_error_basic(self):
        """Should format message with operation and reason"""
        error = RepositoryError("save_question", "Database connection failed")
        error_str = str(error)
        assert "save_question" in error_str
        assert "Database connection failed" in error_str
        assert error.operation == "save_question"
        assert error.reason == "Database connection failed"

    def test_repository_error_with_query_failure(self):
        """Should handle query execution errors"""
        error = RepositoryError("execute_query", "Syntax error near WHERE clause")
        assert "execute_query" in str(error)
        assert "Syntax error" in error.reason


class TestConfigurationError:
    """Tests for configuration error exception"""

    def test_configuration_error_basic(self):
        """Should format message with config key and reason"""
        error = ConfigurationError("DATABASE_URL", "Environment variable not set")
        error_str = str(error)
        assert "DATABASE_URL" in error_str
        assert "Environment variable not set" in error_str
        assert error.config_key == "DATABASE_URL"
        assert error.reason == "Environment variable not set"

    def test_configuration_error_invalid_value(self):
        """Should handle invalid configuration values"""
        error = ConfigurationError("MAX_RETRIES", "Must be positive integer")
        assert "MAX_RETRIES" in str(error)
        assert "positive integer" in error.reason


class TestExceptionHierarchy:
    """Tests for exception inheritance"""

    def test_all_custom_exceptions_inherit_from_base(self):
        """All custom exceptions should inherit from LearningSystemException"""
        exceptions = [
            EntityNotFoundError("Test", "123"),
            ValidationError("field", "value", "reason"),
            InsufficientDataError("op", 5, 2),
            DuplicateEntityError("Test", "123"),
            InvalidStateError("Test", "state", "op"),
            RepositoryError("op", "reason"),
            ConfigurationError("key", "reason"),
        ]

        for exc in exceptions:
            assert isinstance(exc, LearningSystemException)
            assert isinstance(exc, Exception)

    def test_exceptions_can_be_raised_and_caught(self):
        """Exceptions should be raisable and catchable"""
        with pytest.raises(EntityNotFoundError) as exc_info:
            raise EntityNotFoundError("Question", "test_123")

        assert exc_info.value.entity_id == "test_123"

    def test_catch_specific_exception(self):
        """Should be able to catch specific exception type"""
        try:
            raise ValidationError("field", "bad_value", "Invalid format")
        except ValidationError as e:
            assert e.field == "field"
            assert e.value == "bad_value"
        except Exception:
            pytest.fail("Should have caught ValidationError specifically")

    def test_catch_base_exception(self):
        """Should be able to catch any custom exception as base type"""
        exceptions_to_test = [
            EntityNotFoundError("Test", "1"),
            ValidationError("f", "v", "r"),
            InsufficientDataError("op", 1, 0),
        ]

        for exc in exceptions_to_test:
            try:
                raise exc
            except LearningSystemException as caught:
                assert caught.message  # All should have message
            except Exception:
                pytest.fail(f"Should have caught {type(exc).__name__} as LearningSystemException")
