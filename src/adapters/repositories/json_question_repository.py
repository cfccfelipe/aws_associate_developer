"""
JSON-based Question Repository Implementation

This adapter implements the QuestionRepositoryPort using JSON files as storage.
It parses markdown files from resources/ and caches them in data/questions.json.
"""

import json
import random
from pathlib import Path

from ...models.question import Question
from ...parser import QuestionParser
from ...ports.question_repository import QuestionRepositoryPort


class JSONQuestionRepository(QuestionRepositoryPort):
    """Question repository that uses JSON files for storage"""

    def __init__(self, data_dir: Path | None = None, resources_dir: Path | None = None):
        """
        Initialize the repository

        Args:
            data_dir: Directory containing questions.json (default: project_root/data)
            resources_dir: Directory containing markdown files (default: project_root/resources)
        """
        # Default to project root
        project_root = Path(__file__).parent.parent.parent.parent
        self.data_dir = data_dir or project_root / "data"
        self.resources_dir = resources_dir or project_root / "resources"
        self.questions_file = self.data_dir / "questions.json"

        # In-memory cache
        self._questions: list[Question] = []
        self._loaded = False

        # Ensure data directory exists
        self.data_dir.mkdir(parents=True, exist_ok=True)

    def get_all_questions(self) -> list[Question]:
        """Get all questions from the repository"""
        if not self._loaded:
            self._load_questions()
        return self._questions.copy()

    def get_question_by_id(self, question_id: str) -> Question | None:
        """Get a specific question by ID"""
        if not self._loaded:
            self._load_questions()

        for question in self._questions:
            if question.id == question_id:
                return question
        return None

    def get_questions_by_filters(
        self,
        domain: str | None = None,
        topic: str | None = None,
        difficulty: str | None = None,
        tags: list[str] | None = None,
        service: str | None = None,
        limit: int | None = None,
        shuffle: bool = False,
    ) -> list[Question]:
        """
        Get questions matching the specified filters

        Args:
            domain: Filter by domain (development, security, deployment, optimization)
            topic: Filter by topic (lambda, dynamodb, etc.)
            difficulty: Filter by difficulty (easy, medium, hard)
            tags: Optional list of tags to filter by
            service: Optional AWS service filter
            limit: Maximum number of questions to return
            shuffle: Whether to randomize the order

        Returns:
            List of matching questions
        """
        if not self._loaded:
            self._load_questions()

        # Start with all questions
        filtered = self._questions.copy()

        # Apply filters
        if domain:
            filtered = [q for q in filtered if q.domain.lower() == domain.lower()]

        if topic:
            filtered = [q for q in filtered if any(t.lower() == topic.lower() for t in q.topics)]

        if difficulty:
            filtered = [q for q in filtered if q.difficulty.lower() == difficulty.lower()]

        # Shuffle if requested
        if shuffle:
            random.shuffle(filtered)

        # Apply limit
        if limit and limit > 0:
            filtered = filtered[:limit]

        return filtered

    def get_questions_by_domain(self, domain: str) -> list[Question]:
        """Get all questions for a specific domain"""
        return self.get_questions_by_filters(domain=domain)

    def get_questions_by_topic(self, topic: str) -> list[Question]:
        """Get all questions for a specific topic"""
        return self.get_questions_by_filters(topic=topic)

    def get_question_count(self, domain: str | None = None, topic: str | None = None) -> int:
        """Count questions matching optional filters"""
        filtered = self.get_questions_by_filters(domain=domain, topic=topic)
        return len(filtered)

    def get_all_domains(self) -> list[str]:
        """Get list of all available domains"""
        if not self._loaded:
            self._load_questions()

        domains = {q.domain for q in self._questions}
        return sorted(domains)

    def get_all_topics(self, domain: str | None = None) -> list[str]:
        """Get list of all available topics"""
        if not self._loaded:
            self._load_questions()

        topics = set()
        for question in self._questions:
            if domain is None or question.domain.lower() == domain.lower():
                topics.update(question.topics)
        return sorted(topics)

    def get_all_services(self) -> list[str]:
        """Get list of all AWS services covered in questions"""
        if not self._loaded:
            self._load_questions()

        # Extract services from topics (topics often contain service names)
        services = set()
        for question in self._questions:
            for topic in question.topics:
                # Common AWS services
                if any(
                    service in topic.lower()
                    for service in [
                        "lambda",
                        "dynamodb",
                        "s3",
                        "ec2",
                        "rds",
                        "api gateway",
                        "cloudformation",
                        "cloudwatch",
                        "sns",
                        "sqs",
                        "kinesis",
                        "ecs",
                        "eks",
                        "fargate",
                        "elasticbeanstalk",
                        "codepipeline",
                        "codebuild",
                        "codedeploy",
                        "codecommit",
                        "iam",
                        "cognito",
                        "kms",
                        "secrets manager",
                        "parameter store",
                        "xray",
                        "step functions",
                    ]
                ):
                    services.add(topic)
        return sorted(services)

    def save_questions(self, questions: list[Question]):
        """Save/update questions in the repository"""
        self._questions = questions
        self._save_to_json()
        self._loaded = True

    def reload_from_source(self) -> int:
        """
        Reload questions from markdown source files

        Returns:
            Number of questions loaded
        """
        parser = QuestionParser(self.resources_dir)
        questions = parser.parse_all_questions()

        # Convert to Question objects
        self._questions = []
        for q_dict in questions:
            question = Question(
                id=q_dict["id"],
                text=q_dict["text"],
                options=q_dict["options"],
                correct_answer=q_dict["correct_answer"],
                explanation=q_dict["explanation"],
                domain=q_dict["domain"],
                topics=q_dict["topics"],
                difficulty=q_dict.get("difficulty", "medium"),
                source_file=q_dict.get("source_file", ""),
            )
            self._questions.append(question)

        # Save to JSON
        self._save_to_json()
        self._loaded = True

        return len(self._questions)

    def get_repository_stats(self) -> dict[str, any]:
        """Get statistics about the question repository"""
        if not self._loaded:
            self._load_questions()

        # Count by domain
        domain_counts = {}
        for question in self._questions:
            domain = question.domain
            domain_counts[domain] = domain_counts.get(domain, 0) + 1

        # Count by difficulty
        difficulty_counts = {}
        for question in self._questions:
            diff = question.difficulty
            difficulty_counts[diff] = difficulty_counts.get(diff, 0) + 1

        # Count by topic
        topic_counts = {}
        for question in self._questions:
            for topic in question.topics:
                topic_counts[topic] = topic_counts.get(topic, 0) + 1

        return {
            "total_questions": len(self._questions),
            "domains": domain_counts,
            "difficulties": difficulty_counts,
            "topics": topic_counts,
            "all_domains": self.get_all_domains(),
            "all_topics": self.get_all_topics(),
            "all_services": self.get_all_services(),
        }

    def _load_questions(self):
        """Load questions from JSON file"""
        if self.questions_file.exists():
            with open(self.questions_file, encoding="utf-8") as f:
                data = json.load(f)

            self._questions = []
            for q_dict in data:
                question = Question(
                    id=q_dict["id"],
                    text=q_dict["text"],
                    options=q_dict["options"],
                    correct_answer=q_dict["correct_answer"],
                    explanation=q_dict["explanation"],
                    domain=q_dict["domain"],
                    topics=q_dict["topics"],
                    difficulty=q_dict.get("difficulty", "medium"),
                    source_file=q_dict.get("source_file", ""),
                )
                self._questions.append(question)

            self._loaded = True
        else:
            # No cache file, reload from source
            print(f"No questions file found at {self.questions_file}, parsing from markdown...")
            self.reload_from_source()

    def _save_to_json(self):
        """Save questions to JSON file"""
        data = []
        for question in self._questions:
            data.append(
                {
                    "id": question.id,
                    "text": question.text,
                    "options": question.options,
                    "correct_answer": question.correct_answer,
                    "explanation": question.explanation,
                    "domain": question.domain,
                    "topics": question.topics,
                    "difficulty": question.difficulty,
                    "source_file": question.source_file,
                }
            )

        with open(self.questions_file, "w", encoding="utf-8") as f:
            json.dump(data, f, indent=2, ensure_ascii=False)
