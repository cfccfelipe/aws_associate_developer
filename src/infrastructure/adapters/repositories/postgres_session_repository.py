"""PostgreSQL Session Repository Implementation

Implements SessionRepositoryPort using PostgreSQL for quiz session persistence.
"""

import json
from datetime import datetime

from core.domains.session import QuizSession
from core.ports.session_repository import SessionRepositoryPort
from infrastructure.database.database_session_manager import DatabaseSessionManager


class PostgreSQLSessionRepository(SessionRepositoryPort):
    """Quiz session repository using PostgreSQL"""

    def __init__(self, session_manager: DatabaseSessionManager):
        """
        Initialize repository

        Args:
            session_manager: Database session manager
        """
        self.session_manager = session_manager
        # Database is already initialized from scripts/init_db.sql

    def _init_database(self):
        """Create sessions table if not exists"""
        with self.session_manager.cursor() as cur:
            cur.execute("""
                CREATE TABLE IF NOT EXISTS quiz_sessions (
                    id VARCHAR(255) PRIMARY KEY,
                    user_id INTEGER NOT NULL DEFAULT 0,
                    domain VARCHAR(100),
                    topics TEXT[],
                    difficulty VARCHAR(20),
                    total_questions INTEGER NOT NULL,
                    current_question INTEGER DEFAULT 0,
                    correct_answers INTEGER DEFAULT 0,
                    question_ids TEXT[],
                    answers JSONB DEFAULT '[]'::jsonb,
                    status VARCHAR(20) DEFAULT 'active',
                    started_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                    completed_at TIMESTAMP,
                    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                )
            """)

            # Indexes
            cur.execute("""
                CREATE INDEX IF NOT EXISTS idx_sessions_user_id
                ON quiz_sessions(user_id)
            """)
            cur.execute("""
                CREATE INDEX IF NOT EXISTS idx_sessions_status
                ON quiz_sessions(user_id, status)
            """)
            cur.execute("""
                CREATE INDEX IF NOT EXISTS idx_sessions_domain
                ON quiz_sessions(user_id, domain)
            """)

    # ========================================================================
    # CREATE Operations
    # ========================================================================

    def create_session(self, session: QuizSession) -> QuizSession:
        """Create a new quiz session"""
        with self.session_manager.cursor() as cur:
            cur.execute(
                """
                INSERT INTO quiz_sessions (
                    id, user_id, domain, topics, difficulty,
                    total_questions, current_question, correct_answers,
                    question_ids, answers, status, started_at
                ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
            """,
                (
                    session.session_id,
                    session.user_id,
                    session.domain,
                    session.topics,
                    session.difficulty,
                    session.total_questions,
                    0,  # current_question (track progress, not in entity)
                    session.correct_answers,
                    session.questions_attempted,  # question_ids
                    json.dumps([]),  # answers as JSONB array
                    session.status.value if hasattr(session.status, "value") else session.status,
                    session.start_time,  # started_at
                ),
            )
        return session

    # ========================================================================
    # READ Operations
    # ========================================================================

    def get_by_id(self, session_id: str) -> QuizSession | None:
        """Get session by ID"""
        with self.session_manager.cursor(commit=False) as cur:
            cur.execute(
                """
                SELECT * FROM quiz_sessions WHERE id = %s
            """,
                (session_id,),
            )
            row = cur.fetchone()
            return self._row_to_session(row) if row else None

    def get_all(self, user_id: int = 0, limit: int | None = None) -> list[QuizSession]:
        """Get all sessions for a user"""
        with self.session_manager.cursor(commit=False) as cur:
            query = """
                SELECT * FROM quiz_sessions
                WHERE user_id = %s
                ORDER BY created_at DESC
            """
            if limit:
                query += f" LIMIT {limit}"

            cur.execute(query, (user_id,))
            return [self._row_to_session(row) for row in cur.fetchall()]

    def get_active(self, user_id: int = 0) -> QuizSession | None:
        """Get active session for a user"""
        with self.session_manager.cursor(commit=False) as cur:
            cur.execute(
                """
                SELECT * FROM quiz_sessions
                WHERE user_id = %s AND status = 'active'
                ORDER BY created_at DESC
                LIMIT 1
            """,
                (user_id,),
            )
            row = cur.fetchone()
            return self._row_to_session(row) if row else None

    def get_by_status(
        self,
        status: str,
        user_id: int = 0,
        limit: int | None = None,
    ) -> list[QuizSession]:
        """Get sessions by status"""
        with self.session_manager.cursor(commit=False) as cur:
            query = """
                SELECT * FROM quiz_sessions
                WHERE user_id = %s AND status = %s
                ORDER BY created_at DESC
            """
            if limit:
                query += f" LIMIT {limit}"

            cur.execute(query, (user_id, status))
            return [self._row_to_session(row) for row in cur.fetchall()]

    def get_by_domain(
        self,
        domain: str,
        user_id: int = 0,
        limit: int | None = None,
    ) -> list[QuizSession]:
        """Get sessions for a specific domain"""
        with self.session_manager.cursor(commit=False) as cur:
            query = """
                SELECT * FROM quiz_sessions
                WHERE user_id = %s AND domain = %s
                ORDER BY created_at DESC
            """
            if limit:
                query += f" LIMIT {limit}"

            cur.execute(query, (user_id, domain))
            return [self._row_to_session(row) for row in cur.fetchall()]

    # ========================================================================
    # UPDATE Operations
    # ========================================================================

    def update_session(self, session: QuizSession) -> QuizSession:
        """Update session data"""
        with self.session_manager.cursor() as cur:
            # Convert answers dict to JSONB array format
            answers_array = [{"question_id": qid, "answer": ans} for qid, ans in session.answers.items()]

            cur.execute(
                """
                UPDATE quiz_sessions SET
                    total_questions = %s,
                    current_question = %s,
                    correct_answers = %s,
                    question_ids = %s,
                    answers = %s,
                    status = %s,
                    completed_at = %s,
                    updated_at = CURRENT_TIMESTAMP
                WHERE id = %s
            """,
                (
                    session.total_questions,
                    len(session.questions_attempted),  # current_question
                    session.correct_answers,
                    session.questions_attempted,  # question_ids
                    json.dumps(answers_array),  # answers
                    session.status.value if hasattr(session.status, "value") else str(session.status),
                    session.end_time,  # completed_at
                    session.session_id,
                ),
            )
        return session

    def record_answer(
        self,
        session_id: str,
        question_id: str,
        user_answer: str,
        is_correct: bool,
        time_spent: float | None = None,
    ) -> QuizSession:
        """Record a user answer"""
        with self.session_manager.cursor() as cur:
            # Get current session
            cur.execute("SELECT * FROM quiz_sessions WHERE id = %s", (session_id,))
            row = cur.fetchone()
            if not row:
                raise ValueError(f"Session {session_id} not found")

            # Update answers and counters
            answers = json.loads(row["answers"]) if row["answers"] else []
            answers.append(
                {
                    "question_id": question_id,
                    "user_answer": user_answer,
                    "is_correct": is_correct,
                    "time_spent": time_spent,
                    "answered_at": datetime.now().isoformat(),
                }
            )

            correct_count = row["correct_answers"] + (1 if is_correct else 0)
            current_q = row["current_question"] + 1

            cur.execute(
                """
                UPDATE quiz_sessions SET
                    current_question = %s,
                    correct_answers = %s,
                    answers = %s,
                    updated_at = CURRENT_TIMESTAMP
                WHERE id = %s
                RETURNING *
            """,
                (current_q, correct_count, json.dumps(answers), session_id),
            )

            row = cur.fetchone()
            if not row:
                return None
            return self._row_to_session(row)

    def complete_session(self, session_id: str) -> QuizSession:
        """Mark session as completed"""
        with self.session_manager.cursor() as cur:
            cur.execute(
                """
                UPDATE quiz_sessions SET
                    status = 'completed',
                    completed_at = CURRENT_TIMESTAMP,
                    updated_at = CURRENT_TIMESTAMP
                WHERE id = %s
                RETURNING *
            """,
                (session_id,),
            )
            row = cur.fetchone()
            return self._row_to_session(row)

    # ========================================================================
    # DELETE Operations
    # ========================================================================

    def delete_session(self, session_id: str) -> bool:
        """Delete a session"""
        with self.session_manager.cursor() as cur:
            cur.execute(
                """
                DELETE FROM quiz_sessions WHERE id = %s
            """,
                (session_id,),
            )
            return cur.rowcount > 0

    def delete_old_sessions(
        self,
        user_id: int = 0,
        older_than_days: int = 90,
    ) -> int:
        """Delete sessions older than specified days"""
        with self.session_manager.cursor() as cur:
            cur.execute(
                """
                DELETE FROM quiz_sessions
                WHERE user_id = %s
                AND created_at < CURRENT_TIMESTAMP - INTERVAL '%s days'
            """,
                (user_id, older_than_days),
            )
            return cur.rowcount

    # ========================================================================
    # QUERY Operations
    # ========================================================================

    def count(self, user_id: int = 0, status: str | None = None) -> int:
        """Count sessions"""
        with self.session_manager.cursor(commit=False) as cur:
            if status:
                cur.execute(
                    """
                    SELECT COUNT(*) as count FROM quiz_sessions
                    WHERE user_id = %s AND status = %s
                """,
                    (user_id, status),
                )
            else:
                cur.execute(
                    """
                    SELECT COUNT(*) as count FROM quiz_sessions
                    WHERE user_id = %s
                """,
                    (user_id,),
                )
            result = cur.fetchone()
            return result["count"] if result else 0

    def get_stats(self, user_id: int = 0) -> dict:
        """Get session statistics"""
        with self.session_manager.cursor(commit=False) as cur:
            # Overall stats
            cur.execute(
                """
                SELECT
                    COUNT(*) as total_sessions,
                    SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) as completed,
                    AVG(CASE WHEN total_questions > 0
                        THEN (correct_answers::float / total_questions * 100)
                        ELSE 0 END) as average_score
                FROM quiz_sessions
                WHERE user_id = %s
            """,
                (user_id,),
            )
            overall = cur.fetchone()
            if not overall:
                return {"total_sessions": 0, "completed": 0, "average_score": 0, "by_domain": {}}

            # By domain
            cur.execute(
                """
                SELECT
                    domain,
                    COUNT(*) as sessions,
                    AVG(CASE WHEN total_questions > 0
                        THEN (correct_answers::float / total_questions * 100)
                        ELSE 0 END) as avg_score
                FROM quiz_sessions
                WHERE user_id = %s AND domain IS NOT NULL
                GROUP BY domain
            """,
                (user_id,),
            )
            by_domain = {
                row["domain"]: {"sessions": row["sessions"], "average_score": round(row["avg_score"] or 0, 2)}
                for row in cur.fetchall()
            }

            return {
                "total_sessions": overall["total_sessions"] or 0,
                "completed": overall["completed"] or 0,
                "average_score": round(overall["average_score"] or 0, 2),
                "by_domain": by_domain,
            }

    # ========================================================================
    # Helper Methods
    # ========================================================================

    def _row_to_session(self, row: dict) -> QuizSession:
        """Convert database row to QuizSession object"""
        # Parse answers from JSONB array to dict
        answers_list = json.loads(row["answers"]) if row["answers"] else []
        answers_dict = {
            ans.get("question_id", ""): ans.get("answer", "") for ans in answers_list if isinstance(ans, dict)
        }

        from core.commons.enums import QuizStatus

        status_value = row["status"]
        try:
            status = QuizStatus(status_value) if isinstance(status_value, str) else status_value
        except (ValueError, AttributeError):
            status = QuizStatus.ACTIVE

        return QuizSession(
            session_id=row["id"],
            user_id=row["user_id"],
            domain=row["domain"],
            topics=row["topics"] or [],
            difficulty=row["difficulty"],
            total_questions=row["total_questions"],
            correct_answers=row["correct_answers"],
            status=status,
            start_time=row["started_at"].isoformat() if row["started_at"] else datetime.now().isoformat(),
            end_time=row["completed_at"].isoformat() if row["completed_at"] else None,
            questions_attempted=row["question_ids"] or [],
            answers=answers_dict,
        )
