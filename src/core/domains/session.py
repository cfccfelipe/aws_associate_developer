"""Quiz Session Entity

Represents an active or completed quiz session.
"""

from dataclasses import asdict, dataclass, field
from datetime import datetime

from core.commons.enums import QuizStatus


@dataclass
class QuizSession:
    """Represents a quiz session with answers and scoring"""

    session_id: str
    questions: list = field(default_factory=list)  # List of Question objects
    user_id: int | None = None
    domain: str | None = None
    topics: list[str] = field(default_factory=list)
    difficulty: str | None = None
    total_questions: int = 0
    correct_answers: int = 0
    status: QuizStatus = QuizStatus.ACTIVE
    start_time: str = field(default_factory=lambda: datetime.now().isoformat())
    end_time: str | None = None
    questions_attempted: list[str] = field(default_factory=list)
    answers: dict[str, str] = field(default_factory=dict)  # question_id -> answer

    def to_dict(self):
        """Convert to dictionary"""
        data = asdict(self)
        data["status"] = self.status.value
        return data

    @property
    def score_percentage(self) -> float:
        """Calculate score percentage"""
        if self.total_questions == 0:
            return 0.0
        return (self.correct_answers / self.total_questions) * 100

    def add_answer(self, question_id: str, answer: str, is_correct: bool):
        """Record an answer"""
        if question_id not in self.questions_attempted:
            self.questions_attempted.append(question_id)
            self.answers[question_id] = answer
            self.total_questions += 1
            if is_correct:
                self.correct_answers += 1

    def complete(self):
        """Mark session as complete"""
        self.end_time = datetime.now().isoformat()
        self.status = QuizStatus.COMPLETED

    def abandon(self):
        """Mark session as abandoned"""
        self.end_time = datetime.now().isoformat()
        self.status = QuizStatus.ABANDONED
