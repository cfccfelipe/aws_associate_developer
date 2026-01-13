"""Adapters Layer - Port Implementations

Contains concrete implementations of domain ports:
- repositories: Data storage implementations (PostgreSQL, JSON)

These adapt external systems to domain interfaces.
"""

from . import repositories

__all__ = ["repositories"]
