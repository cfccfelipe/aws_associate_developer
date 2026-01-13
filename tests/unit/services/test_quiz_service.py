"""
Unit Tests for QuizService - Session Management (User Story 3)

Constitutional Principle I: Test-Driven Development (TDD)
- Tests written BEFORE service implementation
- Test complete quiz session lifecycle
- Mock repositories to isolate service logic

Test Coverage:
- submit_answer() with QuestionAttempt recording
- complete_session() with score calculation
- abandon_session() with status update
- get_session_history() with filtering
"""

from unittest.mock import Mock

import pytest

from core.commons.enums import QuizStatus
from core.commons.exceptions import EntityNotFoundError, ValidationError
from core.domains.question import Question
from core.domains.question_attempt import QuestionAttempt
from core.domains.session import QuizSession
from core.services.quiz_service_impl import QuizServiceImpl


class TestQuizServiceSubmitAnswer:
    """Unit tests for QuizService.submit_answer() method"""

    @pytest.fixture
    def mock_question_repo(self):
        """Mock question repository"""
        return Mock()

    @pytest.fixture
    def mock_attempt_repo(self):
        """Mock question attempt repository"""
        return Mock()

    @pytest.fixture
    def quiz_service(self, mock_question_repo, mock_attempt_repo):
        """Get quiz service with mocked dependencies"""
        return QuizServiceImpl(mock_question_repo, mock_attempt_repo)

    def _create_test_question(self, question_id: str = "q1") -> Question:
        """Helper to create a test question"""
        return Question(
            id=question_id,
            question_text="What is AWS Lambda?",
            options={
                "A": "A compute service",
                "B": "A storage service",
                "C": "A database service",
                "D": "A networking service",
            },
            correct_answer="A",
            explanation="Lambda is a serverless compute service",
            domain="Compute",
            topic="Lambda",  # Single topic
            difficulty="medium",
        )

    def _create_test_session(self, session_id: str = "session1", user_id: int = 1) -> QuizSession:
        """Helper to create a test session"""
        return QuizSession(
            session_id=session_id,
            user_id=user_id,
            domain="Compute",
            topics=["Lambda"],
            difficulty="medium",
        )

    def test_submit_answer_correct_records_attempt(self, quiz_service, mock_question_repo, mock_attempt_repo):
        """submit_answer() should record QuestionAttempt when answer is correct"""
        question = self._create_test_question("q1")
        session = self._create_test_session("session1", user_id=1)

        mock_question_repo.get_by_id.return_value = question
        mock_attempt_repo.add.return_value = None  # Mock successful save

        result = quiz_service.submit_answer(
            session=session,
            question_id="q1",
            answer_given="A",
            time_spent_seconds=15.5,
        )

        # Verify result
        assert result["is_correct"] is True
        assert result["correct_answer"] == "A"
        assert result["explanation"] == "Lambda is a serverless compute service"

        # Verify QuestionAttempt was created and saved
        mock_attempt_repo.add.assert_called_once()
        attempt_call = mock_attempt_repo.add.call_args[0][0]
        assert isinstance(attempt_call, QuestionAttempt)
        assert attempt_call.question_id == "q1"
        assert attempt_call.user_id == 1
        assert attempt_call.answer_given == "A"
        assert attempt_call.is_correct is True
        assert attempt_call.domain == "Compute"
        assert "Lambda" in attempt_call.topic or attempt_call.topic == "Lambda"
        assert attempt_call.time_spent_seconds == 15.5

    def test_submit_answer_incorrect_records_attempt(self, quiz_service, mock_question_repo, mock_attempt_repo):
        """submit_answer() should record QuestionAttempt when answer is incorrect"""
        question = self._create_test_question("q1")
        session = self._create_test_session("session1", user_id=1)

        mock_question_repo.get_by_id.return_value = question
        mock_attempt_repo.add.return_value = None

        result = quiz_service.submit_answer(
            session=session,
            question_id="q1",
            answer_given="B",  # Wrong answer
            time_spent_seconds=30.0,
        )

        # Verify result
        assert result["is_correct"] is False
        assert result["correct_answer"] == "A"

        # Verify QuestionAttempt was created with is_correct=False
        mock_attempt_repo.add.assert_called_once()
        attempt_call = mock_attempt_repo.add.call_args[0][0]
        assert attempt_call.is_correct is False
        assert attempt_call.answer_given == "B"

    def test_submit_answer_updates_session_state(self, quiz_service, mock_question_repo, mock_attempt_repo):
        """submit_answer() should update session with answer and score"""
        question = self._create_test_question("q1")
        session = self._create_test_session("session1", user_id=1)

        mock_question_repo.get_by_id.return_value = question
        mock_attempt_repo.add.return_value = None

        result = quiz_service.submit_answer(
            session=session,
            question_id="q1",
            answer_given="A",
            time_spent_seconds=15.0,
        )

        # Verify session was updated
        assert "q1" in session.questions_attempted
        assert session.answers["q1"] == "A"
        assert session.total_questions == 1
        assert session.correct_answers == 1

    def test_submit_answer_raises_error_if_question_not_found(
        self, quiz_service, mock_question_repo, mock_attempt_repo
    ):
        """submit_answer() should raise EntityNotFoundError if question doesn't exist"""
        session = self._create_test_session("session1", user_id=1)
        mock_question_repo.get_by_id.return_value = None

        with pytest.raises(EntityNotFoundError, match="Question .* not found"):
            quiz_service.submit_answer(
                session=session,
                question_id="nonexistent",
                answer_given="A",
                time_spent_seconds=10.0,
            )

    def test_submit_answer_validates_answer_format(self, quiz_service, mock_question_repo, mock_attempt_repo):
        """submit_answer() should validate answer is A, B, C, or D"""
        question = self._create_test_question("q1")
        session = self._create_test_session("session1", user_id=1)
        mock_question_repo.get_by_id.return_value = question

        with pytest.raises(ValidationError, match="Must be A, B, C, or D"):
            quiz_service.submit_answer(
                session=session,
                question_id="q1",
                answer_given="X",  # Invalid answer
                time_spent_seconds=10.0,
            )

    def test_submit_answer_prevents_duplicate_submission(
        self, quiz_service, mock_question_repo, mock_attempt_repo
    ):
        """submit_answer() should prevent answering the same question twice"""
        question = self._create_test_question("q1")
        session = self._create_test_session("session1", user_id=1)

        mock_question_repo.get_by_id.return_value = question
        mock_attempt_repo.add.return_value = None

        # First submission - should work
        quiz_service.submit_answer(session=session, question_id="q1", answer_given="A", time_spent_seconds=10.0)

        # Second submission - should raise error
        with pytest.raises(ValidationError, match="already answered"):
            quiz_service.submit_answer(
                session=session,
                question_id="q1",
                answer_given="B",
                time_spent_seconds=5.0,
            )

    def test_submit_answer_handles_multiple_topics(self, quiz_service, mock_question_repo, mock_attempt_repo):
        """submit_answer() should handle questions with topics"""
        question = Question(
            id="q1",
            question_text="What are Lambda layers?",
            options={"A": "Libraries", "B": "Functions", "C": "Events", "D": "Triggers"},
            correct_answer="A",
            explanation="Layers are ZIP archives containing libraries",
            domain="Compute",
            topic="Lambda",  # Single topic field
            difficulty="hard",
        )
        session = self._create_test_session("session1", user_id=1)

        mock_question_repo.get_by_id.return_value = question
        mock_attempt_repo.add.return_value = None

        quiz_service.submit_answer(session=session, question_id="q1", answer_given="A", time_spent_seconds=20.0)

        # Verify attempt was recorded with topic
        mock_attempt_repo.add.assert_called_once()
        attempt_call = mock_attempt_repo.add.call_args[0][0]
        assert attempt_call.topic == "Lambda"

    def test_submit_answer_returns_comprehensive_result(self, quiz_service, mock_question_repo, mock_attempt_repo):
        """submit_answer() should return all necessary result information"""
        question = self._create_test_question("q1")
        session = self._create_test_session("session1", user_id=1)

        mock_question_repo.get_by_id.return_value = question
        mock_attempt_repo.add.return_value = None

        result = quiz_service.submit_answer(
            session=session, question_id="q1", answer_given="A", time_spent_seconds=15.0
        )

        # Verify result contains all expected fields
        assert "is_correct" in result
        assert "correct_answer" in result
        assert "explanation" in result
        assert "domain" in result
        assert "topics" in result
        assert result["is_correct"] is True
        assert result["correct_answer"] == "A"
        assert result["domain"] == "Compute"
        assert "Lambda" in result["topics"]


