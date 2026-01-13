"""
URL configuration for aws_exam_web project.
"""

from django.conf import settings
from django.conf.urls.static import static
from django.contrib import admin
from django.urls import include, path
from django.views.generic import TemplateView

urlpatterns = [
    path("admin/", admin.site.urls),
    path("", TemplateView.as_view(template_name="home.html"), name="home"),
    path("quiz/", include("quiz.urls")),
    path("flashcards/", include("flashcards.urls")),
    path("stats/", TemplateView.as_view(template_name="stats.html"), name="stats"),
]

# Serve static files in development
if settings.DEBUG:
    urlpatterns += static(settings.STATIC_URL, document_root=settings.STATIC_ROOT)
