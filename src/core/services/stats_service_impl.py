"""
Statistics Service Implementation

Implements StatsServicePort with user performance tracking,
analytics, and exam readiness calculations.
"""

import json
from datetime import datetime
from pathlib import Path
from typing import Any

from core.commons.constants import (
    MASTERED_AREA_ACCURACY_THRESHOLD,
    MIN_ATTEMPTS_FOR_CLASSIFICATION,
    MIN_ATTEMPTS_FOR_MASTERY,
    WEAK_AREA_ACCURACY_THRESHOLD,
)
from core.commons.exceptions import ValidationError
from core.domains.session import QuizStatus
from core.domains.user_stats import UserStats
from core.ports.flashcard_service import FlashcardServicePort
from core.ports.question_attempt_repository import QuestionAttemptRepositoryPort
from core.ports.question_repository import QuestionRepositoryPort
from core.ports.stats_service import StatsServicePort


class StatsServiceImpl(StatsServicePort):
    """Implementation of statistics service"""

    def __init__(
        self,
        question_repository: QuestionRepositoryPort,
        flashcard_service: FlashcardServicePort,
        attempt_repository: QuestionAttemptRepositoryPort | None = None,
        data_dir: Path | None = None,
    ):
        """
        Initialize the statistics service

        Args:
            question_repository: Repository for accessing questions
            flashcard_service: Service for flashcard data
            attempt_repository: Repository for accessing question attempts
            data_dir: Directory for storing stats data
        """
        self.repository = question_repository
        self.flashcard_service = flashcard_service
        self.attempt_repository = attempt_repository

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

    def get_overall_stats(self) -> dict[str, any]:
        """Get overall user performance statistics"""
        return {
            "total_attempts": self.user_stats.total_questions_attempted,
            "total_correct": self.user_stats.correct_answers,
            "overall_accuracy": round(self.user_stats.overall_accuracy, 1),
            "domains": self.user_stats.by_domain,
            "topics": self.user_stats.by_topic,
            "sessions_completed": len(self.user_stats.sessions),
            "study_streak_days": 0,  # TODO: Calculate from session dates
            "total_study_time_minutes": 0,  # TODO: Calculate from session durations
        }

    def get_domain_stats(self, domain: str) -> dict[str, any]:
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
            domain_data["correct"] / domain_data["attempts"] * 100 if domain_data.get("attempts", 0) > 0 else 0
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

    def get_topic_stats(self, topic: str) -> dict[str, any]:
        """Get statistics for a specific topic"""
        topic_data = self.user_stats.topic_stats.get(topic, {})

        if not topic_data:
            return {"topic": topic, "attempts": 0, "correct": 0, "accuracy": 0}

        accuracy = topic_data["correct"] / topic_data["attempts"] * 100 if topic_data.get("attempts", 0) > 0 else 0

        return {
            "topic": topic,
            "attempts": topic_data.get("attempts", 0),
            "correct": topic_data.get("correct", 0),
            "accuracy": round(accuracy, 1),
        }

    def get_weak_areas(
        self,
        user_id: int = 0,
        threshold: float | None = None,
        min_attempts: int | None = None,
    ) -> list[dict[str, Any]]:
        """
        Identify weak areas (domains/topics below threshold with minimum attempts)

        Constitutional Principle IV: Business rules as named constants
        - Uses WEAK_AREA_ACCURACY_THRESHOLD (0.60) from constants
        - Uses MIN_ATTEMPTS_FOR_CLASSIFICATION (3) from constants

        Args:
            user_id: User ID to analyze (default: 0)
            threshold: Accuracy threshold (default: WEAK_AREA_ACCURACY_THRESHOLD = 0.60)
            min_attempts: Minimum attempts required (default: MIN_ATTEMPTS_FOR_CLASSIFICATION = 3)

        Returns:
            List of weak areas sorted by accuracy (worst first), each with:
            - type: 'domain' or 'topic'
            - name: Domain or topic name
            - domain: Domain name (for topics only)
            - accuracy: Accuracy as decimal (0.0 to 1.0)
            - attempts: Total attempts
            - correct: Correct attempts
            - recommendation: Suggested action

        Raises:
            ValidationError: If threshold or min_attempts are out of valid range
        """
        # Validate threshold
        if threshold is None:
            threshold = WEAK_AREA_ACCURACY_THRESHOLD
        elif not 0.0 <= threshold <= 1.0:
            raise ValidationError("threshold", threshold, "Must be between 0.0 and 1.0")

        # Validate min_attempts
        if min_attempts is None:
            min_attempts = MIN_ATTEMPTS_FOR_CLASSIFICATION
        elif min_attempts < 1:
            raise ValidationError("min_attempts", min_attempts, "Must be at least 1")

        if self.attempt_repository is None:
            # Fallback to legacy stats if no repository
            return self._get_weak_areas_legacy(threshold, min_attempts)

        weak_areas = []

        # Get all attempts for user
        attempts = self.attempt_repository.get_by_user(user_id)

        # Calculate domain accuracies
        domain_stats: dict[str, dict[str, int]] = {}
        topic_stats: dict[tuple[str, str], dict[str, int]] = {}

        for attempt in attempts:
            # Track domain stats
            if attempt.domain not in domain_stats:
                domain_stats[attempt.domain] = {"total": 0, "correct": 0}
            domain_stats[attempt.domain]["total"] += 1
            if attempt.is_correct:
                domain_stats[attempt.domain]["correct"] += 1

            # Track topic stats
            topic_key = (attempt.domain, attempt.topic)
            if topic_key not in topic_stats:
                topic_stats[topic_key] = {"total": 0, "correct": 0}
            topic_stats[topic_key]["total"] += 1
            if attempt.is_correct:
                topic_stats[topic_key]["correct"] += 1

        # Identify weak domains
        for domain, stats in domain_stats.items():
            if stats["total"] < min_attempts:
                continue  # Insufficient attempts

            accuracy = stats["correct"] / stats["total"]
            if accuracy < threshold:
                weak_areas.append(
                    {
                        "type": "domain",
                        "name": domain,
                        "accuracy": accuracy,
                        "attempts": stats["total"],
                        "correct": stats["correct"],
                        "recommendation": f"Focus on {domain} - practice more questions in this domain to improve from {accuracy * 100:.0f}% accuracy",
                    }
                )

        # Identify weak topics
        for (domain, topic), stats in topic_stats.items():
            if stats["total"] < min_attempts:
                continue  # Insufficient attempts

            accuracy = stats["correct"] / stats["total"]
            if accuracy < threshold:
                weak_areas.append(
                    {
                        "type": "topic",
                        "name": topic,
                        "domain": domain,
                        "accuracy": accuracy,
                        "attempts": stats["total"],
                        "correct": stats["correct"],
                        "recommendation": f"Review {topic} in {domain} - currently at {accuracy * 100:.0f}% accuracy",
                    }
                )

        # Sort by accuracy (worst first)
        weak_areas.sort(key=lambda x: x["accuracy"])

        return weak_areas

    def get_mastered_areas(
        self,
        user_id: int = 0,
        threshold: float | None = None,
        min_attempts: int | None = None,
    ) -> list[dict[str, Any]]:
        """
        Identify mastered areas (domains/topics above threshold with sufficient attempts)

        Constitutional Principle IV: Business rules as named constants
        - Uses MASTERED_AREA_ACCURACY_THRESHOLD (0.80) from constants
        - Uses MIN_ATTEMPTS_FOR_MASTERY (5) from constants

        Args:
            user_id: User ID to analyze (default: 0)
            threshold: Accuracy threshold (default: MASTERED_AREA_ACCURACY_THRESHOLD = 0.80)
            min_attempts: Minimum attempts required (default: MIN_ATTEMPTS_FOR_MASTERY = 5)

        Returns:
            List of mastered areas sorted by accuracy (best first), each with:
            - type: 'domain' or 'topic'
            - name: Domain or topic name
            - domain: Domain name (for topics only)
            - accuracy: Accuracy as decimal (0.0 to 1.0)
            - attempts: Total attempts
            - correct: Correct attempts

        Raises:
            ValidationError: If threshold or min_attempts are out of valid range
        """
        # Validate threshold
        if threshold is None:
            threshold = MASTERED_AREA_ACCURACY_THRESHOLD
        elif not 0.0 <= threshold <= 1.0:
            raise ValidationError("threshold", threshold, "Must be between 0.0 and 1.0")

        # Validate min_attempts
        if min_attempts is None:
            min_attempts = MIN_ATTEMPTS_FOR_MASTERY
        elif min_attempts < 1:
            raise ValidationError("min_attempts", min_attempts, "Must be at least 1")

        if self.attempt_repository is None:
            # Fallback to legacy stats if no repository
            return self._get_mastered_areas_legacy(threshold, min_attempts)

        mastered_areas = []

        # Get all attempts for user
        attempts = self.attempt_repository.get_by_user(user_id)

        # Calculate domain accuracies
        domain_stats: dict[str, dict[str, int]] = {}
        topic_stats: dict[tuple[str, str], dict[str, int]] = {}

        for attempt in attempts:
            # Track domain stats
            if attempt.domain not in domain_stats:
                domain_stats[attempt.domain] = {"total": 0, "correct": 0}
            domain_stats[attempt.domain]["total"] += 1
            if attempt.is_correct:
                domain_stats[attempt.domain]["correct"] += 1

            # Track topic stats
            topic_key = (attempt.domain, attempt.topic)
            if topic_key not in topic_stats:
                topic_stats[topic_key] = {"total": 0, "correct": 0}
            topic_stats[topic_key]["total"] += 1
            if attempt.is_correct:
                topic_stats[topic_key]["correct"] += 1

        # Identify mastered domains
        for domain, stats in domain_stats.items():
            if stats["total"] < min_attempts:
                continue  # Insufficient attempts for mastery

            accuracy = stats["correct"] / stats["total"]
            if accuracy >= threshold:
                mastered_areas.append(
                    {
                        "type": "domain",
                        "name": domain,
                        "accuracy": accuracy,
                        "attempts": stats["total"],
                        "correct": stats["correct"],
                    }
                )

        # Identify mastered topics
        for (domain, topic), stats in topic_stats.items():
            if stats["total"] < min_attempts:
                continue  # Insufficient attempts for mastery

            accuracy = stats["correct"] / stats["total"]
            if accuracy >= threshold:
                mastered_areas.append(
                    {
                        "type": "topic",
                        "name": topic,
                        "domain": domain,
                        "accuracy": accuracy,
                        "attempts": stats["total"],
                        "correct": stats["correct"],
                    }
                )

        # Sort by accuracy (best first)
        mastered_areas.sort(key=lambda x: x["accuracy"], reverse=True)

        return mastered_areas

    def get_weak_topics(
        self,
        user_id: int = 0,
        threshold: float | None = None,
        min_attempts: int | None = None,
    ) -> list[dict[str, Any]]:
        """
        Identify weak topics only (excludes domains)

        Constitutional Principle IV: Business rules as named constants
        - Uses WEAK_AREA_ACCURACY_THRESHOLD (0.70) from constants
        - Uses MIN_ATTEMPTS_FOR_CLASSIFICATION (5) from constants

        Args:
            user_id: User ID to analyze (default: 0)
            threshold: Accuracy threshold (default: 0.70)
            min_attempts: Minimum attempts required (default: 5)

        Returns:
            List of weak topics sorted by accuracy (worst first), each with:
            - type: 'topic'
            - name: Topic name
            - domain: Domain name
            - accuracy: Accuracy as decimal (0.0 to 1.0)
            - attempts: Total attempts
            - correct: Correct attempts
            - recommendation: Suggested action
        """
        if threshold is None:
            threshold = 0.70  # 70% threshold for weak topics
        if min_attempts is None:
            min_attempts = 5  # Require 5 attempts minimum

        # Get all areas (domains + topics)
        all_weak_areas = self.get_weak_areas(user_id, threshold, min_attempts)

        # Filter to only topics
        weak_topics = [area for area in all_weak_areas if area["type"] == "topic"]

        return weak_topics

    def get_mastered_topics(
        self,
        user_id: int = 0,
        threshold: float | None = None,
        min_attempts: int | None = None,
    ) -> list[dict[str, Any]]:
        """
        Identify mastered topics only (excludes domains)

        Constitutional Principle IV: Business rules as named constants
        - Uses MASTERED_AREA_ACCURACY_THRESHOLD (0.85) from constants
        - Uses MIN_ATTEMPTS_FOR_MASTERY (10) from constants

        Args:
            user_id: User ID to analyze (default: 0)
            threshold: Accuracy threshold (default: 0.85)
            min_attempts: Minimum attempts required (default: 10)

        Returns:
            List of mastered topics sorted by accuracy (best first), each with:
            - type: 'topic'
            - name: Topic name
            - domain: Domain name
            - accuracy: Accuracy as decimal (0.0 to 1.0)
            - attempts: Total attempts
            - correct: Correct attempts
        """
        if threshold is None:
            threshold = 0.85  # 85% threshold for mastery
        if min_attempts is None:
            min_attempts = 10  # Require 10 attempts for mastery

        # Get all areas (domains + topics)
        all_mastered_areas = self.get_mastered_areas(user_id, threshold, min_attempts)

        # Filter to only topics
        mastered_topics = [area for area in all_mastered_areas if area["type"] == "topic"]

        return mastered_topics

    def calculate_study_streak(self, user_id: int = 0) -> int:
        """
        Calculate current study streak (consecutive days with completed sessions)

        Counts consecutive days from today/yesterday backwards. Streak is broken
        if no session exists for a day. Multiple sessions on the same day count
        as one day. Only completed sessions count.

        Args:
            user_id: User ID to analyze (default: 0)

        Returns:
            Number of consecutive days with study activity (0 if no recent activity)
        """
        if not hasattr(self, "session_repository") or self.session_repository is None:
            return 0

        # Get all completed sessions for user
        all_sessions = self.session_repository.get_by_user(user_id)
        completed_sessions = [s for s in all_sessions if s.status == QuizStatus.COMPLETED]

        if not completed_sessions:
            return 0

        # Extract unique dates (day level only)
        from datetime import datetime

        session_dates = set()
        for session in completed_sessions:
            try:
                # Parse ISO format datetime and extract date
                dt = datetime.fromisoformat(session.start_time)
                session_dates.add(dt.date())
            except (ValueError, AttributeError):
                continue  # Skip invalid dates

        if not session_dates:
            return 0

        # Check for streak starting from today or yesterday
        today = datetime.now().date()
        streak = 0

        # Streak can start from today or yesterday
        current_date = today
        if current_date not in session_dates:
            # Check if yesterday has activity (streak can start from yesterday)
            from datetime import timedelta

            yesterday = today - timedelta(days=1)
            if yesterday not in session_dates:
                return 0  # No recent activity
            current_date = yesterday

        # Count consecutive days backwards
        from datetime import timedelta

        while current_date in session_dates:
            streak += 1
            current_date = current_date - timedelta(days=1)

        return streak

    def get_progress_trend(
        self, user_id: int = 0, domain: str | None = None, limit: int = 50
    ) -> list[dict[str, Any]]:
        """
        Get progress trend showing performance over time

        Returns chronologically ordered list of session results to visualize
        improvement trends. Each data point includes session details and accuracy.

        Args:
            user_id: User ID to analyze (default: 0)
            domain: Optional domain filter
            limit: Maximum number of sessions to return (default: 50)

        Returns:
            List of session data points ordered chronologically (oldest first), each with:
            - session_id: Session ID
            - date: Session date (ISO format)
            - domain: Domain name
            - total_questions: Total questions attempted
            - correct_answers: Correct answers
            - accuracy: Accuracy as decimal (0.0 to 1.0)
        """
        # Validate limit parameter
        if limit < 1:
            raise ValidationError("limit", limit, "Must be at least 1")
        if limit > 1000:
            raise ValidationError("limit", limit, "Cannot exceed 1000 sessions")

        if not hasattr(self, "session_repository") or self.session_repository is None:
            return []

        # Get completed sessions for user
        all_sessions = self.session_repository.get_by_user(user_id)
        completed_sessions = [s for s in all_sessions if s.status == QuizStatus.COMPLETED]

        # Filter by domain if provided
        if domain:
            completed_sessions = [s for s in completed_sessions if s.domain == domain]

        # Sort by start_time (oldest first)
        from datetime import datetime

        def get_timestamp(session):
            try:
                return datetime.fromisoformat(session.start_time)
            except (ValueError, AttributeError):
                return datetime.min

        completed_sessions.sort(key=get_timestamp)

        # Limit results
        completed_sessions = completed_sessions[-limit:]

        # Build trend data
        trend_data = []
        for session in completed_sessions:
            accuracy = session.correct_answers / session.total_questions if session.total_questions > 0 else 0.0
            trend_data.append(
                {
                    "session_id": session.session_id,
                    "date": session.start_time,
                    "domain": session.domain,
                    "total_questions": session.total_questions,
                    "correct_answers": session.correct_answers,
                    "accuracy": accuracy,
                }
            )

        return trend_data

    def _get_weak_areas_legacy(self, threshold: float, min_attempts: int) -> list[dict[str, Any]]:
        """Legacy implementation using user_stats (for backward compatibility)"""
        weak_areas = []

        # Check domains
        for domain, stats in self.user_stats.domain_stats.items():
            if stats.get("attempts", 0) < min_attempts:
                continue  # Not enough data

            accuracy = stats["correct"] / stats["attempts"]
            if accuracy < threshold:
                weak_areas.append(
                    {
                        "type": "domain",
                        "name": domain,
                        "accuracy": accuracy,
                        "attempts": stats["attempts"],
                        "correct": stats["correct"],
                        "recommendation": f"Focus on {domain} - practice more questions in this domain",
                    }
                )

        # Check topics
        for topic, stats in self.user_stats.topic_stats.items():
            if stats.get("attempts", 0) < min_attempts:
                continue  # Not enough data

            accuracy = stats["correct"] / stats["attempts"]
            if accuracy < threshold:
                weak_areas.append(
                    {
                        "type": "topic",
                        "name": topic,
                        "accuracy": accuracy,
                        "attempts": stats["attempts"],
                        "correct": stats["correct"],
                        "recommendation": f"Review {topic} - practice more questions on this topic",
                    }
                )

        # Sort by accuracy (worst first)
        weak_areas.sort(key=lambda x: x["accuracy"])
        return weak_areas

    def _get_mastered_areas_legacy(self, threshold: float, min_attempts: int) -> list[dict[str, Any]]:
        """Legacy implementation using user_stats (for backward compatibility)"""
        mastered_areas = []

        # Check domains
        for domain, stats in self.user_stats.domain_stats.items():
            if stats.get("attempts", 0) < min_attempts:
                continue  # Not enough attempts for mastery

            accuracy = stats["correct"] / stats["attempts"]
            if accuracy >= threshold:
                mastered_areas.append(
                    {
                        "type": "domain",
                        "name": domain,
                        "accuracy": accuracy,
                        "attempts": stats["attempts"],
                        "correct": stats["correct"],
                    }
                )

        # Check topics
        for topic, stats in self.user_stats.topic_stats.items():
            if stats.get("attempts", 0) < min_attempts:
                continue  # Not enough attempts for mastery

            accuracy = stats["correct"] / stats["attempts"]
            if accuracy >= threshold:
                mastered_areas.append(
                    {
                        "type": "topic",
                        "name": topic,
                        "accuracy": accuracy,
                        "attempts": stats["attempts"],
                        "correct": stats["correct"],
                    }
                )

        # Sort by accuracy (best first)
        mastered_areas.sort(key=lambda x: x["accuracy"], reverse=True)
        return mastered_areas

    def get_exam_readiness_score(self) -> dict[str, any]:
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
        coverage = len(attempted_domains) / len(available_domains) if available_domains else 0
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
            accuracy_score * 0.4 + coverage_score * 0.3 + volume_score * 0.2 + consistency_score * 0.1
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

    def record_quiz_session(self, session_data: dict[str, any]):
        """Record a completed quiz session"""
        # Update stats from session
        for _question_id, answer_data in session_data.get("answers", {}).items():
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

    def _get_readiness_recommendations(self, score: float) -> list[str]:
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
            recommendations.append(f"Priority: Improve {top_weak['name']} (current: {top_weak['accuracy']}%)")

        # Check coverage
        repo_stats = self.repository.get_repository_stats()
        attempted_domains = set(self.user_stats.domain_stats.keys())
        missing_domains = set(repo_stats["available_domains"]) - attempted_domains

        if missing_domains:
            recommendations.append(f"Practice questions from: {', '.join(missing_domains)}")

        if not recommendations:
            recommendations.append("Keep up the great work! Take a mock exam to validate.")

        return recommendations

    def _load_stats(self) -> UserStats:
        """Load user stats from JSON file"""
        if not self.stats_file.exists():
            return UserStats()

        with open(self.stats_file, encoding="utf-8") as f:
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

    # Port interface methods (additional required methods)

    def get_progress_over_time(self, days: int = 7, granularity: str = "day") -> list[dict]:
        """
        Get performance trend over time

        Args:
            days: Number of days to look back
            granularity: 'day' or 'session'

        Returns:
            List of dicts with date, attempts, accuracy
        """
        # Validate days parameter
        if days < 1:
            raise ValidationError("days", days, "Must be at least 1")
        if days > 365:
            raise ValidationError("days", days, "Cannot exceed 365 days")

        # Validate granularity parameter
        if granularity not in ["day", "session"]:
            raise ValidationError("granularity", granularity, "Must be 'day' or 'session'")

        # Get sessions from history
        sessions = self.user_stats.session_history[-days:] if granularity == "session" else []

        progress = []
        for session in sessions:
            attempts = session.get("attempts", 0)
            correct = session.get("correct", 0)
            accuracy = round(correct / attempts * 100, 1) if attempts > 0 else 0

            progress.append(
                {
                    "date": session.get("timestamp", ""),
                    "attempts": attempts,
                    "correct": correct,
                    "accuracy": accuracy,
                }
            )

        return progress

    def get_study_time_stats(self) -> dict:
        """
        Get statistics about study time and habits

        Returns:
            Dict with total time, average session length, streak data
        """
        total_sessions = len(self.user_stats.session_history)
        avg_session_length = (
            round(self.user_stats.total_study_time_minutes / total_sessions, 1) if total_sessions > 0 else 0
        )

        return {
            "total_time_minutes": self.user_stats.total_study_time_minutes,
            "total_sessions": total_sessions,
            "average_session_length_minutes": avg_session_length,
            "current_streak_days": self.user_stats.study_streak_days,
        }

    def get_comparison_stats(self) -> dict:
        """
        Get comparative statistics (performance vs expected for exam)

        Returns:
            Dict comparing user performance to exam weightings and benchmarks
        """
        # AWS Developer Associate exam weights
        expected_weights = {
            "development": 0.32,
            "security": 0.26,
            "deployment": 0.24,
            "optimization": 0.18,
        }

        comparison = {}
        for domain, expected_weight in expected_weights.items():
            domain_data = self.user_stats.domain_stats.get(domain, {})
            attempts = domain_data.get("attempts", 0)
            correct = domain_data.get("correct", 0)
            accuracy = round(correct / attempts * 100, 1) if attempts > 0 else 0

            total_attempts = self.user_stats.total_questions_attempted
            actual_weight = round(attempts / total_attempts, 2) if total_attempts > 0 else 0

            comparison[domain] = {
                "expected_weight": expected_weight,
                "actual_weight": actual_weight,
                "accuracy": accuracy,
                "meets_benchmark": accuracy >= 70,
            }

        return comparison

    def record_study_session(self, session_type: str, duration_minutes: int, items_covered: int):
        """
        Record a study session for time tracking

        Args:
            session_type: 'quiz', 'flashcard', 'reading'
            duration_minutes: Length of session
            items_covered: Number of questions/cards/pages covered
        """
        session_data = {
            "type": session_type,
            "duration_minutes": duration_minutes,
            "items_covered": items_covered,
            "timestamp": datetime.now().isoformat(),
        }

        self.user_stats.session_history.append(session_data)
        self.user_stats.total_study_time_minutes += duration_minutes

        self._update_study_streak()
        self._save_stats()

    def export_stats(self, format: str = "json") -> str:
        """
        Export statistics in specified format

        Args:
            format: 'json', 'csv', or 'markdown'

        Returns:
            Exported data as string
        """
        stats = self.get_overall_stats()

        if format == "json":
            return json.dumps(stats, indent=2)

        elif format == "csv":
            # Simple CSV export
            lines = ["metric,value"]
            lines.append(f"total_attempts,{stats['total_attempts']}")
            lines.append(f"total_correct,{stats['total_correct']}")
            lines.append(f"overall_accuracy,{stats['overall_accuracy']}")
            lines.append(f"sessions_completed,{stats['sessions_completed']}")
            lines.append(f"study_streak_days,{stats['study_streak_days']}")
            return "\n".join(lines)

        elif format == "markdown":
            # Markdown export
            lines = ["# Study Statistics", ""]
            lines.append(f"- Total Attempts: {stats['total_attempts']}")
            lines.append(f"- Total Correct: {stats['total_correct']}")
            lines.append(f"- Overall Accuracy: {stats['overall_accuracy']}%")
            lines.append(f"- Sessions Completed: {stats['sessions_completed']}")
            lines.append(f"- Study Streak: {stats['study_streak_days']} days")
            lines.append("")
            lines.append("## Domain Performance")
            for domain, domain_data in stats.get("domains", {}).items():
                lines.append(f"- **{domain}**: {domain_data}")
            return "\n".join(lines)

        else:
            raise ValueError(f"Unsupported format: {format}")
