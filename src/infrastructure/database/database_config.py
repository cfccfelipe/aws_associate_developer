"""
Database Configuration

Centralized database configuration for the application.
"""

import os
from dataclasses import dataclass


@dataclass
class DatabaseConfig:
    """
    Database configuration container

    Responsibilities:
    - Store database connection parameters
    - Load from environment variables
    - Provide defaults for development
    """

    host: str
    port: int
    database: str
    user: str
    password: str
    min_connections: int = 1
    max_connections: int = 10

    @classmethod
    def from_env(cls) -> "DatabaseConfig":
        """
        Load database configuration from environment variables

        Environment variables:
        - DB_HOST: Database host (default: localhost)
        - DB_PORT: Database port (default: 5432)
        - DB_NAME: Database name (default: aws_exam)
        - DB_USER: Database user (default: aws_exam_user)
        - DB_PASSWORD: Database password (default: aws_exam_pass_2026)
        - DB_MIN_CONNECTIONS: Minimum connections (default: 1)
        - DB_MAX_CONNECTIONS: Maximum connections (default: 10)

        Returns:
            DatabaseConfig instance
        """
        return cls(
            host=os.getenv("DB_HOST", "localhost"),
            port=int(os.getenv("DB_PORT", "5432")),
            database=os.getenv("DB_NAME", "aws_exam"),
            user=os.getenv("DB_USER", "aws_exam_user"),
            password=os.getenv("DB_PASSWORD", "aws_exam_pass_2026"),
            min_connections=int(os.getenv("DB_MIN_CONNECTIONS", "1")),
            max_connections=int(os.getenv("DB_MAX_CONNECTIONS", "10")),
        )

    @classmethod
    def for_testing(cls) -> "DatabaseConfig":
        """
        Create configuration for testing

        Returns:
            DatabaseConfig instance with test database
        """
        return cls(
            host="localhost",
            port=5432,
            database="aws_exam_test",
            user="aws_exam_user",
            password="aws_exam_pass_2026",
            min_connections=1,
            max_connections=5,
        )

    @classmethod
    def for_production(cls) -> "DatabaseConfig":
        """
        Create configuration for production

        Reads from environment variables with no defaults
        to ensure all values are explicitly configured.

        Returns:
            DatabaseConfig instance

        Raises:
            ValueError: If required environment variables are missing
        """
        required_vars = ["DB_HOST", "DB_NAME", "DB_USER", "DB_PASSWORD"]
        missing_vars = [var for var in required_vars if not os.getenv(var)]

        if missing_vars:
            raise ValueError(f"Missing required environment variables: {', '.join(missing_vars)}")

        return cls(
            host=os.getenv("DB_HOST"),
            port=int(os.getenv("DB_PORT", "5432")),
            database=os.getenv("DB_NAME"),
            user=os.getenv("DB_USER"),
            password=os.getenv("DB_PASSWORD"),
            min_connections=int(os.getenv("DB_MIN_CONNECTIONS", "2")),
            max_connections=int(os.getenv("DB_MAX_CONNECTIONS", "20")),
        )

    def to_dict(self) -> dict:
        """
        Convert configuration to dictionary

        Returns:
            Dictionary with configuration values (password excluded)
        """
        return {
            "host": self.host,
            "port": self.port,
            "database": self.database,
            "user": self.user,
            "min_connections": self.min_connections,
            "max_connections": self.max_connections,
        }

    def __repr__(self) -> str:
        """String representation without password"""
        return f"DatabaseConfig(host={self.host}, port={self.port}, database={self.database}, user={self.user})"
