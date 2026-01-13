"""
Flashcard Views Tests

Tests for flashcard views and endpoints.
Routes: flashcards/

Run with: pytest tests/api/test_flashcard_views.py -v
"""

from django.test import Client, TestCase
from django.urls import reverse


class TestFlashcardViews(TestCase):
    """Tests for flashcard endpoints"""

    tags = ["api", "flashcard"]

    def setUp(self):
        """Set up test client"""
        self.client = Client()

    def test_flashcard_list_view(self):
        """Test flashcard home view"""
        # Act
        response = self.client.get(reverse("flashcards:home"))

        # Assert
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, "Flashcards")

    def test_flashcard_review_view(self):
        """Test flashcard study view"""
        # Act
        response = self.client.get(reverse("flashcards:study"))

        # Assert
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, "Study Session")
