"""
Unit Tests for FlashCard Entity - SM-2 Spaced Repetition Algorithm

Constitutional Principle I: Test-Driven Development (TDD)
- Tests written BEFORE implementation
- Each test defines expected SM-2 algorithm behavior
- RED → GREEN → REFACTOR cycle

SM-2 Algorithm Specification:
- Quality scale: 0-5 (0-2 = fail/reset, 3-5 = pass/advance)
- First repetition: 1 day
- Second repetition: 6 days
- Subsequent: interval * ease_factor
- Ease factor: starts at 2.5, adjusts based on quality

Test Coverage:
- Initial state (new card)
- Quality ratings 0-5
- Interval calculations (1, 6, N*EF)
- Ease factor updates
- Repetition counter
- Fail/reset behavior
"""

from datetime import datetime, timedelta

import pytest

from core.domains.flashcard import FlashCard


class TestFlashCardReview:
    """Unit tests for FlashCard.review() method with SM-2 algorithm"""

    def test_new_card_has_default_sm2_values(self):
        """New flashcard should have SM-2 default values"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism for libraries...",
        )

        assert card.ease_factor == 2.5  # SM-2 default ease
        assert card.interval_days == 0  # Not reviewed yet
        assert card.repetitions == 0  # No successful reviews

    def test_review_quality_3_first_time_sets_1_day_interval(self):
        """First review with quality 3 (pass) → 1 day interval"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        card.review(quality=3)  # 3 = "Correct response with effort"

        assert card.interval_days == 1
        assert card.repetitions == 1
        assert card.ease_factor < 2.5  # Quality 3 decreases ease factor

    def test_review_quality_4_first_time_sets_1_day_interval(self):
        """First review with quality 4 (good) → 1 day interval"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        card.review(quality=4)

        assert card.interval_days == 1
        assert card.repetitions == 1
        assert card.ease_factor == pytest.approx(2.5, abs=0.01)  # Quality 4 maintains EF

    def test_review_quality_5_first_time_sets_1_day_interval(self):
        """First review with quality 5 (perfect) → 1 day interval"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        card.review(quality=5)

        assert card.interval_days == 1
        assert card.repetitions == 1
        assert card.ease_factor > 2.5  # Should increase more

    def test_review_quality_3_second_time_sets_6_day_interval(self):
        """Second review with quality 3+ → 6 day interval"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        # First review
        card.review(quality=4)
        assert card.interval_days == 1

        # Second review
        card.review(quality=3)
        assert card.interval_days == 6
        assert card.repetitions == 2

    def test_review_third_time_uses_ease_factor(self):
        """Third review → interval = previous_interval * ease_factor"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        # First review (1 day)
        card.review(quality=4)
        assert card.interval_days == 1

        # Second review (6 days)
        card.review(quality=4)
        assert card.interval_days == 6

        # Third review (6 * ease_factor)
        ease_factor_before = card.ease_factor
        card.review(quality=4)
        expected_interval = round(6 * ease_factor_before)
        assert card.interval_days == expected_interval
        assert card.repetitions == 3

    def test_review_quality_0_resets_to_beginning(self):
        """Quality 0 (complete fail) → reset repetitions and interval"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        # Build up some progress
        card.review(quality=4)  # 1 day
        card.review(quality=4)  # 6 days
        card.review(quality=4)  # ~15 days
        assert card.repetitions == 3
        assert card.interval_days > 6

        # Fail completely
        card.review(quality=0)
        assert card.repetitions == 0
        assert card.interval_days == 1

    def test_review_quality_1_resets_to_beginning(self):
        """Quality 1 (wrong, but close) → reset repetitions and interval"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        # Build up progress
        card.review(quality=4)
        card.review(quality=4)
        assert card.repetitions == 2

        # Fail
        card.review(quality=1)
        assert card.repetitions == 0
        assert card.interval_days == 1

    def test_review_quality_2_resets_to_beginning(self):
        """Quality 2 (incorrect) → reset repetitions and interval"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        # Build up progress
        card.review(quality=4)
        card.review(quality=4)
        card.review(quality=4)
        assert card.repetitions == 3

        # Fail
        card.review(quality=2)
        assert card.repetitions == 0
        assert card.interval_days == 1

    def test_ease_factor_increases_with_quality_5(self):
        """Quality 5 (perfect) → ease factor increases significantly"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        initial_ef = card.ease_factor  # 2.5

        card.review(quality=5)

        # EF' = EF + (0.1 - (5-q) * (0.08 + (5-q) * 0.02))
        # EF' = 2.5 + (0.1 - 0 * 0.08) = 2.5 + 0.1 = 2.6
        assert card.ease_factor == pytest.approx(2.6, abs=0.01)
        assert card.ease_factor > initial_ef

    def test_ease_factor_increases_with_quality_4(self):
        """Quality 4 (good) → ease factor increases slightly"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        initial_ef = card.ease_factor  # 2.5

        card.review(quality=4)

        # EF' = 2.5 + (0.1 - (5-4) * (0.08 + (5-4) * 0.02))
        # EF' = 2.5 + (0.1 - 1 * 0.10) = 2.5 + 0.0 = 2.5
        assert card.ease_factor == pytest.approx(2.5, abs=0.01)

    def test_ease_factor_decreases_with_quality_3(self):
        """Quality 3 (pass with effort) → ease factor decreases slightly"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        initial_ef = card.ease_factor  # 2.5

        card.review(quality=3)

        # EF' = 2.5 + (0.1 - (5-3) * (0.08 + (5-3) * 0.02))
        # EF' = 2.5 + (0.1 - 2 * 0.12) = 2.5 + (0.1 - 0.24) = 2.36
        assert card.ease_factor == pytest.approx(2.36, abs=0.01)
        assert card.ease_factor < initial_ef

    def test_ease_factor_decreases_with_quality_2(self):
        """Quality 2 (fail) → ease factor decreases significantly"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        initial_ef = card.ease_factor  # 2.5

        card.review(quality=2)

        # EF' = 2.5 + (0.1 - (5-2) * (0.08 + (5-2) * 0.02))
        # EF' = 2.5 + (0.1 - 3 * 0.14) = 2.5 + (0.1 - 0.42) = 2.18
        assert card.ease_factor == pytest.approx(2.18, abs=0.01)
        assert card.ease_factor < initial_ef

    def test_ease_factor_has_minimum_of_1_3(self):
        """Ease factor should never go below 1.3 (SM-2 constraint)"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        # Repeatedly fail to drive ease factor down
        for _ in range(20):
            card.review(quality=0)

        assert card.ease_factor >= 1.3

    def test_review_updates_last_reviewed_timestamp(self):
        """Review should update last_reviewed to current timestamp"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        assert card.last_reviewed is None

        card.review(quality=4)

        assert card.last_reviewed is not None
        last_reviewed = datetime.fromisoformat(card.last_reviewed)
        now = datetime.now()
        assert (now - last_reviewed).total_seconds() < 1  # Within 1 second

    def test_review_updates_next_review_based_on_interval(self):
        """Review should set next_review = last_reviewed + interval_days"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        card.review(quality=4)

        assert card.next_review is not None
        next_review = datetime.fromisoformat(card.next_review)
        last_reviewed = datetime.fromisoformat(card.last_reviewed)

        expected_next = last_reviewed + timedelta(days=card.interval_days)
        assert abs((next_review - expected_next).total_seconds()) < 1

    def test_review_increments_review_count(self):
        """Each review should increment review_count"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        assert card.review_count == 0

        card.review(quality=4)
        assert card.review_count == 1

        card.review(quality=3)
        assert card.review_count == 2

        card.review(quality=0)  # Even failures count
        assert card.review_count == 3

    def test_full_review_cycle_pass_pass_pass(self):
        """Test complete SM-2 cycle: 1 day → 6 days → ~15 days → ~38 days"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        # Review 1: quality 4 → 1 day, EF stays ~2.5
        card.review(quality=4)
        assert card.interval_days == 1
        assert card.repetitions == 1
        assert card.ease_factor == pytest.approx(2.5, abs=0.01)

        # Review 2: quality 4 → 6 days, EF stays ~2.5
        card.review(quality=4)
        assert card.interval_days == 6
        assert card.repetitions == 2
        assert card.ease_factor == pytest.approx(2.5, abs=0.01)

        # Review 3: quality 4 → 6 * 2.5 = 15 days
        card.review(quality=4)
        assert card.interval_days == pytest.approx(15, abs=1)
        assert card.repetitions == 3

        # Review 4: quality 4 → 15 * 2.5 = ~38 days
        card.review(quality=4)
        assert card.interval_days == pytest.approx(38, abs=2)
        assert card.repetitions == 4

    def test_full_review_cycle_with_failure(self):
        """Test SM-2 cycle with failure: progress → fail → restart"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        # Build up progress
        card.review(quality=4)  # 1 day
        card.review(quality=4)  # 6 days
        card.review(quality=4)  # ~15 days
        assert card.repetitions == 3
        assert card.interval_days > 10

        # Fail
        card.review(quality=1)
        assert card.repetitions == 0
        assert card.interval_days == 1

        # Start over
        card.review(quality=4)
        assert card.repetitions == 1
        assert card.interval_days == 1

    def test_review_with_varying_quality_adjusts_ease_factor(self):
        """Different quality ratings should produce different ease factors"""
        card_perfect = FlashCard(id="card1", category="Lambda", front="Q1", back="A1")
        card_good = FlashCard(id="card2", category="Lambda", front="Q2", back="A2")
        card_hard = FlashCard(id="card3", category="Lambda", front="Q3", back="A3")

        card_perfect.review(quality=5)
        card_good.review(quality=4)
        card_hard.review(quality=3)

        # Perfect should have highest EF, hard should have lowest
        assert card_perfect.ease_factor > card_good.ease_factor
        assert card_good.ease_factor > card_hard.ease_factor

    def test_is_due_returns_true_for_new_card(self):
        """New card (next_review = None) should be due for review"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        assert card.is_due() is True

    def test_is_due_returns_true_when_next_review_passed(self):
        """Card should be due when next_review <= now"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        # Set next_review to yesterday
        card.next_review = (datetime.now() - timedelta(days=1)).isoformat()

        assert card.is_due() is True

    def test_is_due_returns_false_when_next_review_future(self):
        """Card should not be due when next_review > now"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        # Set next_review to tomorrow
        card.next_review = (datetime.now() + timedelta(days=1)).isoformat()

        assert card.is_due() is False

    def test_to_dict_includes_sm2_fields(self):
        """to_dict() should include all SM-2 fields"""
        card = FlashCard(
            id="card1",
            category="Lambda",
            front="What is a Lambda layer?",
            back="A distribution mechanism...",
        )

        card.review(quality=4)
        data = card.to_dict()

        assert "ease_factor" in data
        assert "interval_days" in data
        assert "repetitions" in data
        assert "last_reviewed" in data
        assert "next_review" in data
        assert "review_count" in data

    def test_from_dict_restores_sm2_fields(self):
        """from_dict() should restore all SM-2 fields"""
        data = {
            "id": "card1",
            "category": "Lambda",
            "front": "What is a Lambda layer?",
            "back": "A distribution mechanism...",
            "ease_factor": 2.8,
            "interval_days": 15,
            "repetitions": 3,
            "last_reviewed": "2025-01-10T10:00:00",
            "next_review": "2025-01-25T10:00:00",
            "review_count": 3,
            "correct_count": 3,
            "difficulty": 2,
        }

        card = FlashCard.from_dict(data)

        assert card.ease_factor == 2.8
        assert card.interval_days == 15
        assert card.repetitions == 3
        assert card.last_reviewed == "2025-01-10T10:00:00"
        assert card.next_review == "2025-01-25T10:00:00"
        assert card.review_count == 3
