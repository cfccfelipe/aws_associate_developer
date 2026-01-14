"""PostgreSQL Flashcard Repository Implementation

Implements FlashcardRepositoryPort using PostgreSQL for flashcard persistence.
Handles spaced repetition scheduling and review tracking.
"""

from datetime import datetime

from core.domains.flashcard import FlashCard
from core.ports.flashcard_repository import FlashcardRepositoryPort
from infrastructure.database.database_session_manager import DatabaseSessionManager


class PostgreSQLFlashcardRepository(FlashcardRepositoryPort):
    """Flashcard repository using PostgreSQL"""

    def __init__(self, session_manager: DatabaseSessionManager):
        """
        Initialize repository

        Args:
            session_manager: Database session manager
        """
        self.session_manager = session_manager
        # Database is already initialized from scripts/init_db.sql
        # No need to call _init_database()

    def _init_database(self):
        """Create flashcard table if not exists"""
        with self.session_manager.cursor() as cur:
            cur.execute("""
                CREATE TABLE IF NOT EXISTS flashcards (
                    id VARCHAR(255) PRIMARY KEY,
                    user_id INTEGER NOT NULL DEFAULT 0,
                    question_id VARCHAR(255) NOT NULL,
                    front TEXT NOT NULL,
                    back TEXT NOT NULL,
                    domain VARCHAR(100) NOT NULL,
                    topic VARCHAR(255),
                    ease_factor FLOAT DEFAULT 2.5,
                    interval_days FLOAT DEFAULT 0,
                    repetitions INTEGER DEFAULT 0,
                    last_reviewed TIMESTAMP,
                    next_review TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                )
            """)

            # Indexes for efficient queries
            cur.execute("""
                CREATE INDEX IF NOT EXISTS idx_flashcards_user_id
                ON flashcards(user_id)
            """)
            cur.execute("""
                CREATE INDEX IF NOT EXISTS idx_flashcards_next_review
                ON flashcards(user_id, next_review)
            """)
            cur.execute("""
                CREATE INDEX IF NOT EXISTS idx_flashcards_domain
                ON flashcards(user_id, domain)
            """)

    # ========================================================================
    # CREATE Operations
    # ========================================================================

    def add_flashcard(self, flashcard: FlashCard) -> FlashCard:
        """Add a new flashcard"""
        with self.session_manager.cursor() as cur:
            cur.execute(
                """
                INSERT INTO flashcards (
                    card_id, question_id, front, back, domain, topics,
                    ease_factor, interval_days, review_count,
                    last_reviewed, next_review
                ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
                ON CONFLICT (card_id) DO UPDATE SET
                    front = EXCLUDED.front,
                    back = EXCLUDED.back,
                    domain = EXCLUDED.domain,
                    topics = EXCLUDED.topics
            """,
                (
                    flashcard.id,  # card_id
                    flashcard.id,  # question_id (same as card_id for concept flashcards)
                    flashcard.front,
                    flashcard.back,
                    flashcard.category,  # domain mapped from category
                    [],  # topics (empty array for now)
                    flashcard.ease_factor,
                    flashcard.interval_days,
                    flashcard.review_count,
                    flashcard.last_reviewed,
                    flashcard.next_review,
                ),
            )
        return flashcard

    def add_flashcards(self, flashcards: list[FlashCard]) -> int:
        """Add multiple flashcards in bulk"""
        count = 0
        with self.session_manager.cursor() as cur:
            for flashcard in flashcards:
                cur.execute(
                    """
                    INSERT INTO flashcards (
                        id, user_id, question_id, front, back, domain, topic,
                        ease_factor, interval_days, repetitions,
                        last_reviewed, next_review
                    ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
                    ON CONFLICT (id) DO NOTHING
                """,
                    (
                        flashcard.id,
                        0,  # user_id default
                        flashcard.id,  # question_id same as id
                        flashcard.front,
                        flashcard.back,
                        flashcard.category,  # domain mapped from category
                        None,  # topic
                        2.5,  # ease_factor default
                        0,  # interval_days
                        flashcard.review_count,  # repetitions mapped from review_count
                        flashcard.last_reviewed,
                        flashcard.next_review,
                    ),
                )
                count += 1
        return count

    # ========================================================================
    # READ Operations
    # ========================================================================

    def get_by_id(self, flashcard_id: str) -> FlashCard | None:
        """Get flashcard by ID"""
        with self.session_manager.cursor(commit=False) as cur:
            cur.execute(
                """
                SELECT * FROM flashcards WHERE card_id = %s
            """,
                (flashcard_id,),
            )
            row = cur.fetchone()
            return self._row_to_flashcard(row) if row else None

    def get_all(self, user_id: int = 0) -> list[FlashCard]:
        """Get all flashcards for a user"""
        with self.session_manager.cursor(commit=False) as cur:
            cur.execute(
                """
                SELECT * FROM flashcards
                WHERE user_id = %s
                ORDER BY created_at DESC
            """,
                (user_id,),
            )
            return [self._row_to_flashcard(row) for row in cur.fetchall()]

    def get_due_for_review(
        self,
        user_id: int = 0,
        limit: int | None = None,
    ) -> list[FlashCard]:
        """Get flashcards due for review"""
        with self.session_manager.cursor(commit=False) as cur:
            query = """
                SELECT * FROM flashcards
                WHERE next_review <= CURRENT_TIMESTAMP
                ORDER BY next_review ASC
            """
            if limit:
                query += f" LIMIT {limit}"

            cur.execute(query)
            return [self._row_to_flashcard(row) for row in cur.fetchall()]

    def get_by_domain(self, domain: str, user_id: int = 0) -> list[FlashCard]:
        """Get flashcards for a specific domain"""
        with self.session_manager.cursor(commit=False) as cur:
            cur.execute(
                """
                SELECT * FROM flashcards
                WHERE user_id = %s AND domain = %s
                ORDER BY created_at DESC
            """,
                (user_id, domain),
            )
            return [self._row_to_flashcard(row) for row in cur.fetchall()]

    def get_by_topic(self, topic: str, user_id: int = 0) -> list[FlashCard]:
        """Get flashcards for a specific topic"""
        with self.session_manager.cursor(commit=False) as cur:
            cur.execute(
                """
                SELECT * FROM flashcards
                WHERE user_id = %s AND topic = %s
                ORDER BY created_at DESC
            """,
                (user_id, topic),
            )
            return [self._row_to_flashcard(row) for row in cur.fetchall()]

    # ========================================================================
    # UPDATE Operations
    # ========================================================================

    def update_flashcard(self, flashcard: FlashCard) -> FlashCard:
        """Update an existing flashcard"""
        with self.session_manager.cursor() as cur:
            cur.execute(
                """
                UPDATE flashcards SET
                    front = %s, back = %s, domain = %s,
                    ease_factor = %s, interval_days = %s, review_count = %s,
                    repetitions = %s, last_reviewed = %s, next_review = %s
                WHERE card_id = %s
            """,
                (
                    flashcard.front,
                    flashcard.back,
                    flashcard.category,  # domain mapped from category
                    flashcard.ease_factor,
                    flashcard.interval_days,
                    flashcard.review_count,
                    flashcard.repetitions,
                    flashcard.last_reviewed,
                    flashcard.next_review,
                    flashcard.id,
                ),
            )
        return flashcard

    def update(self, flashcard: FlashCard) -> FlashCard:
        """Alias for update_flashcard to match service interface"""
        return self.update_flashcard(flashcard)

    def record_review(
        self,
        flashcard_id: str,
        rating: str,
        next_review: datetime,
        ease_factor: float,
        repetitions: int,
    ) -> FlashCard:
        """Record a flashcard review"""
        with self.session_manager.cursor() as cur:
            cur.execute(
                """
                UPDATE flashcards SET
                    ease_factor = %s,
                    repetitions = %s,
                    last_reviewed = CURRENT_TIMESTAMP,
                    next_review = %s,
                    updated_at = CURRENT_TIMESTAMP
                WHERE id = %s
                RETURNING *
            """,
                (ease_factor, repetitions, next_review, flashcard_id),
            )
            row = cur.fetchone()
            if not row:
                return None
            return self._row_to_flashcard(row)

    # ========================================================================
    # DELETE Operations
    # ========================================================================

    def delete_flashcard(self, flashcard_id: str) -> bool:
        """Delete a flashcard"""
        with self.session_manager.cursor() as cur:
            cur.execute(
                """
                DELETE FROM flashcards WHERE id = %s
            """,
                (flashcard_id,),
            )
            return cur.rowcount > 0

    def delete_by_domain(self, domain: str, user_id: int = 0) -> int:
        """Delete all flashcards in a domain"""
        with self.session_manager.cursor() as cur:
            cur.execute(
                """
                DELETE FROM flashcards
                WHERE user_id = %s AND domain = %s
            """,
                (user_id, domain),
            )
            return cur.rowcount

    # ========================================================================
    # QUERY Operations
    # ========================================================================

    def count(self, user_id: int = 0, domain: str | None = None) -> int:
        """Count flashcards"""
        with self.session_manager.cursor(commit=False) as cur:
            if domain:
                cur.execute(
                    """
                    SELECT COUNT(*) as count FROM flashcards
                    WHERE user_id = %s AND domain = %s
                """,
                    (user_id, domain),
                )
            else:
                cur.execute(
                    """
                    SELECT COUNT(*) as count FROM flashcards
                    WHERE user_id = %s
                """,
                    (user_id,),
                )
            result = cur.fetchone()
            return result["count"] if result else 0 if result else 0

    def get_stats(self, user_id: int = 0) -> dict:
        """Get flashcard statistics"""
        with self.session_manager.cursor(commit=False) as cur:
            # Total and mastered count
            cur.execute(
                """
                SELECT
                    COUNT(*) as total,
                    SUM(CASE WHEN repetitions >= 3 THEN 1 ELSE 0 END) as mastered,
                    SUM(CASE WHEN repetitions > 0 AND repetitions < 3 THEN 1 ELSE 0 END) as learning,
                    SUM(CASE WHEN next_review <= CURRENT_TIMESTAMP THEN 1 ELSE 0 END) as due
                FROM flashcards
                WHERE user_id = %s
            """,
                (user_id,),
            )
            stats = cur.fetchone()
            if not stats:
                return {"total": 0, "mastered": 0, "learning": 0, "due": 0, "by_domain": {}}

            # By domain
            cur.execute(
                """
                SELECT domain, COUNT(*) as count
                FROM flashcards
                WHERE user_id = %s
                GROUP BY domain
            """,
                (user_id,),
            )
            by_domain = {row["domain"]: row["count"] for row in cur.fetchall()}

            return {
                "total": stats["total"] or 0,
                "mastered": stats["mastered"] or 0,
                "learning": stats["learning"] or 0,
                "due": stats["due"] or 0,
                "by_domain": by_domain,
            }

    # ========================================================================
    # Helper Methods
    # ========================================================================

    def _row_to_flashcard(self, row: dict) -> FlashCard:
        """Convert database row to FlashCard object"""
        return FlashCard(
            id=row["card_id"],  # Use card_id as the primary identifier
            category=row["domain"],  # domain mapped to category
            front=row["front"],
            back=row["back"],
            difficulty=0,  # Map from ease_factor/repetitions if needed
            last_reviewed=row["last_reviewed"].isoformat() if row["last_reviewed"] else None,
            next_review=row["next_review"].isoformat() if row["next_review"] else None,
            review_count=row["review_count"],  # Use review_count column
            correct_count=0,  # Not tracked in DB yet
            ease_factor=float(row["ease_factor"]),
            interval_days=int(row["interval_days"]),
            repetitions=row["review_count"],  # Map review_count to repetitions for SM-2
        )
