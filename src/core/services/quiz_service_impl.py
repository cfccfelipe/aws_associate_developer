"""
Quiz Service Implementation

Implements QuizServicePort with quiz session management, question selection,
and answer validation logic.
"""

import random
import uuid
from datetime import datetime

from core.commons.exceptions import (
    EntityNotFoundError,
    InsufficientDataError,
    InvalidStateError,
    ValidationError,
)
from core.domains.question import Question
from core.domains.question_attempt import QuestionAttempt
from core.domains.session import QuizSession, QuizStatus
from core.ports.question_attempt_repository import QuestionAttemptRepositoryPort
from core.ports.question_repository import QuestionRepositoryPort
from core.ports.quiz_service import QuizServicePort


class QuizServiceImpl(QuizServicePort):
    """Implementation of quiz service using question repository"""

    def __init__(
        self,
        question_repository: QuestionRepositoryPort,
        attempt_repository: QuestionAttemptRepositoryPort | None = None,
    ):
        """
        Initialize the quiz service

        Args:
            question_repository: Repository for accessing questions
            attempt_repository: Repository for recording question attempts (optional)
        """
        self.repository = question_repository
        self.attempt_repo = attempt_repository
        self._active_sessions: dict[str, QuizSession] = {}

    def create_quiz_session(
        self,
        count: int = 20,
        domain: str | None = None,
        topic: str | None = None,
        difficulty: str | None = None,
        random_order: bool = True,
    ) -> QuizSession:
        """
        Create a new quiz session with specified parameters

        Args:
            count: Number of questions
            domain: Filter by domain
            topic: Filter by topic
            difficulty: Filter by difficulty
            random_order: Whether to randomize question order

        Returns:
            New quiz session

        Raises:
            ValidationError: If count is invalid
            InsufficientDataError: If not enough questions available
        """
        # Validate count
        if count <= 0:
            raise ValidationError("count", count, "Must be positive integer")
        if count > 100:
            raise ValidationError("count", count, "Cannot exceed 100 questions per session")

        # Validate difficulty if provided
        if difficulty is not None and difficulty not in ["easy", "medium", "hard"]:
            raise ValidationError("difficulty", difficulty, "Must be 'easy', 'medium', or 'hard'")

        # First, try to get due questions (those that need review)
        due_question_dicts = []
        if hasattr(self.repository, "get_due_questions"):
            try:
                due_question_dicts = self.repository.get_due_questions(
                    limit=count,
                    domain=domain,
                    topic=topic,
                    difficulty=difficulty,
                )
            except Exception:
                # If get_due_questions fails, continue with normal flow
                pass

        # If we don't have enough due questions, supplement with regular questions
        remaining_count = count - len(due_question_dicts)
        regular_question_dicts = []

        if remaining_count > 0:
            # Try to get filtered questions with fallback strategy
            # 1. Try with all specified filters
            regular_question_dicts = self.repository.get_with_filters(
                domain=domain,
                topics=[topic] if topic else None,
                difficulty=difficulty,
                shuffle=random_order,
            )

            # 2. If not enough questions and difficulty was specified, try without difficulty filter
            if len(regular_question_dicts) < remaining_count and difficulty is not None:
                regular_question_dicts = self.repository.get_with_filters(
                    domain=domain,
                    topics=[topic] if topic else None,
                    difficulty=None,  # Remove difficulty filter
                    shuffle=random_order,
                )

            # 3. If still not enough and topic was specified, try without topic filter
            if len(regular_question_dicts) < remaining_count and topic is not None:
                regular_question_dicts = self.repository.get_with_filters(
                    domain=domain,
                    topics=None,  # Remove topic filter
                    difficulty=None,  # Keep difficulty filter removed
                    shuffle=random_order,
                )

            # 4. If still not enough and domain was specified, try with no filters
            if len(regular_question_dicts) < remaining_count and domain is not None:
                regular_question_dicts = self.repository.get_with_filters(
                    domain=None,  # Remove domain filter
                    topics=None,
                    difficulty=None,
                    shuffle=random_order,
                )

        # Combine due questions with regular questions
        # Remove duplicates by filtering out questions already in due list
        due_ids = {q["id"] for q in due_question_dicts}
        unique_regular_dicts = [q for q in regular_question_dicts if q["id"] not in due_ids]

        # Combine: due questions first, then regular questions
        question_dicts = due_question_dicts + unique_regular_dicts[:remaining_count]

        # Convert dicts to Question domain objects
        questions = [
            Question(
                id=q["id"],
                question_text=q["text"],
                options=q["options"],
                correct_answer=q["correct_answer"],
                explanation=q.get("explanation", ""),
                domain=q["domain"],
                topic=q["topics"][0] if q.get("topics") else None,  # Use first topic
                tags=q.get("topics", []),  # Store all topics as tags
                difficulty=q.get("difficulty", "medium"),
                ease_factor=float(q.get("ease_factor", 2.5)),
                interval_days=int(q.get("interval_days", 0)),
                repetitions=int(q.get("repetitions", 0)),
                last_reviewed=q.get("last_reviewed"),
                next_review=q.get("next_review"),
                review_count=int(q.get("review_count", 0)),
                correct_count=int(q.get("correct_count", 0)),
            )
            for q in question_dicts
        ]

        # Validate we have enough questions after all fallback attempts
        if len(questions) == 0:
            raise InsufficientDataError(
                "create_quiz_session",
                required=count,
                actual=0,
                details={"domain": domain, "topic": topic, "difficulty": difficulty},
            )
        if len(questions) < count:
            raise InsufficientDataError(
                "create_quiz_session",
                required=count,
                actual=len(questions),
                details={"domain": domain, "topic": topic, "difficulty": difficulty},
            )

        # Take only the requested number
        selected_questions = questions[:count]

        # Create session
        session = QuizSession(
            session_id=str(uuid.uuid4()),
            questions=selected_questions,
            domain=domain,
            topics=[topic] if topic else [],
            difficulty=difficulty,
            total_questions=len(selected_questions),
        )

        # Store session
        self._active_sessions[session.session_id] = session

        return session

    def get_session(self, session_id: str) -> QuizSession | None:
        """Get an existing quiz session by ID"""
        return self._active_sessions.get(session_id)

    def get_current_question(self, session_id: str) -> Question | None:
        """Get the current question for a session"""
        session = self.get_session(session_id)
        if not session:
            return None

        if session.current_index >= len(session.questions):
            return None  # Session completed

        return session.questions[session.current_index]

    def get_session_score(self, session_id: str) -> dict[str, any]:
        """
        Get the current score for a session

        Returns:
            Dict with score information
        """
        session = self.get_session(session_id)
        if not session:
            return {"error": "Session not found"}

        total = len(session.answers)
        correct = sum(1 for ans in session.answers.values() if ans["correct"])
        percentage = (correct / total * 100) if total > 0 else 0

        return {
            "correct": correct,
            "total": total,
            "percentage": round(percentage, 1),
            "remaining": len(session.questions) - len(session.questions_attempted),
        }

    def get_session_results(self, session_id: str) -> dict[str, any]:
        """
        Get detailed results for a completed session

        Returns:
            Dict with complete session results
        """
        session = self.get_session(session_id)
        if not session:
            return {"error": "Session not found"}

        # Calculate score
        score = self.get_session_score(session_id)

        # Analyze by domain
        domain_stats = {}
        for question in session.questions:
            domain = question.domain
            if domain not in domain_stats:
                domain_stats[domain] = {"total": 0, "correct": 0}

            domain_stats[domain]["total"] += 1
            if question.id in session.answers and session.answers[question.id]["correct"]:
                domain_stats[domain]["correct"] += 1

        # Analyze by topic
        topic_stats = {}
        for question in session.questions:
            for topic in question.topics:
                if topic not in topic_stats:
                    topic_stats[topic] = {"total": 0, "correct": 0}

                topic_stats[topic]["total"] += 1
                if question.id in session.answers and session.answers[question.id]["correct"]:
                    topic_stats[topic]["correct"] += 1

        # Time taken
        duration = None
        if session.completed_at and session.started_at:
            duration = (session.completed_at - session.started_at).total_seconds()

        return {
            "session_id": session_id,
            "score": score,
            "domain_breakdown": domain_stats,
            "topic_breakdown": topic_stats,
            "duration_seconds": duration,
            "started_at": session.started_at.isoformat() if session.started_at else None,
            "completed_at": (session.completed_at.isoformat() if session.completed_at else None),
        }

    def get_review_questions(self, session_id: str, incorrect_only: bool = True) -> list[Question]:
        """
        Get questions from a session for review

        Args:
            session_id: Quiz session ID
            incorrect_only: If True, only return incorrectly answered questions

        Returns:
            List of questions to review
        """
        session = self.get_session(session_id)
        if not session:
            return []

        review_questions = []
        for question in session.questions:
            if question.id not in session.answers:
                continue  # Not answered yet

            answer_data = session.answers[question.id]
            if incorrect_only:
                if not answer_data["correct"]:
                    review_questions.append(question)
            else:
                review_questions.append(question)

        return review_questions

    def create_mock_exam(self) -> QuizSession:
        """
        Create a full mock exam (65 questions, weighted by domain)

        Returns:
            Quiz session configured as a mock exam
        """
        # AWS Developer Associate exam distribution
        # Total: 65 questions
        domain_weights = {
            "development": 0.32,  # ~21 questions
            "security": 0.26,  # ~17 questions
            "deployment": 0.24,  # ~16 questions
            "optimization": 0.18,  # ~11 questions
        }

        total_questions = 65
        questions = []

        for domain, weight in domain_weights.items():
            count = round(total_questions * weight)
            domain_questions = self.repository.get_questions_by_filters(domain=domain, shuffle=True, limit=count)
            questions.extend(domain_questions)

        # Shuffle all questions
        random.shuffle(questions)

        # Create session
        session = QuizSession(
            session_id=str(uuid.uuid4()),
            questions=questions,
            current_index=0,
            answers={},
            started_at=datetime.now(),
        )

        self._active_sessions[session.session_id] = session

        return session

    def get_question(self, question_id: str) -> Question | None:
        """
        Get a specific question by ID

        Args:
            question_id: Unique question identifier

        Returns:
            Question object or None if not found
        """
        question_dict = self.repository.get_by_id(question_id)
        if not question_dict:
            return None

        # Convert dict to Question object
        return Question(**question_dict)

    def get_session_summary(self, session_id: str) -> dict:
        """
        Get current session summary without completing it

        Args:
            session_id: Quiz session identifier

        Returns:
            Dict with current progress and statistics
        """
        return self.get_session_score(session_id)

    def get_available_domains(self) -> list[str]:
        """
        Get list of available domains

        Returns:
            List of domain names
        """
        return self.repository.get_all_domains()

    def get_available_topics(self, domain: str | None = None) -> list[str]:
        """
        Get list of available topics, optionally filtered by domain

        Args:
            domain: Optional domain filter

        Returns:
            List of topic names
        """
        return self.repository.get_all_topics(domain=domain)

    # ========================================================================
    # User Story 3: Quiz Session Management (T037-T044)
    # ========================================================================

    def submit_answer(
        self,
        session: QuizSession,
        question_id: str,
        answer_given: str,
        time_spent_seconds: float = 0.0,
    ) -> dict:
        """
        Submit an answer for a question and record attempt

        Args:
            session: Active quiz session
            question_id: Question being answered
            answer_given: User's answer (A, B, C, or D)
            time_spent_seconds: Time spent on question

        Returns:
            Dict with is_correct, correct_answer, explanation, domain, topics

        Raises:
            ValidationError: If answer format is invalid or question already answered
            EntityNotFoundError: If question not found
            InvalidStateError: If session is completed or abandoned
            ValueError: For time_spent validation
        """
        # Validate session state
        if session.status == QuizStatus.COMPLETED:
            raise InvalidStateError("QuizSession", "COMPLETED", "submit_answer")
        if session.status == QuizStatus.ABANDONED:
            raise InvalidStateError("QuizSession", "ABANDONED", "submit_answer")

        # Validate answer format
        if not answer_given or answer_given not in ["A", "B", "C", "D"]:
            raise ValidationError("answer_given", answer_given, "Must be A, B, C, or D")

        # Validate time spent
        if time_spent_seconds < 0:
            raise ValueError("time_spent_seconds cannot be negative")

        # Check if already answered
        if question_id in session.questions_attempted:
            raise ValidationError(
                "question_id",
                question_id,
                "Question already answered in this session",
                {"session_id": session.session_id},
            )

        # Retrieve question
        question_result = self.repository.get_by_id(question_id)
        if not question_result:
            raise EntityNotFoundError("Question", question_id)

        # Handle both dict and Question object returns
        if isinstance(question_result, Question):
            question = question_result
        else:
            # Convert dict to Question object (repository returns dicts)
            question = Question(
                id=question_result["id"],
                question_text=question_result["text"],
                options=question_result["options"],
                correct_answer=question_result["correct_answer"],
                explanation=question_result.get("explanation", ""),
                domain=question_result["domain"],
                topic=question_result["topics"][0] if question_result.get("topics") else None,
                tags=question_result.get("topics", []),
                difficulty=question_result.get("difficulty", "medium"),
                ease_factor=float(question_result.get("ease_factor", 2.5)),
                interval_days=int(question_result.get("interval_days", 0)),
                repetitions=int(question_result.get("repetitions", 0)),
                last_reviewed=question_result.get("last_reviewed"),
                next_review=question_result.get("next_review"),
                review_count=int(question_result.get("review_count", 0)),
                correct_count=int(question_result.get("correct_count", 0)),
            )

        # Check if correct
        is_correct = question.correct_answer == answer_given

        # Update question SM-2 fields (spaced repetition)
        question.review(is_correct)

        # Save updated question back to repository
        try:
            self.repository.update_question(question)
        except Exception:
            # If update fails, log but don't block the quiz flow
            pass

        # Record attempt if repository available
        if self.attempt_repo:
            attempt = QuestionAttempt(
                attempt_id=str(uuid.uuid4()),
                question_id=question_id,
                user_id=session.user_id,
                answer_given=answer_given,
                is_correct=is_correct,
                domain=question.domain,
                topic=question.topic,  # Question has single topic field
                time_spent_seconds=time_spent_seconds,
                timestamp=datetime.now().isoformat(),
            )
            self.attempt_repo.add(attempt)

        # Update session
        session.add_answer(question_id, answer_given, is_correct)

        # Return result
        return {
            "is_correct": is_correct,
            "correct_answer": question.correct_answer,
            "explanation": question.explanation,
            "domain": question.domain,
            "topics": [question.topic] if question.topic else [],  # Convert to list for consistency
        }

    def complete_session(self, session: QuizSession) -> dict:
        """
        Complete a quiz session and finalize results

        Args:
            session: Quiz session to complete

        Returns:
            Dict with final score and session details

        Raises:
            ValueError: If session already completed or abandoned
        """
        # Validate session state
        if session.status == QuizStatus.COMPLETED:
            raise ValueError("Session already completed")
        if session.status == QuizStatus.ABANDONED:
            raise ValueError("Cannot complete an abandoned session")

        # Mark session as complete
        session.complete()

        # Return comprehensive results
        return {
            "session_id": session.session_id,
            "status": "completed",
            "domain": session.domain,
            "topics": session.topics,
            "difficulty": session.difficulty,
            "total_questions": session.total_questions,
            "correct_answers": session.correct_answers,
            "score_percentage": session.score_percentage,
            "start_time": session.start_time,
            "end_time": session.end_time,
        }

    def abandon_session(self, session: QuizSession) -> dict:
        """
        Abandon a quiz session (user quit before completing)

        Args:
            session: Quiz session to abandon

        Returns:
            Dict with partial progress and session details

        Raises:
            ValueError: If session already abandoned or completed
        """
        # Validate session state
        if session.status == QuizStatus.ABANDONED:
            raise ValueError("Session already abandoned")
        if session.status == QuizStatus.COMPLETED:
            raise ValueError("Cannot abandon a completed session")

        # Mark session as abandoned
        session.abandon()

        # Return partial results
        return {
            "session_id": session.session_id,
            "status": "abandoned",
            "domain": session.domain,
            "total_questions": session.total_questions,
            "correct_answers": session.correct_answers,
            "score_percentage": session.score_percentage,
            "start_time": session.start_time,
            "end_time": session.end_time,
        }

    def get_session_history(self, user_id: int, domain: str | None = None, limit: int = 50) -> list[dict]:
        """
        Get quiz session history for a user

        Args:
            user_id: User ID
            domain: Optional domain filter
            limit: Maximum number of sessions to return

        Returns:
            List of session summaries with scores and timing

        Note: Requires session repository to be injected
        """
        # This method requires a session repository which isn't currently
        # available in the architecture. For now, return empty list.
        # TODO: Add SessionRepositoryPort and inject it in constructor
        if not hasattr(self, "session_repo") or not self.session_repo:
            return []

        # If domain filter provided, use it
        if domain:
            sessions = self.session_repo.get_by_user_and_domain(user_id, domain)
        else:
            sessions = self.session_repo.get_by_user(user_id)

        # Convert to dict format and limit results
        return [
            {
                "session_id": s.session_id,
                "domain": s.domain,
                "topics": s.topics,
                "difficulty": s.difficulty,
                "total_questions": s.total_questions,
                "correct_answers": s.correct_answers,
                "score_percentage": s.score_percentage,
                "status": s.status.value,
                "start_time": s.start_time,
                "end_time": s.end_time,
            }
            for s in sessions[:limit]
        ]