class TestQuizServiceCompleteSession:
    """Unit tests for QuizService.complete_session() method"""

    @pytest.fixture
    def mock_question_repo(self):
        return Mock()

    @pytest.fixture
    def mock_attempt_repo(self):
        return Mock()

    @pytest.fixture
    def quiz_service(self, mock_question_repo, mock_attempt_repo):
        return QuizServiceImpl(mock_question_repo, mock_attempt_repo)

    def test_complete_session_sets_status_to_completed(self, quiz_service):
        """complete_session() should set session status to COMPLETED"""
        session = QuizSession(
            session_id="session1",
            user_id=1,
            domain="Compute",
            status=QuizStatus.ACTIVE,
        )

        result = quiz_service.complete_session(session)

        assert session.status == QuizStatus.COMPLETED
        assert session.end_time is not None
        assert result["status"] == "completed"

    def test_complete_session_calculates_final_score(self, quiz_service):
        """complete_session() should calculate and return final score"""
        session = QuizSession(
            session_id="session1",
            user_id=1,
            domain="Compute",
            total_questions=10,
            correct_answers=7,
            status=QuizStatus.ACTIVE,
        )

        result = quiz_service.complete_session(session)

        assert result["total_questions"] == 10
        assert result["correct_answers"] == 7
        assert result["score_percentage"] == 70.0

    def test_complete_session_returns_comprehensive_results(self, quiz_service):
        """complete_session() should return session details and statistics"""
        session = QuizSession(
            session_id="session1",
            user_id=1,
            domain="Compute",
            topics=["Lambda", "EC2"],
            difficulty="medium",
            total_questions=5,
            correct_answers=4,
            status=QuizStatus.ACTIVE,
        )

        result = quiz_service.complete_session(session)

        assert result["session_id"] == "session1"
        assert result["domain"] == "Compute"
        assert result["topics"] == ["Lambda", "EC2"]
        assert result["difficulty"] == "medium"
        assert result["status"] == "completed"
        assert "end_time" in result

    def test_complete_session_raises_error_if_already_completed(self, quiz_service):
        """complete_session() should raise error if session already completed"""
        session = QuizSession(
            session_id="session1",
            user_id=1,
            domain="Compute",
            status=QuizStatus.COMPLETED,  # Already completed
        )

        with pytest.raises(ValueError, match="Session already completed"):
            quiz_service.complete_session(session)


