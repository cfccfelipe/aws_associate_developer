"""
DTOs/Schemas for Quiz Application

Data Transfer Objects to decouple web layer from domain layer.
These schemas validate and structure data between views and services.
"""

from dataclasses import dataclass
from typing import Any


@dataclass
class StartQuizRequest:
    """Request schema for starting a quiz"""

    user_id: int
    count: int = 20
    domain: str | None = None
    topic: str | None = None
    difficulty: str | None = None

    @classmethod
    def from_request(cls, request, user_id: int) -> "StartQuizRequest":
        """Create from Django request"""
        # Support both 'count' and 'num_questions' field names
        count = request.POST.get("count") or request.POST.get("num_questions") or "20"
        return cls(
            user_id=user_id,
            count=int(count),
            domain=request.POST.get("domain") or None,
            topic=request.POST.get("topic") or None,
            difficulty=request.POST.get("difficulty") or None,
        )


@dataclass
class SubmitAnswerRequest:
    """Request schema for submitting an answer"""

    user_id: int
    session_id: str
    question_id: str
    answer: str
    time_spent: float | None = None

    @classmethod
    def from_request(cls, request, user_id: int) -> "SubmitAnswerRequest":
        """Create from Django request"""
        time_spent_str = request.POST.get("time_spent", "0")
        try:
            time_spent = float(time_spent_str) if time_spent_str else 0
        except (ValueError, TypeError):
            time_spent = 0

        return cls(
            user_id=user_id,
            session_id=request.POST.get("session_id"),
            question_id=request.POST.get("question_id"),
            answer=request.POST.get("answer"),
            time_spent=time_spent,
        )


@dataclass
class QuizSessionResponse:
    """Response schema for quiz session data"""

    session_id: str
    questions: list[dict[str, Any]]
    total_questions: int
    current_question: int
    domain: str | None = None
    topic: str | None = None

    def to_dict(self) -> dict:
        """Convert to dictionary for JSON serialization"""
        return {
            "session_id": self.session_id,
            "questions": self.questions,
            "total_questions": self.total_questions,
            "current_question": self.current_question,
            "domain": self.domain,
            "topic": self.topic,
        }


@dataclass
class QuestionResponse:
    """Response schema for a single question"""

    id: str
    text: str
    options: dict[str, str]
    domain: str
    topic: str | None
    difficulty: str

    def to_dict(self) -> dict:
        """Convert to dictionary for JSON serialization"""
        return {
            "id": self.id,
            "text": self.text,
            "options": self.options,
            "domain": self.domain,
            "topic": self.topic,
            "difficulty": self.difficulty,
        }


@dataclass
class AnswerValidationResponse:
    """Response schema for answer validation"""

    is_correct: bool
    correct_answer: str
    explanation: str
    user_answer: str

    def to_dict(self) -> dict:
        """Convert to dictionary for JSON serialization"""
        return {
            "is_correct": self.is_correct,
            "correct_answer": self.correct_answer,
            "explanation": self.explanation,
            "user_answer": self.user_answer,
        }


@dataclass
class QuizResultsResponse:
    """Response schema for quiz results"""

    session_id: str
    total_questions: int
    correct_answers: int
    score_percentage: float
    domain_stats: dict[str, dict[str, int]]
    topic_stats: dict[str, dict[str, int]]
    time_taken: str | None = None

    def to_dict(self) -> dict:
        """Convert to dictionary for JSON serialization"""
        return {
            "session_id": self.session_id,
            "total_questions": self.total_questions,
            "correct_answers": self.correct_answers,
            "score_percentage": self.score_percentage,
            "domain_stats": self.domain_stats,
            "topic_stats": self.topic_stats,
            "time_taken": self.time_taken,
        }


@dataclass
class DashboardStatsResponse:
    """Response schema for dashboard statistics"""

    total_quizzes: int
    total_questions_answered: int
    average_score: float
    best_score: float
    domain_performance: dict[str, dict[str, Any]]
    recent_sessions: list[dict[str, Any]]
    weak_areas: list[str]
    strong_areas: list[str]

    def to_dict(self) -> dict:
        """Convert to dictionary for JSON serialization"""
        return {
            "total_quizzes": self.total_quizzes,
            "total_questions_answered": self.total_questions_answered,
            "average_score": self.average_score,
            "best_score": self.best_score,
            "domain_performance": self.domain_performance,
            "recent_sessions": self.recent_sessions,
            "weak_areas": self.weak_areas,
            "strong_areas": self.strong_areas,
        }


@dataclass
class GetTopicsRequest:
    """Request schema for getting topics"""

    domain: str | None = None

    @classmethod
    def from_request(cls, request) -> "GetTopicsRequest":
        """Create from Django request"""
        return cls(domain=request.GET.get("domain") or None)
