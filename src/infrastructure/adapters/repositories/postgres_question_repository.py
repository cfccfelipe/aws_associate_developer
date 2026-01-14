"""PostgreSQL Implementation of QuestionRepositoryPort

Implements question repository using direct PostgreSQL queries.
Questions are stored in a 'questions' table populated from markdown files.

Constitutional Principle II: Hexagonal Architecture
- This is an ADAPTER in infrastructure layer
- Implements the PORT defined in core/ports/
- NO business logic here, only data access
"""

from typing import Any

import psycopg2
from psycopg2.extras import RealDictCursor

from core.domains.question import Question
from core.ports.question_repository import QuestionRepositoryPort


class PostgreSQLQuestionRepository(QuestionRepositoryPort):
    """PostgreSQL implementation of question repository"""

    def __init__(self, session_manager=None):
        """
        Initialize repository with database session manager

        Args:
            session_manager: DatabaseSessionManager instance (optional)
        """
        if session_manager:
            self.session_manager = session_manager
            self.connection = session_manager.get_connection()
            self._owns_connection = False
        else:
            # Create connection with environment variables
            import os

            self.connection = psycopg2.connect(
                host=os.getenv("POSTGRES_HOST", "localhost"),
                port=int(os.getenv("POSTGRES_PORT", "5433")),
                database=os.getenv("POSTGRES_DB", "aws_exam"),
                user=os.getenv("POSTGRES_USER", "aws_exam_user"),
                password=os.getenv("POSTGRES_PASSWORD", "aws_exam_pass_2026"),
            )
            self.session_manager = None
            self._owns_connection = True

        # Database is already initialized from scripts/init_db.sql
        # No need to call _init_database()

    def _init_database(self):
        """Initialize database tables if they don't exist"""
        cursor = self.connection.cursor()
        try:
            cursor.execute("""
                CREATE TABLE IF NOT EXISTS questions (
                    id VARCHAR(255) PRIMARY KEY,
                    text TEXT NOT NULL,
                    options JSONB NOT NULL,
                    correct_answer VARCHAR(10) NOT NULL,
                    explanation TEXT,
                    domain VARCHAR(100) NOT NULL,
                    topics TEXT[] NOT NULL,
                    difficulty VARCHAR(20) DEFAULT 'medium',
                    source_file TEXT,
                    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                )
            """)

            # Create indexes
            cursor.execute("""
                CREATE INDEX IF NOT EXISTS idx_questions_domain
                ON questions(domain)
            """)
            cursor.execute("""
                CREATE INDEX IF NOT EXISTS idx_questions_difficulty
                ON questions(difficulty)
            """)
            cursor.execute("""
                CREATE INDEX IF NOT EXISTS idx_questions_topics
                ON questions USING GIN(topics)
            """)

            self.connection.commit()
        except Exception:
            self.connection.rollback()
            raise
        finally:
            cursor.close()

    def _row_to_question(self, row: dict) -> Question:
        """Convert database row to Question domain object"""
        return Question(
            id=row["id"],
            question_text=row["text"],
            options=row["options"],
            correct_answer=row["correct_answer"],
            explanation=row.get("explanation"),
            domain=row["domain"],
            topics=row["topics"],
            difficulty=row.get("difficulty", "medium"),
            source_file=row.get("source_file"),
            ease_factor=float(row.get("ease_factor", 2.5)),
            interval_days=int(row.get("interval_days", 0)),
            repetitions=int(row.get("repetitions", 0)),
            last_reviewed=row.get("last_reviewed"),
            next_review=row.get("next_review"),
            review_count=int(row.get("review_count", 0)),
            correct_count=int(row.get("correct_count", 0)),
        )

    # ========================================================================
    # READ Operations
    # ========================================================================

    def get_by_id(self, question_id: str) -> dict[str, Any] | None:
        """
        Get a question by ID

        Args:
            question_id: Unique question identifier

        Returns:
            Question as dict or None if not found
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            cursor.execute("SELECT * FROM questions WHERE id = %s", (question_id,))
            row = cursor.fetchone()
            return dict(row) if row else None
        finally:
            cursor.close()

    def get_all(self) -> list[dict[str, Any]]:
        """
        Get all questions

        Returns:
            List of questions as dicts
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            cursor.execute("SELECT * FROM questions ORDER BY id")
            rows = cursor.fetchall()
            return [dict(row) for row in rows]
        finally:
            cursor.close()

    def get_by_domain(self, domain: str, limit: int | None = None) -> list[dict[str, Any]]:
        """
        Get questions by domain

        Args:
            domain: Domain name
            limit: Optional limit on number of questions

        Returns:
            List of questions as dicts
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            query = "SELECT * FROM questions WHERE domain = %s ORDER BY id"
            if limit:
                query += f" LIMIT {limit}"

            cursor.execute(query, (domain,))
            rows = cursor.fetchall()
            return [dict(row) for row in rows]
        finally:
            cursor.close()

    def get_by_topic(self, topic: str, limit: int | None = None) -> list[dict[str, Any]]:
        """
        Get questions by topic

        Args:
            topic: Topic name
            limit: Optional limit on number of questions

        Returns:
            List of questions as dicts
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            query = "SELECT * FROM questions WHERE %s = ANY(topics) ORDER BY id"
            if limit:
                query += f" LIMIT {limit}"

            cursor.execute(query, (topic,))
            rows = cursor.fetchall()
            return [dict(row) for row in rows]
        finally:
            cursor.close()

    def get_by_topics(self, topics: list[str]) -> list[dict[str, Any]]:
        """
        Get questions matching ANY of the given topics

        Args:
            topics: List of topic names

        Returns:
            List of questions as dicts
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            query = "SELECT * FROM questions WHERE topics && %s ORDER BY id"
            cursor.execute(query, (topics,))
            rows = cursor.fetchall()
            return [dict(row) for row in rows]
        finally:
            cursor.close()

    def get_by_difficulty(self, difficulty: str) -> list[dict[str, Any]]:
        """
        Get questions by difficulty level

        Args:
            difficulty: Difficulty level (easy, medium, hard)

        Returns:
            List of questions as dicts
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            cursor.execute("SELECT * FROM questions WHERE difficulty = %s ORDER BY id", (difficulty,))
            rows = cursor.fetchall()
            return [dict(row) for row in rows]
        finally:
            cursor.close()

    def get_by_service(self, service: str) -> list[dict[str, Any]]:
        """
        Get questions related to a specific AWS service

        Args:
            service: AWS service name

        Returns:
            List of questions as dicts
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            # Search in domain, topics, and question text
            cursor.execute(
                """
                SELECT * FROM questions
                WHERE domain ILIKE %s
                   OR %s = ANY(topics)
                   OR text ILIKE %s
                ORDER BY id
                """,
                (f"%{service}%", service, f"%{service}%"),
            )
            rows = cursor.fetchall()
            return [dict(row) for row in rows]
        finally:
            cursor.close()

    def get_with_filters(
        self,
        domain: str | None = None,
        topics: list[str] | None = None,
        difficulty: str | None = None,
        limit: int | None = None,
        shuffle: bool = False,
    ) -> list[dict[str, Any]]:
        """
        Get questions matching multiple filters

        Args:
            domain: Optional domain filter
            topics: Optional list of topics (OR condition)
            difficulty: Optional difficulty filter
            limit: Optional limit on results
            shuffle: Whether to randomize order

        Returns:
            List of questions as dicts
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            query = "SELECT * FROM questions WHERE 1=1"
            params = []

            if domain:
                query += " AND domain = %s"
                params.append(domain)

            if topics:
                query += " AND topics && %s"
                params.append(topics)

            if difficulty:
                query += " AND difficulty = %s"
                params.append(difficulty)

            if shuffle:
                query += " ORDER BY RANDOM()"
            else:
                query += " ORDER BY id"

            if limit:
                query += " LIMIT %s"
                params.append(limit)

            cursor.execute(query, tuple(params))
            rows = cursor.fetchall()
            return [dict(row) for row in rows]
        finally:
            cursor.close()

    def get_all_services(self) -> list[str]:
        """
        Get list of all AWS services mentioned in questions

        Returns:
            List of unique service names
        """
        # This is a simplified implementation
        # Could be enhanced to extract service names from question content
        return ["Lambda", "DynamoDB", "S3", "EC2", "ECS", "API Gateway"]

    def get_stats(self) -> dict:
        """
        Get repository statistics

        Returns:
            Dict with counts by domain, difficulty, etc.
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            stats = {}

            # Total count
            cursor.execute("SELECT COUNT(*) as total FROM questions")
            stats["total"] = cursor.fetchone()["total"]

            # By domain
            cursor.execute(
                """
                SELECT domain, COUNT(*) as count
                FROM questions
                GROUP BY domain
                ORDER BY domain
                """
            )
            stats["by_domain"] = {row["domain"]: row["count"] for row in cursor.fetchall()}

            # By difficulty
            cursor.execute(
                """
                SELECT difficulty, COUNT(*) as count
                FROM questions
                GROUP BY difficulty
                ORDER BY difficulty
                """
            )
            stats["by_difficulty"] = {row["difficulty"]: row["count"] for row in cursor.fetchall()}

            return stats
        finally:
            cursor.close()

    # ========================================================================
    # Additional Port Methods
    # ========================================================================

    def add_question(self, question: Question) -> Question:
        """Add a single question (alias for save)"""
        return self.save(question)

    def add_questions(self, questions: list[Question]) -> int:
        """Add multiple questions"""
        self.save_many(questions)
        return len(questions)

    def update_question(self, question: Question) -> Question:
        """Update a question (alias for save with upsert)"""
        return self.save(question)

    def save_questions(self, questions: list[Question]) -> int:
        """Save multiple questions (alias for save_many)"""
        self.save_many(questions)
        return len(questions)

    def delete_question(self, question_id: str) -> bool:
        """Delete a question (alias for delete)"""
        return self.delete(question_id)

    def delete_by_domain(self, domain: str) -> int:
        """Delete all questions in a domain"""
        cursor = self.connection.cursor()
        try:
            cursor.execute("DELETE FROM questions WHERE domain = %s", (domain,))
            deleted_count = cursor.rowcount
            self.connection.commit()
            return deleted_count
        except Exception:
            self.connection.rollback()
            raise
        finally:
            cursor.close()

    def exists(self, question_id: str) -> bool:
        """Check if a question exists"""
        cursor = self.connection.cursor()
        try:
            cursor.execute("SELECT 1 FROM questions WHERE id = %s", (question_id,))
            return cursor.fetchone() is not None
        finally:
            cursor.close()

    def reload_from_source(self) -> int:
        """Reload questions from source (not implemented for PostgreSQL)"""
        raise NotImplementedError("reload_from_source is not supported for PostgreSQL repository")

    def clear_and_reload(self) -> int:
        """Clear all questions and reload (not implemented for PostgreSQL)"""

    def get_random(
        self,
        count: int = 10,
        domain: str | None = None,
        topic: str | None = None,
        difficulty: str | None = None,
    ) -> list[dict[str, Any]]:
        """
        Get random questions matching filters

        Args:
            count: Number of questions to return
            domain: Optional domain filter
            topic: Optional topic filter
            difficulty: Optional difficulty filter

        Returns:
            List of random questions as dicts
        """
        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            query = "SELECT * FROM questions WHERE 1=1"
            params = []

            if domain:
                query += " AND domain = %s"
                params.append(domain)

            if topic:
                query += " AND %s = ANY(topics)"
                params.append(topic)

            if difficulty:
                query += " AND difficulty = %s"
                params.append(difficulty)

            query += " ORDER BY RANDOM() LIMIT %s"
            params.append(count)

            cursor.execute(query, tuple(params))
            rows = cursor.fetchall()
            return [dict(row) for row in rows]
        finally:
            cursor.close()

    def get_all_domains(self) -> list[str]:
        """
        Get list of all available domains

        Returns:
            List of domain names
        """
        cursor = self.connection.cursor()
        try:
            cursor.execute("SELECT DISTINCT domain FROM questions ORDER BY domain")
            return [row[0] for row in cursor.fetchall()]
        finally:
            cursor.close()

    def get_all_topics(self, domain: str | None = None) -> list[str]:
        """
        Get list of all available topics

        Args:
            domain: Optional domain filter

        Returns:
            List of topic names
        """
        cursor = self.connection.cursor()
        try:
            if domain:
                cursor.execute(
                    """
                    SELECT DISTINCT unnest(topics) as topic
                    FROM questions
                    WHERE domain = %s
                    ORDER BY topic
                    """,
                    (domain,),
                )
            else:
                cursor.execute(
                    """
                    SELECT DISTINCT unnest(topics) as topic
                    FROM questions
                    ORDER BY topic
                    """
                )
            return [row[0] for row in cursor.fetchall()]
        finally:
            cursor.close()

    def count(self, domain: str | None = None, topic: str | None = None) -> int:
        """
        Count questions matching filters

        Args:
            domain: Optional domain filter
            topic: Optional topic filter

        Returns:
            Number of matching questions
        """
        cursor = self.connection.cursor()
        try:
            query = "SELECT COUNT(*) FROM questions WHERE 1=1"
            params = []

            if domain:
                query += " AND domain = %s"
                params.append(domain)

            if topic:
                query += " AND %s = ANY(topics)"
                params.append(topic)

            cursor.execute(query, tuple(params))
            return cursor.fetchone()[0]
        finally:
            cursor.close()

    # ========================================================================
    # WRITE Operations
    # ========================================================================

    def save(self, question: Question) -> Question:
        """
        Save a question (insert or update)

        Args:
            question: Question domain object to save

        Returns:
            Saved question
        """
        cursor = self.connection.cursor()
        try:
            # Convert topic string to array, or use tags if topic is None
            topics_array = []
            if question.topic:
                topics_array = [question.topic]
            elif question.tags:
                topics_array = question.tags

            # Get service or use None
            source_file = getattr(question, "service", None)

            cursor.execute(
                """
                INSERT INTO questions (
                    id, text, options, correct_answer, explanation,
                    domain, topics, difficulty, source_file,
                    ease_factor, interval_days, repetitions, last_reviewed,
                    next_review, review_count, correct_count
                )
                VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
                ON CONFLICT (id) DO UPDATE SET
                    text = EXCLUDED.text,
                    options = EXCLUDED.options,
                    correct_answer = EXCLUDED.correct_answer,
                    explanation = EXCLUDED.explanation,
                    domain = EXCLUDED.domain,
                    topics = EXCLUDED.topics,
                    difficulty = EXCLUDED.difficulty,
                    source_file = EXCLUDED.source_file,
                    ease_factor = EXCLUDED.ease_factor,
                    interval_days = EXCLUDED.interval_days,
                    repetitions = EXCLUDED.repetitions,
                    last_reviewed = EXCLUDED.last_reviewed,
                    next_review = EXCLUDED.next_review,
                    review_count = EXCLUDED.review_count,
                    correct_count = EXCLUDED.correct_count
                """,
                (
                    question.id,
                    question.question_text,
                    psycopg2.extras.Json(question.options),
                    question.correct_answer,
                    question.explanation,
                    question.domain,
                    topics_array,
                    question.difficulty,
                    source_file,
                    question.ease_factor,
                    question.interval_days,
                    question.repetitions,
                    question.last_reviewed,
                    question.next_review,
                    question.review_count,
                    question.correct_count,
                ),
            )
            self.connection.commit()
            return question
        except Exception:
            self.connection.rollback()
            raise
        finally:
            cursor.close()

    def save_many(self, questions: list[Question]) -> list[Question]:
        """
        Save multiple questions in bulk

        Args:
            questions: List of Question objects

        Returns:
            List of saved questions
        """
        cursor = self.connection.cursor()
        try:
            for question in questions:
                cursor.execute(
                    """
                    INSERT INTO questions (
                        id, text, options, correct_answer, explanation,
                        domain, topics, difficulty, source_file
                    )
                    VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
                    ON CONFLICT (id) DO UPDATE SET
                        text = EXCLUDED.text,
                        options = EXCLUDED.options,
                        correct_answer = EXCLUDED.correct_answer,
                        explanation = EXCLUDED.explanation,
                        domain = EXCLUDED.domain,
                        topics = EXCLUDED.topics,
                        difficulty = EXCLUDED.difficulty,
                        source_file = EXCLUDED.source_file
                    """,
                    (
                        question.id,
                        question.question_text,
                        psycopg2.extras.Json(question.options),
                        question.correct_answer,
                        question.explanation,
                        question.domain,
                        question.topics,
                        question.difficulty,
                        question.source_file,
                    ),
                )
            self.connection.commit()
            return questions
        except Exception:
            self.connection.rollback()
            raise
        finally:
            cursor.close()

    def delete(self, question_id: str) -> bool:
        """
        Delete a question by ID

        Args:
            question_id: Question ID to delete

        Returns:
            True if deleted, False if not found
        """
        cursor = self.connection.cursor()
        try:
            cursor.execute("DELETE FROM questions WHERE id = %s", (question_id,))
            deleted = cursor.rowcount > 0
            self.connection.commit()
            return deleted
        except Exception:
            self.connection.rollback()
            raise
        finally:
            cursor.close()

    def delete_all(self) -> int:
        """
        Delete all questions

        Returns:
            Number of questions deleted
        """
        cursor = self.connection.cursor()
        try:
            cursor.execute("DELETE FROM questions")
            deleted_count = cursor.rowcount
            self.connection.commit()
            return deleted_count
        except Exception:
            self.connection.rollback()
            raise
        finally:
            cursor.close()

    def get_due_questions(
        self,
        limit: int | None = None,
        domain: str | None = None,
        topic: str | None = None,
        difficulty: str | None = None,
    ) -> list[dict[str, Any]]:
        """
        Get questions that are due for review (next_review <= now)

        Args:
            limit: Maximum number of questions to return
            domain: Filter by domain
            topic: Filter by topic
            difficulty: Filter by difficulty

        Returns:
            List of due questions as dicts, ordered by next_review (oldest first)
        """
        from psycopg2.extras import RealDictCursor

        cursor = self.connection.cursor(cursor_factory=RealDictCursor)
        try:
            # Build WHERE clause
            where_clauses = ["(next_review IS NULL OR next_review <= NOW())"]
            params = []

            if domain:
                where_clauses.append("domain = %s")
                params.append(domain)

            if topic:
                where_clauses.append("%s = ANY(topics)")
                params.append(topic)

            if difficulty:
                where_clauses.append("difficulty = %s")
                params.append(difficulty)

            where_clause = " AND ".join(where_clauses)

            # Build query
            query = f"""
                SELECT * FROM questions
                WHERE {where_clause}
                ORDER BY
                    CASE WHEN next_review IS NULL THEN 0 ELSE 1 END,
                    next_review ASC NULLS FIRST
            """

            if limit:
                query += " LIMIT %s"
                params.append(limit)

            cursor.execute(query, params)
            rows = cursor.fetchall()
            return [dict(row) for row in rows]
        finally:
            cursor.close()

    def __del__(self):
        """Close connection if we own it"""
        if (
            hasattr(self, "_owns_connection")
            and self._owns_connection
            and hasattr(self, "connection")
            and self.connection
        ):
            self.connection.close()
