"""Question domain model"""

from dataclasses import asdict, dataclass, field


class DifficultyLevel:
    """Question difficulty levels"""

    EASY = "easy"
    MEDIUM = "medium"
    HARD = "hard"


class Domain:
    """Exam domains"""

    DEVELOPMENT = "development"
    SECURITY = "security"
    DEPLOYMENT = "deployment"
    OPTIMIZATION = "optimization"

    @classmethod
    def all(cls):
        return ["development", "security", "deployment", "optimization"]

    @classmethod
    def get_weight(cls, domain: str) -> float:
        """Get exam weight percentage for domain"""
        weights = {
            cls.DEVELOPMENT: 0.32,
            cls.SECURITY: 0.26,
            cls.DEPLOYMENT: 0.24,
            cls.OPTIMIZATION: 0.18,
        }
        return weights.get(domain, 0.0)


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
    difficulty: str = DifficultyLevel.MEDIUM
    topic: str | None = None
    tags: list[str] = field(default_factory=list)
    service: str | None = None

    def to_dict(self):
        return asdict(self)

    @classmethod
    def from_dict(cls, data: dict) -> "Question":
        """Create Question from dictionary"""
        return cls(**data)

    def is_correct(self, answer: str) -> bool:
        """Check if the provided answer is correct"""
        return answer.upper() == self.correct_answer.upper()

    def get_explanation_for(self, answer: str) -> str:
        """Get explanation for a specific answer"""
        if self.is_correct(answer):
            return self.explanation
        return self.incorrect_explanations.get(answer.upper(), "No explanation available")
