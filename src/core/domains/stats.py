"""Domain Statistics Entities

Statistics aggregated by domain or topic.
"""

from dataclasses import dataclass


@dataclass
class DomainStats:
    """Statistics for a specific domain"""

    domain: str
    total: int = 0
    correct: int = 0

    @property
    def accuracy(self) -> float:
        """Calculate accuracy percentage"""
        if self.total == 0:
            return 0.0
        return (self.correct / self.total) * 100

    def add_attempt(self, is_correct: bool):
        """Record an attempt"""
        self.total += 1
        if is_correct:
            self.correct += 1


@dataclass
class TopicStats:
    """Statistics for a specific topic"""

    topic: str
    total: int = 0
    correct: int = 0

    @property
    def accuracy(self) -> float:
        """Calculate accuracy percentage"""
        if self.total == 0:
            return 0.0
        return (self.correct / self.total) * 100

    def add_attempt(self, is_correct: bool):
        """Record an attempt"""
        self.total += 1
        if is_correct:
            self.correct += 1
