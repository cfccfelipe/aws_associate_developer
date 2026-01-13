"""
Flashcard Service Implementation

Implements FlashcardServicePort with spaced repetition algorithm
and flashcard management.

Constitutional Principle II: Hexagonal Architecture Integrity
- NO file I/O in service layer
- NO in-memory caching in service layer
- Uses FlashcardRepositoryPort for all persistence
"""

from datetime import datetime
from typing import Any

from core.domains.flashcard import FlashCard
from core.domains.question import Question
from core.ports.flashcard_repository import FlashcardRepositoryPort
from core.ports.flashcard_service import FlashcardServicePort
from core.ports.question_repository import QuestionRepositoryPort


class FlashcardServiceImpl(FlashcardServicePort):
    """Implementation of flashcard service with spaced repetition"""

    def __init__(
        self,
        flashcard_repository: FlashcardRepositoryPort,
        question_repository: QuestionRepositoryPort,
    ):
        """
        Initialize the flashcard service

        Args:
            flashcard_repository: Repository for flashcard persistence
            question_repository: Repository for accessing questions
        """
        self.flashcard_repo = flashcard_repository
        self.question_repo = question_repository

    def create_flashcard_from_question(self, question: Question) -> FlashCard:
        """Create a flashcard from a question"""
        flashcard = FlashCard(  # type: ignore[call-arg]
            card_id=f"fc_{question.id}",
            question_id=question.id,
            front=question.text,
            back=f"Answer: {question.correct_answer}\n\nExplanation: {question.explanation}",
            domain=question.domain,
            topics=question.topics,
        )

        return self.flashcard_repo.add_flashcard(flashcard)

    def get_flashcard(self, card_id: str) -> FlashCard | None:
        """Get a specific flashcard by ID"""
        return self.flashcard_repo.get_by_id(card_id)  # type: ignore[return-value]

    def get_all_flashcards(self) -> list[FlashCard]:
        """Get all flashcards"""
        return self.flashcard_repo.get_all()  # type: ignore[return-value]

    def get_due_cards(self, domain: str | None = None, limit: int | None = None) -> list[FlashCard]:
        """
        Get flashcards that are due for review

        Args:
            domain: Filter by domain
            limit: Maximum number of cards to return

        Returns:
            List of due flashcards, sorted by due date
        """
        # Validate limit parameter
        if limit is not None:
            if limit < 1:
                from core.commons.exceptions import ValidationError

                raise ValidationError("limit", limit, "Must be at least 1")
            if limit > 1000:
                from core.commons.exceptions import ValidationError

                raise ValidationError("limit", limit, "Cannot exceed 1000 cards")

        return self.flashcard_repo.get_due_for_review(limit=limit)  # type: ignore[return-value,call-arg]

    def review_card(self, card_id: str, quality: int) -> FlashCard:
        """
        Review a flashcard and update spaced repetition schedule using SM-2 algorithm

        Args:
            card_id: Flashcard ID
            quality: Quality of recall (0-5 scale)
                0 = Complete blackout
                1 = Incorrect, but familiar
                2 = Incorrect, but easy to recall
                3 = Correct with significant effort
                4 = Correct with hesitation
                5 = Perfect response

        Returns:
            Updated flashcard with new SM-2 schedule

        Raises:
            ValidationError: If quality out of range
            EntityNotFoundError: If card not found
        """
        from core.commons.exceptions import EntityNotFoundError, ValidationError

        # Validate quality parameter
        if not isinstance(quality, int) or quality < 0 or quality > 5:
            raise ValidationError("quality", quality, "Must be an integer between 0 and 5")

        # Retrieve card from repository
        card = self.flashcard_repo.get_by_id(card_id)
        if not card:
            raise EntityNotFoundError("FlashCard", card_id)

        # Update card using SM-2 algorithm
        card.review(quality)

        # Persist updated card
        return self.flashcard_repo.update(card)

    def get_study_recommendations(self, max_cards: int = 20) -> dict[str, Any]:  # type: ignore[override]
        """
        Get personalized study recommendations

        Args:
            max_cards: Maximum number of cards to recommend

        Returns:
            Dict with study recommendations
        """
        # Get due cards
        due_cards = self.flashcard_repo.get_due_flashcards()

        # Get new cards (never reviewed)
        all_cards = self.flashcard_repo.get_all_flashcards()
        new_cards = [c for c in all_cards if c.review_count == 0]

        # Get difficult cards (low ease factor)
        difficult_cards = sorted(
            [c for c in all_cards if c.ease_factor < 2.0],
            key=lambda c: c.ease_factor,
        )[:10]

        # Analyze by domain
        domain_stats = {}
        for card in all_cards:
            domain = card.domain
            if domain not in domain_stats:
                domain_stats[domain] = {
                    "total": 0,
                    "due": 0,
                    "mastered": 0,
                    "difficult": 0,
                }

            domain_stats[domain]["total"] += 1
            if card.next_review <= datetime.now():
                domain_stats[domain]["due"] += 1
            if card.ease_factor >= 2.5 and card.review_count >= 3:
                domain_stats[domain]["mastered"] += 1
            if card.ease_factor < 2.0:
                domain_stats[domain]["difficult"] += 1

        # Build study plan
        study_cards = []

        # Prioritize: due cards > new cards
        study_cards.extend(due_cards[: max_cards // 2])
        remaining = max_cards - len(study_cards)

        if remaining > 0:
            study_cards.extend(new_cards[:remaining])

        return {
            "recommended_cards": [
                {
                    "card_id": c.card_id,
                    "domain": c.domain,
                    "topics": c.topics,
                    "status": "due" if c.next_review <= datetime.now() else "new",
                    "review_count": c.review_count,
                    "ease_factor": c.ease_factor,
                }
                for c in study_cards
            ],
            "total_due": len(due_cards),
            "total_new": len(new_cards),
            "total_difficult": len(difficult_cards),
            "domain_breakdown": domain_stats,
            "study_time_estimate_minutes": len(study_cards) * 2,  # ~2 min per card
        }

    def create_flashcards_from_wrong_answers(self, questions: list[Question]) -> list[FlashCard]:
        """
        Create flashcards from incorrectly answered questions

        Args:
            questions: List of questions to convert

        Returns:
            List of created flashcards
        """
        created = []
        for question in questions:
            # Check if flashcard already exists
            card_id = f"fc_{question.id}"
            existing = self.flashcard_repo.get_flashcard(card_id)
            if existing:
                continue  # Skip duplicates

            card = self.create_flashcard_from_question(question)
            created.append(card)

        return created

    def get_flashcard_stats(self) -> dict[str, Any]:  # type: ignore[override]
        """Get statistics about flashcard collection"""
        all_cards = self.flashcard_repo.get_all_flashcards()
        now = datetime.now()

        total = len(all_cards)
        due = len([c for c in all_cards if c.next_review <= now])
        mastered = len([c for c in all_cards if c.ease_factor >= 2.5 and c.review_count >= 3])
        difficult = len([c for c in all_cards if c.ease_factor < 2.0])
        new = len([c for c in all_cards if c.review_count == 0])

        # Average ease factor
        avg_ease = sum(c.ease_factor for c in all_cards) / total if total > 0 else 0

        return {
            "total_cards": total,
            "due_for_review": due,
            "mastered": mastered,
            "difficult": difficult,
            "new_cards": new,
            "average_ease_factor": round(avg_ease, 2),
            "completion_percentage": round((mastered / total * 100) if total > 0 else 0, 1),
        }

    # Port interface methods (some are wrappers around existing methods)

    def get_card(self, card_id: str) -> FlashCard | None:
        """
        Get a specific flashcard by ID

        Args:
            card_id: Unique card identifier

        Returns:
            FlashCard object or None if not found
        """
        return self.get_flashcard(card_id)

    def get_categories(self) -> list[str]:
        """
        Get list of all flashcard categories

        Returns:
            List of category names
        """
        all_cards = self.flashcard_repo.get_all_flashcards()

        categories = set()
        for card in all_cards:
            if card.domain:
                categories.add(card.domain)
            if card.topics:
                for topic in card.topics:
                    categories.add(topic)

        return sorted(categories)

    def get_category_stats(self, category: str) -> dict:
        """
        Get statistics for a specific category

        Args:
            category: Category name

        Returns:
            Dict with total cards, mastered, learning, new counts
        """
        all_cards = self.flashcard_repo.get_all_flashcards()

        category_cards = [
            card for card in all_cards if card.domain == category or (card.topics and category in card.topics)
        ]

        total = len(category_cards)
        mastered = sum(1 for card in category_cards if card.review_count >= 5 and card.interval_days >= 30)
        learning = sum(1 for card in category_cards if card.review_count > 0 and card.review_count < 5)
        new = sum(1 for card in category_cards if card.review_count == 0)

        return {"total": total, "mastered": mastered, "learning": learning, "new": new}

    def reset_card_progress(self, card_id: str) -> FlashCard:
        """
        Reset a card's progress (useful for re-learning)

        Args:
            card_id: Card to reset

        Returns:
            Reset FlashCard object
        """
        card = self.flashcard_repo.get_flashcard(card_id)
        if not card:
            raise ValueError(f"Card {card_id} not found")

        # Reset spaced repetition parameters
        card.ease_factor = 2.5
        card.interval_days = 1
        card.review_count = 0
        card.last_reviewed = None
        card.next_review = datetime.now()

        return self.flashcard_repo.update_flashcard(card)

    def create_custom_card(self, category: str, front: str, back: str) -> FlashCard:
        """
        Create a custom flashcard

        Args:
            category: Card category
            front: Question/prompt side
            back: Answer/explanation side

        Returns:
            Newly created FlashCard object
        """
        import uuid

        card = FlashCard(  # type: ignore[call-arg]
            card_id=str(uuid.uuid4()),
            question_id=None,
            front=front,
            back=back,
            domain=category,
            topics=[category],
            ease_factor=2.5,
            interval_days=1,
            review_count=0,
            last_reviewed=None,
            next_review=datetime.now(),
        )

        return self.flashcard_repo.add_flashcard(card)
