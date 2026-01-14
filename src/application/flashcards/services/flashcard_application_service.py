"""
Flashcard Application Service

Application layer service that orchestrates domain services for flashcard operations.
This service adapts domain logic to web application needs following hexagonal architecture.
"""

from ..schemas import (
    BrowseFlashcardsRequest,
    BrowseFlashcardsResponse,
    DomainStatsResponse,
    FlashcardResponse,
    FlashcardStatsResponse,
    ProgressDashboardResponse,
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
        import logging

        logger = logging.getLogger(__name__)
        logger.warning(f"DEBUG: Creating FlashcardResponse with card.id={repr(card.id)}, type={type(card.id)}")
        response = FlashcardResponse(
            card_id=card.id,
            front=card.front,
            back=card.back,
            domain=card.category,
            next_review=card.next_review,
            ease_factor=card.ease_factor,
            interval_days=card.interval_days,
            review_count=card.review_count,
            topics=[],
        )
        logger.warning(f"DEBUG: FlashcardResponse created with card_id={repr(response.card_id)}")
        return response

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

    def get_progress_dashboard(self) -> ProgressDashboardResponse:
        """
        Get comprehensive progress dashboard statistics.

        Returns:
            ProgressDashboardResponse with all progress metrics
        """
        from datetime import datetime, timedelta

        try:
            with self.db_manager.cursor(commit=False) as cur:
                # === FLASHCARD STATISTICS ===
                cur.execute("SELECT COUNT(*) as count FROM flashcards")
                total_cards = cur.fetchone()["count"]

                cur.execute("SELECT COUNT(*) as count FROM flashcards WHERE review_count > 0")
                cards_reviewed_ever = cur.fetchone()["count"]

                cur.execute("SELECT COUNT(*) as count FROM flashcards WHERE next_review <= CURRENT_TIMESTAMP")
                cards_due_today = cur.fetchone()["count"]

                seven_days_ago = datetime.now() - timedelta(days=7)
                cur.execute(
                    "SELECT COUNT(*) as count FROM flashcards WHERE last_reviewed >= %s", (seven_days_ago,)
                )
                cards_reviewed_7d = cur.fetchone()["count"]

                # Count cards reviewed today
                cur.execute(
                    """SELECT COUNT(*) as count
                       FROM flashcards
                       WHERE DATE(last_reviewed) = CURRENT_DATE"""
                )
                cards_reviewed_today = cur.fetchone()["count"]

                cur.execute("SELECT AVG(ease_factor) as avg_ease FROM flashcards WHERE review_count > 0")
                result = cur.fetchone()
                avg_ease_factor = result["avg_ease"] if result and result["avg_ease"] else 2.5

                # Calculate average cards per active day
                cur.execute(
                    """SELECT COUNT(DISTINCT DATE(last_reviewed)) as active_days,
                              COUNT(*) as total_reviews
                       FROM flashcards WHERE last_reviewed IS NOT NULL"""
                )
                active_days_result = cur.fetchone()
                active_days = active_days_result["active_days"] if active_days_result["active_days"] else 0
                avg_cards_per_day = (active_days_result["total_reviews"] / active_days) if active_days > 0 else 0

                # Calculate percentage of cards studied
                cards_studied_percent = (cards_reviewed_ever / total_cards * 100) if total_cards > 0 else 0

                # === QUIZ STATISTICS ===
                cur.execute("SELECT COUNT(*) as count FROM question_attempts")
                total_quiz_attempts = cur.fetchone()["count"]

                cur.execute("SELECT COUNT(*) as count FROM question_attempts WHERE is_correct = true")
                correct_quiz_answers = cur.fetchone()["count"]

                cur.execute("SELECT COUNT(*) as count FROM question_attempts WHERE DATE(timestamp) = CURRENT_DATE")
                quiz_attempts_today = cur.fetchone()["count"]

                cur.execute(
                    "SELECT COUNT(*) as count FROM question_attempts "
                    "WHERE DATE(timestamp) = CURRENT_DATE AND is_correct = true"
                )
                correct_quiz_answers_today = cur.fetchone()["count"]

                quiz_accuracy = (
                    (correct_quiz_answers / total_quiz_attempts * 100) if total_quiz_attempts > 0 else 0
                )

                quiz_accuracy_today = (
                    (correct_quiz_answers_today / quiz_attempts_today * 100) if quiz_attempts_today > 0 else 0
                )

                # Cards by progress level
                cur.execute(
                    """
                    SELECT
                        COUNT(*) FILTER (WHERE repetitions = 0 AND review_count > 0) as struggling,
                        COUNT(*) FILTER (WHERE repetitions = 1) as learning,
                        COUNT(*) FILTER (WHERE repetitions = 2) as progressing,
                        COUNT(*) FILTER (WHERE repetitions >= 3) as mastered
                    FROM flashcards
                """
                )
                progress_levels_row = cur.fetchone()
                progress_levels = {
                    "struggling": progress_levels_row["struggling"],
                    "learning": progress_levels_row["learning"],
                    "progressing": progress_levels_row["progressing"],
                    "mastered": progress_levels_row["mastered"],
                }

                # Per-domain breakdown with domain mapping
                cur.execute(
                    """SELECT
                              f.domain,
                              COUNT(f.*) as total,
                              COUNT(f.*) FILTER (WHERE f.review_count > 0) as reviewed,
                              COUNT(f.*) FILTER (
                                  WHERE f.repetitions = 0 AND f.review_count > 0
                              ) as struggling,
                              COUNT(f.*) FILTER (WHERE f.repetitions = 1) as learning,
                              COUNT(f.*) FILTER (WHERE f.repetitions = 2) as progressing,
                              COUNT(f.*) FILTER (WHERE f.repetitions >= 3) as mastered,
                              AVG(f.ease_factor) as avg_ease,
                              (
                                  SELECT COUNT(*) FROM question_attempts qa
                                  WHERE qa.domain = CASE
                                      WHEN f.domain = 'Troubleshooting and Optimization' THEN 'Optimization'
                                      ELSE f.domain
                                  END
                              ) as quiz_attempts,
                              (
                                  SELECT COUNT(*) FROM question_attempts qa
                                  WHERE qa.domain = CASE
                                      WHEN f.domain = 'Troubleshooting and Optimization' THEN 'Optimization'
                                      ELSE f.domain
                                  END
                                  AND qa.is_correct = true
                              ) as quiz_correct,
                              (
                                  SELECT COUNT(*) FROM questions qs
                                  WHERE qs.domain = CASE
                                      WHEN f.domain = 'Troubleshooting and Optimization' THEN 'Optimization'
                                      ELSE f.domain
                                  END
                              ) as quiz_questions
                       FROM flashcards f
                       GROUP BY f.domain
                       ORDER BY f.domain"""
                )
                domain_stats = []
                for row in cur.fetchall():
                    quiz_acc = (
                        (row["quiz_correct"] / row["quiz_attempts"] * 100) if row["quiz_attempts"] > 0 else 0
                    )

                    # Calculate mastery: weight quiz based on coverage of available questions
                    flashcard_mastery = (row["mastered"] / row["total"] * 100) if row["total"] > 0 else 0

                    # If there are quiz questions, calculate quiz weight based on coverage
                    if row["quiz_questions"] > 0 and row["quiz_attempts"] > 0:
                        # Quiz weight: min(0.4, attempts/questions * 0.4)
                        # Max out at 40% when all questions attempted
                        quiz_coverage = min(1.0, row["quiz_attempts"] / row["quiz_questions"])
                        quiz_weight = 0.4 * quiz_coverage
                        flashcard_weight = 1.0 - quiz_weight
                        combined_mastery = (flashcard_mastery * flashcard_weight) + (quiz_acc * quiz_weight)
                    else:
                        combined_mastery = flashcard_mastery

                    domain_stats.append(
                        DomainStatsResponse(
                            domain=row["domain"],
                            total=row["total"],
                            reviewed=row["reviewed"],
                            struggling=row["struggling"],
                            learning=row["learning"],
                            progressing=row["progressing"],
                            mastered=row["mastered"],
                            avg_ease=row["avg_ease"] if row["avg_ease"] else 2.5,
                            mastery_percent=combined_mastery,
                            quiz_attempts=row["quiz_attempts"],
                            quiz_correct=row["quiz_correct"],
                            quiz_accuracy=quiz_acc,
                            quiz_questions=row["quiz_questions"],
                        )
                    )

                # Upcoming review calendar
                cur.execute(
                    """SELECT DATE(next_review) as review_date, COUNT(*) as card_count
                       FROM flashcards
                       WHERE next_review BETWEEN CURRENT_DATE AND CURRENT_DATE + INTERVAL '30 days'
                       GROUP BY DATE(next_review)
                       ORDER BY DATE(next_review)
                       LIMIT 30"""
                )
                calendar_data = [
                    {"date": row["review_date"], "count": row["card_count"]} for row in cur.fetchall()
                ]

                # Study recommendations
                cur.execute(
                    """SELECT domain, COUNT(*) as due_count
                       FROM flashcards
                       WHERE next_review <= CURRENT_TIMESTAMP
                       GROUP BY domain
                       ORDER BY due_count DESC
                       LIMIT 3"""
                )
                recommendations = [
                    {"domain": row["domain"], "due_count": row["due_count"]}
                    for row in cur.fetchall()
                    if row["due_count"] > 0
                ]

                # Questions due for review
                cur.execute(
                    """SELECT COUNT(*) as count
                       FROM questions
                       WHERE next_review IS NULL OR next_review <= CURRENT_TIMESTAMP"""
                )
                questions_due = cur.fetchone()["count"]

                # Total questions and reviewed questions
                cur.execute("SELECT COUNT(*) as count FROM questions")
                total_questions = cur.fetchone()["count"]

                cur.execute("SELECT COUNT(*) as count FROM questions WHERE review_count > 0")
                questions_reviewed = cur.fetchone()["count"]

                cur.execute("SELECT COUNT(*) as count FROM questions WHERE DATE(last_reviewed) = CURRENT_DATE")
                questions_due_today = cur.fetchone()["count"]

                # Calculate average questions per active day
                cur.execute(
                    """SELECT COUNT(DISTINCT DATE(timestamp)) as active_days,
                              COUNT(*) as total_attempts
                       FROM question_attempts"""
                )
                q_active_days_result = cur.fetchone()
                q_active_days = q_active_days_result["active_days"] if q_active_days_result["active_days"] else 0
                avg_questions_per_day = (
                    (q_active_days_result["total_attempts"] / q_active_days) if q_active_days > 0 else 0
                )

                # Calculate percentage of questions answered
                questions_answered_percent = (
                    (questions_reviewed / total_questions * 100) if total_questions > 0 else 0
                )

                # Question progress levels (SM-2 states)
                cur.execute(
                    """
                    SELECT
                        COUNT(*) FILTER (WHERE review_count = 0) as never_reviewed,
                        COUNT(*) FILTER (WHERE review_count > 0 AND repetitions <= 1) as learning,
                        COUNT(*) FILTER (WHERE repetitions = 2 OR repetitions = 3) as progressing,
                        COUNT(*) FILTER (WHERE repetitions >= 4) as mastered
                    FROM questions
                """
                )
                question_progress_row = cur.fetchone()
                question_progress = {
                    "never_reviewed": question_progress_row["never_reviewed"],
                    "learning": question_progress_row["learning"],
                    "progressing": question_progress_row["progressing"],
                    "mastered": question_progress_row["mastered"],
                }

                return ProgressDashboardResponse(
                    total_cards=total_cards,
                    cards_reviewed_ever=cards_reviewed_ever,
                    cards_due_today=cards_due_today,
                    cards_reviewed_7d=cards_reviewed_7d,
                    cards_reviewed_today=cards_reviewed_today,
                    avg_ease_factor=avg_ease_factor,
                    total_quiz_attempts=total_quiz_attempts,
                    correct_quiz_answers=correct_quiz_answers,
                    quiz_attempts_today=quiz_attempts_today,
                    quiz_accuracy=quiz_accuracy,
                    quiz_accuracy_today=quiz_accuracy_today,
                    correct_quiz_answers_today=correct_quiz_answers_today,
                    progress_levels=progress_levels,
                    domain_stats=domain_stats,
                    calendar_data=calendar_data,
                    recommendations=recommendations,
                    cards_studied_percent=cards_studied_percent,
                    avg_cards_per_day=avg_cards_per_day,
                    questions_due=questions_due,
                    total_questions=total_questions,
                    questions_reviewed=questions_reviewed,
                    questions_due_today=questions_due_today,
                    question_progress=question_progress,
                    questions_answered_percent=questions_answered_percent,
                    avg_questions_per_day=avg_questions_per_day,
                )
        except Exception:
            # Return empty stats on error
            return ProgressDashboardResponse(
                total_cards=0,
                cards_reviewed_ever=0,
                cards_due_today=0,
                cards_reviewed_7d=0,
                cards_reviewed_today=0,
                avg_ease_factor=2.5,
                total_quiz_attempts=0,
                correct_quiz_answers=0,
                quiz_attempts_today=0,
                quiz_accuracy=0,
                progress_levels={"struggling": 0, "learning": 0, "progressing": 0, "mastered": 0},
                domain_stats=[],
                calendar_data=[],
                recommendations=[],
            )
