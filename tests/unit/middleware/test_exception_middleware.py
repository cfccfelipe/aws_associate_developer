"""
Unit Tests for Exception Handling Middleware

Tests the middleware's ability to:
1. Convert domain exceptions to appropriate HTTP responses
2. Return correct status codes for different exception types
3. Include error details in response
4. Log errors appropriately
"""

import json
from unittest.mock import Mock, patch

import pytest
from django.http import HttpRequest, JsonResponse
from quiz.middleware import ExceptionHandlingMiddleware

from core.commons.exceptions import (
    ConfigurationError,
    DuplicateEntityError,
    EntityNotFoundError,
    InsufficientDataError,
    InvalidStateError,
    RepositoryError,
    ValidationError,
)


class TestExceptionHandlingMiddleware:
    """Tests for ExceptionHandlingMiddleware"""

    @pytest.fixture
    def mock_get_response(self):
        """Mock response handler"""
        return Mock()

    @pytest.fixture
    def middleware(self, mock_get_response):
        """Create middleware instance"""
        return ExceptionHandlingMiddleware(mock_get_response)

    @pytest.fixture
    def mock_request(self):
        """Create mock Django request"""
        request = HttpRequest()
        request.path = "/api/quiz/start"
        request.method = "POST"
        return request

    def test_middleware_passes_through_successful_response(self, middleware, mock_get_response, mock_request):
        """Middleware should pass through successful responses unchanged"""
        expected_response = Mock()
        mock_get_response.return_value = expected_response

        response = middleware(mock_request)

        assert response == expected_response
        mock_get_response.assert_called_once_with(mock_request)

    def test_entity_not_found_returns_404(self, middleware, mock_get_response, mock_request):
        """EntityNotFoundError should return 404 Not Found"""
        mock_get_response.side_effect = EntityNotFoundError("Question", "q123")

        response = middleware(mock_request)

        assert isinstance(response, JsonResponse)
        assert response.status_code == 404

        data = json.loads(response.content)
        assert data["error"]["type"] == "EntityNotFoundError"
        assert "Question" in data["error"]["message"]
        assert "q123" in data["error"]["message"]

    def test_validation_error_returns_400(self, middleware, mock_get_response, mock_request):
        """ValidationError should return 400 Bad Request"""
        mock_get_response.side_effect = ValidationError("count", 150, "Cannot exceed 100 questions per session")

        response = middleware(mock_request)

        assert isinstance(response, JsonResponse)
        assert response.status_code == 400

        data = json.loads(response.content)
        assert data["error"]["type"] == "ValidationError"
        assert "count" in data["error"]["message"]
        assert data["error"]["details"]["field"] == "count"
        assert data["error"]["details"]["invalid_value"] == 150

    def test_insufficient_data_error_returns_409(self, middleware, mock_get_response, mock_request):
        """InsufficientDataError should return 409 Conflict"""
        mock_get_response.side_effect = InsufficientDataError("create_quiz", required=20, actual=5)

        response = middleware(mock_request)

        assert isinstance(response, JsonResponse)
        assert response.status_code == 409

        data = json.loads(response.content)
        assert data["error"]["type"] == "InsufficientDataError"
        assert data["error"]["details"]["required"] == 20
        assert data["error"]["details"]["actual"] == 5

    def test_duplicate_entity_error_returns_409(self, middleware, mock_get_response, mock_request):
        """DuplicateEntityError should return 409 Conflict"""
        mock_get_response.side_effect = DuplicateEntityError("Question", "q123")

        response = middleware(mock_request)

        assert isinstance(response, JsonResponse)
        assert response.status_code == 409

        data = json.loads(response.content)
        assert data["error"]["type"] == "DuplicateEntityError"

    def test_invalid_state_error_returns_409(self, middleware, mock_get_response, mock_request):
        """InvalidStateError should return 409 Conflict"""
        mock_get_response.side_effect = InvalidStateError("QuizSession", "COMPLETED", "submit_answer")

        response = middleware(mock_request)

        assert isinstance(response, JsonResponse)
        assert response.status_code == 409

        data = json.loads(response.content)
        assert data["error"]["type"] == "InvalidStateError"
        assert data["error"]["details"]["current_state"] == "COMPLETED"

    def test_repository_error_returns_500(self, middleware, mock_get_response, mock_request):
        """RepositoryError should return 500 Internal Server Error"""
        mock_get_response.side_effect = RepositoryError("save_question", "Database connection lost")

        response = middleware(mock_request)

        assert isinstance(response, JsonResponse)
        assert response.status_code == 500

        data = json.loads(response.content)
        assert data["error"]["type"] == "RepositoryError"

    def test_configuration_error_returns_500(self, middleware, mock_get_response, mock_request):
        """ConfigurationError should return 500 Internal Server Error"""
        mock_get_response.side_effect = ConfigurationError("DATABASE_URL", "Not configured")

        response = middleware(mock_request)

        assert isinstance(response, JsonResponse)
        assert response.status_code == 500

        data = json.loads(response.content)
        assert data["error"]["type"] == "ConfigurationError"

    @patch("quiz.middleware.logger")
    def test_server_errors_are_logged_at_error_level(
        self, mock_logger, middleware, mock_get_response, mock_request
    ):
        """5xx errors should be logged at ERROR level"""
        mock_get_response.side_effect = RepositoryError("save_question", "Database connection lost")

        middleware(mock_request)

        mock_logger.error.assert_called_once()
        call_args = mock_logger.error.call_args
        assert "RepositoryError" in call_args[0][0]

    @patch("quiz.middleware.logger")
    def test_client_errors_are_logged_at_warning_level(
        self, mock_logger, middleware, mock_get_response, mock_request
    ):
        """4xx errors should be logged at WARNING level"""
        mock_get_response.side_effect = ValidationError("count", 150, "Too many questions")

        middleware(mock_request)

        mock_logger.warning.assert_called_once()
        call_args = mock_logger.warning.call_args
        assert "ValidationError" in call_args[0][0]

    def test_unexpected_exception_returns_500(self, middleware, mock_get_response, mock_request):
        """Unexpected exceptions should return 500 with generic message"""
        mock_get_response.side_effect = RuntimeError("Something broke")

        response = middleware(mock_request)

        assert isinstance(response, JsonResponse)
        assert response.status_code == 500

        data = json.loads(response.content)
        assert data["error"]["type"] == "InternalServerError"
        # Should not expose internal error details
        assert "Something broke" not in data["error"]["message"]
        assert "unexpected error" in data["error"]["message"].lower()

    @patch("quiz.middleware.logger")
    def test_unexpected_exceptions_are_logged(self, mock_logger, middleware, mock_get_response, mock_request):
        """Unexpected exceptions should be logged with full traceback"""
        mock_get_response.side_effect = RuntimeError("Something broke")

        middleware(mock_request)

        mock_logger.error.assert_called_once()
        call_args = mock_logger.error.call_args
        assert "Unexpected exception" in call_args[0][0]
        assert "RuntimeError" in call_args[0][0]

    def test_error_response_includes_details_dict(self, middleware, mock_get_response, mock_request):
        """Error responses should include details dictionary"""
        mock_get_response.side_effect = ValidationError(
            "answer_given",
            "X",
            "Must be A, B, C, or D",
            {"session_id": "sess123"},
        )

        response = middleware(mock_request)

        data = json.loads(response.content)
        assert "details" in data["error"]
        assert data["error"]["details"]["field"] == "answer_given"
        assert data["error"]["details"]["session_id"] == "sess123"

    def test_process_exception_hook_handles_domain_exceptions(self, middleware, mock_request):
        """process_exception() should handle domain exceptions"""
        exception = EntityNotFoundError("Question", "q123")

        response = middleware.process_exception(mock_request, exception)

        assert isinstance(response, JsonResponse)
        assert response.status_code == 404

    def test_process_exception_hook_returns_none_for_other_exceptions(self, middleware, mock_request):
        """process_exception() should return None for non-domain exceptions"""
        exception = ValueError("Some error")

        response = middleware.process_exception(mock_request, exception)

        assert response is None  # Let Django handle it