class TestQuizServiceAbandonSession:
    """Unit tests for QuizService.abandon_session() method"""

    @pytest.fixture
    def mock_question_repo(self):
        return Mock()

    @pytest.fixture
    def mock_attempt_repo(self):
        return Mock()

    @pytest.fixture
    def quiz_service(self, mock_question_repo, mock_attempt_repo):
        return QuizServiceImpl(mock_question_repo, mock_attempt_repo)

    def test_abandon_session_sets_status_to_abandoned(self, quiz_service):
        """abandon_session() should set session status to ABANDONED"""
        session = QuizSession(
            session_id="session1",
            user_id=1,
            domain="Compute",
            status=QuizStatus.ACTIVE,
        )

        result = quiz_service.abandon_session(session)

        assert session.status == QuizStatus.ABANDONED
        assert session.end_time is not None
        assert result["status"] == "abandoned"

    def test_abandon_session_records_partial_progress(self, quiz_service):
        """abandon_session() should record progress made before abandonment"""
        session = QuizSession(
            session_id="session1",
            user_id=1,
            domain="Compute",
            total_questions=3,  # Only answered 3 out of 10
            correct_answers=2,
            status=QuizStatus.ACTIVE,
        )

        result = quiz_service.abandon_session(session)

        assert result["total_questions"] == 3
        assert result["correct_answers"] == 2
        assert result["score_percentage"] == pytest.approx(66.7, abs=0.1)

    def test_abandon_session_raises_error_if_already_abandoned(self, quiz_service):
        """abandon_session() should raise error if session already abandoned"""
        session = QuizSession(
            session_id="session1",
            user_id=1,
            domain="Compute",
            status=QuizStatus.ABANDONED,  # Already abandoned
        )

        with pytest.raises(ValueError, match="Session already abandoned"):
            quiz_service.abandon_session(session)


