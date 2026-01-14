"""Django admin configuration for Quiz application

Registers Question model with custom admin interface including:
- List view with filters, search, and pagination
- Custom fieldsets for better organization
- Auto-generated IDs for manually created questions
- Custom form with 4 separate option fields for easier editing
"""

from datetime import datetime

from django import forms
from django.contrib import admin
from django.contrib.postgres.fields import ArrayField
from django.core.exceptions import ValidationError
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
    topics = ArrayField(models.TextField(), default=list)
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


class QuestionAdminForm(forms.ModelForm):
    """Custom form for Question admin with 4 separate option fields"""

    # Separate fields for each option
    option_a = forms.CharField(
        label="Option A",
        widget=forms.Textarea(attrs={"rows": 2, "cols": 80}),
        help_text="Text for option A",
    )
    option_b = forms.CharField(
        label="Option B",
        widget=forms.Textarea(attrs={"rows": 2, "cols": 80}),
        help_text="Text for option B",
    )
    option_c = forms.CharField(
        label="Option C",
        widget=forms.Textarea(attrs={"rows": 2, "cols": 80}),
        help_text="Text for option C",
    )
    option_d = forms.CharField(
        label="Option D",
        widget=forms.Textarea(attrs={"rows": 2, "cols": 80}),
        help_text="Text for option D",
    )

    class Meta:
        model = QuestionModel
        fields = ["text", "domain", "difficulty", "correct_answer", "explanation", "topics", "source_file"]
        widgets = {
            "text": forms.Textarea(attrs={"rows": 4, "cols": 80}),
            "explanation": forms.Textarea(attrs={"rows": 4, "cols": 80}),
            "domain": forms.Select(
                choices=[
                    ("Development", "Development"),
                    ("Security", "Security"),
                    ("Deployment", "Deployment"),
                    ("Troubleshooting and Optimization", "Troubleshooting and Optimization"),
                ]
            ),
            "difficulty": forms.Select(choices=[("easy", "Easy"), ("medium", "Medium"), ("hard", "Hard")]),
            "correct_answer": forms.Select(choices=[("A", "A"), ("B", "B"), ("C", "C"), ("D", "D")]),
            "topics": forms.Textarea(attrs={"rows": 2, "cols": 80}),
        }
        help_texts = {
            "text": "The question text (minimum 10 characters)",
            "topics": 'Enter as JSON array, e.g., [] or ["Lambda", "DynamoDB"]',
            "source_file": "Leave blank for manually created questions",
        }

    def __init__(self, *args, **kwargs):
        """Initialize form and populate option fields from JSONB"""
        super().__init__(*args, **kwargs)

        # Make topics optional with default empty array
        self.fields["topics"].required = False

        # If editing existing question, populate option fields from options JSONB
        if self.instance and self.instance.pk and self.instance.options:
            options = self.instance.options
            self.fields["option_a"].initial = options.get("A", "")
            self.fields["option_b"].initial = options.get("B", "")
            self.fields["option_c"].initial = options.get("C", "")
            self.fields["option_d"].initial = options.get("D", "")

        # Set default values for new questions
        if not self.instance.pk:
            self.fields["topics"].initial = []
            self.fields["difficulty"].initial = "medium"

    def clean_text(self):
        """Validate question text is at least 10 characters"""
        text = self.cleaned_data.get("text", "")
        if len(text.strip()) < 10:
            raise ValidationError("Question text must be at least 10 characters long.")
        return text

    def clean_correct_answer(self):
        """Validate correct answer is one of A, B, C, D"""
        answer = self.cleaned_data.get("correct_answer", "")
        if answer not in ["A", "B", "C", "D"]:
            raise ValidationError("Correct answer must be one of: A, B, C, D")
        return answer

    def clean(self):
        """Additional form-wide validation"""
        cleaned_data = super().clean()

        # Ensure all 4 options are filled
        option_a = cleaned_data.get("option_a", "").strip()
        option_b = cleaned_data.get("option_b", "").strip()
        option_c = cleaned_data.get("option_c", "").strip()
        option_d = cleaned_data.get("option_d", "").strip()

        if not all([option_a, option_b, option_c, option_d]):
            raise ValidationError("All 4 options (A, B, C, D) must be filled.")

        return cleaned_data

    def save(self, commit=True):
        """Save question and construct options JSONB from 4 fields"""
        instance = super().save(commit=False)

        # Construct options JSONB dict from 4 separate fields
        instance.options = {
            "A": self.cleaned_data["option_a"].strip(),
            "B": self.cleaned_data["option_b"].strip(),
            "C": self.cleaned_data["option_c"].strip(),
            "D": self.cleaned_data["option_d"].strip(),
        }

        # Auto-generate ID for new questions: Custom_{timestamp}
        if not instance.pk or not instance.id:
            timestamp = datetime.now().strftime("%Y%m%d%H%M%S")
            instance.id = f"Custom_{timestamp}"

        # Ensure topics is not None (database requires array)
        if instance.topics is None:
            instance.topics = []

        # Set source_file to None for manually created questions
        if not instance.source_file:
            instance.source_file = None

        if commit:
            instance.save()

        return instance


class QuestionAdmin(admin.ModelAdmin):
    """Admin interface for Question model"""

    form = QuestionAdminForm

    # List view configuration
    list_display = ("id", "domain", "truncated_text", "difficulty", "created_at")
    list_filter = ("domain", "difficulty")
    search_fields = ("text", "explanation")
    list_per_page = 50
    ordering = ("id",)

    # Detail view configuration
    readonly_fields = ("id", "created_at")
    fieldsets = (
        (
            "Question Info",
            {
                "fields": ("id", "text", "domain", "difficulty"),
                "description": "Basic question information. ID is auto-generated for new questions.",
            },
        ),
        (
            "Options",
            {
                "fields": ("option_a", "option_b", "option_c", "option_d"),
                "description": "Enter the text for each multiple choice option.",
            },
        ),
        (
            "Answer and Explanation",
            {
                "fields": ("correct_answer", "explanation"),
                "description": "Select the correct answer and provide explanation.",
            },
        ),
        (
            "Metadata",
            {
                "fields": ("topics", "source_file", "created_at"),
                "classes": ("collapse",),
                "description": (
                    "Additional metadata. Topics should be JSON array. "
                    "Source file is auto-populated for seeded questions."
                ),
            },
        ),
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

# Customize admin site
admin.site.site_header = "AWS Developer Associate Exam Prep - Admin"
admin.site.site_title = "AWS Exam Admin"
admin.site.index_title = "Question Management"
