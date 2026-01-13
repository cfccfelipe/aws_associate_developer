"""
Pytest Configuration and Fixtures

This file provides test database setup, fixtures, and configuration for the test suite.
"""

import os

import psycopg2
import pytest
from psycopg2.extensions import ISOLATION_LEVEL_AUTOCOMMIT

# ============================================================================
# Database Configuration
# ============================================================================

TEST_DB_CONFIG = {
    "host": os.getenv("DB_HOST", "localhost"),
    "port": int(os.getenv("DB_PORT", "5433")),
    "user": os.getenv("DB_USER", "aws_exam_user"),
    "password": os.getenv("DB_PASSWORD", "postgres"),
    "database": "aws_exam_test",  # Separate test database
}


# ============================================================================
# Session-Scoped Fixtures (Run Once Per Test Session)
# ============================================================================


@pytest.fixture(scope="session")
def test_database():
    """
    Create test database once per test session.

    This fixture:
    1. Connects to PostgreSQL server
    2. Creates test database if it doesn't exist
    3. Yields database name
    4. Drops test database after all tests complete
    """
    # Connect to postgres database to create test db
    conn = psycopg2.connect(
        host=TEST_DB_CONFIG["host"],
        port=TEST_DB_CONFIG["port"],
        user=TEST_DB_CONFIG["user"],
        password=TEST_DB_CONFIG["password"],
        database="postgres",  # Connect to default database first
    )
    conn.set_isolation_level(ISOLATION_LEVEL_AUTOCOMMIT)
    cursor = conn.cursor()

    # Drop test database if exists (clean slate)
    cursor.execute(f"DROP DATABASE IF EXISTS {TEST_DB_CONFIG['database']}")

    # Create test database
    cursor.execute(f"CREATE DATABASE {TEST_DB_CONFIG['database']}")

    cursor.close()
    conn.close()

    # Yield database name to tests
    yield TEST_DB_CONFIG["database"]

    # Teardown: Drop test database after all tests
    conn = psycopg2.connect(
        host=TEST_DB_CONFIG["host"],
        port=TEST_DB_CONFIG["port"],
        user=TEST_DB_CONFIG["user"],
        password=TEST_DB_CONFIG["password"],
        database="postgres",
    )
    conn.set_isolation_level(ISOLATION_LEVEL_AUTOCOMMIT)
    cursor = conn.cursor()

    cursor.execute(f"DROP DATABASE IF EXISTS {TEST_DB_CONFIG['database']}")

    cursor.close()
    conn.close()


