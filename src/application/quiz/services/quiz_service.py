"""
Quiz Services - Application Layer

Orchestrates domain services for web application use cases.
Handles Django-specific concerns like user sessions, request context.

This is the application service layer that adapts domain services to web needs.
Uses DTOs/schemas for clean data transfer between layers.
"""

from ..schemas import (
    AnswerValidationResponse,
    DashboardStatsResponse,
    QuestionResponse,
    QuizResultsResponse,
    QuizSessionResponse,
    StartQuizRequest,
    SubmitAnswerRequest,
)


class QuizApplicationService:
    """
    Application service for quiz operations.

    Responsibilities:
    - Orchestrate domain services
    - Handle web-specific concerns (sessions, user context)
    - Adapt domain objects to web responses
    """

    def __init__(self):
        """Initialize with infrastructure dependencies"""
        from infrastructure.dependencies import (
            get_flashcard_service,
            get_question_repository,
            get_quiz_service,
            get_stats_service,
        )

        self.repository = get_question_repository()
        self.flashcard_service = get_flashcard_service()
        self.quiz_service = get_quiz_service()
        self.stats_service = get_stats_service()

    def start_quiz(self, request_dto: StartQuizRequest) -> QuizSessionResponse:
        """
        Start a new quiz session for user.

        Args:
            request_dto: DTO containing quiz start parameters

        Returns:
            QuizSessionResponse with session data
        """
        # Use domain service to create session
        session = self.quiz_service.create_quiz_session(
            count=request_dto.count,
            domain=request_dto.domain,
            topic=request_dto.topic,
            difficulty=request_dto.difficulty,
            random_order=True,
        )

        # Convert domain entities to response DTOs
        questions = [
            QuestionResponse(
                id=q.id,
                text=q.question_text,
                options=q.options,
                domain=q.domain,
                topic=q.topic,
                difficulty=q.difficulty,
            ).to_dict()
            for q in session.questions
        ]

        return QuizSessionResponse(
            session_id=session.session_id,
            questions=questions,
            total_questions=len(session.questions),
            current_question=0,
            domain=request_dto.domain,
            topic=request_dto.topic,
        )

    def submit_answer(self, request_dto: SubmitAnswerRequest) -> AnswerValidationResponse:
        """
        Submit an answer for a question.

        Args:
            request_dto: DTO containing answer submission data

        Returns:
            AnswerValidationResponse with validation result
        """
        # Note: Session is managed in Django session storage, not in domain service
        # We need to reconstruct the session from the stored session_id
        # For now, we'll call submit_answer directly without the full session object
        # and just validate the answer

        # Get question from repository
        question_dict = self.repository.get_by_id(request_dto.question_id)
        if not question_dict:
            raise ValueError(f"Question not found: {request_dto.question_id}")

        # Convert to Question domain object
        from core.domains.question import Question

        question = Question(
            id=question_dict["id"],
            question_text=question_dict["text"],
            options=question_dict["options"],
            correct_answer=question_dict["correct_answer"],
            explanation=question_dict.get("explanation", ""),
            domain=question_dict["domain"],
            topic=question_dict["topics"][0] if question_dict.get("topics") else None,
            tags=question_dict.get("topics", []),
            difficulty=question_dict.get("difficulty", "medium"),
            ease_factor=float(question_dict.get("ease_factor", 2.5)),
            interval_days=int(question_dict.get("interval_days", 0)),
            repetitions=int(question_dict.get("repetitions", 0)),
            last_reviewed=question_dict.get("last_reviewed"),
            next_review=question_dict.get("next_review"),
            review_count=int(question_dict.get("review_count", 0)),
            correct_count=int(question_dict.get("correct_count", 0)),
        )

        # Validate answer
        is_correct = question.correct_answer == request_dto.answer

        # Update question SM-2 fields (spaced repetition)
        question.review(is_correct)

        # Save updated question back to repository
        try:
            self.repository.update_question(question)
        except Exception as e:
            # Log error but don't block the quiz flow
            print(f"Error updating question SM-2 fields: {e}")

        # Save question attempt to database
        try:
            from datetime import datetime
            from uuid import uuid4

            from infrastructure.database.database_session_manager import DatabaseSessionManager

            session_manager = DatabaseSessionManager()
            with session_manager.cursor(commit=True) as cur:
                cur.execute(
                    """
                    INSERT INTO question_attempts
                    (attempt_id, question_id, user_id, answer_given, is_correct,
                     domain, topic, time_spent_seconds, timestamp)
                    VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
                    """,
                    (
                        str(uuid4()),
                        request_dto.question_id,
                        request_dto.user_id,
                        request_dto.answer,
                        is_correct,
                        question.domain,
                        question.topic or "",
                        request_dto.time_spent or 0,
                        datetime.now(),
                    ),
                )
        except Exception as e:
            # Log error but don't fail the request
            print(f"Error saving question attempt: {e}")

        return AnswerValidationResponse(
            is_correct=is_correct,
            correct_answer=question.correct_answer,
            explanation=question.explanation,
            user_answer=request_dto.answer,
        )

    def get_quiz_results(self, user_id: int, session_id: str) -> QuizResultsResponse:
        """
        Get results for completed quiz session.

        Args:
            user_id: Django user ID
            session_id: Quiz session ID

        Returns:
            QuizResultsResponse with quiz results
        """
        # TODO: In production, retrieve session from database
        # For now, calculate based on session data from domain service
        session_results = self.quiz_service.get_session_results(session_id)

        return QuizResultsResponse(
            session_id=session_id,
            total_questions=session_results.get("total_questions", 0),
            correct_answers=session_results.get("correct_answers", 0),
            score_percentage=session_results.get("score_percentage", 0.0),
            domain_stats=session_results.get("domain_stats", {}),
            topic_stats=session_results.get("topic_stats", {}),
            time_taken=session_results.get("time_taken"),
        )

    def get_available_domains(self) -> list[str]:
        """Get list of available question domains"""
        return self.quiz_service.get_available_domains()

    def get_available_topics(self, domain: str | None = None) -> list[str]:
        """Get list of available topics, optionally filtered by domain"""
        return self.quiz_service.get_available_topics(domain)


