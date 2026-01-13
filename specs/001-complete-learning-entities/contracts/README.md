# API Contracts

This directory contains API contract definitions for the AWS Developer Exam Learning System.

## Files

- **rest-api.yaml**: OpenAPI 3.0 specification for REST endpoints
- **schemas.yaml**: Reusable JSON schemas for request/response bodies
- **README.md**: This file

## Usage

These contracts define the interface between the frontend (Django templates) and backend (Django views/services). They serve as:

1. **Documentation**: Clear API structure for developers
2. **Validation**: Reference for request/response validation
3. **Testing**: Basis for integration/API tests
4. **Contract Testing**: Ensure backwards compatibility

## Tools

- **Validation**: Use [swagger-cli](https://www.npmjs.com/package/swagger-cli) to validate OpenAPI spec
- **Preview**: Use [Swagger UI](https://swagger.io/tools/swagger-ui/) or [Redoc](https://github.com/Redocly/redoc) for visualization
- **Code Generation**: Not needed (Django already implements endpoints)

## Endpoints Overview

| Endpoint | Method | Purpose |
|----------|--------|---------|
| /api/questions | GET | List questions (with filters) |
| /api/questions/{id} | GET | Get single question |
| /api/sessions | POST | Start new quiz session |
| /api/sessions/{id} | GET | Get session details |
| /api/sessions/{id}/answer | POST | Submit answer for current question |
| /api/sessions/{id}/complete | POST | Complete quiz session |
| /api/sessions/{id}/abandon | POST | Abandon quiz session |
| /api/stats | GET | Get user statistics |
| /api/stats/weak-areas | GET | Get weak domains/topics |
| /api/stats/mastered-areas | GET | Get mastered domains/topics |
| /api/flashcards | GET | List due flashcards |
| /api/flashcards/{id} | GET | Get single flashcard |
| /api/flashcards/{id}/review | POST | Submit flashcard review |
