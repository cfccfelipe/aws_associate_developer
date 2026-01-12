"""Repository implementations for data access"""

from .json_question_repository import JSONQuestionRepository
from .postgres_question_repository import PostgreSQLQuestionRepository

__all__ = ["JSONQuestionRepository", "PostgreSQLQuestionRepository"]
