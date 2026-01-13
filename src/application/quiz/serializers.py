"""Serializers for Quiz API endpoints

Converts domain entities to JSON responses for API endpoints.
Following clean architecture, serializers are in the application layer.
"""

from typing import Any

from core.domains.question import Question
from core.domains.user_stats import UserStats


class QuestionSerializer:
    """Serialize Question entity to JSON"""

    @staticmethod
    def to_dict(question: Question) -> dict[str, Any]:
        """Convert Question to API response format"""
        return {
            "id": question.id,
            "domain": question.domain,
            "question_text": question.question_text,
            "options": question.options,
            "correct_answer": question.correct_answer,
            "explanation": question.explanation,
            "incorrect_explanations": question.incorrect_explanations,
            "difficulty": question.difficulty,
            "topic": question.topic,
            "tags": question.tags,
            "service": question.service,
        }

    @staticmethod
    def to_list(questions: list[Question]) -> list[dict[str, Any]]:
        """Convert list of Questions to API response format"""
        return [QuestionSerializer.to_dict(q) for q in questions]


class StatsSerializer:
    """Serialize UserStats entity to JSON"""

    @staticmethod
    def to_dict(stats: UserStats) -> dict[str, Any]:
        """Convert UserStats to API response format"""
        accuracy = (
            (stats.correct_answers / stats.total_questions_attempted * 100)
            if stats.total_questions_attempted > 0
            else 0
        )

        return {
            "user_id": stats.user_id,
            "total_questions": stats.total_questions_attempted,
            "correct_answers": stats.correct_answers,
            "accuracy": round(accuracy, 2),
            "by_domain": stats.by_domain,
            "by_topic": stats.by_topic,
            "sessions": stats.sessions,
        }


class TopicSerializer:
    """Serialize topics data to JSON"""

    @staticmethod
    def to_dict(domain: str, topics: list[str]) -> dict[str, Any]:
        """Convert domain topics to API response format"""
        return {"domain": domain, "topics": sorted(topics), "count": len(topics)}

    @staticmethod
    def to_list(topics_by_domain: dict[str, list[str]]) -> list[dict[str, Any]]:
        """Convert all domains and topics to API response format"""
        return [TopicSerializer.to_dict(domain, topics) for domain, topics in sorted(topics_by_domain.items())]
