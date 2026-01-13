"""
Exception Handling Middleware for Quiz Application

Converts core domain exceptions into appropriate HTTP responses.
Ensures clients receive consistent error format.

Exception → HTTP Status Mapping:
- EntityNotFoundError → 404 Not Found
- ValidationError → 400 Bad Request
- InsufficientDataError → 409 Conflict
- DuplicateEntityError → 409 Conflict
- InvalidStateError → 409 Conflict
- RepositoryError → 500 Internal Server Error
- ConfigurationError → 500 Internal Server Error
"""

import logging

from django.http import JsonResponse

from core.commons.exceptions import (
    ConfigurationError,
    DuplicateEntityError,
    EntityNotFoundError,
    InsufficientDataError,
    InvalidStateError,
    LearningSystemException,
    RepositoryError,
    ValidationError,
)

logger = logging.getLogger(__name__)


class ExceptionHandlingMiddleware:
    """Middleware to convert domain exceptions to HTTP responses"""

    def __init__(self, get_response):
        """Initialize middleware with response handler"""
        self.get_response = get_response

    def __call__(self, request):
        """Process request and handle exceptions"""
        try:
            response = self.get_response(request)
            return response
        except LearningSystemException as exc:
            return self._handle_domain_exception(exc, request)
        except Exception as exc:
            return self._handle_unexpected_exception(exc, request)

    def _handle_domain_exception(self, exc, request):
        """Convert domain exception to appropriate HTTP response"""
        # Map exception type to HTTP status code
        status_map = {
            EntityNotFoundError: 404,
            ValidationError: 400,
            InsufficientDataError: 409,
            DuplicateEntityError: 409,
            InvalidStateError: 409,
            RepositoryError: 500,
            ConfigurationError: 500,
        }

        status_code = status_map.get(type(exc), 500)

        # Build error response
        error_response = {
            "error": {
                "type": type(exc).__name__,
                "message": exc.message,
                "details": exc.details,
            }
        }

        # Log server errors (5xx)
        if status_code >= 500:
            logger.error(
                f"{type(exc).__name__}: {exc.message}",
                extra={
                    "path": request.path,
                    "method": request.method,
                    "details": exc.details,
                },
                exc_info=exc,
            )
        else:
            # Log client errors (4xx) at warning level
            logger.warning(
                f"{type(exc).__name__}: {exc.message}",
                extra={
                    "path": request.path,
                    "method": request.method,
                    "details": exc.details,
                },
            )

        return JsonResponse(error_response, status=status_code)

    def _handle_unexpected_exception(self, exc, request):
        """Handle unexpected exceptions (non-domain exceptions)"""
        logger.error(
            f"Unexpected exception: {type(exc).__name__}: {str(exc)}",
            extra={
                "path": request.path,
                "method": request.method,
            },
            exc_info=exc,
        )

        # Return generic 500 error (don't expose internal details)
        error_response = {
            "error": {
                "type": "InternalServerError",
                "message": "An unexpected error occurred. Please try again later.",
                "details": {},
            }
        }

        return JsonResponse(error_response, status=500)

    def process_exception(self, request, exception):
        """
        Django middleware hook for exception processing

        This is called by Django when a view raises an exception.
        Returns None to allow other exception handlers to run,
        or returns a response to short-circuit further processing.
        """
        if isinstance(exception, LearningSystemException):
            return self._handle_domain_exception(exception, request)
        return None  # Let Django's default handler deal with it
