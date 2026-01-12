"""Quiz engine for practice questions and mock exams"""

import json
import random
from dataclasses import asdict, dataclass
from datetime import datetime
from pathlib import Path
from typing import Dict, List, Optional


@dataclass
class QuizSession:
    """Represents a quiz session"""

    session_id: str
    mode: str  # practice, mock, domain
    domain: Optional[str]
    questions: List[str]  # question IDs
    answers: Dict[str, str]  # question_id: answer
    start_time: str
    end_time: Optional[str] = None
    score: Optional[float] = None

    def to_dict(self):
        return asdict(self)


class QuizEngine:
    """Manages quiz sessions and question delivery"""

    def __init__(self, questions_db_path: Path, history_path: Path):
        self.questions_db_path = questions_db_path
        self.history_path = history_path
        self.questions: Dict[str, Dict] = {}
        self.load_questions()
        self.history: List[QuizSession] = []
        self.load_history()

    def load_questions(self):
        """Load questions from database"""
        if self.questions_db_path.exists():
            with open(self.questions_db_path, "r", encoding="utf-8") as f:
                data = json.load(f)
                # Flatten questions by domain
                for domain, questions in data.get("domains", {}).items():
                    for question in questions:
                        self.questions[question["id"]] = question

    def load_history(self):
        """Load quiz history"""
        if self.history_path.exists():
            with open(self.history_path, "r", encoding="utf-8") as f:
                data = json.load(f)
                self.history = [
                    QuizSession(**session) for session in data.get("sessions", [])
                ]

    def save_history(self):
        """Save quiz history"""
        data = {
            "version": "1.0",
            "sessions": [session.to_dict() for session in self.history],
        }
        with open(self.history_path, "w", encoding="utf-8") as f:
            json.dump(data, f, indent=2, ensure_ascii=False)

    def create_practice_session(
        self, num_questions: int = 30, domain: Optional[str] = None
    ) -> QuizSession:
        """Create a practice quiz session"""
        # Filter questions by domain if specified
        available = list(self.questions.values())
        if domain:
            available = [q for q in available if q["domain"] == domain]

        # Select random questions
        selected = random.sample(available, min(num_questions, len(available)))
        question_ids = [q["id"] for q in selected]

        session = QuizSession(
            session_id=f"practice_{datetime.now().strftime('%Y%m%d_%H%M%S')}",
            mode="practice",
            domain=domain,
            questions=question_ids,
            answers={},
            start_time=datetime.now().isoformat(),
        )

        return session

    def create_mock_exam(self) -> QuizSession:
        """Create a full mock exam with proper domain distribution"""
        from config import DOMAINS, MOCK_EXAM_QUESTIONS

        selected_questions = []

        # Distribute questions by domain weight
        for domain, info in DOMAINS.items():
            domain_questions = [
                q for q in self.questions.values() if q["domain"] == domain
            ]
            count = int(MOCK_EXAM_QUESTIONS * info["weight"])

            if len(domain_questions) >= count:
                selected = random.sample(domain_questions, count)
            else:
                selected = domain_questions

            selected_questions.extend(selected)

        # Shuffle to mix domains
        random.shuffle(selected_questions)
        question_ids = [q["id"] for q in selected_questions]

        session = QuizSession(
            session_id=f"mock_{datetime.now().strftime('%Y%m%d_%H%M%S')}",
            mode="mock",
            domain=None,
            questions=question_ids,
            answers={},
            start_time=datetime.now().isoformat(),
        )

        return session

    def get_question(self, question_id: str) -> Optional[Dict]:
        """Get a question by ID"""
        return self.questions.get(question_id)

    def submit_answer(self, session: QuizSession, question_id: str, answer: str):
        """Submit an answer for a question"""
        session.answers[question_id] = answer

    def complete_session(self, session: QuizSession) -> Dict:
        """Complete a session and calculate results"""
        session.end_time = datetime.now().isoformat()

        # Calculate score
        correct = 0
        total = len(session.questions)
        results_by_domain = {}

        for question_id in session.questions:
            question = self.questions[question_id]
            user_answer = session.answers.get(question_id, "")
            correct_answer = question["correct_answer"]
            is_correct = user_answer == correct_answer

            if is_correct:
                correct += 1

            # Track by domain
            domain = question["domain"]
            if domain not in results_by_domain:
                results_by_domain[domain] = {"correct": 0, "total": 0}
            results_by_domain[domain]["total"] += 1
            if is_correct:
                results_by_domain[domain]["correct"] += 1

        session.score = (correct / total * 100) if total > 0 else 0

        # Save to history
        self.history.append(session)
        self.save_history()

        return {
            "correct": correct,
            "total": total,
            "score": session.score,
            "by_domain": results_by_domain,
        }

    def get_statistics(self) -> Dict:
        """Get overall statistics"""
        if not self.history:
            return {
                "total_sessions": 0,
                "total_questions": 0,
                "average_score": 0,
                "by_domain": {},
            }

        total_questions = 0
        total_correct = 0
        domain_stats = {}

        for session in self.history:
            if session.score is None:
                continue

            total_questions += len(session.questions)

            for question_id in session.questions:
                question = self.questions.get(question_id)
                if not question:
                    continue

                domain = question["domain"]
                user_answer = session.answers.get(question_id, "")
                is_correct = user_answer == question["correct_answer"]

                if domain not in domain_stats:
                    domain_stats[domain] = {"correct": 0, "total": 0}

                domain_stats[domain]["total"] += 1
                if is_correct:
                    domain_stats[domain]["correct"] += 1
                    total_correct += 1

        avg_score = (
            (total_correct / total_questions * 100) if total_questions > 0 else 0
        )

        return {
            "total_sessions": len(self.history),
            "total_questions": total_questions,
            "average_score": avg_score,
            "by_domain": domain_stats,
        }
