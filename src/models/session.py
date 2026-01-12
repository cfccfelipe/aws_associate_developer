"""Session and statistics domain models"""

from dataclasses import asdict, dataclass, field
from datetime import datetime
from typing import Dict, List, Optional


@dataclass
class QuizSession:
    """Represents a quiz session"""

    session_id: str
    domain: Optional[str] = None
    topic: Optional[str] = None
    total_questions: int = 0
    correct_answers: int = 0
    start_time: str = field(default_factory=lambda: datetime.now().isoformat())
    end_time: Optional[str] = None
    questions_attempted: List[str] = field(default_factory=list)
    answers: Dict[str, str] = field(default_factory=dict)  # question_id -> answer

    def to_dict(self):
        return asdict(self)

    @property
    def score_percentage(self) -> float:
        """Calculate score percentage"""
        if self.total_questions == 0:
            return 0.0
        return (self.correct_answers / self.total_questions) * 100

    def add_answer(self, question_id: str, answer: str, is_correct: bool):
        """Record an answer"""
        self.questions_attempted.append(question_id)
        self.answers[question_id] = answer
        self.total_questions += 1
        if is_correct:
            self.correct_answers += 1

    def complete(self):
        """Mark session as complete"""
        self.end_time = datetime.now().isoformat()


@dataclass
class DomainStats:
    """Statistics for a specific domain"""

    total: int = 0
    correct: int = 0

    @property
    def accuracy(self) -> float:
        if self.total == 0:
            return 0.0
        return (self.correct / self.total) * 100

    def add_attempt(self, is_correct: bool):
        self.total += 1
        if is_correct:
            self.correct += 1


@dataclass
class UserStats:
    """User statistics and progress"""

    total_questions_attempted: int = 0
    correct_answers: int = 0
    by_domain: Dict[str, Dict[str, int]] = field(default_factory=dict)
    by_topic: Dict[str, Dict[str, int]] = field(default_factory=dict)
    question_history: List[Dict] = field(default_factory=list)
    sessions: List[Dict] = field(default_factory=list)

    @property
    def overall_accuracy(self) -> float:
        """Calculate overall accuracy percentage"""
        if self.total_questions_attempted == 0:
            return 0.0
        return (self.correct_answers / self.total_questions_attempted) * 100

    def add_attempt(
        self,
        question_id: str,
        domain: str,
        topic: Optional[str],
        is_correct: bool,
        answer: str,
    ):
        """Record a question attempt"""
        self.total_questions_attempted += 1
        if is_correct:
            self.correct_answers += 1

        # Update domain stats
        if domain not in self.by_domain:
            self.by_domain[domain] = {"total": 0, "correct": 0}
        self.by_domain[domain]["total"] += 1
        if is_correct:
            self.by_domain[domain]["correct"] += 1

        # Update topic stats
        if topic:
            if topic not in self.by_topic:
                self.by_topic[topic] = {"total": 0, "correct": 0}
            self.by_topic[topic]["total"] += 1
            if is_correct:
                self.by_topic[topic]["correct"] += 1

        # Add to history
        self.question_history.append(
            {
                "question_id": question_id,
                "domain": domain,
                "topic": topic,
                "is_correct": is_correct,
                "answer": answer,
                "timestamp": datetime.now().isoformat(),
            }
        )

    def get_domain_accuracy(self, domain: str) -> float:
        """Get accuracy for specific domain"""
        if domain not in self.by_domain:
            return 0.0
        stats = self.by_domain[domain]
        if stats["total"] == 0:
            return 0.0
        return (stats["correct"] / stats["total"]) * 100

    def get_weak_topics(self, threshold: float = 70.0) -> List[str]:
        """Get topics with accuracy below threshold"""
        weak = []
        for topic, stats in self.by_topic.items():
            if stats["total"] >= 3:  # Only consider topics with at least 3 attempts
                accuracy = (stats["correct"] / stats["total"]) * 100
                if accuracy < threshold:
                    weak.append(topic)
        return weak

    def to_dict(self):
        return asdict(self)
