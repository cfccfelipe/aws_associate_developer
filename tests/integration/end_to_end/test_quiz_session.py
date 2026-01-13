"""
End-to-End Integration Tests for Quiz Session Management (User Story 3)

Constitutional Principle I: Test-Driven Development (TDD)
- E2E tests verify complete quiz session workflows
- Tests integration of QuizSession + QuizService + QuestionAttempt tracking
- Validates session lifecycle: start → answer → complete/abandon

Test Scenarios:
- T049: Complete full quiz session, verify score calculation
- T050: Abandon session, verify status change
"""

import pytest

from core.domains.question import Question
from core.domains.session import QuizStatus


@pytest.mark.integration
class TestQuizSessionManagement:
    """E2E tests for User Story 3: Quiz Session Management"""

    @pytest.fixture
    def question_repository(self, db_connection):
        """Get real PostgreSQL question repository"""
        from infrastructure.dependencies import get_question_repository

        return get_question_repository()

    @pytest.fixture
    def quiz_service(self, db_connection):
        """Get real quiz service with all dependencies"""
        from infrastructure.dependencies import get_quiz_service

        return get_quiz_service()

    def _create_test_questions(self, repository) -> list[Question]:
        """Helper to create and persist test questions"""
        questions = [
            Question(
                id="q_session_001",
                domain="Compute",
                question_text="What is AWS Lambda?",
                options={
                    "A": "Serverless compute service",
                    "B": "Database service",
                    "C": "Storage service",
                    "D": "Networking service",
                },
                correct_answer="A",
                explanation="Lambda is a serverless compute service",
                difficulty="easy",
                topic="Lambda",
            ),
            Question(
                id="q_session_002",
                domain="Compute",
                question_text="What is EC2?",
                options={
                    "A": "Database",
                    "B": "Virtual server",
                    "C": "Container",
                    "D": "Function",
                },
                correct_answer="B",
                explanation="EC2 provides virtual servers",
                difficulty="easy",
                topic="EC2",
            ),
            Question(
                id="q_session_003",
                domain="Storage",
                question_text="What is S3?",
                options={
                    "A": "Compute service",
                    "B": "Database service",
                    "C": "Object storage",
                    "D": "Queue service",
                },
                correct_answer="C",
                explanation="S3 is object storage",
                difficulty="easy",
                topic="S3",
            ),
            Question(
                id="q_session_004",
                domain="Storage",
                question_text="What is EBS?",
                options={
                    "A": "Object storage",
                    "B": "Block storage",
                    "C": "File storage",
                    "D": "Database",
                },
                correct_answer="B",
                explanation="EBS is block storage for EC2",
                difficulty="medium",
                topic="EBS",
            ),
            Question(
                id="q_session_005",
                domain="Compute",
                question_text="What is ECS?",
                options={
                    "A": "Serverless functions",
                    "B": "Virtual machines",
                    "C": "Container orchestration",
                    "D": "Kubernetes",
                },
                correct_answer="C",
                explanation="ECS is container orchestration",
                difficulty="medium",
                topic="ECS",
            ),
        ]

        for q in questions:
            repository.add(q)

        return questions

    def test_complete_full_quiz_session_verifies_score_calculation(self, quiz_service, question_repository):
        """
        T049: Complete full quiz session, verify score calculation

        Workflow:
        1. Create quiz session with 5 questions
        2. Submit answers: 3 correct, 2 incorrect
        3. Complete session
        4. Verify final score is 60% (3/5)
        5. Verify all answers recorded
        6. Verify session status is COMPLETED
        """
        # Setup: Create test questions
        questions = self._create_test_questions(question_repository)

        # Step 1: Start quiz session
        session = quiz_service.start_quiz(user_id=1, count=5, domain="Compute", difficulty=None)

        assert session is not None
        assert session.status == QuizStatus.ACTIVE
        assert session.total_questions == 5

        # Step 2: Submit answers (3 correct, 2 incorrect)
        # Question 1 (Lambda): Correct answer is "A"
        result1 = quiz_service.submit_answer(
            session=session, question_id="q_session_001", answer_given="A", time_spent_seconds=10.0
        )
        assert result1["is_correct"] is True
        assert session.correct_answers == 1

        # Question 2 (EC2): Correct answer is "B"
        result2 = quiz_service.submit_answer(
            session=session, question_id="q_session_002", answer_given="B", time_spent_seconds=15.0
        )
        assert result2["is_correct"] is True
        assert session.correct_answers == 2

        # Question 3 (S3): Correct answer is "C", submit wrong answer
        result3 = quiz_service.submit_answer(
            session=session, question_id="q_session_003", answer_given="A", time_spent_seconds=12.0
        )
        assert result3["is_correct"] is False
        assert result3["correct_answer"] == "C"
        assert session.correct_answers == 2  # Still 2 correct

        # Question 4 (EBS): Correct answer is "B"
        result4 = quiz_service.submit_answer(
            session=session, question_id="q_session_004", answer_given="B", time_spent_seconds=20.0
        )
        assert result4["is_correct"] is True
        assert session.correct_answers == 3

        # Question 5 (ECS): Correct answer is "C", submit wrong answer
        result5 = quiz_service.submit_answer(
            session=session, question_id="q_session_005", answer_given="A", time_spent_seconds=18.0
        )
        assert result5["is_correct"] is False
        assert result5["correct_answer"] == "C"
        assert session.correct_answers == 3  # Final: 3 correct

        # Step 3: Verify all answers recorded before completion
        assert len(session.questions_attempted) == 5
        assert len(session.answers) == 5

        # Step 4: Complete session
        completion_result = quiz_service.complete_session(session)

        # Step 5: Verify final score
        assert completion_result["status"] == "completed"
        assert completion_result["total_questions"] == 5
        assert completion_result["correct_answers"] == 3
        assert completion_result["score_percentage"] == 60.0  # 3/5 = 60%

        # Step 6: Verify session status
        assert session.status == QuizStatus.COMPLETED
        assert session.end_time is not None

        # Verify session details preserved
        assert completion_result["session_id"] == session.session_id
        assert completion_result["domain"] == "Compute"
        assert completion_result["start_time"] is not None
        assert completion_result["end_time"] is not None

    def test_abandon_session_verifies_status_change(self, quiz_service, question_repository):
        """
        T050: Abandon session, verify status change

        Workflow:
        1. Create quiz session with 5 questions
        2. Submit answers to 2 questions only (1 correct, 1 incorrect)
        3. Abandon session
        4. Verify status is ABANDONED
        5. Verify partial progress recorded (20% score from 1/5)
        6. Verify cannot complete abandoned session
        """
        # Setup: Create test questions
        questions = self._create_test_questions(question_repository)

        # Step 1: Start quiz session
        session = quiz_service.start_quiz(user_id=2, count=5, domain="Storage", difficulty=None)

        assert session is not None
        assert session.status == QuizStatus.ACTIVE

        # Step 2: Submit partial answers (1 correct, 1 incorrect)
        # Question 3 (S3): Correct answer is "C"
        result1 = quiz_service.submit_answer(
            session=session, question_id="q_session_003", answer_given="C", time_spent_seconds=10.0
        )
        assert result1["is_correct"] is True
        assert session.correct_answers == 1

        # Question 4 (EBS): Correct answer is "B", submit wrong answer
        result2 = quiz_service.submit_answer(
            session=session, question_id="q_session_004", answer_given="A", time_spent_seconds=15.0
        )
        assert result2["is_correct"] is False
        assert session.correct_answers == 1  # Still 1 correct

        # Step 3: Abandon session (only 2/5 questions answered)
        abandon_result = quiz_service.abandon_session(session)

        # Step 4: Verify status is ABANDONED
        assert session.status == QuizStatus.ABANDONED
        assert abandon_result["status"] == "abandoned"
        assert session.end_time is not None

        # Step 5: Verify partial progress recorded
        assert abandon_result["total_questions"] == 2  # Only 2 attempted
        assert abandon_result["correct_answers"] == 1
        assert abandon_result["score_percentage"] == 50.0  # 1/2 = 50%

        # Verify session details preserved
        assert abandon_result["session_id"] == session.session_id
        assert abandon_result["domain"] == "Storage"
        assert abandon_result["start_time"] is not None
        assert abandon_result["end_time"] is not None

        # Step 6: Verify cannot complete abandoned session
        with pytest.raises(ValueError, match="Cannot complete an abandoned session"):
            quiz_service.complete_session(session)

        # Also verify cannot abandon again
        with pytest.raises(ValueError, match="Session already abandoned"):
            quiz_service.abandon_session(session)
