"""User Statistics Entity

Tracks user performance across quizzes, domains, and topics.
"""

from dataclasses import dataclass, field


@dataclass
class UserStats:
    """User statistics and progress tracking"""

    user_id: int = 0  # Default to 0 for single-user mode
    total_questions_attempted: int = 0
    correct_answers: int = 0
    by_domain: dict[str, dict[str, int]] = field(default_factory=dict)
    by_topic: dict[str, dict[str, int]] = field(default_factory=dict)
    question_history: list[dict] = field(default_factory=list)
    sessions: list[str] = field(default_factory=list)  # Session IDs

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
        topic: str | None,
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
            }
        )

    def add_session(self, session_id: str):
        """Record a completed session"""
        if session_id not in self.sessions:
            self.sessions.append(session_id)

    def get_domain_accuracy(self, domain: str) -> float:
        """Get accuracy for a specific domain"""
        if domain not in self.by_domain:
            return 0.0
        stats = self.by_domain[domain]
        if stats["total"] == 0:
            return 0.0
        return (stats["correct"] / stats["total"]) * 100

    def get_topic_accuracy(self, topic: str) -> float:
        """Get accuracy for a specific topic"""
        if topic not in self.by_topic:
            return 0.0
        stats = self.by_topic[topic]
        if stats["total"] == 0:
            return 0.0
        return (stats["correct"] / stats["total"]) * 100

    def get_weak_topics(self, threshold: float = 60.0) -> list[tuple[str, float]]:
        """Get topics below accuracy threshold"""
        weak = []
        for topic, stats in self.by_topic.items():
            accuracy = self.get_topic_accuracy(topic)
            if accuracy < threshold and stats["total"] >= 3:  # At least 3 attempts
                weak.append((topic, accuracy))
        return sorted(weak, key=lambda x: x[1])  # Lowest accuracy first

    def get_strong_topics(self, threshold: float = 80.0) -> list[tuple[str, float]]:
        """Get topics above accuracy threshold"""
        strong = []
        for topic, stats in self.by_topic.items():
            accuracy = self.get_topic_accuracy(topic)
            if accuracy >= threshold and stats["total"] >= 3:  # At least 3 attempts
                strong.append((topic, accuracy))
        return sorted(strong, key=lambda x: x[1], reverse=True)  # Highest first
