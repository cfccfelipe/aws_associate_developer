"""
Quiz API Endpoints Tests

Tests for JSON API endpoints.
Routes: /api/topics/, /api/statistics/, /api/submit/

Run with: pytest tests/api/test_quiz_api_endpoints.py -v
"""

from django.contrib.auth.models import User
from django.test import Client, TestCase
from django.urls import reverse


class TestQuizAPIEndpoints(TestCase):
    """Tests for quiz JSON API endpoints"""

    tags = ["api", "json"]

    def setUp(self):
        """Set up test client and user"""
        self.client = Client()
        self.user = User.objects.create_user(username="testuser", password="testpass123")

    def test_api_topics_endpoint(self):
        """Test topics API endpoint returns JSON list"""
        # Act
        response = self.client.get(reverse("quiz:api_topics"))

        # Assert
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response["Content-Type"], "application/json")
        data = response.json()
        self.assertIsInstance(data, (list, dict))

    def test_api_statistics_endpoint(self):
        """Test statistics API endpoint returns JSON"""
        # Act
        response = self.client.get(reverse("quiz:api_statistics"))

        # Assert
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response["Content-Type"], "application/json")
        data = response.json()
        self.assertIn("total_questions", data)

    def test_api_submit_endpoint(self):
        """Test submitting quiz answer via API"""
        # Arrange
        self.client.login(username="testuser", password="testpass123")

        # Act
        response = self.client.post(
            reverse("quiz:submit"), {"question_id": 1, "answer": "B", "session_id": "test-session-123"}
        )

        # Assert
        self.assertEqual(response.status_code, 200)
        data = response.json()
        self.assertIn("is_correct", data)

    def test_api_topics_endpoint_content(self):
        """Test that topics endpoint returns valid topic data"""
        # Act
        response = self.client.get(reverse("quiz:api_topics"))
        data = response.json()

        # Assert
        if isinstance(data, list):
            self.assertGreater(len(data), 0, "Should return at least one topic")
        elif isinstance(data, dict):
            self.assertIn("topics", data)

    def test_api_statistics_endpoint_structure(self):
        """Test that statistics endpoint returns expected structure"""
        # Act
        response = self.client.get(reverse("quiz:api_statistics"))
        data = response.json()

        # Assert
        self.assertIsInstance(data, dict)
        expected_keys = ["total_questions"]
        for key in expected_keys:
            self.assertIn(key, data, f"Expected key '{key}' in response")
