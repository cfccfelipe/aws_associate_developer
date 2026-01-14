"""
Integration Tests with Test Database

Tests repository implementations with a real test database (SQLite in-memory).
Verifies that adapters correctly interact with database.

Run with: make test-integration
"""

from django.test import TestCase

from core.domains.question import Question
from core.services.quiz_service_impl import QuizServiceImpl
from infrastructure.adapters.repositories.postgres_question_repository import (
    PostgreSQLQuestionRepository,
)


class TestQuizServiceIntegration(TestCase):
    """Integration tests with test database"""

    tags = ["integration"]

    def setUp(self):
        """Set up test database with sample questions"""
        self.repository = PostgreSQLQuestionRepository()

        # Add test questions to database
        self.test_questions = [
            Question(
                id="1",
                question_text="What is AWS Lambda?",
                domain="Development",
                topic="Serverless",
                options={"A": "Container service", "B": "Serverless compute", "C": "Database", "D": "Storage"},
                correct_answer="B",
                explanation="Lambda is a serverless compute service",
            ),
            Question(
                id="2",
                question_text="What is DynamoDB?",
                domain="Development",
                topic="Database",
                options={"A": "NoSQL database", "B": "SQL database", "C": "Cache", "D": "Queue"},
                correct_answer="A",
                explanation="DynamoDB is a NoSQL database",
            ),
            Question(
                id="3",
                question_text="What is IAM?",
                domain="Security",
                topic="Authentication",
                options={"A": "Database", "B": "Identity management", "C": "Storage", "D": "Compute"},
                correct_answer="B",
                explanation="IAM manages identities and access",
            ),
        ]

        for question in self.test_questions:
            self.repository.save(question)

    def test_repository_get_by_domain(self):
        """Test that repository correctly filters by domain"""
        # Act
        dev_questions = self.repository.get_by_domain("Development")

        # Assert - we seeded 2, but there may be more from existing data
        self.assertGreaterEqual(len(dev_questions), 2)
        for question in dev_questions:
            # Repository returns dicts
            self.assertEqual(question["domain"], "Development")

    def test_repository_get_by_topic(self):
        """Test that repository correctly filters by topic"""
        # Act
        serverless_questions = self.repository.get_by_topic("Serverless")

        # Assert - check we have at least 1
        self.assertGreaterEqual(len(serverless_questions), 1)
        # Repository returns dicts
        found = any(q["text"] == "What is AWS Lambda?" for q in serverless_questions)
        self.assertTrue(found)

    def test_quiz_service_with_real_repository(self):
        """Test quiz service with real database repository"""
        # Arrange
        quiz_service = QuizServiceImpl(self.repository)

        # Act
        session = quiz_service.create_quiz_session(count=2, domain="Development")

        # Assert
        self.assertEqual(len(session.questions), 2)
        self.assertIsNotNone(session.session_id)
        for question in session.questions:
            self.assertEqual(question.domain, "Development")

    def test_repository_count(self):
        """Test that repository correctly counts questions"""
        # Act
        total_count = self.repository.count()
        dev_count = self.repository.count(domain="Development")

        # Assert - we added 3, but there may be existing data
        self.assertGreaterEqual(total_count, 3)
        self.assertGreaterEqual(dev_count, 2)
