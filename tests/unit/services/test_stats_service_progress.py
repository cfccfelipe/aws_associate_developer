"""
Unit Tests for Session History & Progress Trends (User Story 5)

Constitutional Principle I: Test-Driven Development (TDD)
- Tests for calculate_study_streak() and get_progress_trend()
- Validates consecutive day tracking and trend analysis
- Uses session start_time for date-based calculations

Test Scenarios:
- T059: Test study streak calculation with consecutive days
- T061: Test progress trend calculation over multiple sessions
"""

from datetime import datetime, timedelta
from unittest.mock import Mock

import pytest

from core.domains.session import QuizSession, QuizStatus
from core.services.stats_service_impl import StatsServiceImpl


class TestStatsServiceStudyStreak:
    """Unit tests for calculate_study_streak() method"""

    @pytest.fixture
    def mock_question_repository(self):
        """Mock question repository"""
        return Mock()

    @pytest.fixture
    def mock_flashcard_service(self):
        """Mock flashcard service"""
        return Mock()

    @pytest.fixture
    def mock_session_repository(self):
        """Mock session repository"""
        return Mock()

    @pytest.fixture
    def stats_service(self, mock_question_repository, mock_flashcard_service, mock_session_repository):
        """Create stats service with mocked dependencies"""
        service = StatsServiceImpl(
            question_repository=mock_question_repository,
            flashcard_service=mock_flashcard_service,
        )
        # Inject session repository (not in constructor yet)
        service.session_repository = mock_session_repository
        return service

    def _create_session(
        self, session_id: str, user_id: int, days_ago: int, status: QuizStatus = QuizStatus.COMPLETED
    ) -> QuizSession:
        """Helper to create a quiz session with specific date"""
        start_time = datetime.now() - timedelta(days=days_ago)
        return QuizSession(
            session_id=session_id,
            user_id=user_id,
            domain="Compute",
            topics=[],
            difficulty=None,
            total_questions=5,
            correct_answers=3,
            status=status,
            start_time=start_time.isoformat(),
            end_time=start_time.isoformat() if status == QuizStatus.COMPLETED else None,
            questions_attempted=[],
            answers={},
        )

    def test_calculate_study_streak_single_day(self, stats_service, mock_session_repository):
        """
        calculate_study_streak() should return 1 for single study day

        Given: User completed session today only
        When: Call calculate_study_streak()
        Then: Returns streak of 1 day
        """
        # Arrange: Session today
        sessions = [self._create_session("s1", user_id=1, days_ago=0)]
        mock_session_repository.get_by_user.return_value = sessions

        # Act
        streak = stats_service.calculate_study_streak(user_id=1)

        # Assert
        assert streak == 1

    def test_calculate_study_streak_consecutive_days(self, stats_service, mock_session_repository):
        """
        calculate_study_streak() should count consecutive days

        Given: User completed sessions today, yesterday, and 2 days ago
        When: Call calculate_study_streak()
        Then: Returns streak of 3 days
        """
        # Arrange: 3 consecutive days
        sessions = [
            self._create_session("s1", user_id=1, days_ago=0),  # Today
            self._create_session("s2", user_id=1, days_ago=1),  # Yesterday
            self._create_session("s3", user_id=1, days_ago=2),  # 2 days ago
        ]
        mock_session_repository.get_by_user.return_value = sessions

        # Act
        streak = stats_service.calculate_study_streak(user_id=1)

        # Assert
        assert streak == 3

    def test_calculate_study_streak_broken_by_gap(self, stats_service, mock_session_repository):
        """
        calculate_study_streak() should stop at first gap

        Given: Sessions today, yesterday, then 5 days ago (gap of 3 days)
        When: Call calculate_study_streak()
        Then: Returns streak of 2 days (stops at gap)
        """
        # Arrange: Gap in streak
        sessions = [
            self._create_session("s1", user_id=1, days_ago=0),  # Today
            self._create_session("s2", user_id=1, days_ago=1),  # Yesterday
            self._create_session("s3", user_id=1, days_ago=5),  # 5 days ago (GAP)
        ]
        mock_session_repository.get_by_user.return_value = sessions

        # Act
        streak = stats_service.calculate_study_streak(user_id=1)

        # Assert
        assert streak == 2  # Only today and yesterday count

    def test_calculate_study_streak_multiple_sessions_same_day(self, stats_service, mock_session_repository):
        """
        calculate_study_streak() should count each day once (multiple sessions same day)

        Given: 3 sessions today, 2 sessions yesterday
        When: Call calculate_study_streak()
        Then: Returns streak of 2 days (not 5)
        """
        # Arrange: Multiple sessions per day
        sessions = [
            self._create_session("s1", user_id=1, days_ago=0),  # Today
            self._create_session("s2", user_id=1, days_ago=0),  # Today
            self._create_session("s3", user_id=1, days_ago=0),  # Today
            self._create_session("s4", user_id=1, days_ago=1),  # Yesterday
            self._create_session("s5", user_id=1, days_ago=1),  # Yesterday
        ]
        mock_session_repository.get_by_user.return_value = sessions

        # Act
        streak = stats_service.calculate_study_streak(user_id=1)

        # Assert
        assert streak == 2  # 2 unique days

    def test_calculate_study_streak_no_sessions(self, stats_service, mock_session_repository):
        """
        calculate_study_streak() should return 0 for no sessions

        Given: User has no completed sessions
        When: Call calculate_study_streak()
        Then: Returns streak of 0
        """
        # Arrange: No sessions
        mock_session_repository.get_by_user.return_value = []

        # Act
        streak = stats_service.calculate_study_streak(user_id=1)

        # Assert
        assert streak == 0

    def test_calculate_study_streak_ignores_abandoned_sessions(self, stats_service, mock_session_repository):
        """
        calculate_study_streak() should only count completed sessions

        Given: Completed session today, abandoned session yesterday
        When: Call calculate_study_streak()
        Then: Returns streak of 1 (abandoned not counted)
        """
        # Arrange: Mix of completed and abandoned
        sessions = [
            self._create_session("s1", user_id=1, days_ago=0, status=QuizStatus.COMPLETED),
            self._create_session("s2", user_id=1, days_ago=1, status=QuizStatus.ABANDONED),
        ]
        mock_session_repository.get_by_user.return_value = sessions

        # Act
        streak = stats_service.calculate_study_streak(user_id=1)

        # Assert
        assert streak == 1  # Only completed session counts

    def test_calculate_study_streak_starts_from_today_or_yesterday(self, stats_service, mock_session_repository):
        """
        calculate_study_streak() should start from today/yesterday, not past sessions

        Given: Session 3 days ago, no recent sessions
        When: Call calculate_study_streak()
        Then: Returns streak of 0 (streak is broken)
        """
        # Arrange: Old session, no recent activity
        sessions = [
            self._create_session("s1", user_id=1, days_ago=3),  # 3 days ago
        ]
        mock_session_repository.get_by_user.return_value = sessions

        # Act
        streak = stats_service.calculate_study_streak(user_id=1)

        # Assert
        assert streak == 0  # Streak must start from today or yesterday


