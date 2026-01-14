"""Flashcard Django models for admin interface"""

from django.contrib.postgres.fields import ArrayField
from django.db import models


class Flashcard(models.Model):
    """Django model for flashcards table - enables admin CRUD operations"""

    card_id = models.CharField(max_length=255, primary_key=True, db_column="card_id")
    front = models.TextField()
    back = models.TextField()
    domain = models.CharField(max_length=100)
    topics = ArrayField(models.CharField(max_length=100), default=list, blank=True)
    ease_factor = models.FloatField(default=2.5)
    interval_days = models.IntegerField(default=1)
    review_count = models.IntegerField(default=0)
    repetitions = models.IntegerField(default=0)
    last_reviewed = models.DateTimeField(null=True, blank=True)
    next_review = models.DateTimeField()
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        db_table = "flashcards"
        ordering = ["-created_at"]
        verbose_name = "Flashcard"
        verbose_name_plural = "Flashcards"

    def __str__(self):
        return f"{self.domain}: {self.front[:50]}"
