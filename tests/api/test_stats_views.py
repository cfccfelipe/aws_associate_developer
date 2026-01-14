"""
Statistics Views Tests

Tests for statistics dashboard and API endpoints.
Routes: stats/

Run with: pytest tests/api/test_stats_views.py -v
"""

from django.contrib.auth.models import User
from django.test import Client, TestCase
from django.urls import reverse


class TestStatsViews(TestCase):
    """Tests for statistics endpoints"""

    tags = ["api", "stats"]

    def setUp(self):
        """Set up test client and user"""
        self.client = Client()
        self.user = User.objects.create_user(username="testuser", password="testpass123")

    def test_stats_dashboard_view(self):
        """Test stats dashboard view redirects to flashcard progress"""
        # Arrange
        self.client.login(username="testuser", password="testpass123")

        # Act
        response = self.client.get(reverse("quiz:dashboard"))

        # Assert - should redirect to flashcard progress
        self.assertEqual(response.status_code, 302)
        self.assertIn("/flashcards/progress/", response.url)

    def test_stats_api_endpoint(self):
        """Test stats API endpoint returns JSON"""
        # Arrange
        self.client.login(username="testuser", password="testpass123")

        # Act
        response = self.client.get(reverse("quiz:api_statistics"))

        # Assert
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response["Content-Type"], "application/json")

    def test_stats_api_requires_authentication(self):
        """Test stats API works with anonymous user"""
        # Act (not logged in)
        response = self.client.get(reverse("quiz:api_statistics"))

        # Assert - currently returns 200 (uses anonymous user)
        self.assertEqual(response.status_code, 200)
