"""
PostgreSQL Question Repository Implementation

This adapter implements the QuestionRepositoryPort using PostgreSQL database.
Uses DatabaseSessionManager for connection management and transactions.
"""

import json
from pathlib import Path

from ...models.question import Question
from ...parser import QuestionParser
from ...ports.question_repository import QuestionRepositoryPort
from ..database_session_manager import DatabaseSessionManager


class PostgreSQLQuestionRepository(QuestionRepositoryPort):
    """Question repository that uses PostgreSQL for storage"""

    def __init__(
        self,
        session_manager: DatabaseSessionManager | None = None,
        host: str = "localhost",
        port: int = 5432,
        database: str = "aws_exam",
        user: str = "aws_exam_user",
        password: str = "aws_exam_pass_2026",
        resources_dir: Path | None = None,
    ):
        """
        Initialize the repository

        Args:
            session_manager: Optional DatabaseSessionManager instance
            host: PostgreSQL host (used if session_manager not provided)
            port: PostgreSQL port (used if session_manager not provided)
            database: Database name (used if session_manager not provided)
            user: Database user (used if session_manager not provided)
            password: Database password (used if session_manager not provided)
            resources_dir: Directory containing markdown files
        """
        # Use provided session manager or create new one
        if session_manager:
            self.session_manager = session_manager
        else:
            self.session_manager = DatabaseSessionManager(
                host=host, port=port, database=database, user=user, password=password
            )

        # Default to project root
        project_root = Path(__file__).parent.parent.parent.parent
        self.resources_dir = resources_dir or project_root / "resources"

        # Initialize database
        self._init_database()

    def _init_database(self):
        """Initialize database tables if they don't exist"""
        with self.session_manager.cursor() as cur:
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

    def get_all_questions(self) -> list[Question]:
        """Get all questions from the repository"""
        with self.session_manager.cursor(commit=False) as cur:
            cur.execute("SELECT * FROM questions ORDER BY id")
            rows = cur.fetchall()
            return [self._row_to_question(row) for row in rows]

    def get_question_by_id(self, question_id: str) -> Question | None:
        """Get a specific question by ID"""
        with self.session_manager.cursor(commit=False) as cur:
            cur.execute("SELECT * FROM questions WHERE id = %s", (question_id,))
            row = cur.fetchone()
            return self._row_to_question(row) if row else None

    def get_questions_by_filters(
        self,
        domain: str | None = None,
        topic: str | None = None,
        difficulty: str | None = None,
        tags: list[str] | None = None,
        service: str | None = None,
        limit: int | None = None,
        shuffle: bool = False,
    ) -> list[Question]:
        """Get questions matching the specified filters"""
        with self.session_manager.cursor(commit=False) as cur:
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

    def get_questions_by_domain(self, domain: str) -> list[Question]:
        """Get all questions for a specific domain"""
        return self.get_questions_by_filters(domain=domain)

    def get_questions_by_topic(self, topic: str) -> list[Question]:
        """Get all questions for a specific topic"""
        return self.get_questions_by_filters(topic=topic)

    def get_question_count(self, domain: str | None = None, topic: str | None = None) -> int:
        """Count questions matching optional filters"""
        with self.session_manager.cursor(commit=False, cursor_factory=None) as cur:
            query = "SELECT COUNT(*) FROM questions WHERE 1=1"
            params = []

            if domain:
                query += " AND domain = %s"
                params.append(domain)

            if topic:
                query += " AND %s = ANY(topics)"
                params.append(topic)

            cur.execute(query, params)
            return cur.fetchone()[0]

    def get_all_domains(self) -> list[str]:
        """Get list of all available domains"""
        with self.session_manager.cursor(commit=False, cursor_factory=None) as cur:
            cur.execute("SELECT DISTINCT domain FROM questions ORDER BY domain")
            return [row[0] for row in cur.fetchall()]

    def get_all_topics(self, domain: str | None = None) -> list[str]:
        """Get list of all available topics"""
        with self.session_manager.cursor(commit=False, cursor_factory=None) as cur:
            if domain:
                cur.execute(
                    """
                    SELECT DISTINCT unnest(topics) as topic
                    FROM questions
                    WHERE domain = %s
                    ORDER BY topic
                    """,
                    (domain,),
                )
            else:
                cur.execute(
                    """
                    SELECT DISTINCT unnest(topics) as topic
                    FROM questions
                    ORDER BY topic
                    """
                )
            return [row[0] for row in cur.fetchall()]

    def get_all_services(self) -> list[str]:
        """Get list of all AWS services covered in questions"""
        with self.session_manager.cursor(commit=False, cursor_factory=None) as cur:
            # Get all unique topics that likely contain service names
            cur.execute(
                """
                SELECT DISTINCT unnest(topics) as topic
                FROM questions
                ORDER BY topic
                """
            )
            all_topics = [row[0] for row in cur.fetchall()]

            # Filter for common AWS services
            services = []
            service_keywords = [
                "lambda",
                "dynamodb",
                "s3",
                "ec2",
                "rds",
                "api gateway",
                "cloudformation",
                "cloudwatch",
                "sns",
                "sqs",
                "kinesis",
                "ecs",
                "eks",
                "fargate",
                "elasticbeanstalk",
                "codepipeline",
                "codebuild",
                "codedeploy",
                "codecommit",
                "iam",
                "cognito",
                "kms",
                "secrets manager",
                "parameter store",
                "xray",
                "step functions",
            ]

            for topic in all_topics:
                if any(service in topic.lower() for service in service_keywords):
                    services.append(topic)

            return services

    def save_questions(self, questions: list[Question]):
        """Save/update questions in the repository"""
        with (
            self.session_manager.transaction() as conn,
            conn.cursor() as cur,
        ):
            # Clear existing questions
            cur.execute("DELETE FROM questions")

            # Insert new questions
            for question in questions:
                cur.execute(
                    """
                    INSERT INTO questions
                    (id, text, options, correct_answer, explanation,
                     domain, topics, difficulty, source_file)
                    VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
                    """,
                    (
                        question.id,
                        question.text,
                        json.dumps(question.options),
                        question.correct_answer,
                        question.explanation,
                        question.domain,
                        question.topics,
                        question.difficulty,
                        question.source_file,
                    ),
                )

    def reload_from_source(self) -> int:
        """Reload questions from markdown source files"""
        parser = QuestionParser(self.resources_dir)
        questions = parser.parse_all_questions()

        with (
            self.session_manager.transaction() as conn,
            conn.cursor() as cur,
        ):
            # Clear existing questions
            cur.execute("DELETE FROM questions")

            # Insert new questions
            for q_dict in questions:
                cur.execute(
                    """
                    INSERT INTO questions
                    (id, text, options, correct_answer, explanation,
                     domain, topics, difficulty, source_file)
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

            return len(questions)

    def get_repository_stats(self) -> dict[str, any]:
        """Get statistics about the question repository"""
        with self.session_manager.cursor(commit=False) as cur:
            # Total count
            cur.execute("SELECT COUNT(*) as total FROM questions")
            total = cur.fetchone()["total"]

            # Count by domain
            cur.execute(
                """
                SELECT domain, COUNT(*) as count
                FROM questions
                GROUP BY domain
                """
            )
            domain_counts = {row["domain"]: row["count"] for row in cur.fetchall()}

            # Count by difficulty
            cur.execute(
                """
                SELECT difficulty, COUNT(*) as count
                FROM questions
                GROUP BY difficulty
                """
            )
            difficulty_counts = {row["difficulty"]: row["count"] for row in cur.fetchall()}

            # Count by topic
            cur.execute(
                """
                SELECT unnest(topics) as topic, COUNT(*) as count
                FROM questions
                GROUP BY topic
                """
            )
            topic_counts = {row["topic"]: row["count"] for row in cur.fetchall()}

            return {
                "total_questions": total,
                "domains": domain_counts,
                "difficulties": difficulty_counts,
                "topics": topic_counts,
                "all_domains": self.get_all_domains(),
                "all_topics": self.get_all_topics(),
                "all_services": self.get_all_services(),
            }

    def _row_to_question(self, row: dict) -> Question:
        """Convert database row to Question object"""
        return Question(
            id=row["id"],
            text=row["text"],
            options=row["options"] if isinstance(row["options"], dict) else json.loads(row["options"]),
            correct_answer=row["correct_answer"],
            explanation=row["explanation"],
            domain=row["domain"],
            topics=row["topics"],
            difficulty=row["difficulty"],
            source_file=row.get("source_file", ""),
        )
