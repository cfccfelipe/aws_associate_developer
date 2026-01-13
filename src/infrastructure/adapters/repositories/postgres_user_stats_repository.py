"""PostgreSQL User Stats Repository Implementation

Implements UserStatsRepositoryPort using PostgreSQL for user statistics persistence.
Handles performance tracking, domain/topic statistics, and progress monitoring.
"""

import json

from core.domains.user_stats import UserStats
from core.ports.user_stats_repository import UserStatsRepositoryPort
from infrastructure.database.database_session_manager import DatabaseSessionManager


class PostgreSQLUserStatsRepository(UserStatsRepositoryPort):
    """User statistics repository using PostgreSQL"""

    def __init__(self, session_manager: DatabaseSessionManager):
        """
        Initialize repository

        Args:
            session_manager: Database session manager
        """
        self.session_manager = session_manager
        # Database is already initialized from scripts/init_db.sql

    def _init_database(self):
        """Create user_stats table if not exists"""
        with self.session_manager.cursor() as cur:
            cur.execute("""
                CREATE TABLE IF NOT EXISTS user_stats (
                    user_id INTEGER PRIMARY KEY,
                    total_questions_attempted INTEGER DEFAULT 0,
                    correct_answers INTEGER DEFAULT 0,
                    by_domain JSONB DEFAULT '{}'::jsonb,
                    by_topic JSONB DEFAULT '{}'::jsonb,
                    question_history JSONB DEFAULT '[]'::jsonb,
                    sessions TEXT[] DEFAULT ARRAY[]::TEXT[],
                    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                )
            """)

            # Index for quick lookups
            cur.execute("""
                CREATE INDEX IF NOT EXISTS idx_user_stats_user_id
                ON user_stats(user_id)
            """)

    # ========================================================================
    # CREATE/UPDATE Operations
    # ========================================================================

    def save(self, stats: UserStats) -> UserStats:
        """Save or update user statistics"""
        with self.session_manager.cursor() as cur:
            cur.execute(
                """
                INSERT INTO user_stats (
                    user_id, total_questions_attempted, correct_answers,
                    by_domain, by_topic, question_history, sessions
                ) VALUES (%s, %s, %s, %s, %s, %s, %s)
                ON CONFLICT (user_id) DO UPDATE SET
                    total_questions_attempted = EXCLUDED.total_questions_attempted,
                    correct_answers = EXCLUDED.correct_answers,
                    by_domain = EXCLUDED.by_domain,
                    by_topic = EXCLUDED.by_topic,
                    question_history = EXCLUDED.question_history,
                    sessions = EXCLUDED.sessions,
                    updated_at = CURRENT_TIMESTAMP
            """,
                (
                    stats.user_id,
                    stats.total_questions_attempted,
                    stats.correct_answers,
                    json.dumps(stats.by_domain),
                    json.dumps(stats.by_topic),
                    json.dumps(stats.question_history),
                    stats.sessions,
                ),
            )
        return stats

    # ========================================================================
    # READ Operations
    # ========================================================================

    def get_by_user_id(self, user_id: int = 0) -> UserStats | None:
        """Get statistics for a user"""
        with self.session_manager.cursor(commit=False) as cur:
            cur.execute(
                """
                SELECT * FROM user_stats WHERE user_id = %s
            """,
                (user_id,),
            )
            row = cur.fetchone()
            return self._row_to_stats(row) if row else None

    def get_or_create(self, user_id: int = 0) -> UserStats:
        """Get stats for user, creating if doesn't exist"""
        stats = self.get_by_user_id(user_id)
        if stats:
            return stats

        # Create new stats
        new_stats = UserStats(user_id=user_id)
        return self.save(new_stats)

    # ========================================================================
    # UPDATE Operations
    # ========================================================================

    def record_attempt(
        self,
        user_id: int,
        question_id: str,
        domain: str,
        topic: str | None,
        is_correct: bool,
        time_spent: float | None = None,
    ) -> UserStats:
        """Record a question attempt"""
        stats = self.get_or_create(user_id)

        # Update overall stats
        stats.total_questions_attempted += 1
        if is_correct:
            stats.correct_answers += 1

        # Update domain stats
        if domain not in stats.by_domain:
            stats.by_domain[domain] = {"total": 0, "correct": 0}
        stats.by_domain[domain]["total"] += 1
        if is_correct:
            stats.by_domain[domain]["correct"] += 1

        # Update topic stats
        if topic:
            if topic not in stats.by_topic:
                stats.by_topic[topic] = {"total": 0, "correct": 0}
            stats.by_topic[topic]["total"] += 1
            if is_correct:
                stats.by_topic[topic]["correct"] += 1

        # Add to history
        stats.question_history.append(
            {
                "question_id": question_id,
                "domain": domain,
                "topic": topic,
                "is_correct": is_correct,
                "time_spent": time_spent,
            }
        )

        return self.save(stats)

    def add_session(self, user_id: int, session_id: str) -> UserStats:
        """Add session to user's history"""
        stats = self.get_or_create(user_id)
        if session_id not in stats.sessions:
            stats.sessions.append(session_id)
        return self.save(stats)

    def update_domain_stats(
        self,
        user_id: int,
        domain: str,
        total: int,
        correct: int,
    ) -> UserStats:
        """Update domain-specific statistics"""
        stats = self.get_or_create(user_id)

        if domain not in stats.by_domain:
            stats.by_domain[domain] = {"total": 0, "correct": 0}

        stats.by_domain[domain]["total"] += total
        stats.by_domain[domain]["correct"] += correct

        return self.save(stats)

    def update_topic_stats(
        self,
        user_id: int,
        topic: str,
        total: int,
        correct: int,
    ) -> UserStats:
        """Update topic-specific statistics"""
        stats = self.get_or_create(user_id)

        if topic not in stats.by_topic:
            stats.by_topic[topic] = {"total": 0, "correct": 0}

        stats.by_topic[topic]["total"] += total
        stats.by_topic[topic]["correct"] += correct

        return self.save(stats)

    # ========================================================================
    # DELETE Operations
    # ========================================================================

    def delete(self, user_id: int) -> bool:
        """Delete user statistics"""
        with self.session_manager.cursor() as cur:
            cur.execute(
                """
                DELETE FROM user_stats WHERE user_id = %s
            """,
                (user_id,),
            )
            return cur.rowcount > 0

    def reset_stats(self, user_id: int) -> UserStats:
        """Reset all statistics for a user"""
        new_stats = UserStats(user_id=user_id)
        return self.save(new_stats)

    # ========================================================================
    # QUERY Operations
    # ========================================================================

    def get_domain_performance(self, user_id: int) -> dict[str, dict]:
        """Get performance breakdown by domain"""
        stats = self.get_by_user_id(user_id)
        if not stats:
            return {}

        result = {}
        for domain, data in stats.by_domain.items():
            total = data.get("total", 0)
            correct = data.get("correct", 0)
            accuracy = (correct / total * 100) if total > 0 else 0
            result[domain] = {
                "total": total,
                "correct": correct,
                "accuracy": round(accuracy, 2),
            }
        return result

    def get_topic_performance(self, user_id: int) -> dict[str, dict]:
        """Get performance breakdown by topic"""
        stats = self.get_by_user_id(user_id)
        if not stats:
            return {}

        result = {}
        for topic, data in stats.by_topic.items():
            total = data.get("total", 0)
            correct = data.get("correct", 0)
            accuracy = (correct / total * 100) if total > 0 else 0
            result[topic] = {
                "total": total,
                "correct": correct,
                "accuracy": round(accuracy, 2),
            }
        return result

    def get_weak_areas(self, user_id: int, threshold: float = 60.0) -> list[dict]:
        """Get domains/topics below accuracy threshold"""
        weak_areas = []

        # Check domains
        domain_perf = self.get_domain_performance(user_id)
        for domain, data in domain_perf.items():
            if data["total"] >= 3 and data["accuracy"] < threshold:
                weak_areas.append(
                    {
                        "type": "domain",
                        "name": domain,
                        "accuracy": data["accuracy"],
                        "total": data["total"],
                        "correct": data["correct"],
                    }
                )

        # Check topics
        topic_perf = self.get_topic_performance(user_id)
        for topic, data in topic_perf.items():
            if data["total"] >= 3 and data["accuracy"] < threshold:
                weak_areas.append(
                    {
                        "type": "topic",
                        "name": topic,
                        "accuracy": data["accuracy"],
                        "total": data["total"],
                        "correct": data["correct"],
                    }
                )

        return sorted(weak_areas, key=lambda x: x["accuracy"])

    def get_mastered_areas(self, user_id: int, threshold: float = 80.0) -> list[dict]:
        """Get domains/topics above mastery threshold"""
        mastered = []

        # Check domains
        domain_perf = self.get_domain_performance(user_id)
        for domain, data in domain_perf.items():
            if data["total"] >= 3 and data["accuracy"] >= threshold:
                mastered.append(
                    {
                        "type": "domain",
                        "name": domain,
                        "accuracy": data["accuracy"],
                        "total": data["total"],
                        "correct": data["correct"],
                    }
                )

        # Check topics
        topic_perf = self.get_topic_performance(user_id)
        for topic, data in topic_perf.items():
            if data["total"] >= 3 and data["accuracy"] >= threshold:
                mastered.append(
                    {
                        "type": "topic",
                        "name": topic,
                        "accuracy": data["accuracy"],
                        "total": data["total"],
                        "correct": data["correct"],
                    }
                )

        return sorted(mastered, key=lambda x: x["accuracy"], reverse=True)

    # ========================================================================
    # Helper Methods
    # ========================================================================

    def _row_to_stats(self, row: dict) -> UserStats:
        """Convert database row to UserStats object"""
        return UserStats(
            user_id=row["user_id"],
            total_questions_attempted=row["total_questions_attempted"],
            correct_answers=row["correct_answers"],
            by_domain=json.loads(row["by_domain"]) if row["by_domain"] else {},
            by_topic=json.loads(row["by_topic"]) if row["by_topic"] else {},
            question_history=json.loads(row["question_history"]) if row["question_history"] else [],
            sessions=row["sessions"] or [],
        )