class TestStatsServiceProgressTrend:
    """Unit tests for get_progress_trend() method"""

    @pytest.fixture
    def mock_question_repository(self):
        """Mock question repository"""
        return Mock()

    @pytest.fixture
    def mock_flashcard_service(self):
        """Mock flashcard service"""
        return Mock()

    @pytest.fixture
    def mock_session_repository(self):
        """Mock session repository"""
        return Mock()

    @pytest.fixture
    def stats_service(self, mock_question_repository, mock_flashcard_service, mock_session_repository):
        """Create stats service with mocked dependencies"""
        service = StatsServiceImpl(
            question_repository=mock_question_repository,
            flashcard_service=mock_flashcard_service,
        )
        service.session_repository = mock_session_repository
        return service

    def _create_session_with_score(
        self, session_id: str, user_id: int, days_ago: int, correct: int, total: int
    ) -> QuizSession:
        """Helper to create session with specific score"""
        start_time = datetime.now() - timedelta(days=days_ago)
        return QuizSession(
            session_id=session_id,
            user_id=user_id,
            domain="Compute",
            topics=[],
            difficulty=None,
            total_questions=total,
            correct_answers=correct,
            status=QuizStatus.COMPLETED,
            start_time=start_time.isoformat(),
            end_time=start_time.isoformat(),
            questions_attempted=[],
            answers={},
        )

    def test_get_progress_trend_shows_improvement(self, stats_service, mock_session_repository):
        """
        get_progress_trend() should show improving accuracy over time

        Given: 3 sessions with increasing scores (50%, 70%, 90%)
        When: Call get_progress_trend()
        Then: Returns trend showing improvement
        """
        # Arrange: Improving performance
        sessions = [
            self._create_session_with_score("s1", user_id=1, days_ago=2, correct=5, total=10),  # 50%
            self._create_session_with_score("s2", user_id=1, days_ago=1, correct=7, total=10),  # 70%
            self._create_session_with_score("s3", user_id=1, days_ago=0, correct=9, total=10),  # 90%
        ]
        mock_session_repository.get_by_user.return_value = sessions

        # Act
        trend = stats_service.get_progress_trend(user_id=1)

        # Assert
        assert len(trend) == 3
        assert trend[0]["accuracy"] == 0.5
        assert trend[1]["accuracy"] == 0.7
        assert trend[2]["accuracy"] == 0.9
        assert trend[0]["session_id"] == "s1"
        assert trend[1]["session_id"] == "s2"
        assert trend[2]["session_id"] == "s3"

    def test_get_progress_trend_includes_session_details(self, stats_service, mock_session_repository):
        """
        get_progress_trend() should include session details

        Given: Sessions with scores
        When: Call get_progress_trend()
        Then: Each trend point includes session_id, date, score, accuracy
        """
        # Arrange
        sessions = [
            self._create_session_with_score("s1", user_id=1, days_ago=1, correct=6, total=10),
        ]
        mock_session_repository.get_by_user.return_value = sessions

        # Act
        trend = stats_service.get_progress_trend(user_id=1)

        # Assert
        assert len(trend) == 1
        point = trend[0]
        assert "session_id" in point
        assert "date" in point
        assert "total_questions" in point
        assert "correct_answers" in point
        assert "accuracy" in point
        assert point["session_id"] == "s1"
        assert point["total_questions"] == 10
        assert point["correct_answers"] == 6
        assert point["accuracy"] == 0.6

    def test_get_progress_trend_limits_results(self, stats_service, mock_session_repository):
        """
        get_progress_trend() should limit number of results

        Given: 50 sessions
        When: Call get_progress_trend(limit=10)
        Then: Returns only 10 most recent sessions
        """
        # Arrange: Many sessions
        sessions = [
            self._create_session_with_score(f"s{i}", user_id=1, days_ago=i, correct=5, total=10) for i in range(50)
        ]
        mock_session_repository.get_by_user.return_value = sessions

        # Act
        trend = stats_service.get_progress_trend(user_id=1, limit=10)

        # Assert
        assert len(trend) == 10

    def test_get_progress_trend_orders_chronologically(self, stats_service, mock_session_repository):
        """
        get_progress_trend() should order by date (oldest first)

        Given: Sessions from various dates
        When: Call get_progress_trend()
        Then: Returns sessions ordered chronologically
        """
        # Arrange: Unordered sessions
        sessions = [
            self._create_session_with_score("s2", user_id=1, days_ago=1, correct=7, total=10),
            self._create_session_with_score("s3", user_id=1, days_ago=0, correct=9, total=10),
            self._create_session_with_score("s1", user_id=1, days_ago=2, correct=5, total=10),
        ]
        mock_session_repository.get_by_user.return_value = sessions

        # Act
        trend = stats_service.get_progress_trend(user_id=1)

        # Assert
        assert trend[0]["session_id"] == "s1"  # Oldest (2 days ago)
        assert trend[1]["session_id"] == "s2"  # Middle (1 day ago)
        assert trend[2]["session_id"] == "s3"  # Newest (today)

    def test_get_progress_trend_empty_for_no_sessions(self, stats_service, mock_session_repository):
        """
        get_progress_trend() should return empty list for no sessions

        Given: User has no sessions
        When: Call get_progress_trend()
        Then: Returns empty list
        """
        # Arrange: No sessions
        mock_session_repository.get_by_user.return_value = []

        # Act
        trend = stats_service.get_progress_trend(user_id=1)

        # Assert
        assert trend == []

    def test_get_progress_trend_filters_by_domain(self, stats_service, mock_session_repository):
        """
        get_progress_trend() should filter by domain if provided

        Given: Sessions from multiple domains
        When: Call get_progress_trend(domain="Compute")
        Then: Returns only Compute domain sessions
        """
        # Arrange: Mixed domain sessions
        compute_session = self._create_session_with_score("s1", user_id=1, days_ago=1, correct=5, total=10)
        compute_session.domain = "Compute"

        storage_session = self._create_session_with_score("s2", user_id=1, days_ago=0, correct=7, total=10)
        storage_session.domain = "Storage"

        sessions = [compute_session, storage_session]
        mock_session_repository.get_by_user.return_value = sessions

        # Act
        trend = stats_service.get_progress_trend(user_id=1, domain="Compute")

        # Assert
        assert len(trend) == 1
        assert trend[0]["session_id"] == "s1"
        assert trend[0]["domain"] == "Compute"
