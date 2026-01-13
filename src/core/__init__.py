"""Domain Layer - Core Business Logic

Contains:
- entities: Pure business objects (Question, FlashCard, QuizSession, UserStats)
- ports: Interface definitions (repository and service contracts)
- services: Domain service implementations

Zero dependencies on external frameworks or libraries.
"""

from . import domains, ports, services

__all__ = ["domains", "ports", "services"]
