"""
Unit Tests for FlashcardService - Spaced Repetition Management

Constitutional Principle I: Test-Driven Development (TDD)
- Tests written BEFORE service implementation
- Test service behavior, not implementation details
- Mock repository to isolate service logic

Test Coverage:
- review_card() with quality ratings 0-5
- FlashCard.review() integration
- Repository save/update operations
- Error handling (card not found)
- get_due_cards() filtering by domain
"""

from datetime import datetime, timedelta
from unittest.mock import Mock

import pytest

from core.commons.exceptions import EntityNotFoundError, ValidationError
from core.domains.flashcard import FlashCard
from core.services.flashcard_service_impl import FlashcardServiceImpl


class TestFlashcardServiceReviewCard:
    """Unit tests for FlashcardService.review_card() method"""

    @pytest.fixture
    def mock_flashcard_repo(self):
        """Mock flashcard repository"""
        return Mock()

    @pytest.fixture
    def mock_question_repo(self):
        """Mock question repository"""
        return Mock()

    @pytest.fixture
    def flashcard_service(self, mock_flashcard_repo, mock_question_repo):
        """Get flashcard service with mocked dependencies"""
        return FlashcardServiceImpl(mock_flashcard_repo, mock_question_repo)

    def _create_flashcard(self, card_id: str = "card1") -> FlashCard:
        """Helper to create a test flashcard"""
        return FlashCard(
            id=card_id,
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism for libraries...",
        )

    def test_review_card_with_quality_5_updates_and_persists(self, flashcard_service, mock_flashcard_repo):
        """review_card() should call card.review() and save to repository"""
        card = self._create_flashcard()
        mock_flashcard_repo.get_by_id.return_value = card
        mock_flashcard_repo.update.return_value = card

        result = flashcard_service.review_card(card_id="card1", quality=5)

        # Verify card.review() was called with quality
        assert result.interval_days == 1  # First review
        assert result.repetitions == 1
        assert result.ease_factor == pytest.approx(2.6, abs=0.01)  # Quality 5 increases EF

        # Verify repository was called to save
        mock_flashcard_repo.get_by_id.assert_called_once_with("card1")
        mock_flashcard_repo.update.assert_called_once()

    def test_review_card_with_quality_4_updates_correctly(self, flashcard_service, mock_flashcard_repo):
        """Quality 4 (good) should maintain ease factor"""
        card = self._create_flashcard()
        mock_flashcard_repo.get_by_id.return_value = card
        mock_flashcard_repo.update.return_value = card

        result = flashcard_service.review_card(card_id="card1", quality=4)

        assert result.interval_days == 1
        assert result.repetitions == 1
        assert result.ease_factor == pytest.approx(2.5, abs=0.01)

    def test_review_card_with_quality_3_decreases_ease_factor(self, flashcard_service, mock_flashcard_repo):
        """Quality 3 (pass with effort) should decrease ease factor"""
        card = self._create_flashcard()
        mock_flashcard_repo.get_by_id.return_value = card
        mock_flashcard_repo.update.return_value = card

        result = flashcard_service.review_card(card_id="card1", quality=3)

        assert result.interval_days == 1
        assert result.repetitions == 1
        assert result.ease_factor == pytest.approx(2.36, abs=0.01)  # Decreased

    def test_review_card_with_quality_2_resets_progress(self, flashcard_service, mock_flashcard_repo):
        """Quality 2 (fail) should reset repetitions and interval"""
        card = self._create_flashcard()
        # Simulate card with some progress
        card.repetitions = 3
        card.interval_days = 15
        card.ease_factor = 2.8

        mock_flashcard_repo.get_by_id.return_value = card
        mock_flashcard_repo.update.return_value = card

        result = flashcard_service.review_card(card_id="card1", quality=2)

        # Should reset to beginning
        assert result.interval_days == 1
        assert result.repetitions == 0
        assert result.ease_factor < 2.8  # EF also decreases

    def test_review_card_with_quality_1_resets_progress(self, flashcard_service, mock_flashcard_repo):
        """Quality 1 (fail) should reset repetitions and interval"""
        card = self._create_flashcard()
        card.repetitions = 2
        card.interval_days = 6

        mock_flashcard_repo.get_by_id.return_value = card
        mock_flashcard_repo.update.return_value = card

        result = flashcard_service.review_card(card_id="card1", quality=1)

        assert result.interval_days == 1
        assert result.repetitions == 0

    def test_review_card_with_quality_0_resets_progress(self, flashcard_service, mock_flashcard_repo):
        """Quality 0 (complete fail) should reset repetitions and interval"""
        card = self._create_flashcard()
        card.repetitions = 5
        card.interval_days = 38

        mock_flashcard_repo.get_by_id.return_value = card
        mock_flashcard_repo.update.return_value = card

        result = flashcard_service.review_card(card_id="card1", quality=0)

        assert result.interval_days == 1
        assert result.repetitions == 0

    def test_review_card_raises_error_if_card_not_found(self, flashcard_service, mock_flashcard_repo):
        """review_card() should raise EntityNotFoundError if card doesn't exist"""
        mock_flashcard_repo.get_by_id.return_value = None

        with pytest.raises(EntityNotFoundError, match="FlashCard .* not found"):
            flashcard_service.review_card(card_id="nonexistent", quality=4)

    def test_review_card_advances_through_sm2_schedule(self, flashcard_service, mock_flashcard_repo):
        """Test complete SM-2 progression: 1 day → 6 days → ~15 days"""
        card = self._create_flashcard()

        # First review: 1 day
        mock_flashcard_repo.get_by_id.return_value = card
        mock_flashcard_repo.update.return_value = card
        result1 = flashcard_service.review_card(card_id="card1", quality=4)
        assert result1.interval_days == 1
        assert result1.repetitions == 1

        # Second review: 6 days
        mock_flashcard_repo.get_by_id.return_value = result1
        mock_flashcard_repo.update.return_value = result1
        result2 = flashcard_service.review_card(card_id="card1", quality=4)
        assert result2.interval_days == 6
        assert result2.repetitions == 2

        # Third review: ~15 days (6 * 2.5)
        mock_flashcard_repo.get_by_id.return_value = result2
        mock_flashcard_repo.update.return_value = result2
        result3 = flashcard_service.review_card(card_id="card1", quality=4)
        assert result3.interval_days == pytest.approx(15, abs=1)
        assert result3.repetitions == 3

    def test_review_card_increments_review_count(self, flashcard_service, mock_flashcard_repo):
        """Each review should increment review_count regardless of quality"""
        card = self._create_flashcard()
        assert card.review_count == 0

        mock_flashcard_repo.get_by_id.return_value = card
        mock_flashcard_repo.update.return_value = card

        result = flashcard_service.review_card(card_id="card1", quality=4)
        assert result.review_count == 1

        mock_flashcard_repo.get_by_id.return_value = result
        result2 = flashcard_service.review_card(card_id="card1", quality=2)
        assert result2.review_count == 2

    def test_review_card_updates_timestamps(self, flashcard_service, mock_flashcard_repo):
        """review_card() should update last_reviewed and next_review"""
        card = self._create_flashcard()
        assert card.last_reviewed is None
        assert card.next_review is None

        mock_flashcard_repo.get_by_id.return_value = card
        mock_flashcard_repo.update.return_value = card

        result = flashcard_service.review_card(card_id="card1", quality=4)

        assert result.last_reviewed is not None
        assert result.next_review is not None

        # Verify timestamps are reasonable
        last_reviewed = datetime.fromisoformat(result.last_reviewed)
        next_review = datetime.fromisoformat(result.next_review)
        now = datetime.now()

        assert (now - last_reviewed).total_seconds() < 1  # Within 1 second
        assert (next_review - last_reviewed).days == result.interval_days

    def test_review_card_passes_updated_card_to_repository(self, flashcard_service, mock_flashcard_repo):
        """Verify the updated card is passed to repository.update()"""
        card = self._create_flashcard()
        mock_flashcard_repo.get_by_id.return_value = card
        mock_flashcard_repo.update.return_value = card

        flashcard_service.review_card(card_id="card1", quality=5)

        # Check that update was called with a card that has been reviewed
        call_args = mock_flashcard_repo.update.call_args
        updated_card = call_args[0][0]  # First positional argument

        assert updated_card.repetitions == 1
        assert updated_card.interval_days == 1
        assert updated_card.review_count == 1
        assert updated_card.last_reviewed is not None

    def test_review_card_with_invalid_quality_raises_error(self, flashcard_service, mock_flashcard_repo):
        """review_card() should validate quality is 0-5"""
        card = self._create_flashcard()
        mock_flashcard_repo.get_by_id.return_value = card

        with pytest.raises(ValidationError, match="between 0 and 5"):
            flashcard_service.review_card(card_id="card1", quality=6)

        with pytest.raises(ValidationError, match="between 0 and 5"):
            flashcard_service.review_card(card_id="card1", quality=-1)


