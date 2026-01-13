# AWS Exam Learning System - API Documentation

## Overview

The AWS Exam Learning System provides a RESTful API for managing quiz sessions, tracking performance, and studying with spaced repetition flashcards. All API endpoints return JSON responses and follow consistent error handling patterns.

## Base URL

```
http://localhost:8000/quiz/api/
```

## Authentication

Currently, the API supports both authenticated and anonymous users. For authenticated requests, use Django session authentication. Anonymous requests default to `user_id=0`.

## Error Handling

All endpoints use consistent error responses with the following format:

```json
{
  "error": {
    "type": "ValidationError",
    "message": "Validation failed for field 'count': Cannot exceed 100 questions per session",
    "details": {
      "field": "count",
      "invalid_value": 150
    }
  }
}
```

### HTTP Status Codes

- `200 OK` - Request successful
- `400 Bad Request` - Validation error (ValidationError)
- `404 Not Found` - Entity not found (EntityNotFoundError)
- `409 Conflict` - Invalid state or insufficient data (InvalidStateError, InsufficientDataError, DuplicateEntityError)
- `500 Internal Server Error` - Server error (RepositoryError, ConfigurationError)

---

## User Story 1: Performance Tracking

### Get Overall Statistics

**Endpoint:** `GET /api/stats/`

Get comprehensive performance statistics for the authenticated user.

**Response:**
```json
{
  "user_id": 1,
  "overall_accuracy": 0.75,
  "total_attempts": 150,
  "total_correct": 112,
  "domains": {
    "Lambda": {"attempts": 50, "correct": 40, "accuracy": 0.80},
    "DynamoDB": {"attempts": 40, "correct": 28, "accuracy": 0.70}
  },
  "topics": {
    "Lambda Layers": {"attempts": 15, "correct": 12, "accuracy": 0.80}
  },
  "study_streak_days": 7
}
```

### Get Weak Areas

**Endpoint:** `GET /api/stats/weak-areas/`

Identify domains and topics where the user needs improvement.

**Query Parameters:**
- `threshold` (float, optional) - Accuracy threshold, default: 0.60 (60%)
- `min_attempts` (int, optional) - Minimum attempts required, default: 3

**Example Request:**
```
GET /api/stats/weak-areas/?threshold=0.70&min_attempts=5
```

**Response:**
```json
{
  "user_id": 1,
  "threshold": 0.70,
  "min_attempts": 5,
  "weak_areas": [
    {
      "type": "domain",
      "name": "DynamoDB",
      "accuracy": 0.65,
      "attempts": 40,
      "correct": 26,
      "recommendation": "Focus on DynamoDB fundamentals"
    },
    {
      "type": "topic",
      "name": "Global Tables",
      "domain": "DynamoDB",
      "accuracy": 0.50,
      "attempts": 10,
      "correct": 5,
      "recommendation": "Review Global Tables concepts"
    }
  ],
  "count": 2
}
```

### Get Mastered Areas

**Endpoint:** `GET /api/stats/mastered-areas/`

Identify domains and topics the user has mastered.

**Query Parameters:**
- `threshold` (float, optional) - Accuracy threshold, default: 0.80 (80%)
- `min_attempts` (int, optional) - Minimum attempts required, default: 5

**Example Request:**
```
GET /api/stats/mastered-areas/?threshold=0.85&min_attempts=10
```

**Response:**
```json
{
  "user_id": 1,
  "threshold": 0.85,
  "min_attempts": 10,
  "mastered_areas": [
    {
      "type": "domain",
      "name": "Lambda",
      "accuracy": 0.90,
      "attempts": 50,
      "correct": 45
    },
    {
      "type": "topic",
      "name": "Lambda Layers",
      "domain": "Lambda",
      "accuracy": 0.92,
      "attempts": 15,
      "correct": 14
    }
  ],
  "count": 2
}
```

---

## User Story 2: Spaced Repetition Flashcards

### Get Due Flashcards

**Endpoint:** `GET /api/flashcards/`

Retrieve flashcards that are due for review using SM-2 spaced repetition algorithm.

**Query Parameters:**
- `domain` (string, optional) - Filter by domain
- `limit` (int, optional) - Maximum cards to return, default: 20

