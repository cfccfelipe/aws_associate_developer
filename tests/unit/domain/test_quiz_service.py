"""
Unit Tests for Quiz Service Implementation

Tests the business logic of quiz service in isolation.

Run with: pytest tests/unit/domain/test_quiz_service.py -v
"""

from unittest.mock import Mock

from core.commons.constants import DOMAINS
from core.domains.question import Question
from core.services.quiz_service_impl import QuizServiceImpl


class TestQuizServiceImpl:
    """Test quiz service business logic"""

    def setup_method(self):
        """Set up test fixtures"""
        self.mock_repository = Mock()
        self.service = QuizServiceImpl(self.mock_repository)

    def test_get_available_domains(self):
        """Test getting list of available domains"""
        # Act
        domains = self.service.get_available_domains()

        # Assert
        assert isinstance(domains, list)
        assert len(domains) == len(DOMAINS)
        assert "development" in domains
        assert "security" in domains

    def test_get_random_questions_by_domain(self):
        """Test getting random questions for a domain"""
        # Arrange
        mock_questions = [
            Question(
                id="q1",
                text="Test question 1",
                options={"A": "Option A", "B": "Option B"},
                correct_answer="A",
                domain="development",
                topics=["Lambda"],
            ),
            Question(
                id="q2",
                text="Test question 2",
                options={"A": "Option A", "B": "Option B"},
                correct_answer="B",
                domain="development",
                topics=["API Gateway"],
            ),
        ]
        self.mock_repository.get_by_domain.return_value = mock_questions

        # Act
        result = self.service.get_random_questions(domain="development", count=2)

        # Assert
        assert len(result) == 2
        assert all(isinstance(q, Question) for q in result)
        self.mock_repository.get_by_domain.assert_called_once_with("development")

    def test_get_random_questions_limits_count(self):
        """Test that returned questions don't exceed requested count"""
        # Arrange
        mock_questions = [
            Question(
                id=f"q{i}",
                text=f"Question {i}",
                options={"A": "A", "B": "B"},
                correct_answer="A",
                domain="security",
                topics=["IAM"],
            )
            for i in range(50)
        ]
        self.mock_repository.get_by_domain.return_value = mock_questions

        # Act
        result = self.service.get_random_questions(domain="security", count=10)

        # Assert
        assert len(result) == 10

    def test_get_random_questions_by_topic(self):
        """Test filtering questions by topic"""
        # Arrange
        lambda_question = Question(
            id="q1",
            text="Lambda question",
            options={"A": "A", "B": "B"},
            correct_answer="A",
            domain="development",
            topics=["Lambda"],
        )
        api_question = Question(
            id="q2",
            text="API Gateway question",
            options={"A": "A", "B": "B"},
            correct_answer="B",
            domain="development",
            topics=["API Gateway"],
        )
        self.mock_repository.get_by_topics.return_value = [lambda_question]

        # Act
        result = self.service.get_random_questions(domain="development", topics=["Lambda"], count=10)

        # Assert
        assert len(result) == 1
        assert result[0].id == "q1"
        self.mock_repository.get_by_topics.assert_called_once()

    def test_validate_answer_correct(self):
        """Test validating a correct answer"""
        # Arrange
        question = Question(
            id="q1",
            text="What is AWS Lambda?",
            options={"A": "Serverless compute", "B": "Database"},
            correct_answer="A",
            domain="development",
            topics=["Lambda"],
        )
        self.mock_repository.get_by_id.return_value = question

        # Act
        is_correct = self.service.validate_answer("q1", "A")

        # Assert
        assert is_correct is True
        self.mock_repository.get_by_id.assert_called_once_with("q1")

    def test_validate_answer_incorrect(self):
        """Test validating an incorrect answer"""
        # Arrange
        question = Question(
            id="q1",
            text="What is AWS Lambda?",
            options={"A": "Serverless compute", "B": "Database"},
            correct_answer="A",
            domain="development",
            topics=["Lambda"],
        )
        self.mock_repository.get_by_id.return_value = question

        # Act
        is_correct = self.service.validate_answer("q1", "B")

        # Assert
        assert is_correct is False

    def test_get_question_by_id(self):
        """Test retrieving a specific question"""
        # Arrange
        expected_question = Question(
            id="q1",
            text="Test question",
            options={"A": "A", "B": "B"},
            correct_answer="A",
            domain="development",
            topics=["Lambda"],
        )
        self.mock_repository.get_by_id.return_value = expected_question

        # Act
        result = self.service.get_question_by_id("q1")

        # Assert
        assert result == expected_question
        assert result.id == "q1"
        self.mock_repository.get_by_id.assert_called_once_with("q1")

    def test_get_available_topics_for_domain(self):
        """Test getting all topics for a domain"""
        # Arrange
        mock_questions = [
            Question(
                id="q1",
                text="Q1",
                options={"A": "A"},
                correct_answer="A",
                domain="development",
                topics=["Lambda", "API Gateway"],
            ),
            Question(
                id="q2",
                text="Q2",
                options={"A": "A"},
                correct_answer="A",
                domain="development",
                topics=["DynamoDB", "Lambda"],
            ),
        ]
        self.mock_repository.get_by_domain.return_value = mock_questions

        # Act
        topics = self.service.get_available_topics("development")

        # Assert
        assert "Lambda" in topics
        assert "API Gateway" in topics
        assert "DynamoDB" in topics
        assert len(topics) == 3  # Unique topics

    def test_get_random_questions_empty_repository(self):
        """Test handling empty repository"""
        # Arrange
        self.mock_repository.get_by_domain.return_value = []

        # Act
        result = self.service.get_random_questions(domain="development", count=10)

        # Assert
        assert result == []

    def test_get_random_questions_with_difficulty(self):
        """Test filtering by difficulty"""
        # Arrange
        easy_q = Question(
            id="q1",
            text="Easy",
            options={"A": "A"},
            correct_answer="A",
            domain="development",
            topics=["Lambda"],
            difficulty="easy",
        )
        hard_q = Question(
            id="q2",
            text="Hard",
            options={"A": "A"},
            correct_answer="A",
            domain="development",
            topics=["Lambda"],
            difficulty="hard",
        )
        self.mock_repository.get_by_domain.return_value = [easy_q, hard_q]

        # Act
        result = self.service.get_random_questions(domain="development", difficulty="easy", count=10)

        # Assert
        # Should only return easy questions
        assert all(q.difficulty == "easy" for q in result)
