"""Question Domain Entity

Represents a single exam question with all its attributes.
"""

from dataclasses import asdict, dataclass, field

from core.commons.enums import Difficulty


@dataclass
class Question:
    """Represents a single exam question"""

    id: str
    domain: str
    question_text: str
    options: dict[str, str]  # A: text, B: text, etc.
    correct_answer: str
    explanation: str
    incorrect_explanations: dict[str, str] = field(default_factory=dict)
    difficulty: str = Difficulty.MEDIUM.value
    topic: str | None = None
    tags: list[str] = field(default_factory=list)
    service: str | None = None

    def to_dict(self):
        """Convert to dictionary"""
        return asdict(self)

    @classmethod
    def from_dict(cls, data: dict) -> "Question":
        """Create Question from dictionary"""
        return cls(**data)

    @property
    def difficulty_enum(self) -> Difficulty:
        """Get difficulty as enum"""
        return Difficulty.from_str(self.difficulty)

    def is_correct(self, answer: str) -> bool:
        """Check if the provided answer is correct"""
        return answer.upper() == self.correct_answer.upper()

    def get_explanation_for(self, answer: str) -> str:
        """Get explanation for a specific answer"""
        if self.is_correct(answer):
            return self.explanation
        return self.incorrect_explanations.get(answer.upper(), "No explanation available")
