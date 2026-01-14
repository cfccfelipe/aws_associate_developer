"""
Flashcard Views - Clean MVC Pattern

Views handle HTTP requests/responses and delegate to services.
Views are thin - they parse requests into DTOs and call services.

MVC Architecture:
- Models: Domain entities (Flashcard, Question, etc.)
- Views: This file - handle HTTP, use DTOs, delegate to services
- Controllers: Application Services - orchestrate business logic
- Templates: flashcards/templates/ - presentation layer
"""

from django.core.paginator import Paginator
from django.shortcuts import redirect, render
from django.views.decorators.http import require_http_methods

from .schemas import BrowseFlashcardsRequest, ReviewCardRequest
from .services import FlashcardApplicationService

# Initialize service (in production, use dependency injection)
flashcard_service = FlashcardApplicationService()


def flashcard_home(request):
    """Flashcard home page with statistics"""
    # Delegate to service
    stats = flashcard_service.get_flashcard_stats()

    context = {
        "title": "Flashcards - Spaced Repetition Study",
        **stats.to_dict(),
    }
    return render(request, "flashcards/home.html", context)


@require_http_methods(["GET", "POST", "HEAD"])
def study_flashcards(request):
    """Study flashcards with spaced repetition (US2)"""
    if request.method == "POST":
        # Parse request → DTO
        try:
            request_dto = ReviewCardRequest.from_request(request)
        except ValueError as e:
            context = {
                "error": str(e),
                "title": "Study Flashcards - Error",
            }
            return render(request, "flashcards/study.html", context)

        try:
            # Delegate to service
            flashcard_service.review_card(request_dto)

            # Redirect to load next card
            return redirect("flashcards:study")

        except Exception as e:
            context = {
                "error": f"Error reviewing card: {e}",
                "title": "Study Flashcards - Error",
            }
            return render(request, "flashcards/study.html", context)

    # GET: Load next due flashcard
    card_dto = flashcard_service.get_next_due_card()

    if not card_dto:
        # No cards due - show completion message
        context = {
            "no_cards": True,
            "title": "Study Flashcards - All Caught Up!",
            "message": "Great work! No flashcards are due for review right now.",
        }
        return render(request, "flashcards/study.html", context)

    # Get total due cards count
    total_due = flashcard_service.get_total_due_cards()

    # Convert DTO to dict and rename keys to match old template expectations
    card_dict = card_dto.to_dict()
    card_dict["id"] = card_dict["card_id"]  # Old template uses {{ card.id }}
    card_dict["category"] = card_dict["domain"]  # Old template uses {{ card.category }}

    context = {
        "card": card_dict,
        "cards_remaining": total_due,
        "title": "Study Flashcards",
    }
    return render(request, "flashcards/study.html", context)


def browse_flashcards(request):
    """Browse all flashcards with filtering, search, and pagination (US3)"""
    # Parse request → DTO
    request_dto = BrowseFlashcardsRequest.from_request(request)

    # Delegate to service
    response_dto = flashcard_service.browse_flashcards(request_dto)

    # Paginate results (20 per page)
    flashcards_dict_list = [card.to_dict() for card in response_dto.flashcards]
    paginator = Paginator(flashcards_dict_list, response_dto.per_page)
    page_obj = paginator.get_page(response_dto.page)

    context = {
        "page_obj": page_obj,
        "domains": response_dto.domains,
        "current_domain": request_dto.domain or "",
        "current_search": request_dto.search or "",
        "current_sort": request_dto.sort_by,
        "title": "Browse Flashcards",
    }
    return render(request, "flashcards/browse.html", context)


def flashcard_detail(request, card_id):
    """View detailed information about a specific flashcard (US3)"""
    # Delegate to service
    card_dto = flashcard_service.get_flashcard_by_id(card_id)

    if not card_dto:
        context = {"error": "Flashcard not found", "title": "Error"}
        return render(request, "flashcards/detail.html", context, status=404)

    context = {
        "card": card_dto.to_dict(),
        "title": f"Flashcard: {card_dto.domain}",
    }
    return render(request, "flashcards/detail.html", context)


def progress_dashboard(request):
    """Display learning progress and statistics (US4)"""
    # Delegate to service
    progress_data = flashcard_service.get_progress_dashboard()

    context = {
        "title": "Learning Progress",
        **progress_data.to_dict(),
    }
    return render(request, "flashcards/progress.html", context)
