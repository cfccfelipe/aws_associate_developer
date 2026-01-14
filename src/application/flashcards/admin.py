"""Flashcard admin configuration"""

from django.contrib import admin

from .models import Flashcard


@admin.register(Flashcard)
class FlashcardAdmin(admin.ModelAdmin):
    """Admin interface for managing flashcards"""

    list_display = ["card_id", "domain", "front_preview", "review_count", "next_review"]
    list_filter = ["domain", "review_count"]
    search_fields = ["front", "back", "domain"]
    ordering = ["-next_review"]
    readonly_fields = ["created_at", "updated_at"]

    fieldsets = (
        (
            "Card Content",
            {
                "fields": ("card_id", "front", "back", "domain", "topics"),
            },
        ),
        (
            "Learning Progress",
            {
                "fields": (
                    "ease_factor",
                    "interval_days",
                    "review_count",
                    "repetitions",
                    "last_reviewed",
                    "next_review",
                ),
            },
        ),
        (
            "Metadata",
            {
                "fields": ("created_at", "updated_at"),
            },
        ),
    )

    def front_preview(self, obj):
        """Show preview of front text"""
        return obj.front[:80] + "..." if len(obj.front) > 80 else obj.front

    front_preview.short_description = "Question Preview"
