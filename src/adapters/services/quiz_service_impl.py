"""
Quiz Service Implementation

Implements QuizServicePort with quiz session management, question selection,
and answer validation logic.
"""

import random
import uuid
from datetime import datetime
from typing import Dict, List, Optional

from ...models.question import Question
from ...models.session import QuizSession
from ...ports.question_repository import QuestionRepositoryPort
from ...ports.quiz_service import QuizServicePort


class QuizServiceImpl(QuizServicePort):
    """Implementation of quiz service using question repository"""

    def __init__(self, question_repository: QuestionRepositoryPort):
        """
        Initialize the quiz service

        Args:
            question_repository: Repository for accessing questions
        """
        self.repository = question_repository
        self._active_sessions: Dict[str, QuizSession] = {}

    def create_quiz_session(
        self,
        count: int = 20,
        domain: Optional[str] = None,
        topic: Optional[str] = None,
        difficulty: Optional[str] = None,
    ) -> QuizSession:
        """
        Create a new quiz session with specified parameters

        Args:
            count: Number of questions
            domain: Filter by domain
            topic: Filter by topic
            difficulty: Filter by difficulty

        Returns:
            New quiz session
        """
        # Get filtered questions
        questions = self.repository.get_questions_by_filters(
            domain=domain,
            topic=topic,
            difficulty=difficulty,
            shuffle=True,
        )

        # Validate we have enough questions
        if len(questions) < count:
            print(
                f"Warning: Requested {count} questions but only {len(questions)} available. "
                f"Using all available questions."
            )
            count = len(questions)

        # Take only the requested number
        selected_questions = questions[:count]

        # Create session
        session = QuizSession(
            session_id=str(uuid.uuid4()),
            questions=selected_questions,
            current_index=0,
            answers={},
            started_at=datetime.now(),
        )

        # Store session
        self._active_sessions[session.session_id] = session

        return session

    def get_session(self, session_id: str) -> Optional[QuizSession]:
        """Get an existing quiz session by ID"""
        return self._active_sessions.get(session_id)

    def get_current_question(self, session_id: str) -> Optional[Question]:
        """Get the current question for a session"""
        session = self.get_session(session_id)
        if not session:
            return None

        if session.current_index >= len(session.questions):
            return None  # Session completed

        return session.questions[session.current_index]

    def submit_answer(
        self, session_id: str, question_id: str, answer: str
    ) -> Dict[str, any]:
        """
        Submit an answer for the current question

        Args:
            session_id: Quiz session ID
            question_id: Question ID
            answer: User's answer (A, B, C, or D)

        Returns:
            Dict with result information
        """
        session = self.get_session(session_id)
        if not session:
            return {"error": "Session not found"}

        current_question = self.get_current_question(session_id)
        if not current_question or current_question.id != question_id:
            return {"error": "Invalid question"}

        # Validate answer
        is_correct = current_question.is_correct(answer)

        # Store answer
        session.answers[question_id] = {
            "answer": answer,
            "correct": is_correct,
            "timestamp": datetime.now().isoformat(),
        }

        # Move to next question
        session.current_index += 1

        # Check if session is complete
        is_complete = session.current_index >= len(session.questions)
        if is_complete:
            session.completed_at = datetime.now()

        return {
            "correct": is_correct,
            "correct_answer": current_question.correct_answer,
            "explanation": current_question.explanation,
            "is_complete": is_complete,
            "current_score": self.get_session_score(session_id),
            "progress": f"{session.current_index}/{len(session.questions)}",
        }

    def get_session_score(self, session_id: str) -> Dict[str, any]:
        """
        Get the current score for a session

        Returns:
            Dict with score information
        """
        session = self.get_session(session_id)
        if not session:
            return {"error": "Session not found"}

        total = len(session.answers)
        correct = sum(1 for ans in session.answers.values() if ans["correct"])
        percentage = (correct / total * 100) if total > 0 else 0

        return {
            "correct": correct,
            "total": total,
            "percentage": round(percentage, 1),
            "remaining": len(session.questions) - session.current_index,
        }

    def get_session_results(self, session_id: str) -> Dict[str, any]:
        """
        Get detailed results for a completed session

        Returns:
            Dict with complete session results
        """
        session = self.get_session(session_id)
        if not session:
            return {"error": "Session not found"}

        # Calculate score
        score = self.get_session_score(session_id)

        # Analyze by domain
        domain_stats = {}
        for question in session.questions:
            domain = question.domain
            if domain not in domain_stats:
                domain_stats[domain] = {"total": 0, "correct": 0}

            domain_stats[domain]["total"] += 1
            if (
                question.id in session.answers
                and session.answers[question.id]["correct"]
            ):
                domain_stats[domain]["correct"] += 1

        # Analyze by topic
        topic_stats = {}
        for question in session.questions:
            for topic in question.topics:
                if topic not in topic_stats:
                    topic_stats[topic] = {"total": 0, "correct": 0}

                topic_stats[topic]["total"] += 1
                if (
                    question.id in session.answers
                    and session.answers[question.id]["correct"]
                ):
                    topic_stats[topic]["correct"] += 1

        # Time taken
        duration = None
        if session.completed_at and session.started_at:
            duration = (session.completed_at - session.started_at).total_seconds()

        return {
            "session_id": session_id,
            "score": score,
            "domain_breakdown": domain_stats,
            "topic_breakdown": topic_stats,
            "duration_seconds": duration,
            "started_at": session.started_at.isoformat()
            if session.started_at
            else None,
            "completed_at": (
                session.completed_at.isoformat() if session.completed_at else None
            ),
        }

    def get_review_questions(
        self, session_id: str, incorrect_only: bool = True
    ) -> List[Question]:
        """
        Get questions from a session for review

        Args:
            session_id: Quiz session ID
            incorrect_only: If True, only return incorrectly answered questions

        Returns:
            List of questions to review
        """
        session = self.get_session(session_id)
        if not session:
            return []

        review_questions = []
        for question in session.questions:
            if question.id not in session.answers:
                continue  # Not answered yet

            answer_data = session.answers[question.id]
            if incorrect_only:
                if not answer_data["correct"]:
                    review_questions.append(question)
            else:
                review_questions.append(question)

        return review_questions

    def create_mock_exam(self) -> QuizSession:
        """
        Create a full mock exam (65 questions, weighted by domain)

        Returns:
            Quiz session configured as a mock exam
        """
        # AWS Developer Associate exam distribution
        # Total: 65 questions
        domain_weights = {
            "development": 0.32,  # ~21 questions
            "security": 0.26,  # ~17 questions
            "deployment": 0.24,  # ~16 questions
            "optimization": 0.18,  # ~11 questions
        }

        total_questions = 65
        questions = []

        for domain, weight in domain_weights.items():
            count = round(total_questions * weight)
            domain_questions = self.repository.get_questions_by_filters(
                domain=domain, shuffle=True, limit=count
            )
            questions.extend(domain_questions)

        # Shuffle all questions
        random.shuffle(questions)

        # Create session
        session = QuizSession(
            session_id=str(uuid.uuid4()),
            questions=questions,
            current_index=0,
            answers={},
            started_at=datetime.now(),
        )

        self._active_sessions[session.session_id] = session

        return session