class TestFlashcardServiceGetDueCards:
    """Unit tests for FlashcardService.get_due_cards() method"""

    @pytest.fixture
    def mock_flashcard_repo(self):
        """Mock flashcard repository"""
        return Mock()

    @pytest.fixture
    def mock_question_repo(self):
        """Mock question repository"""
        return Mock()

    @pytest.fixture
    def flashcard_service(self, mock_flashcard_repo, mock_question_repo):
        """Get flashcard service with mocked dependencies"""
        return FlashcardServiceImpl(mock_flashcard_repo, mock_question_repo)

    def _create_flashcard(self, card_id: str, category: str, next_review: str | None = None) -> FlashCard:
        """Helper to create a test flashcard"""
        card = FlashCard(
            id=card_id,
            category=category,
            front=f"Question for {card_id}",
            back=f"Answer for {card_id}",
        )
        if next_review:
            card.next_review = next_review
        return card

    def test_get_due_cards_returns_cards_where_next_review_passed(self, flashcard_service, mock_flashcard_repo):
        """get_due_cards() should return cards where next_review <= now"""
        yesterday = (datetime.now() - timedelta(days=1)).isoformat()
        tomorrow = (datetime.now() + timedelta(days=1)).isoformat()

        due_card = self._create_flashcard("card1", "Lambda", next_review=yesterday)
        not_due_card = self._create_flashcard("card2", "DynamoDB", next_review=tomorrow)

        mock_flashcard_repo.get_due_for_review.return_value = [due_card]

        result = flashcard_service.get_due_cards()

        assert len(result) == 1
        assert result[0].id == "card1"

    def test_get_due_cards_returns_new_cards_with_no_next_review(self, flashcard_service, mock_flashcard_repo):
        """get_due_cards() should return new cards (next_review = None)"""
        new_card = self._create_flashcard("card1", "Lambda", next_review=None)

        mock_flashcard_repo.get_due_for_review.return_value = [new_card]

        result = flashcard_service.get_due_cards()

        assert len(result) == 1
        assert result[0].id == "card1"

    def test_get_due_cards_respects_limit_parameter(self, flashcard_service, mock_flashcard_repo):
        """get_due_cards() should respect limit parameter"""
        cards = [self._create_flashcard(f"card{i}", "Lambda", next_review=None) for i in range(10)]
        mock_flashcard_repo.get_due_for_review.return_value = cards[:5]

        result = flashcard_service.get_due_cards(limit=5)

        assert len(result) == 5
        mock_flashcard_repo.get_due_for_review.assert_called_once_with(limit=5)

    def test_get_due_cards_filters_by_domain(self, flashcard_service, mock_flashcard_repo):
        """get_due_cards() should filter by domain if provided"""
        lambda_cards = [
            self._create_flashcard("card1", "Lambda", next_review=None),
            self._create_flashcard("card2", "Lambda", next_review=None),
        ]

        mock_flashcard_repo.get_due_for_review.return_value = lambda_cards

        result = flashcard_service.get_due_cards(domain="Lambda")

        assert len(result) == 2
        assert all(card.category == "Lambda" for card in result)
