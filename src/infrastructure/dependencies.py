"""Dependency Injection Container

Central place for managing service instances and their dependencies.
This follows the Dependency Injection pattern for better testability and flexibility.

Usage:
    from dependencies import get_quiz_service, get_stats_service

    quiz_service = get_quiz_service()
    result = quiz_service.start_quiz(request_dto)
"""

import os
from functools import lru_cache

from core.services.flashcard_service_impl import FlashcardServiceImpl
from core.services.quiz_service_impl import QuizServiceImpl
from core.services.stats_service_impl import StatsServiceImpl
from infrastructure.adapters.repositories.postgres_attempt_repository import (
    PostgreSQLQuestionAttemptRepository,
)
from infrastructure.adapters.repositories.postgres_flashcard_repository import (
    PostgreSQLFlashcardRepository,
)
from infrastructure.adapters.repositories.postgres_question_repository import (
    PostgreSQLQuestionRepository,
)
from infrastructure.adapters.repositories.postgres_session_repository import (
    PostgreSQLSessionRepository,
)
from infrastructure.database.database_session_manager import DatabaseSessionManager

# ============================================================================
# Repository Layer
# ============================================================================


@lru_cache
def get_database_session_manager() -> DatabaseSessionManager:
    """Get database session manager singleton"""
    return DatabaseSessionManager()


@lru_cache
def get_question_repository():
    """
    Get question repository based on environment.

    Uses PostgreSQL in production/development, JSON for testing.
    """
    repo_type = os.getenv("QUESTION_REPOSITORY", "postgres")

    if repo_type == "json":
        resources_path = os.getenv("RESOURCES_PATH", "resources")
        return JSONQuestionRepository(base_path=resources_path)
    else:
        # PostgreSQL repository (default)
        db_manager = get_database_session_manager()
        return PostgreSQLQuestionRepository(db_manager)


@lru_cache
def get_question_attempt_repository():
    """
    Get question attempt repository.

    Always uses PostgreSQL for persistence.
    """
    db_manager = get_database_session_manager()
    connection = db_manager.get_connection()
    return PostgreSQLQuestionAttemptRepository(connection)


@lru_cache
def get_flashcard_repository():
    """
    Get flashcard repository.

    Always uses PostgreSQL for persistence.
    """
    db_manager = get_database_session_manager()
    return PostgreSQLFlashcardRepository(db_manager)


@lru_cache
def get_session_repository():
    """
    Get quiz session repository.

    Always uses PostgreSQL for persistence.
    """
    db_manager = get_database_session_manager()
    return PostgreSQLSessionRepository(db_manager)


# ============================================================================
# Domain Service Layer
# ============================================================================


@lru_cache
def get_quiz_service() -> QuizServiceImpl:
    """Get quiz service with injected dependencies"""
    repository = get_question_repository()
    return QuizServiceImpl(repository)


@lru_cache
def get_flashcard_service() -> FlashcardServiceImpl:
    """Get flashcard service with injected dependencies"""
    flashcard_repo = get_flashcard_repository()
    question_repo = get_question_repository()
    return FlashcardServiceImpl(flashcard_repo, question_repo)


@lru_cache
def get_stats_service() -> StatsServiceImpl:
    """Get statistics service with injected dependencies"""
    repository = get_question_repository()
    flashcard_service = get_flashcard_service()
    attempt_repository = get_question_attempt_repository()
    return StatsServiceImpl(repository, flashcard_service, attempt_repository)


# ============================================================================
# Testing Support
# ============================================================================


def reset_dependencies():
    """
    Clear all cached dependencies.

    Useful for testing to ensure fresh instances.
    """
    get_database_session_manager.cache_clear()
    get_question_repository.cache_clear()
    get_question_attempt_repository.cache_clear()
    get_flashcard_repository.cache_clear()
    get_session_repository.cache_clear()
    get_quiz_service.cache_clear()
    get_flashcard_service.cache_clear()
    get_stats_service.cache_clear()


def inject_test_repository(repository):
    """
    Inject a test repository for unit testing.

    Args:
        repository: Mock or test repository instance

    Usage:
        mock_repo = Mock(spec=QuestionRepository)
        inject_test_repository(mock_repo)
        service = get_quiz_service()  # Will use mock_repo
    """
    reset_dependencies()

    # Override get_question_repository to return test instance
    @lru_cache
    def _test_repo():
        return repository

    globals()["get_question_repository"] = _test_repo


# ============================================================================
# Application Service Layer (Use Cases)
# ============================================================================


def get_quiz_application_service():
    """
    Get quiz application service (use case orchestrator).

    Application services are in src/application/quiz/services/
    They coordinate domain services and handle DTOs.
    """
    from application.quiz.services.quiz_service import QuizApplicationService

    return QuizApplicationService()


def get_stats_application_service():
    """
    Get statistics application service.

    Handles dashboard and stats API endpoints.
    """
    from application.quiz.services.quiz_service import QuizStatisticsService

    return QuizStatisticsService()
