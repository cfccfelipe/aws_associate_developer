"""PostgreSQL Implementation of QuestionAttemptRepositoryPort

Implements all 23 repository methods for question attempt persistence.
Uses psycopg2 for direct SQL queries (no ORM).

Constitutional Principle II: Hexagonal Architecture
- This is an ADAPTER in infrastructure layer
- Implements the PORT defined in core/ports/
- NO business logic here, only data persistence
"""

from datetime import datetime, timedelta
from typing import Any

import psycopg2
from psycopg2.extras import RealDictCursor

from core.domains.question_attempt import QuestionAttempt
from core.ports.question_attempt_repository import QuestionAttemptRepositoryPort


class PostgreSQLQuestionAttemptRepository(QuestionAttemptRepositoryPort):
    """PostgreSQL implementation of question attempt repository"""

    def __init__(self, connection):
        """
        Initialize repository with database connection

        Args:
            connection: psycopg2 connection object
        """
        self.connection = connection

    # ========================================================================
    # CREATE Operations
    # ========================================================================

    def record_attempt(self, attempt: QuestionAttempt) -> QuestionAttempt:
        """
        Record a single question attempt

        Args:
            attempt: QuestionAttempt to record

        Returns:
            The recorded QuestionAttempt with any generated fields

        Raises:
            ValueError: If attempt_id already exists
        """
        cursor = self.connection.cursor()
        try:
            cursor.execute(
                """
                INSERT INTO question_attempts (
                    attempt_id, question_id, user_id, answer_given,
                    is_correct, domain, topic, time_spent_seconds, timestamp
                )
                VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
                """,
                (
                    attempt.attempt_id,
                    attempt.question_id,
                    attempt.user_id,
                    attempt.answer_given,
                    attempt.is_correct,
                    attempt.domain,
                    attempt.topic,
                    attempt.time_spent_seconds,
                    attempt.timestamp,
                ),
            )
            self.connection.commit()
            return attempt
        except psycopg2.IntegrityError as e:
            self.connection.rollback()
            if "unique constraint" in str(e).lower() or "duplicate key" in str(e).lower():
                raise ValueError(f"attempt_id already exists: {attempt.attempt_id}") from None
            raise
        finally:
            cursor.close()

    def record_attempts(self, attempts: list[QuestionAttempt]) -> int:
        """
        Record multiple attempts in bulk

        Args:
            attempts: List of QuestionAttempt objects

        Returns:
            Number of attempts successfully recorded
        """
        cursor = self.connection.cursor()
        try:
            values = [
                (
                    a.attempt_id,
                    a.question_id,
                    a.user_id,
                    a.answer_given,
                    a.is_correct,
                    a.domain,
                    a.topic,
                    a.time_spent_seconds,
                    a.timestamp,
                )
                for a in attempts
            ]

            cursor.executemany(
                """
                INSERT INTO question_attempts (
                    attempt_id, question_id, user_id, answer_given,
                    is_correct, domain, topic, time_spent_seconds, timestamp
                )
                VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
                """,
                values,
            )
            self.connection.commit()
            return len(attempts)
        except Exception:
            self.connection.rollback()
            raise
        finally:
            cursor.close()

    # ========================================================================
    # READ Operations
    # ========================================================================

    def get_by_id(self, attempt_id: str) -> QuestionAttempt | None:
        """
        Get attempt by ID

        Args:
            attempt_id: Unique attempt identifier

        Returns:
            QuestionAttempt if found, None otherwise
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            cursor.execute(
                """
                SELECT attempt_id, question_id, user_id, answer_given,
                       is_correct, domain, topic, time_spent_seconds, timestamp
                FROM question_attempts
                WHERE attempt_id = %s
                """,
                (attempt_id,),
            )
            row = cursor.fetchone()
            if row:
                return self._row_to_entity(row)
            return None
        finally:
            cursor.close()

    def get_by_user(self, user_id: int, limit: int = 50, offset: int = 0) -> list[QuestionAttempt]:
        """
        Get all attempts for a user

        Args:
            user_id: User identifier
            limit: Maximum number of attempts to return
            offset: Number of attempts to skip (pagination)

        Returns:
            List of QuestionAttempt objects ordered by timestamp DESC
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            cursor.execute(
                """
                SELECT attempt_id, question_id, user_id, answer_given,
                       is_correct, domain, topic, time_spent_seconds, timestamp
                FROM question_attempts
                WHERE user_id = %s
                ORDER BY timestamp DESC
                LIMIT %s OFFSET %s
                """,
                (user_id, limit, offset),
            )
            rows = cursor.fetchall()
            return [self._row_to_entity(row) for row in rows]
        finally:
            cursor.close()

    def get_by_question(self, question_id: str) -> list[QuestionAttempt]:
        """
        Get all attempts for a specific question

        Args:
            question_id: Question identifier

        Returns:
            List of QuestionAttempt objects for this question
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            cursor.execute(
                """
                SELECT attempt_id, question_id, user_id, answer_given,
                       is_correct, domain, topic, time_spent_seconds, timestamp
                FROM question_attempts
                WHERE question_id = %s
                ORDER BY timestamp DESC
                """,
                (question_id,),
            )
            rows = cursor.fetchall()
            return [self._row_to_entity(row) for row in rows]
        finally:
            cursor.close()

    def get_by_domain(self, user_id: int, domain: str, limit: int | None = None) -> list[QuestionAttempt]:
        """
        Get attempts for a specific domain

        Args:
            user_id: User identifier
            domain: Domain name (e.g., "Lambda", "DynamoDB")
            limit: Maximum attempts to return (None for all)

        Returns:
            List of QuestionAttempt objects for this domain
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            if limit:
                cursor.execute(
                    """
                    SELECT attempt_id, question_id, user_id, answer_given,
                           is_correct, domain, topic, time_spent_seconds, timestamp
                    FROM question_attempts
                    WHERE user_id = %s AND domain = %s
                    ORDER BY timestamp DESC
                    LIMIT %s
                    """,
                    (user_id, domain, limit),
                )
            else:
                cursor.execute(
                    """
                    SELECT attempt_id, question_id, user_id, answer_given,
                           is_correct, domain, topic, time_spent_seconds, timestamp
                    FROM question_attempts
                    WHERE user_id = %s AND domain = %s
                    ORDER BY timestamp DESC
                    """,
                    (user_id, domain),
                )
            rows = cursor.fetchall()
            return [self._row_to_entity(row) for row in rows]
        finally:
            cursor.close()

    def get_by_topic(self, user_id: int, topic: str, limit: int | None = None) -> list[QuestionAttempt]:
        """
        Get attempts for a specific topic

        Args:
            user_id: User identifier
            topic: Topic name
            limit: Maximum attempts to return (None for all)

        Returns:
            List of QuestionAttempt objects for this topic
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            if limit:
                cursor.execute(
                    """
                    SELECT attempt_id, question_id, user_id, answer_given,
                           is_correct, domain, topic, time_spent_seconds, timestamp
                    FROM question_attempts
                    WHERE user_id = %s AND topic = %s
                    ORDER BY timestamp DESC
                    LIMIT %s
                    """,
                    (user_id, topic, limit),
                )
            else:
                cursor.execute(
                    """
                    SELECT attempt_id, question_id, user_id, answer_given,
                           is_correct, domain, topic, time_spent_seconds, timestamp
                    FROM question_attempts
                    WHERE user_id = %s AND topic = %s
                    ORDER BY timestamp DESC
                    """,
                    (user_id, topic),
                )
            rows = cursor.fetchall()
            return [self._row_to_entity(row) for row in rows]
        finally:
            cursor.close()

    # ========================================================================
    # QUERY Operations
    # ========================================================================

    def get_recent_attempts(self, user_id: int, days: int = 7, limit: int = 100) -> list[QuestionAttempt]:
        """
        Get recent attempts within specified days

        Args:
            user_id: User identifier
            days: Number of days to look back
            limit: Maximum attempts to return

        Returns:
            List of QuestionAttempt objects from last N days
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            cutoff_date = (datetime.now() - timedelta(days=days)).isoformat()
            cursor.execute(
                """
                SELECT attempt_id, question_id, user_id, answer_given,
                       is_correct, domain, topic, time_spent_seconds, timestamp
                FROM question_attempts
                WHERE user_id = %s AND timestamp >= %s
                ORDER BY timestamp DESC
                LIMIT %s
                """,
                (user_id, cutoff_date, limit),
            )
            rows = cursor.fetchall()
            return [self._row_to_entity(row) for row in rows]
        finally:
            cursor.close()

    def get_incorrect_attempts(self, user_id: int, limit: int | None = None) -> list[QuestionAttempt]:
        """
        Get all incorrect attempts for a user

        Args:
            user_id: User identifier
            limit: Maximum attempts to return (None for all)

        Returns:
            List of QuestionAttempt objects where is_correct=False
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            if limit:
                cursor.execute(
                    """
                    SELECT attempt_id, question_id, user_id, answer_given,
                           is_correct, domain, topic, time_spent_seconds, timestamp
                    FROM question_attempts
                    WHERE user_id = %s AND is_correct = FALSE
                    ORDER BY timestamp DESC
                    LIMIT %s
                    """,
                    (user_id, limit),
                )
            else:
                cursor.execute(
                    """
                    SELECT attempt_id, question_id, user_id, answer_given,
                           is_correct, domain, topic, time_spent_seconds, timestamp
                    FROM question_attempts
                    WHERE user_id = %s AND is_correct = FALSE
                    ORDER BY timestamp DESC
                    """,
                    (user_id,),
                )
            rows = cursor.fetchall()
            return [self._row_to_entity(row) for row in rows]
        finally:
            cursor.close()

    def get_correct_attempts(self, user_id: int, limit: int | None = None) -> list[QuestionAttempt]:
        """
        Get all correct attempts for a user

        Args:
            user_id: User identifier
            limit: Maximum attempts to return (None for all)

        Returns:
            List of QuestionAttempt objects where is_correct=True
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            if limit:
                cursor.execute(
                    """
                    SELECT attempt_id, question_id, user_id, answer_given,
                           is_correct, domain, topic, time_spent_seconds, timestamp
                    FROM question_attempts
                    WHERE user_id = %s AND is_correct = TRUE
                    ORDER BY timestamp DESC
                    LIMIT %s
                    """,
                    (user_id, limit),
                )
            else:
                cursor.execute(
                    """
                    SELECT attempt_id, question_id, user_id, answer_given,
                           is_correct, domain, topic, time_spent_seconds, timestamp
                    FROM question_attempts
                    WHERE user_id = %s AND is_correct = TRUE
                    ORDER BY timestamp DESC
                    """,
                    (user_id,),
                )
            rows = cursor.fetchall()
            return [self._row_to_entity(row) for row in rows]
        finally:
            cursor.close()

    # ========================================================================
    # COUNT Operations
    # ========================================================================

    def count_attempts(self, user_id: int, domain: str | None = None, topic: str | None = None) -> int:
        """
        Count attempts with optional filters

        Args:
            user_id: User identifier
            domain: Filter by domain (optional)
            topic: Filter by topic (optional)

        Returns:
            Number of attempts matching criteria
        """
        cursor = self.connection.cursor()
        try:
            if domain and topic:
                cursor.execute(
                    """
                    SELECT COUNT(*) FROM question_attempts
                    WHERE user_id = %s AND domain = %s AND topic = %s
                    """,
                    (user_id, domain, topic),
                )
            elif domain:
                cursor.execute(
                    """
                    SELECT COUNT(*) FROM question_attempts
                    WHERE user_id = %s AND domain = %s
                    """,
                    (user_id, domain),
                )
            elif topic:
                cursor.execute(
                    """
                    SELECT COUNT(*) FROM question_attempts
                    WHERE user_id = %s AND topic = %s
                    """,
                    (user_id, topic),
                )
            else:
                cursor.execute(
                    """
                    SELECT COUNT(*) FROM question_attempts
                    WHERE user_id = %s
                    """,
                    (user_id,),
                )
            result = cursor.fetchone()
            return result[0] if result else 0
        finally:
            cursor.close()

    def count_correct(self, user_id: int, domain: str | None = None, topic: str | None = None) -> int:
        """
        Count correct attempts with optional filters

        Args:
            user_id: User identifier
            domain: Filter by domain (optional)
            topic: Filter by topic (optional)

        Returns:
            Number of correct attempts matching criteria
        """
        cursor = self.connection.cursor()
        try:
            if domain and topic:
                cursor.execute(
                    """
                    SELECT COUNT(*) FROM question_attempts
                    WHERE user_id = %s AND domain = %s AND topic = %s AND is_correct = TRUE
                    """,
                    (user_id, domain, topic),
                )
            elif domain:
                cursor.execute(
                    """
                    SELECT COUNT(*) FROM question_attempts
                    WHERE user_id = %s AND domain = %s AND is_correct = TRUE
                    """,
                    (user_id, domain),
                )
            elif topic:
                cursor.execute(
                    """
                    SELECT COUNT(*) FROM question_attempts
                    WHERE user_id = %s AND topic = %s AND is_correct = TRUE
                    """,
                    (user_id, topic),
                )
            else:
                cursor.execute(
                    """
                    SELECT COUNT(*) FROM question_attempts
                    WHERE user_id = %s AND is_correct = TRUE
                    """,
                    (user_id,),
                )
            result = cursor.fetchone()
            return result[0] if result else 0
        finally:
            cursor.close()

    # ========================================================================
    # STATS Operations
    # ========================================================================

    def get_accuracy_by_domain(self, user_id: int) -> dict[str, dict[str, Any]]:
        """
        Calculate accuracy percentage by domain

        Args:
            user_id: User identifier

        Returns:
            Dict mapping domain -> {total, correct, accuracy}
            Example: {"Lambda": {"total": 10, "correct": 8, "accuracy": 80.0}}
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            cursor.execute(
                """
                SELECT
                    domain,
                    COUNT(*) as total,
                    SUM(CASE WHEN is_correct THEN 1 ELSE 0 END) as correct
                FROM question_attempts
                WHERE user_id = %s
                GROUP BY domain
                """,
                (user_id,),
            )
            rows = cursor.fetchall()

            result = {}
            for row in rows:
                domain = row["domain"]
                total = row["total"]
                correct = row["correct"]
                accuracy = (correct / total * 100.0) if total > 0 else 0.0

                result[domain] = {"total": total, "correct": correct, "accuracy": round(accuracy, 2)}

            return result
        finally:
            cursor.close()

    def get_accuracy_by_topic(self, user_id: int) -> dict[str, dict[str, Any]]:
        """
        Calculate accuracy percentage by topic

        Args:
            user_id: User identifier

        Returns:
            Dict mapping topic -> {total, correct, accuracy}
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            cursor.execute(
                """
                SELECT
                    topic,
                    COUNT(*) as total,
                    SUM(CASE WHEN is_correct THEN 1 ELSE 0 END) as correct
                FROM question_attempts
                WHERE user_id = %s AND topic IS NOT NULL
                GROUP BY topic
                """,
                (user_id,),
            )
            rows = cursor.fetchall()

            result = {}
            for row in rows:
                topic = row["topic"]
                total = row["total"]
                correct = row["correct"]
                accuracy = (correct / total * 100.0) if total > 0 else 0.0

                result[topic] = {"total": total, "correct": correct, "accuracy": round(accuracy, 2)}

            return result
        finally:
            cursor.close()

    def get_domains_with_attempts(self, user_id: int) -> list[str]:
        """
        Get list of domains where user has attempts

        Args:
            user_id: User identifier

        Returns:
            List of domain names
        """
        cursor = self.connection.cursor()
        try:
            cursor.execute(
                """
                SELECT DISTINCT domain
                FROM question_attempts
                WHERE user_id = %s
                ORDER BY domain
                """,
                (user_id,),
            )
            rows = cursor.fetchall()
            return [row[0] for row in rows]
        finally:
            cursor.close()

    def get_topics_with_attempts(self, user_id: int) -> list[str]:
        """
        Get list of topics where user has attempts

        Args:
            user_id: User identifier

        Returns:
            List of topic names (non-null)
        """
        cursor = self.connection.cursor()
        try:
            cursor.execute(
                """
                SELECT DISTINCT topic
                FROM question_attempts
                WHERE user_id = %s AND topic IS NOT NULL
                ORDER BY topic
                """,
                (user_id,),
            )
            rows = cursor.fetchall()
            return [row[0] for row in rows]
        finally:
            cursor.close()

    # ========================================================================
    # DELETE Operations (Optional - for testing/admin)
    # ========================================================================

    def delete_attempt(self, attempt_id: str) -> bool:
        """
        Delete a specific attempt (admin/testing only)

        Args:
            attempt_id: Attempt identifier

        Returns:
            True if deleted, False if not found
        """
        cursor = self.connection.cursor()
        try:
            cursor.execute(
                """
                DELETE FROM question_attempts
                WHERE attempt_id = %s
                """,
                (attempt_id,),
            )
            self.connection.commit()
            return cursor.rowcount > 0
        finally:
            cursor.close()

    def delete_user_attempts(self, user_id: int) -> int:
        """
        Delete all attempts for a user (admin/testing only)

        Args:
            user_id: User identifier

        Returns:
            Number of attempts deleted
        """
        cursor = self.connection.cursor()
        try:
            cursor.execute(
                """
                DELETE FROM question_attempts
                WHERE user_id = %s
                """,
                (user_id,),
            )
            deleted_count = cursor.rowcount
            self.connection.commit()
            return deleted_count
        finally:
            cursor.close()

    # ========================================================================
    # Helper Methods
    # ========================================================================

    def _row_to_entity(self, row: dict) -> QuestionAttempt:
        """
        Convert database row to QuestionAttempt entity

        Args:
            row: Database row as dictionary

        Returns:
            QuestionAttempt entity
        """
        return QuestionAttempt(
            attempt_id=row["attempt_id"],
            question_id=row["question_id"],
            user_id=row["user_id"],
            answer_given=row["answer_given"],
            is_correct=row["is_correct"],
            domain=row["domain"],
            topic=row["topic"],
            time_spent_seconds=row["time_spent_seconds"],
            timestamp=row["timestamp"].isoformat() if hasattr(row["timestamp"], "isoformat") else row["timestamp"],
        )
