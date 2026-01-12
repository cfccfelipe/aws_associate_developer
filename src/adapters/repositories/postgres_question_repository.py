"""
PostgreSQL Question Repository Implementation

This adapter implements the QuestionRepositoryPort using PostgreSQL database.
"""

import json
from pathlib import Path
from typing import Dict, List, Optional

import psycopg2
from psycopg2.extras import RealDictCursor

from ...models.question import Question
from ...parser import QuestionParser
from ...ports.question_repository import QuestionRepositoryPort


class PostgreSQLQuestionRepository(QuestionRepositoryPort):
    """Question repository that uses PostgreSQL for storage"""

    def __init__(
        self,
        host: str = "localhost",
        port: int = 5432,
        database: str = "aws_exam",
        user: str = "aws_exam_user",
        password: str = "aws_exam_pass_2026",
        resources_dir: Optional[Path] = None,
    ):
        """
        Initialize the repository

        Args:
            host: PostgreSQL host
            port: PostgreSQL port
            database: Database name
            user: Database user
            password: Database password
            resources_dir: Directory containing markdown files
        """
        self.connection_params = {
            "host": host,
            "port": port,
            "database": database,
            "user": user,
            "password": password,
        }

        # Default to project root
        project_root = Path(__file__).parent.parent.parent.parent
        self.resources_dir = resources_dir or project_root / "resources"

        # Initialize database
        self._init_database()

    def _get_connection(self):
        """Get a database connection"""
        return psycopg2.connect(**self.connection_params)

    def _init_database(self):
        """Initialize database tables if they don't exist"""
        conn = self._get_connection()
        try:
            with conn.cursor() as cur:
                cur.execute("""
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
                cur.execute("""
                    CREATE INDEX IF NOT EXISTS idx_questions_domain
                    ON questions(domain)
                """)
                cur.execute("""
                    CREATE INDEX IF NOT EXISTS idx_questions_difficulty
                    ON questions(difficulty)
                """)
                cur.execute("""
                    CREATE INDEX IF NOT EXISTS idx_questions_topics
                    ON questions USING GIN(topics)
                """)

                conn.commit()
        finally:
            conn.close()

    def get_all_questions(self) -> List[Question]:
        """Get all questions from the repository"""
        conn = self._get_connection()
        try:
            with conn.cursor(cursor_factory=RealDictCursor) as cur:
                cur.execute("SELECT * FROM questions ORDER BY id")
                rows = cur.fetchall()
                return [self._row_to_question(row) for row in rows]
        finally:
            conn.close()

    def get_question_by_id(self, question_id: str) -> Optional[Question]:
        """Get a specific question by ID"""
        conn = self._get_connection()
        try:
            with conn.cursor(cursor_factory=RealDictCursor) as cur:
                cur.execute("SELECT * FROM questions WHERE id = %s", (question_id,))
                row = cur.fetchone()
                return self._row_to_question(row) if row else None
        finally:
            conn.close()

    def get_questions_by_filters(
        self,
        domain: Optional[str] = None,
        topic: Optional[str] = None,
        difficulty: Optional[str] = None,
        limit: Optional[int] = None,
        shuffle: bool = False,
    ) -> List[Question]:
        """Get questions matching the specified filters"""
        conn = self._get_connection()
        try:
            with conn.cursor(cursor_factory=RealDictCursor) as cur:
                # Build query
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

                # Add ordering
                if shuffle:
                    query += " ORDER BY RANDOM()"
                else:
                    query += " ORDER BY id"

                # Add limit
                if limit and limit > 0:
                    query += " LIMIT %s"
                    params.append(limit)

                cur.execute(query, params)
                rows = cur.fetchall()
                return [self._row_to_question(row) for row in rows]
        finally:
            conn.close()

    def get_questions_by_domain(self, domain: str) -> List[Question]:
        """Get all questions for a specific domain"""
        return self.get_questions_by_filters(domain=domain)

    def get_questions_by_topic(self, topic: str) -> List[Question]:
        """Get all questions for a specific topic"""
        return self.get_questions_by_filters(topic=topic)

    def get_available_domains(self) -> List[str]:
        """Get list of all available domains"""
        conn = self._get_connection()
        try:
            with conn.cursor() as cur:
                cur.execute("SELECT DISTINCT domain FROM questions ORDER BY domain")
                return [row[0] for row in cur.fetchall()]
        finally:
            conn.close()

    def get_available_topics(self) -> List[str]:
        """Get list of all available topics"""
        conn = self._get_connection()
        try:
            with conn.cursor() as cur:
                cur.execute("""
                    SELECT DISTINCT unnest(topics) as topic
                    FROM questions
                    ORDER BY topic
                """)
                return [row[0] for row in cur.fetchall()]
        finally:
            conn.close()

    def reload_from_source(self) -> int:
        """Reload questions from markdown source files"""
        parser = QuestionParser(self.resources_dir)
        questions = parser.parse_all_questions()

        conn = self._get_connection()
        try:
            with conn.cursor() as cur:
                # Clear existing questions
                cur.execute("DELETE FROM questions")

                # Insert new questions
                for q_dict in questions:
                    cur.execute(
                        """
                        INSERT INTO questions
                        (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file)
                        VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
                        """,
                        (
                            q_dict["id"],
                            q_dict["text"],
                            json.dumps(q_dict["options"]),
                            q_dict["correct_answer"],
                            q_dict["explanation"],
                            q_dict["domain"],
                            q_dict["topics"],
                            q_dict.get("difficulty", "medium"),
                            q_dict.get("source_file", ""),
                        ),
                    )

                conn.commit()
                return len(questions)
        finally:
            conn.close()

    def get_repository_stats(self) -> Dict[str, any]:
        """Get statistics about the question repository"""
        conn = self._get_connection()
        try:
            with conn.cursor(cursor_factory=RealDictCursor) as cur:
                # Total count
                cur.execute("SELECT COUNT(*) as total FROM questions")
                total = cur.fetchone()["total"]

                # Count by domain
                cur.execute("""
                    SELECT domain, COUNT(*) as count
                    FROM questions
                    GROUP BY domain
                """)
                domain_counts = {row["domain"]: row["count"] for row in cur.fetchall()}

                # Count by difficulty
                cur.execute("""
                    SELECT difficulty, COUNT(*) as count
                    FROM questions
                    GROUP BY difficulty
                """)
                difficulty_counts = {
                    row["difficulty"]: row["count"] for row in cur.fetchall()
                }

                # Count by topic
                cur.execute("""
                    SELECT unnest(topics) as topic, COUNT(*) as count
                    FROM questions
                    GROUP BY topic
                """)
                topic_counts = {row["topic"]: row["count"] for row in cur.fetchall()}

                return {
                    "total_questions": total,
                    "domains": domain_counts,
                    "difficulties": difficulty_counts,
                    "topics": topic_counts,
                    "available_domains": self.get_available_domains(),
                    "available_topics": self.get_available_topics(),
                }
        finally:
            conn.close()

    def _row_to_question(self, row: Dict) -> Question:
        """Convert database row to Question object"""
        return Question(
            id=row["id"],
            text=row["text"],
            options=row["options"]
            if isinstance(row["options"], dict)
            else json.loads(row["options"]),
            correct_answer=row["correct_answer"],
            explanation=row["explanation"],
            domain=row["domain"],
            topics=row["topics"],
            difficulty=row["difficulty"],
            source_file=row.get("source_file", ""),
        )
