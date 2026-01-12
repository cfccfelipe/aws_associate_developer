"""
Flashcard Service Implementation

Implements FlashcardServicePort with spaced repetition algorithm
and flashcard management.
"""

import json
from datetime import datetime
from pathlib import Path
from typing import Dict, List, Optional

from ...models.flashcard import FlashCard
from ...models.question import Question
from ...ports.flashcard_service import FlashcardServicePort
from ...ports.question_repository import QuestionRepositoryPort


class FlashcardServiceImpl(FlashcardServicePort):
    """Implementation of flashcard service with spaced repetition"""

    def __init__(
        self,
        question_repository: QuestionRepositoryPort,
        data_dir: Optional[Path] = None,
    ):
        """
        Initialize the flashcard service

        Args:
            question_repository: Repository for accessing questions
            data_dir: Directory for storing flashcard data
        """
        self.repository = question_repository

        # Default to project root data directory
        if data_dir is None:
            project_root = Path(__file__).parent.parent.parent.parent
            data_dir = project_root / "data"

        self.data_dir = data_dir
        self.flashcards_file = self.data_dir / "flashcards.json"

        # Ensure data directory exists
        self.data_dir.mkdir(parents=True, exist_ok=True)

        # In-memory storage
        self._flashcards: Dict[str, FlashCard] = {}
        self._loaded = False

    def create_flashcard_from_question(self, question: Question) -> FlashCard:
        """Create a flashcard from a question"""
        flashcard = FlashCard(
            card_id=f"fc_{question.id}",
            question_id=question.id,
            front=question.text,
            back=f"Answer: {question.correct_answer}\n\nExplanation: {question.explanation}",
            domain=question.domain,
            topics=question.topics,
        )

        self._flashcards[flashcard.card_id] = flashcard
        self._save_flashcards()

        return flashcard

    def get_flashcard(self, card_id: str) -> Optional[FlashCard]:
        """Get a specific flashcard by ID"""
        if not self._loaded:
            self._load_flashcards()

        return self._flashcards.get(card_id)

    def get_all_flashcards(self) -> List[FlashCard]:
        """Get all flashcards"""
        if not self._loaded:
            self._load_flashcards()

        return list(self._flashcards.values())

    def get_due_cards(
        self, domain: Optional[str] = None, limit: Optional[int] = None
    ) -> List[FlashCard]:
        """
        Get flashcards that are due for review

        Args:
            domain: Filter by domain
            limit: Maximum number of cards to return

        Returns:
            List of due flashcards, sorted by due date
        """
        if not self._loaded:
            self._load_flashcards()

        now = datetime.now()
        due_cards = []

        for card in self._flashcards.values():
            # Filter by domain if specified
            if domain and card.domain != domain:
                continue

            # Check if due
            if card.next_review <= now:
                due_cards.append(card)

        # Sort by due date (oldest first)
        due_cards.sort(key=lambda c: c.next_review)

        # Apply limit
        if limit and limit > 0:
            due_cards = due_cards[:limit]

        return due_cards

    def review_card(self, card_id: str, quality: int) -> FlashCard:
        """
        Review a flashcard and update spaced repetition schedule

        Args:
            card_id: Flashcard ID
            quality: Quality of recall (0-5)
                    0-2: Incorrect (reset interval)
                    3-5: Correct (increase interval)

        Returns:
            Updated flashcard
        """
        card = self.get_flashcard(card_id)
        if not card:
            raise ValueError(f"Flashcard {card_id} not found")

        # Update based on quality
        if quality < 3:
            card.mark_incorrect()
        else:
            card.mark_correct()

        # Save changes
        self._save_flashcards()

        return card

    def get_study_recommendations(self, max_cards: int = 20) -> Dict[str, any]:
        """
        Get personalized study recommendations

        Args:
            max_cards: Maximum number of cards to recommend

        Returns:
            Dict with study recommendations
        """
        if not self._loaded:
            self._load_flashcards()

        # Get due cards
        due_cards = self.get_due_cards()

        # Get new cards (never reviewed)
        new_cards = [c for c in self._flashcards.values() if c.review_count == 0]

        # Get difficult cards (low ease factor)
        difficult_cards = sorted(
            [c for c in self._flashcards.values() if c.ease_factor < 2.0],
            key=lambda c: c.ease_factor,
        )[:10]

        # Analyze by domain
        domain_stats = {}
        for card in self._flashcards.values():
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

    def create_flashcards_from_wrong_answers(
        self, questions: List[Question]
    ) -> List[FlashCard]:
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
            if card_id in self._flashcards:
                continue  # Skip duplicates

            card = self.create_flashcard_from_question(question)
            created.append(card)

        return created

    def get_flashcard_stats(self) -> Dict[str, any]:
        """Get statistics about flashcard collection"""
        if not self._loaded:
            self._load_flashcards()

        now = datetime.now()

        total = len(self._flashcards)
        due = len([c for c in self._flashcards.values() if c.next_review <= now])
        mastered = len(
            [
                c
                for c in self._flashcards.values()
                if c.ease_factor >= 2.5 and c.review_count >= 3
            ]
        )
        difficult = len([c for c in self._flashcards.values() if c.ease_factor < 2.0])
        new = len([c for c in self._flashcards.values() if c.review_count == 0])

        # Average ease factor
        avg_ease = (
            sum(c.ease_factor for c in self._flashcards.values()) / total
            if total > 0
            else 0
        )

        return {
            "total_cards": total,
            "due_for_review": due,
            "mastered": mastered,
            "difficult": difficult,
            "new_cards": new,
            "average_ease_factor": round(avg_ease, 2),
            "completion_percentage": round(
                (mastered / total * 100) if total > 0 else 0, 1
            ),
        }

    def _load_flashcards(self):
        """Load flashcards from JSON file"""
        if not self.flashcards_file.exists():
            self._loaded = True
            return

        with open(self.flashcards_file, "r", encoding="utf-8") as f:
            data = json.load(f)

        self._flashcards = {}
        for card_data in data:
            card = FlashCard(
                card_id=card_data["card_id"],
                question_id=card_data["question_id"],
                front=card_data["front"],
                back=card_data["back"],
                domain=card_data["domain"],
                topics=card_data["topics"],
                ease_factor=card_data.get("ease_factor", 2.5),
                interval_days=card_data.get("interval_days", 1),
                review_count=card_data.get("review_count", 0),
                last_reviewed=(
                    datetime.fromisoformat(card_data["last_reviewed"])
                    if card_data.get("last_reviewed")
                    else None
                ),
                next_review=(
                    datetime.fromisoformat(card_data["next_review"])
                    if card_data.get("next_review")
                    else datetime.now()
                ),
            )
            self._flashcards[card.card_id] = card

        self._loaded = True

    def _save_flashcards(self):
        """Save flashcards to JSON file"""
        data = []
        for card in self._flashcards.values():
            data.append(
                {
                    "card_id": card.card_id,
                    "question_id": card.question_id,
                    "front": card.front,
                    "back": card.back,
                    "domain": card.domain,
                    "topics": card.topics,
                    "ease_factor": card.ease_factor,
                    "interval_days": card.interval_days,
                    "review_count": card.review_count,
                    "last_reviewed": (
                        card.last_reviewed.isoformat() if card.last_reviewed else None
                    ),
                    "next_review": card.next_review.isoformat(),
                }
            )

        with open(self.flashcards_file, "w", encoding="utf-8") as f:
            json.dump(data, f, indent=2, ensure_ascii=False)
