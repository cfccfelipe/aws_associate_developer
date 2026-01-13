"""
End-to-End Integration Tests for Progress Tracking (User Story 5)

Constitutional Principle I: Test-Driven Development (TDD)
- E2E tests verify complete progress tracking workflows
- Tests integration of StatsService + QuizSession tracking
- Validates study streak and trend visualization

Test Scenarios:
- T065: Complete sessions on consecutive days, verify streak calculation
- T066: Verify trend line shows improvement over multiple sessions
"""

from datetime import datetime, timedelta

import pytest

from core.domains.question import Question
from core.domains.session import QuizSession, QuizStatus


@pytest.mark.integration
class TestProgressTracking:
    """E2E tests for User Story 5: Session History & Progress Trends"""

    @pytest.fixture
    def question_repository(self, db_connection):
        """Get real PostgreSQL question repository"""
        from infrastructure.dependencies import get_question_repository

        return get_question_repository()

    @pytest.fixture
    def session_repository(self, db_connection):
        """Get real PostgreSQL session repository"""
        from infrastructure.dependencies import get_session_repository

        return get_session_repository()

    @pytest.fixture
    def stats_service(self, db_connection):
        """Get real stats service with all dependencies"""
        from infrastructure.dependencies import get_stats_service

        service = get_stats_service()
        # Inject session repository
        from infrastructure.dependencies import get_session_repository

        service.session_repository = get_session_repository()
        return service

    def _create_test_questions(self, repository) -> list[Question]:
        """Helper to create and persist test questions"""
        questions = [
            Question(
                id=f"q_progress_{i}",
                domain="Compute",
                question_text=f"Test question {i}?",
                options={"A": "Correct", "B": "Wrong", "C": "Wrong", "D": "Wrong"},
                correct_answer="A",
                explanation="Test explanation",
                difficulty="easy",
                topic="Lambda",
            )
            for i in range(20)
        ]

        for q in questions:
            repository.add(q)

        return questions

    def _create_session_on_date(
        self,
        repository,
        user_id: int,
        session_id: str,
        days_ago: int,
        correct: int,
        total: int,
    ) -> QuizSession:
        """Helper to create session with specific date and score"""
        start_time = datetime.now() - timedelta(days=days_ago)
        session = QuizSession(
            session_id=session_id,
            user_id=user_id,
            domain="Compute",
            topics=["Lambda"],
            difficulty="easy",
            total_questions=total,
            correct_answers=correct,
            status=QuizStatus.COMPLETED,
            start_time=start_time.isoformat(),
            end_time=start_time.isoformat(),
            questions_attempted=[f"q_progress_{i}" for i in range(total)],
            answers={f"q_progress_{i}": "A" for i in range(total)},
        )
        repository.add(session)
        return session

    def test_consecutive_day_streak_calculation(self, stats_service, question_repository, session_repository):
        """
        T065: Complete sessions on consecutive days, verify streak calculation

        Workflow:
        1. Complete session today (Day 0)
        2. Complete session yesterday (Day 1)
        3. Complete session 2 days ago (Day 2)
        4. Verify study streak is 3 days
        5. Complete session 5 days ago (creates gap)
        6. Verify study streak remains 3 (gap stops streak)
        7. Complete multiple sessions on same day
        8. Verify each day counts once
        """
        # Setup: Create test questions
        questions = self._create_test_questions(question_repository)
        user_id = 300

        # Step 1-3: Create 3 consecutive days of sessions
        self._create_session_on_date(session_repository, user_id, "streak_s1", days_ago=0, correct=8, total=10)
        self._create_session_on_date(session_repository, user_id, "streak_s2", days_ago=1, correct=7, total=10)
        self._create_session_on_date(session_repository, user_id, "streak_s3", days_ago=2, correct=9, total=10)

        # Step 4: Verify 3-day streak
        streak = stats_service.calculate_study_streak(user_id=user_id)
        assert streak == 3, f"Expected 3-day streak, got {streak}"

        # Step 5: Add session 5 days ago (creates gap)
        self._create_session_on_date(session_repository, user_id, "streak_s4", days_ago=5, correct=6, total=10)

        # Step 6: Verify streak still 3 (gap stops it)
        streak_after_gap = stats_service.calculate_study_streak(user_id=user_id)
        assert streak_after_gap == 3, f"Expected streak to remain 3 after gap, got {streak_after_gap}"

        # Step 7: Add multiple sessions on same day (today)
        self._create_session_on_date(session_repository, user_id, "streak_s5", days_ago=0, correct=5, total=10)
        self._create_session_on_date(session_repository, user_id, "streak_s6", days_ago=0, correct=7, total=10)

        # Step 8: Verify streak still 3 (same day doesn't add)
        streak_final = stats_service.calculate_study_streak(user_id=user_id)
        assert streak_final == 3, (
            f"Expected streak to remain 3 with multiple sessions same day, got {streak_final}"
        )

    def test_progress_trend_shows_improvement(self, stats_service, question_repository, session_repository):
        """
        T066: Verify trend line shows improvement over multiple sessions

        Workflow:
        1. Complete 5 sessions over 5 days with improving scores
        2. Day 5: 40% (2/5 correct)
        3. Day 4: 50% (5/10 correct)
        4. Day 3: 60% (6/10 correct)
        5. Day 2: 75% (15/20 correct)
        6. Day 1: 90% (18/20 correct)
        7. Get progress trend
        8. Verify trend data ordered chronologically (oldest first)
        9. Verify accuracy progression shows improvement
        10. Verify all session details included
        """
        # Setup: Create test questions
        questions = self._create_test_questions(question_repository)
        user_id = 400

        # Steps 2-6: Create 5 sessions with improving scores
        sessions_data = [
            ("trend_s1", 5, 2, 5),  # Day 5: 40%
            ("trend_s2", 4, 5, 10),  # Day 4: 50%
            ("trend_s3", 3, 6, 10),  # Day 3: 60%
            ("trend_s4", 2, 15, 20),  # Day 2: 75%
            ("trend_s5", 1, 18, 20),  # Day 1: 90%
        ]

        for session_id, days_ago, correct, total in sessions_data:
            self._create_session_on_date(session_repository, user_id, session_id, days_ago, correct, total)

        # Step 7: Get progress trend
        trend = stats_service.get_progress_trend(user_id=user_id)

        # Step 8: Verify chronological order (oldest first)
        assert len(trend) == 5, f"Expected 5 trend points, got {len(trend)}"
        assert trend[0]["session_id"] == "trend_s1", "First session should be oldest"
        assert trend[4]["session_id"] == "trend_s5", "Last session should be newest"

        # Step 9: Verify accuracy progression shows improvement
        accuracies = [point["accuracy"] for point in trend]
        assert accuracies[0] == 0.4, f"Day 5 should be 40%, got {accuracies[0] * 100}%"
        assert accuracies[1] == 0.5, f"Day 4 should be 50%, got {accuracies[1] * 100}%"
        assert accuracies[2] == 0.6, f"Day 3 should be 60%, got {accuracies[2] * 100}%"
        assert accuracies[3] == 0.75, f"Day 2 should be 75%, got {accuracies[3] * 100}%"
        assert accuracies[4] == 0.9, f"Day 1 should be 90%, got {accuracies[4] * 100}%"

        # Verify improvement trend (each session better than previous)
        for i in range(len(accuracies) - 1):
            assert accuracies[i] < accuracies[i + 1], (
                f"Accuracy should improve: session {i} ({accuracies[i]}) "
                f"should be less than session {i + 1} ({accuracies[i + 1]})"
            )

        # Step 10: Verify all session details included
        for point in trend:
            assert "session_id" in point
            assert "date" in point
            assert "domain" in point
            assert "total_questions" in point
            assert "correct_answers" in point
            assert "accuracy" in point
            assert point["domain"] == "Compute"

        # Verify specific session details
        first_session = trend[0]
        assert first_session["total_questions"] == 5
        assert first_session["correct_answers"] == 2

        last_session = trend[4]
        assert last_session["total_questions"] == 20
        assert last_session["correct_answers"] == 18
