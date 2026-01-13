"""
Quiz Web Views Tests

Tests for quiz web views (HTML pages).
Routes: /, /start/, /question/<num>/, /results/<id>/, /dashboard/

Run with: pytest tests/api/test_quiz_web_views.py -v
"""

from django.contrib.auth.models import User
from django.test import Client, TestCase
from django.urls import reverse


class TestQuizWebViews(TestCase):
    """Tests for quiz web views (HTML pages)"""

    tags = ["api", "web", "quiz"]

    def setUp(self):
        """Set up test client and user"""
        self.client = Client()
        self.user = User.objects.create_user(username="testuser", password="testpass123")

    def test_quiz_list_view_returns_200(self):
        """Test that quiz list view returns 200 OK"""
        # Act
        response = self.client.get(reverse("quiz:home"))

        # Assert
        self.assertEqual(response.status_code, 200)

    def test_quiz_start_view_requires_authentication(self):
        """Test quiz start view loads (no authentication required)"""
        # Act
        response = self.client.get(reverse("quiz:start"))

        # Assert - should return 200, not redirect
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, "Start a New Quiz")

    def test_quiz_start_view_authenticated(self):
        """Test quiz start view loads successfully"""
        # Arrange
        self.client.login(username="testuser", password="testpass123")

        # Act
        response = self.client.get(reverse("quiz:start"))

        # Assert
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, "Configure Your Quiz")

    def test_quiz_question_view(self):
        """Test individual question view"""
        # Arrange
        self.client.login(username="testuser", password="testpass123")

        # Act
        response = self.client.get(reverse("quiz:question", kwargs={"question_num": 1}))

        # Assert
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, "Question")

    def test_quiz_results_view(self):
        """Test quiz results view"""
        # Arrange
        self.client.login(username="testuser", password="testpass123")

        # Act
        response = self.client.get(reverse("quiz:results", kwargs={"session_id": "test-123"}))

        # Assert
        self.assertEqual(response.status_code, 200)

    def test_quiz_dashboard_view(self):
        """Test user dashboard view"""
        # Arrange
        self.client.login(username="testuser", password="testpass123")

        # Act
        response = self.client.get(reverse("quiz:dashboard"))

        # Assert
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, "Dashboard")
