"""
Custom Exceptions for AWS Exam Learning System

Domain-specific exceptions for better error handling and debugging.
These exceptions provide clear, actionable error messages for common failure scenarios.
"""


class LearningSystemException(Exception):  # noqa: N818
    """Base exception for all learning system errors"""

    def __init__(self, message: str, details: dict | None = None):
        super().__init__(message)
        self.message = message
        self.details = details or {}

    def __str__(self):
        if self.details:
            details_str = ", ".join(f"{k}={v}" for k, v in self.details.items())
            return f"{self.message} ({details_str})"
        return self.message


class EntityNotFoundError(LearningSystemException):
    """
    Raised when a requested entity does not exist in the repository

    Examples:
        - Question with ID not found
        - Quiz session not found
        - User stats not found
        - Flashcard not found
    """

    def __init__(self, entity_type: str, entity_id: str | int, details: dict | None = None):
        message = f"{entity_type} with ID '{entity_id}' not found"
        super().__init__(message, details)
        self.entity_type = entity_type
        self.entity_id = entity_id


class ValidationError(LearningSystemException):
    """
    Raised when input validation fails

    Examples:
        - Invalid answer format (not A, B, C, D)
        - Invalid difficulty level
        - Invalid quiz session status transition
        - Missing required fields
        - Out of range values (negative attempts, invalid percentages)
    """

    def __init__(self, field: str, value: any, reason: str, details: dict | None = None):
        message = f"Validation failed for field '{field}': {reason}"
        details = details or {}
        details["field"] = field
        details["invalid_value"] = value
        super().__init__(message, details)
        self.field = field
        self.value = value
        self.reason = reason


class InsufficientDataError(LearningSystemException):
    """
    Raised when insufficient data exists to perform an operation

    Examples:
        - Calculating statistics with too few attempts (< minimum threshold)
        - Identifying weak topics without enough attempts
        - Spaced repetition with no history
        - Progress trends with no completed sessions
    """

    def __init__(self, operation: str, required: int, actual: int, details: dict | None = None):
        message = f"Insufficient data for '{operation}': requires {required}, but only {actual} available"
        details = details or {}
        details["operation"] = operation
        details["required"] = required
        details["actual"] = actual
        super().__init__(message, details)
        self.operation = operation
        self.required = required
        self.actual = actual


class DuplicateEntityError(LearningSystemException):
    """
    Raised when attempting to create an entity that already exists

    Examples:
        - Question with duplicate ID
        - Duplicate answer submission for same question in session
        - Duplicate flashcard for same question
    """

    def __init__(self, entity_type: str, entity_id: str | int, details: dict | None = None):
        message = f"{entity_type} with ID '{entity_id}' already exists"
        super().__init__(message, details)
        self.entity_type = entity_type
        self.entity_id = entity_id


class InvalidStateError(LearningSystemException):
    """
    Raised when an operation is attempted on an entity in an invalid state

    Examples:
        - Submitting answer to already completed session
        - Completing an already abandoned session
        - Modifying immutable entity after creation
    """

    def __init__(
        self, entity_type: str, current_state: str, attempted_operation: str, details: dict | None = None
    ):
        message = f"Cannot perform '{attempted_operation}' on {entity_type} in state '{current_state}'"
        details = details or {}
        details["entity_type"] = entity_type
        details["current_state"] = current_state
        details["attempted_operation"] = attempted_operation
        super().__init__(message, details)
        self.entity_type = entity_type
        self.current_state = current_state
        self.attempted_operation = attempted_operation


class RepositoryError(LearningSystemException):
    """
    Raised when database/repository operations fail

    Examples:
        - Database connection failure
        - Query execution error
        - Transaction rollback
        - Constraint violation
    """

    def __init__(self, operation: str, reason: str, details: dict | None = None):
        message = f"Repository operation '{operation}' failed: {reason}"
        super().__init__(message, details)
        self.operation = operation
        self.reason = reason


class ConfigurationError(LearningSystemException):
    """
    Raised when system configuration is invalid or missing

    Examples:
        - Missing environment variables
        - Invalid database connection string
        - Missing required configuration files
    """

    def __init__(self, config_key: str, reason: str, details: dict | None = None):
        message = f"Configuration error for '{config_key}': {reason}"
        super().__init__(message, details)
        self.config_key = config_key
        self.reason = reason