class TestQuizServiceGetSessionHistory:
    """Unit tests for QuizService.get_session_history() method"""

    @pytest.fixture
    def mock_question_repo(self):
        return Mock()

    @pytest.fixture
    def mock_attempt_repo(self):
        return Mock()

    @pytest.fixture
    def mock_session_repo(self):
        """Mock session repository"""
        return Mock()

    @pytest.fixture
    def quiz_service(self, mock_question_repo, mock_attempt_repo, mock_session_repo):
        # Will need to update QuizServiceImpl to accept session_repo
        service = QuizServiceImpl(mock_question_repo, mock_attempt_repo)
        service.session_repo = mock_session_repo  # Inject for testing
        return service

    def test_get_session_history_returns_user_sessions(self, quiz_service, mock_session_repo):
        """get_session_history() should return all sessions for a user"""
        sessions = [
            QuizSession(
                session_id="s1",
                user_id=1,
                domain="Compute",
                status=QuizStatus.COMPLETED,
            ),
            QuizSession(
                session_id="s2",
                user_id=1,
                domain="Security",
                status=QuizStatus.COMPLETED,
            ),
        ]
        mock_session_repo.get_by_user.return_value = sessions

        result = quiz_service.get_session_history(user_id=1)

        assert len(result) == 2
        assert result[0]["session_id"] == "s1"
        assert result[1]["session_id"] == "s2"

    def test_get_session_history_filters_by_domain(self, quiz_service, mock_session_repo):
        """get_session_history() should filter by domain if provided"""
        sessions = [QuizSession(session_id="s1", user_id=1, domain="Compute", status=QuizStatus.COMPLETED)]
        mock_session_repo.get_by_user_and_domain.return_value = sessions

        result = quiz_service.get_session_history(user_id=1, domain="Compute")

        mock_session_repo.get_by_user_and_domain.assert_called_once_with(1, "Compute")
        assert len(result) == 1
        assert result[0]["domain"] == "Compute"

    def test_get_session_history_includes_session_statistics(self, quiz_service, mock_session_repo):
        """get_session_history() should include score and timing information"""
        sessions = [
            QuizSession(
                session_id="s1",
                user_id=1,
                domain="Compute",
                total_questions=10,
                correct_answers=8,
                status=QuizStatus.COMPLETED,
                start_time="2025-01-10T10:00:00",
                end_time="2025-01-10T10:30:00",
            )
        ]
        mock_session_repo.get_by_user.return_value = sessions

        result = quiz_service.get_session_history(user_id=1)

        assert result[0]["total_questions"] == 10
        assert result[0]["correct_answers"] == 8
        assert result[0]["score_percentage"] == 80.0
        assert result[0]["start_time"] == "2025-01-10T10:00:00"
        assert result[0]["end_time"] == "2025-01-10T10:30:00"