**Example Request:**
```
GET /api/flashcards/?domain=Lambda&limit=10
```

**Response:**
```json
{
  "domain": "Lambda",
  "limit": 10,
  "count": 5,
  "cards": [
    {
      "id": "card-123",
      "category": "Lambda",
      "front": "What is a Lambda layer?",
      "back": "A distribution mechanism for libraries, custom runtimes, and dependencies...",
      "interval_days": 6,
      "repetitions": 2,
      "ease_factor": 2.5,
      "next_review": "2026-01-15T10:30:00",
      "last_reviewed": "2026-01-09T10:30:00",
      "review_count": 5
    }
  ]
}
```

### Review Flashcard

**Endpoint:** `POST /api/flashcards/{card_id}/review/`

Record a flashcard review and update the SM-2 schedule.

**Request Body:**
```json
{
  "quality": 4
}
```

**Quality Scale:**
- `0` - Complete blackout
- `1` - Incorrect, but familiar
- `2` - Incorrect, but easy to recall
- `3` - Correct with significant effort
- `4` - Correct with hesitation
- `5` - Perfect response

**Response:**
```json
{
  "card": {
    "id": "card-123",
    "category": "Lambda",
    "front": "What is a Lambda layer?",
    "back": "A distribution mechanism...",
    "interval_days": 15,
    "repetitions": 3,
    "ease_factor": 2.5,
    "next_review": "2026-01-27T14:30:00",
    "last_reviewed": "2026-01-12T14:30:00",
    "review_count": 6
  },
  "message": "Review recorded with quality 4"
}
```

**Error Responses:**
- `400 Bad Request` - Invalid quality value (must be 0-5)
- `404 Not Found` - Flashcard not found

---

## User Story 3: Quiz Session Management

### Submit Answer

**Endpoint:** `POST /api/sessions/{session_id}/answer/`

Submit an answer for a question in an active quiz session.

**Request Body:**
```json
{
  "question_id": "q-456",
  "answer_given": "B",
  "time_spent_seconds": 45.5
}
```

**Response:**
```json
{
  "result": {
    "is_correct": true,
    "correct_answer": "B",
    "explanation": "Lambda functions can access resources in a VPC...",
    "domain": "Lambda",
    "topics": ["VPC Integration", "Networking"]
  },
  "message": "Answer submitted successfully"
}
```

**Error Responses:**
- `400 Bad Request` - Invalid answer format (must be A, B, C, or D)
- `404 Not Found` - Session or question not found
- `409 Conflict` - Question already answered or session completed

### Complete Session

**Endpoint:** `POST /api/sessions/{session_id}/complete/`

Mark a quiz session as completed and get final results.

**Response:**
```json
{
  "result": {
    "session_id": "sess-789",
    "status": "completed",
    "domain": "Lambda",
    "topics": ["VPC Integration", "Event Sources"],
    "difficulty": "medium",
    "total_questions": 20,
    "correct_answers": 16,
    "score_percentage": 80.0,
    "start_time": "2026-01-12T10:00:00",
    "end_time": "2026-01-12T10:25:00"
  },
  "message": "Session completed successfully"
}
```

### Abandon Session

**Endpoint:** `POST /api/sessions/{session_id}/abandon/`

Abandon a quiz session before completion (quit early).

**Response:**
```json
{
  "result": {
    "session_id": "sess-789",
    "status": "abandoned",
    "domain": "Lambda",
    "total_questions": 20,
    "questions_attempted": 12,
    "correct_answers": 9,
    "score_percentage": 75.0,
    "start_time": "2026-01-12T10:00:00",
    "end_time": "2026-01-12T10:15:00"
  },
  "message": "Session abandoned"
}
```

---

## User Story 4: Topic-Level Analysis

### Get Weak Topics

**Endpoint:** `GET /api/stats/topics/weak/`

Get only topics (not domains) where the user needs improvement.

**Query Parameters:**
- `threshold` (float, optional) - Accuracy threshold, default: 0.70 (70%)
- `min_attempts` (int, optional) - Minimum attempts required, default: 5

**Example Request:**
```
GET /api/stats/topics/weak/?threshold=0.70&min_attempts=5
```

