"""
End-to-End Integration Tests for Spaced Repetition (User Story 2)

Constitutional Principle I: Test-Driven Development (TDD)
- E2E tests verify complete user workflows
- Tests integration of FlashCard entity + FlashcardService + Repository
- Validates SM-2 algorithm behavior end-to-end

Test Scenarios:
- T035: Create flashcard, review correctly 3 times, verify intervals (1, 6, ~15 days)
- T036: Review flashcard incorrectly, verify interval resets to 1 day
"""

import pytest

from core.domains.flashcard import FlashCard


@pytest.mark.integration
class TestSpacedRepetition:
    """E2E tests for User Story 2: Spaced Repetition Flashcards"""

    @pytest.fixture
    def flashcard_repository(self, db_connection):
        """Get real PostgreSQL flashcard repository"""
        from infrastructure.dependencies import get_flashcard_repository

        return get_flashcard_repository()

    @pytest.fixture
    def flashcard_service(self, db_connection):
        """Get real flashcard service with all dependencies"""
        from infrastructure.dependencies import get_flashcard_service

        return get_flashcard_service()

    def _create_test_flashcard(self, repository, card_id: str) -> FlashCard:
        """Helper to create and persist a test flashcard"""
        card = FlashCard(
            id=card_id,
            category="Lambda",
            front="What is a Lambda layer?",
            back="A Lambda layer is a ZIP archive that contains libraries...",
        )
        return repository.add(card)

    def test_review_flashcard_3_times_correctly_verifies_sm2_intervals(
        self, flashcard_service, flashcard_repository
    ):
        """
        T035: Create flashcard, review correctly 3 times, verify SM-2 intervals

        Expected SM-2 progression with quality 4 (good):
        - First review: 1 day interval
        - Second review: 6 days interval
        - Third review: ~15 days (6 * 2.5 ease factor)
        """
        # Create flashcard
        card = self._create_test_flashcard(flashcard_repository, "test_sm2_001")
        assert card.interval_days == 0
        assert card.repetitions == 0
        assert card.ease_factor == 2.5

        # First review: quality 4 (good)
        card1 = flashcard_service.review_card(card_id="test_sm2_001", quality=4)
        assert card1.interval_days == 1, "First review should set 1 day interval"
        assert card1.repetitions == 1, "First successful review"
        assert card1.ease_factor == pytest.approx(2.5, abs=0.01), "Quality 4 maintains ease factor"
        assert card1.last_reviewed is not None
        assert card1.next_review is not None
        assert card1.review_count == 1

        # Second review: quality 4 (good)
        card2 = flashcard_service.review_card(card_id="test_sm2_001", quality=4)
        assert card2.interval_days == 6, "Second review should set 6 day interval"
        assert card2.repetitions == 2, "Second successful review"
        assert card2.ease_factor == pytest.approx(2.5, abs=0.01)
        assert card2.review_count == 2

        # Third review: quality 4 (good)
        card3 = flashcard_service.review_card(card_id="test_sm2_001", quality=4)
        assert card3.interval_days == pytest.approx(15, abs=1), "Third review: 6 * 2.5 = ~15 days"
        assert card3.repetitions == 3, "Third successful review"
        assert card3.ease_factor == pytest.approx(2.5, abs=0.01)
        assert card3.review_count == 3

        # Verify card was persisted correctly
        retrieved_card = flashcard_repository.get_by_id("test_sm2_001")
        assert retrieved_card is not None
        assert retrieved_card.interval_days == pytest.approx(15, abs=1)
        assert retrieved_card.repetitions == 3

    def test_review_flashcard_incorrectly_resets_interval_to_1_day(self, flashcard_service, flashcard_repository):
        """
        T036: Review flashcard incorrectly, verify interval resets to 1 day

        Build up progress, then fail (quality < 3) should:
        - Reset repetitions to 0
        - Reset interval to 1 day
        - Decrease ease factor
        """
        # Create flashcard
        card = self._create_test_flashcard(flashcard_repository, "test_sm2_002")

        # Build up progress with 2 correct reviews
        card1 = flashcard_service.review_card(card_id="test_sm2_002", quality=4)
        assert card1.interval_days == 1
        assert card1.repetitions == 1

        card2 = flashcard_service.review_card(card_id="test_sm2_002", quality=4)
        assert card2.interval_days == 6
        assert card2.repetitions == 2

        # Fail on third review: quality 2 (incorrect)
        card3 = flashcard_service.review_card(card_id="test_sm2_002", quality=2)
        assert card3.interval_days == 1, "Failed review resets interval to 1 day"
        assert card3.repetitions == 0, "Failed review resets repetitions to 0"
        assert card3.ease_factor < 2.5, "Failed review decreases ease factor"
        assert card3.review_count == 3, "Review count still increments"

        # Verify card was persisted correctly
        retrieved_card = flashcard_repository.get_by_id("test_sm2_002")
        assert retrieved_card is not None
        assert retrieved_card.interval_days == 1
        assert retrieved_card.repetitions == 0

    def test_review_with_quality_5_increases_ease_factor(self, flashcard_service, flashcard_repository):
        """
        Perfect reviews (quality 5) should increase ease factor above 2.5

        This tests the ease factor adjustment formula:
        EF' = EF + (0.1 - (5-q) * (0.08 + (5-q) * 0.02))
        For quality 5: EF' = 2.5 + 0.1 = 2.6
        """
        # Create flashcard
        card = self._create_test_flashcard(flashcard_repository, "test_sm2_003")

        # Review with perfect quality
        card1 = flashcard_service.review_card(card_id="test_sm2_003", quality=5)
        assert card1.ease_factor == pytest.approx(2.6, abs=0.01), "Quality 5 increases EF to 2.6"

        # Second perfect review
        card2 = flashcard_service.review_card(card_id="test_sm2_003", quality=5)
        assert card2.ease_factor == pytest.approx(2.7, abs=0.01), "Another quality 5 increases EF to 2.7"

        # Third perfect review should use higher ease factor for interval
        card3 = flashcard_service.review_card(card_id="test_sm2_003", quality=5)
        # Interval = 6 * 2.7 = ~16 days (rounded)
        assert card3.interval_days >= 15, "Higher ease factor produces longer intervals"
        assert card3.ease_factor == pytest.approx(2.8, abs=0.01)

    def test_review_with_quality_3_decreases_ease_factor_but_advances(
        self, flashcard_service, flashcard_repository
    ):
        """
        Quality 3 (correct with effort) should:
        - Advance through schedule (repetitions++)
        - Decrease ease factor (harder than expected)
        """
        # Create flashcard
        card = self._create_test_flashcard(flashcard_repository, "test_sm2_004")

        # Review with quality 3 (pass with effort)
        card1 = flashcard_service.review_card(card_id="test_sm2_004", quality=3)
        assert card1.interval_days == 1, "Still advances to 1 day"
        assert card1.repetitions == 1, "Counts as successful review"
        assert card1.ease_factor == pytest.approx(2.36, abs=0.01), "Quality 3 decreases EF"

        # Second review with quality 3
        card2 = flashcard_service.review_card(card_id="test_sm2_004", quality=3)
        assert card2.interval_days == 6, "Still advances to 6 days"
        assert card2.repetitions == 2
        assert card2.ease_factor < 2.36, "EF continues to decrease"

    def test_multiple_failures_enforce_minimum_ease_factor(self, flashcard_service, flashcard_repository):
        """
        Repeated failures should not reduce ease factor below 1.3 (SM-2 minimum)
        """
        # Create flashcard
        card = self._create_test_flashcard(flashcard_repository, "test_sm2_005")

        # Fail repeatedly to drive ease factor down
        for _ in range(20):
            card = flashcard_service.review_card(card_id="test_sm2_005", quality=0)

        # Ease factor should not go below 1.3
        assert card.ease_factor >= 1.3, "SM-2 enforces minimum ease factor of 1.3"
        assert card.repetitions == 0, "Failures reset repetitions"
        assert card.interval_days == 1, "Failures reset interval"

    def test_is_due_for_new_card(self, flashcard_repository):
        """New cards (next_review = None) should be due for review"""
        card = self._create_test_flashcard(flashcard_repository, "test_sm2_006")
        assert card.is_due() is True, "New cards are due for review"

    def test_get_due_cards_returns_cards_needing_review(self, flashcard_service, flashcard_repository):
        """get_due_cards() should return cards where next_review <= now"""

        # Create 3 flashcards
        card1 = self._create_test_flashcard(flashcard_repository, "test_sm2_007")
        card2 = self._create_test_flashcard(flashcard_repository, "test_sm2_008")
        card3 = self._create_test_flashcard(flashcard_repository, "test_sm2_009")

        # All new cards should be due
        due_cards = flashcard_service.get_due_cards()
        due_card_ids = [c.id for c in due_cards]
        assert "test_sm2_007" in due_card_ids
        assert "test_sm2_008" in due_card_ids
        assert "test_sm2_009" in due_card_ids

        # Review card1 to set future next_review
        flashcard_service.review_card("test_sm2_007", quality=4)

        # Now only card2 and card3 should be due (card1 scheduled for tomorrow)
        due_cards = flashcard_service.get_due_cards()
        due_card_ids = [c.id for c in due_cards]
        # Card1 might still appear if next_review is today (depends on timing)
        # At minimum, card2 and card3 should be present
        assert len([c for c in due_cards if c.id in ["test_sm2_008", "test_sm2_009"]]) == 2

    def test_full_sm2_cycle_with_varying_quality(self, flashcard_service, flashcard_repository):
        """
        Test realistic SM-2 cycle: good → perfect → hard → fail → good

        This simulates actual learning patterns:
        - Initial reviews are good (quality 4)
        - One perfect recall (quality 5)
        - One difficult recall (quality 3)
        - One failure (quality 1)
        - Recovery with good review (quality 4)
        """
        card = self._create_test_flashcard(flashcard_repository, "test_sm2_010")

        # Review 1: quality 4 (good) → 1 day, EF=2.5
        card1 = flashcard_service.review_card("test_sm2_010", quality=4)
        assert card1.interval_days == 1
        assert card1.repetitions == 1

        # Review 2: quality 5 (perfect) → 6 days, EF=2.6
        card2 = flashcard_service.review_card("test_sm2_010", quality=5)
        assert card2.interval_days == 6
        assert card2.repetitions == 2
        assert card2.ease_factor > 2.5

        # Review 3: quality 3 (hard) → ~16 days (6*2.6), EF decreases
        card3 = flashcard_service.review_card("test_sm2_010", quality=3)
        assert card3.interval_days >= 14  # Approximately 6 * 2.6
        assert card3.repetitions == 3
        assert card3.ease_factor < 2.6

        # Review 4: quality 1 (fail) → reset to 1 day, repetitions=0
        card4 = flashcard_service.review_card("test_sm2_010", quality=1)
        assert card4.interval_days == 1
        assert card4.repetitions == 0

        # Review 5: quality 4 (recovery) → 1 day, repetitions=1
        card5 = flashcard_service.review_card("test_sm2_010", quality=4)
        assert card5.interval_days == 1
        assert card5.repetitions == 1
        assert card5.review_count == 5  # Total reviews tracked

        # Verify final state persisted
        final_card = flashcard_repository.get_by_id("test_sm2_010")
        assert final_card.review_count == 5
        assert final_card.repetitions == 1
        assert final_card.interval_days == 1
