"""
Database Session Manager

Manages database connections and provides context managers for
proper resource handling and transaction management.
"""

import os
import time
from collections.abc import Generator
from contextlib import contextmanager

import psycopg2
from psycopg2.extensions import connection
from psycopg2.extras import RealDictCursor

# Type alias for PostgreSQL connection
PgConnection = connection


class DatabaseSessionManager:
    """
    Manages PostgreSQL database connections

    Responsibilities:
    - Create and manage connection pools
    - Provide context managers for transactions
    - Ensure proper connection cleanup
    - Handle connection errors
    """

    def __init__(
        self,
        host: str | None = None,
        port: int | None = None,
        database: str | None = None,
        user: str | None = None,
        password: str | None = None,
        min_connections: int = 1,
        max_connections: int = 10,
    ):
        """
        Initialize the session manager

        Args:
            host: PostgreSQL host (defaults to env POSTGRES_HOST or localhost)
            port: PostgreSQL port (defaults to env POSTGRES_PORT or 5433)
            database: Database name (defaults to env POSTGRES_DB or aws_exam)
            user: Database user (defaults to env POSTGRES_USER or aws_exam_user)
            password: Database password (defaults to env POSTGRES_PASSWORD)
            min_connections: Minimum connections in pool
            max_connections: Maximum connections in pool
        """
        self.connection_params = {
            "host": host or os.getenv("POSTGRES_HOST", "localhost"),
            "port": int(port or os.getenv("POSTGRES_PORT", "5433")),
            "database": database or os.getenv("POSTGRES_DB", "aws_exam"),
            "user": user or os.getenv("POSTGRES_USER", "aws_exam_user"),
            "password": password or os.getenv("POSTGRES_PASSWORD", "aws_exam_pass_2026"),
        }
        self.min_connections = min_connections
        self.max_connections = max_connections
        self._connection_pool = None

    def get_connection(self) -> PgConnection:
        """
        Get a database connection with retry logic

        Returns:
            PostgreSQL connection object

        Raises:
            psycopg2.OperationalError: If connection fails after retries
        """
        max_retries = 5
        retry_delay = 1  # seconds

        for attempt in range(max_retries):
            try:
                return psycopg2.connect(**self.connection_params)
            except psycopg2.OperationalError:
                if attempt < max_retries - 1:
                    print(f"⚠️  Database connection attempt {attempt + 1} failed, retrying in {retry_delay}s...")
                    time.sleep(retry_delay)
                else:
                    print(f"❌ Database connection failed after {max_retries} attempts")
                    raise

    @contextmanager
    def session(self, commit: bool = True) -> Generator[PgConnection, None, None]:
        """
        Context manager for database sessions

        Args:
            commit: Whether to commit the transaction on success

        Yields:
            Database connection

        Example:
            with session_manager.session() as conn:
                with conn.cursor() as cur:
                    cur.execute("SELECT * FROM questions")
                    results = cur.fetchall()
        """
        conn = self.get_connection()
        try:
            yield conn
            if commit:
                conn.commit()
        except Exception:
            conn.rollback()
            raise
        finally:
            conn.close()

    @contextmanager
    def cursor(self, commit: bool = True, cursor_factory=None) -> Generator[RealDictCursor, None, None]:
        """
        Context manager for database cursor

        Args:
            commit: Whether to commit the transaction on success
            cursor_factory: Optional cursor factory (default: RealDictCursor)

        Yields:
            Database cursor

        Example:
            with session_manager.cursor() as cur:
                cur.execute("SELECT * FROM questions")
                results = cur.fetchall()
        """
        if cursor_factory is None:
            cursor_factory = RealDictCursor

        with self.session(commit=commit) as conn, conn.cursor(cursor_factory=cursor_factory) as cur:
            yield cur

    @contextmanager
    def transaction(self) -> Generator[PgConnection, None, None]:
        """
        Context manager for explicit transactions

        Yields:
            Database connection

        Example:
            with session_manager.transaction() as conn:
                with conn.cursor() as cur:
                    cur.execute("INSERT INTO ...")
                    cur.execute("UPDATE ...")
                # Commits automatically on success
        """
        with self.session(commit=True) as conn:
            yield conn

    def test_connection(self) -> bool:
        """
        Test if database connection works

        Returns:
            True if connection successful, False otherwise
        """
        try:
            with self.session(commit=False) as conn, conn.cursor() as cur:
                cur.execute("SELECT 1")
                return True
        except Exception:
            return False

    def close_all_connections(self):
        """Close all connections in the pool"""
        # For future connection pool implementation
        pass