**Response:**
```json
{
  "user_id": 1,
  "threshold": 0.70,
  "min_attempts": 5,
  "weak_topics": [
    {
      "type": "topic",
      "name": "Global Tables",
      "domain": "DynamoDB",
      "accuracy": 0.50,
      "attempts": 10,
      "correct": 5,
      "recommendation": "Review Global Tables replication"
    }
  ],
  "count": 1
}
```

### Get Mastered Topics

**Endpoint:** `GET /api/stats/topics/mastered/`

Get only topics (not domains) the user has mastered.

**Query Parameters:**
- `threshold` (float, optional) - Accuracy threshold, default: 0.85 (85%)
- `min_attempts` (int, optional) - Minimum attempts required, default: 10

**Example Request:**
```
GET /api/stats/topics/mastered/?threshold=0.85&min_attempts=10
```

**Response:**
```json
{
  "user_id": 1,
  "threshold": 0.85,
  "min_attempts": 10,
  "mastered_topics": [
    {
      "type": "topic",
      "name": "Lambda Layers",
      "domain": "Lambda",
      "accuracy": 0.92,
      "attempts": 15,
      "correct": 14
    }
  ],
  "count": 1
}
```

---

## User Story 5: Session History & Progress Trends

### Get Session History

**Endpoint:** `GET /api/stats/history/`

Get user's quiz session history with current study streak.

**Query Parameters:**
- `limit` (int, optional) - Maximum sessions to return, default: 50

**Example Request:**
```
GET /api/stats/history/?limit=20
```

**Response:**
```json
{
  "user_id": 1,
  "study_streak_days": 7,
  "total_sessions": 45,
  "sessions": [
    {
      "session_id": "sess-789",
      "date": "2026-01-12T10:00:00",
      "domain": "Lambda",
      "total_questions": 20,
      "correct_answers": 16,
      "accuracy": 0.80
    },
    {
      "session_id": "sess-788",
      "date": "2026-01-11T14:30:00",
      "domain": "DynamoDB",
      "total_questions": 15,
      "correct_answers": 12,
      "accuracy": 0.80
    }
  ]
}
```

### Get Progress Trends

**Endpoint:** `GET /api/stats/trends/`

Get progress trend data for visualization showing performance over time.

**Query Parameters:**
- `domain` (string, optional) - Filter by domain
- `limit` (int, optional) - Maximum data points, default: 30

**Example Request:**
```
GET /api/stats/trends/?domain=Lambda&limit=10
```

**Response:**
```json
{
  "user_id": 1,
  "domain_filter": "Lambda",
  "data_points": 10,
  "trend": [
    {
      "session_id": "sess-780",
      "date": "2026-01-05T10:00:00",
      "domain": "Lambda",
      "total_questions": 20,
      "correct_answers": 14,
      "accuracy": 0.70
    },
    {
      "session_id": "sess-789",
      "date": "2026-01-12T10:00:00",
      "domain": "Lambda",
      "total_questions": 20,
      "correct_answers": 16,
      "accuracy": 0.80
    }
  ]
}
```

---

## Legacy/Utility Endpoints

### Get Topics for Domain

**Endpoint:** `GET /api/topics/`

Get available topics for a specific domain.

**Query Parameters:**
- `domain` (string, required) - Domain name

**Example Request:**
```
GET /api/topics/?domain=Lambda
```

**Response:**
```json
{
  "topics": [
    "VPC Integration",
    "Event Sources",
    "Lambda Layers",
    "Performance Optimization"
  ]
}
```

### Get User Statistics (Legacy)

**Endpoint:** `GET /api/statistics/`

Get dashboard statistics for the authenticated user.

**Response:**
```json
{
  "overall_accuracy": 0.75,
  "total_attempts": 150,
  "domains": { ... },
  "topics": { ... },
  "study_streak_days": 7
}
```

---

## Rate Limiting

Currently, no rate limiting is enforced. This may be added in future versions.

## Versioning

The API is currently unversioned. Breaking changes will be communicated with deprecation notices.

## Support

For questions or issues, please refer to the main [README.md](../README.md) or open an issue on the project repository.
