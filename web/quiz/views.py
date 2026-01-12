"""Quiz app views"""

import sys
from pathlib import Path

from django.shortcuts import render
from rest_framework import status
from rest_framework.decorators import api_view
from rest_framework.response import Response

# Add parent directory to path to import src modules
sys.path.append(str(Path(__file__).resolve().parent.parent.parent.parent))


@api_view(["GET"])
def quiz_home(request):
    """Quiz home page"""
    return Response(
        {
            "message": "AWS Developer Associate Quiz API",
            "endpoints": {
                "start_quiz": "/api/quiz/start/",
                "get_question": "/api/quiz/question/<id>/",
                "submit_answer": "/api/quiz/submit/",
                "domains": "/api/quiz/domains/",
                "topics": "/api/quiz/topics/",
            },
        }
    )


@api_view(["GET"])
def domains_list(request):
    """Get list of all exam domains"""
    domains = [
        {
            "name": "development",
            "weight": 0.32,
            "label": "Development with AWS Services",
        },
        {"name": "security", "weight": 0.26, "label": "Security"},
        {"name": "deployment", "weight": 0.24, "label": "Deployment"},
        {
            "name": "optimization",
            "weight": 0.18,
            "label": "Troubleshooting and Optimization",
        },
    ]
    return Response(domains)


@api_view(["GET"])
def topics_list(request):
    """Get list of all topics"""
    domain = request.GET.get("domain")

    topics = {
        "development": [
            "lambda",
            "dynamodb",
            "api-gateway",
            "event-driven",
            "s3",
            "kinesis",
        ],
        "security": ["iam", "cognito", "kms", "secrets-manager", "encryption"],
        "deployment": ["cicd", "codepipeline", "cloudformation", "sam", "blue-green"],
        "optimization": ["cloudwatch", "x-ray", "performance", "cost-optimization"],
    }

    if domain:
        return Response(topics.get(domain, []))

    all_topics = []
    for domain_topics in topics.values():
        all_topics.extend(domain_topics)
    return Response(list(set(all_topics)))


@api_view(["POST"])
def start_quiz(request):
    """Start a new quiz session"""
    data = request.data

    count = data.get("count", 20)
    domain = data.get("domain")
    topic = data.get("topic")

    session = {
        "session_id": "session_" + str(hash(str(data))),
        "count": count,
        "domain": domain,
        "topic": topic,
        "current_question": 0,
        "score": 0,
    }

    return Response(session, status=status.HTTP_201_CREATED)


def quiz_web_home(request):
    """Web interface for quiz"""
    return render(
        request,
        "quiz/home.html",
        {
            "title": "AWS Developer Associate Quiz",
        },
    )


def quiz_session(request):
    """Active quiz session"""
    # TODO: Implement quiz session logic
    return render(
        request,
        "quiz/session.html",
        {
            "title": "Quiz Session",
        },
    )


def quiz_results(request, session_id):
    """Quiz results page"""
    # TODO: Load session results
    return render(
        request,
        "quiz/results.html",
        {
            "title": "Quiz Results",
            "session_id": session_id,
        },
    )


@api_view(["GET"])
def get_question(request, question_id):
    """Get a specific question"""
    # TODO: Implement question retrieval
    return Response(
        {
            "question_id": question_id,
            "text": "Sample question text",
            "options": ["Option A", "Option B", "Option C", "Option D"],
        }
    )


@api_view(["POST"])
def submit_answer(request):
    """Submit answer for evaluation"""
    # TODO: Implement answer evaluation
    data = request.data
    return Response(
        {
            "correct": True,
            "explanation": "Sample explanation",
        }
    )