@pytest.fixture(scope="session")
def database_schema(test_database):
    """
    Create database schema (tables, indexes) once per test session.

    This fixture:
    1. Connects to test database
    2. Creates all required tables
    3. Creates indexes
    4. Yields connection config
    """
    conn = psycopg2.connect(**TEST_DB_CONFIG)
    cursor = conn.cursor()

    # Create questions table
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS questions (
            id VARCHAR(255) PRIMARY KEY,
            domain VARCHAR(100) NOT NULL,
            question_text TEXT NOT NULL,
            options JSONB NOT NULL,
            correct_answer VARCHAR(1) NOT NULL,
            explanation TEXT,
            difficulty VARCHAR(20) NOT NULL,
            topic VARCHAR(255),
            tags TEXT[],
            created_at TIMESTAMP DEFAULT NOW()
        )
    """)

    # Create question_attempts table
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS question_attempts (
            attempt_id VARCHAR(36) PRIMARY KEY,
            question_id VARCHAR(255) NOT NULL,
            user_id INTEGER NOT NULL,
            answer_given VARCHAR(1) NOT NULL,
            is_correct BOOLEAN NOT NULL,
            domain VARCHAR(100) NOT NULL,
            topic VARCHAR(255),
            time_spent_seconds REAL,
            timestamp TIMESTAMP NOT NULL DEFAULT NOW()
        )
    """)

    # Create flashcards table
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS flashcards (
            id VARCHAR(36) PRIMARY KEY,
            domain VARCHAR(100) NOT NULL,
            front TEXT NOT NULL,
            back TEXT NOT NULL,
            difficulty VARCHAR(20) NOT NULL,
            ease_factor REAL NOT NULL DEFAULT 2.5,
            interval_days INTEGER NOT NULL DEFAULT 0,
            repetitions INTEGER NOT NULL DEFAULT 0,
            last_reviewed_at TIMESTAMP,
            next_review_date TIMESTAMP,
            correct_count INTEGER NOT NULL DEFAULT 0,
            created_at TIMESTAMP DEFAULT NOW()
        )
    """)

    # Create quiz_sessions table
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS quiz_sessions (
            session_id VARCHAR(36) PRIMARY KEY,
            user_id INTEGER NOT NULL,
            domain VARCHAR(100),
            topics TEXT[],
            difficulty VARCHAR(20),
            total_questions INTEGER NOT NULL,
            questions_attempted INTEGER NOT NULL DEFAULT 0,
            status VARCHAR(20) NOT NULL,
            started_at TIMESTAMP NOT NULL,
            completed_at TIMESTAMP,
            answers JSONB NOT NULL DEFAULT '[]'
        )
    """)

    # Create user_stats table
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS user_stats (
            user_id INTEGER PRIMARY KEY,
            total_questions_attempted INTEGER NOT NULL DEFAULT 0,
            correct_answers INTEGER NOT NULL DEFAULT 0,
            by_domain JSONB NOT NULL DEFAULT '{}',
            by_topic JSONB NOT NULL DEFAULT '{}',
            question_history JSONB NOT NULL DEFAULT '[]',
            sessions TEXT[] NOT NULL DEFAULT '{}',
            updated_at TIMESTAMP DEFAULT NOW()
        )
    """)

    # Create indexes
    cursor.execute("CREATE INDEX IF NOT EXISTS idx_questions_domain ON questions(domain)")
    cursor.execute("CREATE INDEX IF NOT EXISTS idx_attempts_user_id ON question_attempts(user_id)")
    cursor.execute("CREATE INDEX IF NOT EXISTS idx_attempts_domain ON question_attempts(domain)")
    cursor.execute("CREATE INDEX IF NOT EXISTS idx_flashcards_next_review ON flashcards(next_review_date)")
    cursor.execute("CREATE INDEX IF NOT EXISTS idx_sessions_user_id ON quiz_sessions(user_id)")

    conn.commit()
    cursor.close()
    conn.close()

    yield TEST_DB_CONFIG


# ============================================================================
# Function-Scoped Fixtures (Run Before Each Test)
# ============================================================================


@pytest.fixture
def db_connection(database_schema):
    """
    Provide database connection for each test.

    This fixture:
    1. Creates connection to test database
    2. Yields connection to test
    3. Closes connection after test
    """
    conn = psycopg2.connect(**database_schema)
    yield conn
    conn.close()


@pytest.fixture
def db_cursor(db_connection):
    """
    Provide database cursor for each test.

    This fixture:
    1. Creates cursor from connection
    2. Yields cursor to test
    3. Rolls back any changes (test isolation)
    4. Closes cursor
    """
    cursor = db_connection.cursor()
    yield cursor
    db_connection.rollback()  # Rollback any changes for test isolation
    cursor.close()


@pytest.fixture
def clean_database(db_connection):
    """
    Clean all tables before each test for complete isolation.

    Use this when you need a completely clean database state.
    """
    cursor = db_connection.cursor()

    # Delete all data from tables
    cursor.execute("DELETE FROM question_attempts")
    cursor.execute("DELETE FROM quiz_sessions")
    cursor.execute("DELETE FROM user_stats")
    cursor.execute("DELETE FROM flashcards")
    cursor.execute("DELETE FROM questions")

    db_connection.commit()
    cursor.close()

    yield db_connection


# ============================================================================
# Domain Entity Fixtures
# ============================================================================


@pytest.fixture
def sample_question():
    """Provide sample Question entity for testing"""
    from src.core.domains import Question

    return Question(
        id="lambda_001",
        domain="Lambda",
        question_text="What is the maximum execution duration for a Lambda function?",
        options={
            "A": "5 minutes",
            "B": "10 minutes",
            "C": "15 minutes",
            "D": "30 minutes",
        },
        correct_answer="C",
        explanation="Lambda functions can run for up to 15 minutes (900 seconds).",
        difficulty="medium",
        topic="Lambda Configuration",
        tags=["Lambda", "Limits", "Configuration"],
    )


@pytest.fixture
def sample_question_attempt():
    """Provide sample QuestionAttempt entity for testing"""
    from datetime import datetime

    from src.core.domains import QuestionAttempt

    return QuestionAttempt(
        attempt_id="attempt_001",
        question_id="lambda_001",
        user_id=0,
        answer_given="C",
        is_correct=True,
        domain="Lambda",
        topic="Lambda Configuration",
        time_spent_seconds=45.0,
        timestamp=datetime.now().isoformat(),
    )


@pytest.fixture
def sample_flashcard():
    """Provide sample FlashCard entity for testing"""
    from datetime import datetime, timedelta

    from src.core.domains import FlashCard

    return FlashCard(
        id="flashcard_001",
        category="Lambda",
        front="What is the maximum execution duration for a Lambda function?",
        back="15 minutes (900 seconds)",
        difficulty="medium",
        ease_factor=2.5,
        interval_days=1,
        repetitions=0,
        last_reviewed=None,
        next_review=(datetime.now() + timedelta(days=1)).isoformat(),
        correct_count=0,
    )


# ============================================================================
# Configuration
# ============================================================================


def pytest_configure(config):
    """Configure pytest with custom markers"""
    config.addinivalue_line("markers", "unit: Unit tests (fast, no database)")
    config.addinivalue_line("markers", "integration: Integration tests (with database)")
    config.addinivalue_line("markers", "e2e: End-to-end tests (full workflows)")
    config.addinivalue_line("markers", "slow: Tests that take > 1 second")
