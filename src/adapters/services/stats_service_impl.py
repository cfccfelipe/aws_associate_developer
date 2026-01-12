"""
Statistics Service Implementation

Implements StatsServicePort with user performance tracking,
analytics, and exam readiness calculations.
"""

import json
from datetime import datetime
from pathlib import Path
from typing import Dict, List, Optional

from ...models.session import UserStats
from ...ports.flashcard_service import FlashcardServicePort
from ...ports.question_repository import QuestionRepositoryPort
from ...ports.stats_service import StatsServicePort


class StatsServiceImpl(StatsServicePort):
    """Implementation of statistics service"""

    def __init__(
        self,
        question_repository: QuestionRepositoryPort,
        flashcard_service: FlashcardServicePort,
        data_dir: Optional[Path] = None,
    ):
        """
        Initialize the statistics service

        Args:
            question_repository: Repository for accessing questions
            flashcard_service: Service for flashcard data
            data_dir: Directory for storing stats data
        """
        self.repository = question_repository
        self.flashcard_service = flashcard_service

        # Default to project root data directory
        if data_dir is None:
            project_root = Path(__file__).parent.parent.parent.parent
            data_dir = project_root / "data"

        self.data_dir = data_dir
        self.stats_file = self.data_dir / "user_stats.json"

        # Ensure data directory exists
        self.data_dir.mkdir(parents=True, exist_ok=True)

        # Load user stats
        self.user_stats = self._load_stats()

    def get_overall_stats(self) -> Dict[str, any]:
        """Get overall user performance statistics"""
        return {
            "total_attempts": self.user_stats.total_questions_attempted,
            "total_correct": self.user_stats.total_correct,
            "overall_accuracy": round(self.user_stats.get_accuracy() * 100, 1),
            "domains": self.user_stats.domain_stats,
            "topics": self.user_stats.topic_stats,
            "sessions_completed": len(self.user_stats.session_history),
            "study_streak_days": self.user_stats.study_streak_days,
            "total_study_time_minutes": self.user_stats.total_study_time_minutes,
        }

    def get_domain_stats(self, domain: str) -> Dict[str, any]:
        """Get statistics for a specific domain"""
        domain_data = self.user_stats.domain_stats.get(domain, {})

        if not domain_data:
            return {
                "domain": domain,
                "attempts": 0,
                "correct": 0,
                "accuracy": 0,
                "topics": {},
            }

        accuracy = (
            domain_data["correct"] / domain_data["attempts"] * 100
            if domain_data.get("attempts", 0) > 0
            else 0
        )

        # Get topic breakdown for this domain
        topics = {}
        for topic, topic_data in self.user_stats.topic_stats.items():
            # Check if topic belongs to this domain (simplified)
            topics[topic] = {
                "attempts": topic_data.get("attempts", 0),
                "correct": topic_data.get("correct", 0),
                "accuracy": round(
                    topic_data["correct"] / topic_data["attempts"] * 100
                    if topic_data.get("attempts", 0) > 0
                    else 0,
                    1,
                ),
            }

        return {
            "domain": domain,
            "attempts": domain_data.get("attempts", 0),
            "correct": domain_data.get("correct", 0),
            "accuracy": round(accuracy, 1),
            "topics": topics,
        }

    def get_topic_stats(self, topic: str) -> Dict[str, any]:
        """Get statistics for a specific topic"""
        topic_data = self.user_stats.topic_stats.get(topic, {})

        if not topic_data:
            return {"topic": topic, "attempts": 0, "correct": 0, "accuracy": 0}

        accuracy = (
            topic_data["correct"] / topic_data["attempts"] * 100
            if topic_data.get("attempts", 0) > 0
            else 0
        )

        return {
            "topic": topic,
            "attempts": topic_data.get("attempts", 0),
            "correct": topic_data.get("correct", 0),
            "accuracy": round(accuracy, 1),
        }

    def get_weak_areas(self, threshold: float = 0.7) -> List[Dict[str, any]]:
        """
        Identify weak areas (domains/topics below threshold)

        Args:
            threshold: Accuracy threshold (default: 70%)

        Returns:
            List of weak areas with recommendations
        """
        weak_areas = []

        # Check domains
        for domain, stats in self.user_stats.domain_stats.items():
            if stats.get("attempts", 0) < 5:
                continue  # Not enough data

            accuracy = stats["correct"] / stats["attempts"]
            if accuracy < threshold:
                weak_areas.append(
                    {
                        "type": "domain",
                        "name": domain,
                        "accuracy": round(accuracy * 100, 1),
                        "attempts": stats["attempts"],
                        "recommendation": f"Focus on {domain} - practice more questions in this domain",
                    }
                )

        # Check topics
        for topic, stats in self.user_stats.topic_stats.items():
            if stats.get("attempts", 0) < 3:
                continue  # Not enough data

            accuracy = stats["correct"] / stats["attempts"]
            if accuracy < threshold:
                weak_areas.append(
                    {
                        "type": "topic",
                        "name": topic,
                        "accuracy": round(accuracy * 100, 1),
                        "attempts": stats["attempts"],
                        "recommendation": f"Review {topic} concepts and practice more questions",
                    }
                )

        # Sort by accuracy (worst first)
        weak_areas.sort(key=lambda x: x["accuracy"])

        return weak_areas

    def get_exam_readiness_score(self) -> Dict[str, any]:
        """
        Calculate exam readiness score based on multiple factors

        Returns:
            Dict with readiness score and breakdown
        """
        # Factor 1: Overall accuracy (40% weight)
        accuracy = self.user_stats.get_accuracy()
        accuracy_score = min(accuracy * 100, 100)

        # Factor 2: Coverage (30% weight)
        # Check if user has attempted questions from all domains
        repo_stats = self.repository.get_repository_stats()
        available_domains = set(repo_stats["available_domains"])
        attempted_domains = set(self.user_stats.domain_stats.keys())
        coverage = (
            len(attempted_domains) / len(available_domains) if available_domains else 0
        )
        coverage_score = coverage * 100

        # Factor 3: Volume (20% weight)
        # Ideal: at least 100 questions attempted
        volume = min(self.user_stats.total_questions_attempted / 100, 1.0)
        volume_score = volume * 100

        # Factor 4: Consistency (10% weight)
        # Based on study streak
        consistency = min(self.user_stats.study_streak_days / 7, 1.0)
        consistency_score = consistency * 100

        # Calculate weighted score
        readiness_score = (
            accuracy_score * 0.4
            + coverage_score * 0.3
            + volume_score * 0.2
            + consistency_score * 0.1
        )

        # Determine readiness level
        if readiness_score >= 85:
            level = "Excellent"
            message = "You're well-prepared for the exam!"
        elif readiness_score >= 70:
            level = "Good"
            message = "You're on track. Keep practicing!"
        elif readiness_score >= 50:
            level = "Fair"
            message = "More practice needed. Focus on weak areas."
        else:
            level = "Needs Improvement"
            message = "Significant preparation required. Follow the study plan."

        return {
            "overall_score": round(readiness_score, 1),
            "level": level,
            "message": message,
            "breakdown": {
                "accuracy": {"score": round(accuracy_score, 1), "weight": "40%"},
                "coverage": {"score": round(coverage_score, 1), "weight": "30%"},
                "volume": {"score": round(volume_score, 1), "weight": "20%"},
                "consistency": {"score": round(consistency_score, 1), "weight": "10%"},
            },
            "recommendations": self._get_readiness_recommendations(readiness_score),
        }

    def record_quiz_session(self, session_data: Dict[str, any]):
        """Record a completed quiz session"""
        # Update stats from session
        for question_id, answer_data in session_data.get("answers", {}).items():
            # This would ideally get the question object
            # For now, we'll use the data from session_data
            self.user_stats.add_attempt(
                domain=session_data.get("domain", "unknown"),
                topic=session_data.get("topic", "unknown"),
                correct=answer_data.get("correct", False),
            )

        # Add to session history
        self.user_stats.session_history.append(
            {
                "session_id": session_data.get("session_id"),
                "date": datetime.now().isoformat(),
                "score": session_data.get("score", {}),
                "duration": session_data.get("duration"),
            }
        )

        # Update study streak
        self._update_study_streak()

        # Save stats
        self._save_stats()

    def _update_study_streak(self):
        """Update the study streak based on session history"""
        if not self.user_stats.session_history:
            return

        # Check if studied today
        today = datetime.now().date()
        last_session = self.user_stats.session_history[-1]
        last_date = datetime.fromisoformat(last_session["date"]).date()

        if last_date == today:
            # Continue or start streak
            if len(self.user_stats.session_history) == 1:
                self.user_stats.study_streak_days = 1
            # Streak already counted
        else:
            # Reset streak if gap > 1 day
            days_gap = (today - last_date).days
            if days_gap > 1:
                self.user_stats.study_streak_days = 0

    def _get_readiness_recommendations(self, score: float) -> List[str]:
        """Get recommendations based on readiness score"""
        recommendations = []

        if score < 70:
            recommendations.append("Complete at least 100 practice questions")
            recommendations.append("Focus on domains with accuracy below 70%")

        if score < 85:
            recommendations.append("Take at least one full mock exam (65 questions)")
            recommendations.append("Review explanations for all incorrect answers")

        # Check weak areas
        weak_areas = self.get_weak_areas(threshold=0.7)
        if weak_areas:
            top_weak = weak_areas[0]
            recommendations.append(
                f"Priority: Improve {top_weak['name']} (current: {top_weak['accuracy']}%)"
            )

        # Check coverage
        repo_stats = self.repository.get_repository_stats()
        attempted_domains = set(self.user_stats.domain_stats.keys())
        missing_domains = set(repo_stats["available_domains"]) - attempted_domains

        if missing_domains:
            recommendations.append(
                f"Practice questions from: {', '.join(missing_domains)}"
            )

        if not recommendations:
            recommendations.append(
                "Keep up the great work! Take a mock exam to validate."
            )

        return recommendations

    def _load_stats(self) -> UserStats:
        """Load user stats from JSON file"""
        if not self.stats_file.exists():
            return UserStats()

        with open(self.stats_file, "r", encoding="utf-8") as f:
            data = json.load(f)

        stats = UserStats()
        stats.total_questions_attempted = data.get("total_questions_attempted", 0)
        stats.total_correct = data.get("total_correct", 0)
        stats.domain_stats = data.get("domain_stats", {})
        stats.topic_stats = data.get("topic_stats", {})
        stats.session_history = data.get("session_history", [])
        stats.study_streak_days = data.get("study_streak_days", 0)
        stats.total_study_time_minutes = data.get("total_study_time_minutes", 0)

        return stats

    def _save_stats(self):
        """Save user stats to JSON file"""
        data = {
            "total_questions_attempted": self.user_stats.total_questions_attempted,
            "total_correct": self.user_stats.total_correct,
            "domain_stats": self.user_stats.domain_stats,
            "topic_stats": self.user_stats.topic_stats,
            "session_history": self.user_stats.session_history,
            "study_streak_days": self.user_stats.study_streak_days,
            "total_study_time_minutes": self.user_stats.total_study_time_minutes,
            "last_updated": datetime.now().isoformat(),
        }

        with open(self.stats_file, "w", encoding="utf-8") as f:
            json.dump(data, f, indent=2, ensure_ascii=False)
