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
        # Get the session
        session = self.quiz_service.get_session(request_dto.session_id)
        if not session:
            raise ValueError(f"Session not found: {request_dto.session_id}")

        # Submit answer through domain service
        result = self.quiz_service.submit_answer(
            session=session,
            question_id=request_dto.question_id,
            answer_given=request_dto.answer,
        )

        return AnswerValidationResponse(
            is_correct=result["is_correct"],
            correct_answer=result["correct_answer"],
            explanation=result.get("explanation", ""),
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
            get_stats_service,
        )

        self.flashcard_service = get_flashcard_service()
        self.stats_service = get_stats_service()

    def get_dashboard_data(self, user_id: int) -> DashboardStatsResponse:
        """
        Get complete dashboard data for user.

        Args:
            user_id: Django user ID

        Returns:
            DashboardStatsResponse with dashboard statistics
        """
        user_stats = self.stats_service.get_user_stats(user_id)

        # Build domain performance data
        domain_performance = {}
        for domain, (accuracy, count) in user_stats.domain_accuracy.items():
            domain_performance[domain] = {
                "accuracy": round(accuracy, 2),
                "total_questions": count,
                "correct": int(count * accuracy / 100),
            }

        return DashboardStatsResponse(
            total_quizzes=user_stats.sessions_completed,
            total_questions_answered=user_stats.total_questions_attempted,
            average_score=round(user_stats.overall_accuracy, 2),
            domain_performance=domain_performance,
            recent_sessions=self.stats_service.get_recent_sessions(user_id, limit=5),
            weak_areas=self.stats_service.identify_weak_areas(user_id),
            strong_areas=[],  # TODO: Add identify_strong_areas to stats service
        )
