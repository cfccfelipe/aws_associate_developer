"""
Adapters (Infrastructure Layer)

Infrastructure implementations that connect to external systems.
Only repositories belong here - services are in src/services/.

Following Single Responsibility Principle:
- Adapters handle external system integration
- Services handle business logic

Structure:
- repositories/: Database, file system, API adapters
"""

from .repositories.json_question_repository import JSONQuestionRepository
from .repositories.postgres_question_repository import PostgreSQLQuestionRepository

__all__ = [
    "JSONQuestionRepository",
    "PostgreSQLQuestionRepository",
]
