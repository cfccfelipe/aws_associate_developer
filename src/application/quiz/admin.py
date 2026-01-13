"""Django admin configuration for Quiz application

Registers Question model with custom admin interface including:
- List view with filters, search, and pagination
- Custom fieldsets for better organization
- Auto-generated IDs for manually created questions
"""

from django.contrib import admin
from django.db import models


# Django model for admin registration (maps to existing table)
class QuestionModel(models.Model):
    """Django model for admin registration"""

    id = models.CharField(max_length=255, primary_key=True)
    text = models.TextField()
    options = models.JSONField()
    correct_answer = models.CharField(max_length=10)
    explanation = models.TextField(null=True, blank=True)
    domain = models.CharField(max_length=100)
    topics = models.JSONField()
    difficulty = models.CharField(max_length=20, default="medium")
    source_file = models.TextField(null=True, blank=True)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        managed = False  # Don't create table - it already exists
        db_table = "questions"
        verbose_name = "Question"
        verbose_name_plural = "Questions"

    def __str__(self):
        return f"{self.id}: {self.text[:50]}..."


class QuestionAdmin(admin.ModelAdmin):
    """Admin interface for Question model"""

    # List view configuration
    list_display = ("id", "domain", "truncated_text", "difficulty", "created_at")
    list_filter = ("domain", "difficulty")
    search_fields = ("text", "explanation")
    list_per_page = 50
    ordering = ("id",)

    # Detail view configuration
    readonly_fields = ("id", "created_at")
    fieldsets = (
        ("Question Info", {"fields": ("id", "text", "domain", "difficulty")}),
        ("Options and Answer", {"fields": ("options", "correct_answer")}),
        ("Explanation", {"fields": ("explanation",)}),
        ("Metadata", {"fields": ("topics", "source_file", "created_at"), "classes": ("collapse",)}),
    )

    def truncated_text(self, obj):
        """Return first 80 characters of question text with ellipsis"""
        text = obj.text
        if len(text) > 80:
            return text[:80] + "..."
        return text

    truncated_text.short_description = "Question Text"


# Register the model with custom admin
admin.site.register(QuestionModel, QuestionAdmin)