class QuizStatisticsService:
    """
    Application service for quiz statistics.

    Adapts domain statistics to web dashboard format.
    """

    def __init__(self):
        """Initialize with infrastructure dependencies"""
        from infrastructure.dependencies import (
            get_flashcard_service,
            get_session_repository,
            get_stats_service,
        )

        self.flashcard_service = get_flashcard_service()
        self.stats_service = get_stats_service()
        self.session_repository = get_session_repository()

    def get_dashboard_data(self, user_id: int) -> DashboardStatsResponse:
        """
        Get complete dashboard data for user.

        Args:
            user_id: Django user ID

        Returns:
            DashboardStatsResponse with dashboard statistics
        """
        # Get user's quiz sessions from database
        sessions = self.session_repository.get_all(user_id=user_id)

        # Calculate statistics from sessions
        total_quizzes = len(sessions)
        total_questions = sum(s.total_questions for s in sessions)
        total_correct = sum(s.correct_answers for s in sessions)
        average_score = (total_correct / total_questions * 100) if total_questions > 0 else 0
        best_score = max((s.score_percentage for s in sessions), default=0)

        # Build domain performance data
        domain_performance = {}
        for session in sessions:
            if session.domain:
                if session.domain not in domain_performance:
                    domain_performance[session.domain] = {
                        "total": 0,
                        "correct": 0,
                        "attempts": 0,
                    }
                domain_performance[session.domain]["total"] += session.total_questions
                domain_performance[session.domain]["correct"] += session.correct_answers
                domain_performance[session.domain]["attempts"] += 1

        # Calculate score percentage and quiz count for each domain
        for domain in domain_performance:
            perf = domain_performance[domain]
            perf["score"] = round((perf["correct"] / perf["total"] * 100) if perf["total"] > 0 else 0, 1)
            perf["quizzes"] = perf["attempts"]

        return DashboardStatsResponse(
            total_quizzes=total_quizzes,
            total_questions_answered=total_questions,
            average_score=round(average_score, 1),
            best_score=round(best_score, 1),
            domain_performance=domain_performance,
            recent_sessions=[],
            weak_areas=[],
            strong_areas=[],
        )
