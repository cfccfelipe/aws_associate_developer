"""
Flashcard Application Service

Application layer service that orchestrates domain services for flashcard operations.
This service adapts domain logic to web application needs following hexagonal architecture.
"""

from ..schemas import (
    BrowseFlashcardsRequest,
    BrowseFlashcardsResponse,
    FlashcardResponse,
    FlashcardStatsResponse,
    ReviewCardRequest,
)


class FlashcardApplicationService:
    """
    Application service for flashcard operations.

    Responsibilities:
    - Orchestrate domain services
    - Adapt domain objects to web responses (DTOs)
    - Handle application-level concerns
    - Keep views thin and focused on HTTP concerns
    """

    def __init__(self):
        """Initialize with infrastructure dependencies"""
        from infrastructure.database.database_session_manager import DatabaseSessionManager
        from infrastructure.dependencies import get_flashcard_service, get_question_repository

        self.flashcard_service = get_flashcard_service()
        self.question_repo = get_question_repository()
        self.db_manager = DatabaseSessionManager()

    def get_flashcard_stats(self) -> FlashcardStatsResponse:
        """
        Get overall flashcard statistics.

        Returns:
            FlashcardStatsResponse with statistics
        """
        try:
            with self.db_manager.cursor(commit=False) as cur:
                # Total cards
                cur.execute("SELECT COUNT(*) as count FROM flashcards")
                total_cards = cur.fetchone()["count"]

                # Cards due for review today
                cur.execute("SELECT COUNT(*) as count FROM flashcards WHERE next_review <= CURRENT_TIMESTAMP")
                cards_due = cur.fetchone()["count"]

                # Mastered cards (reviewed 5+ times with interval > 30 days)
                cur.execute(
                    "SELECT COUNT(*) as count FROM flashcards WHERE review_count >= 5 AND interval_days > 30"
                )
                cards_mastered = cur.fetchone()["count"]

                # Study streak (simplified - just check if reviewed today)
                cur.execute(
                    """SELECT COUNT(DISTINCT DATE(next_review)) as count
                       FROM flashcards
                       WHERE review_count > 0"""
                )
                result = cur.fetchone()
                study_streak = result["count"] if result else 0

                return FlashcardStatsResponse(
                    total_cards=total_cards,
                    cards_due=cards_due,
                    cards_mastered=cards_mastered,
                    study_streak=study_streak,
                )
        except Exception:
            # Return empty stats on error
            return FlashcardStatsResponse(
                total_cards=0,
                cards_due=0,
                cards_mastered=0,
                study_streak=0,
            )

    def review_card(self, request_dto: ReviewCardRequest) -> None:
        """
        Review a flashcard with SM-2 algorithm.

        Args:
            request_dto: ReviewCardRequest with card_id and quality rating

        Raises:
            ValueError: If card_id or quality is invalid
        """
        self.flashcard_service.review_card(request_dto.card_id, request_dto.quality)

    def get_next_due_card(self) -> FlashcardResponse | None:
        """
        Get the next flashcard due for review.

        Returns:
            FlashcardResponse or None if no cards due
        """
        due_cards = self.flashcard_service.get_due_cards(limit=1)

        if not due_cards:
            return None

        # Convert domain entity to DTO
        card = due_cards[0]
        return FlashcardResponse(
            card_id=card.card_id,
            front=card.front,
            back=card.back,
            domain=card.domain,
            next_review=card.next_review,
            ease_factor=card.ease_factor,
            interval_days=card.interval_days,
            review_count=card.review_count,
            topics=card.topics,
        )

    def get_total_due_cards(self) -> int:
        """
        Get accurate count of all cards due for review.

        Returns:
            Count of due cards
        """
        try:
            with self.db_manager.cursor(commit=False) as cur:
                cur.execute("SELECT COUNT(*) as count FROM flashcards WHERE next_review <= CURRENT_TIMESTAMP")
                return cur.fetchone()["count"]
        except Exception:
            return 0

    def browse_flashcards(self, request_dto: BrowseFlashcardsRequest) -> BrowseFlashcardsResponse:
        """
        Browse flashcards with filtering, search, and sorting.

        Args:
            request_dto: BrowseFlashcardsRequest with filter parameters

        Returns:
            BrowseFlashcardsResponse with flashcards and metadata
        """
        # Build SQL query based on filters
        base_query = (
            "SELECT card_id, domain, front, back, next_review, ease_factor, "
            "interval_days, review_count, topics FROM flashcards WHERE 1=1"
        )
        params = []

        # Apply domain filter
        if request_dto.domain:
            base_query += " AND domain = %s"
            params.append(request_dto.domain)

        # Apply search filter
        if request_dto.search:
            base_query += " AND (front ILIKE %s OR back ILIKE %s)"
            params.append(f"%{request_dto.search}%")
            params.append(f"%{request_dto.search}%")

        # Apply sorting
        if request_dto.sort_by == "domain":
            base_query += " ORDER BY domain ASC, next_review ASC"
        else:  # next_review (urgency)
            base_query += " ORDER BY next_review ASC"

        # Add pagination
        offset = (request_dto.page - 1) * 20
        base_query += " LIMIT 20 OFFSET %s"
        params.append(offset)

        try:
            with self.db_manager.cursor(commit=False) as cur:
                # Get total count for pagination
                count_query = "SELECT COUNT(*) as count FROM flashcards WHERE 1=1"
                count_params = []

                if request_dto.domain:
                    count_query += " AND domain = %s"
                    count_params.append(request_dto.domain)

                if request_dto.search:
                    count_query += " AND (front ILIKE %s OR back ILIKE %s)"
                    count_params.append(f"%{request_dto.search}%")
                    count_params.append(f"%{request_dto.search}%")

                cur.execute(count_query, count_params)
                total_count = cur.fetchone()["count"]

                # Get flashcards
                cur.execute(base_query, params)
                flashcards_data = cur.fetchall()

                # Convert to DTOs
                flashcards = [
                    FlashcardResponse(
                        card_id=row["card_id"],
                        front=row["front"],
                        back=row["back"],
                        domain=row["domain"],
                        next_review=row["next_review"],
                        ease_factor=row["ease_factor"],
                        interval_days=row["interval_days"],
                        review_count=row["review_count"],
                        topics=row.get("topics", []),
                    )
                    for row in flashcards_data
                ]

                # Get unique domains for filter dropdown
                cur.execute("SELECT DISTINCT domain FROM flashcards ORDER BY domain")
                domains = [row["domain"] for row in cur.fetchall()]

                return BrowseFlashcardsResponse(
                    flashcards=flashcards,
                    domains=domains,
                    total_count=total_count,
                    page=request_dto.page,
                )
        except Exception:
            # Return empty response on error
            return BrowseFlashcardsResponse(
                flashcards=[],
                domains=[],
                total_count=0,
                page=request_dto.page,
            )

    def get_flashcard_by_id(self, card_id: str) -> FlashcardResponse | None:
        """
        Get a specific flashcard by ID.

        Args:
            card_id: The flashcard card_id

        Returns:
            FlashcardResponse or None if not found
        """
        try:
            with self.db_manager.cursor(commit=False) as cur:
                cur.execute(
                    """SELECT card_id, domain, front, back, next_review, ease_factor,
                              interval_days, review_count, last_reviewed, topics, created_at
                       FROM flashcards
                       WHERE card_id = %s""",
                    (card_id,),
                )
                row = cur.fetchone()

                if not row:
                    return None

                return FlashcardResponse(
                    card_id=row["card_id"],
                    front=row["front"],
                    back=row["back"],
                    domain=row["domain"],
                    next_review=row["next_review"],
                    ease_factor=row["ease_factor"],
                    interval_days=row["interval_days"],
                    review_count=row["review_count"],
                    topics=row.get("topics", []),
                )
        except Exception:
            return None
