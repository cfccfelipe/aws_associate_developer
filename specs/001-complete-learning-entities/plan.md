# Implementation Plan: Complete Learning Entity Model for AWS Developer Exam

**Branch**: `001-complete-learning-entities` | **Date**: 2025-01-27 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `/specs/001-complete-learning-entities/spec.md`

**Note**: This template is filled in by the `/speckit.plan` command. See `.specify/templates/commands/plan.md` for the execution workflow.

## Summary

Build a complete learning entity model for AWS Developer Associate exam preparation that tracks question attempts, quiz sessions, flashcards, and learning progress. Primary requirements:
- Track individual question attempts (audit trail + analytics)
- Identify weak areas (< 60% accuracy, >= 3 attempts)
- Implement spaced repetition for flashcards
- Provide session management and statistics
- Seed database from 533 markdown files in resources/Exams/

Technical approach: Clean Architecture + Hexagonal (Ports & Adapters) pattern with PostgreSQL, Django web framework, domain-driven design, and comprehensive test coverage.

## Technical Context

**Language/Version**: Python 3.12
**Primary Dependencies**: Django 6.0.1, PostgreSQL driver (psycopg2-binary 2.9.9), Django REST Framework 3.16.1
**Storage**: PostgreSQL 16-alpine (localhost:5433), database: aws_exam_db
**Testing**: pytest 9.0.2, pytest-django 4.11.1, pytest-cov 7.0.0
**Target Platform**: Linux server (development), web application accessible via localhost:8000
**Project Type**: Web application (backend: Django, database: PostgreSQL)
**Performance Goals**: < 200ms response time for question retrieval, < 500ms for statistics calculation
**Constraints**: Single-user mode (user_id=0 hardcoded), offline-capable seeding from markdown files, Clean Architecture compliance, NO external APIs, NO microservices
**Scale/Scope**: 533 questions from resources/Exams, 8 domain entities, 5 repository patterns, 3 services, 80%+ test coverage

**Simplicity Commitments**:
- Monolithic Django application (no microservices)
- Direct SQL via psycopg2 (no ORM complexity)
- Single database (no read replicas, no caching layer)
- Synchronous operations (no async/message queues)
- Hardcoded business rules as constants (no admin UI for configuration)

**Additional Context**:
- Architecture: Clean Architecture + Hexagonal (Ports & Adapters)
- Layer separation: Domain (src/core/) → Infrastructure (src/infrastructure/) → Application (src/application/)
- Dependency rule: Inner layers never depend on outer layers
- Entity-first design: Domain entities are dataclasses, not ORM models
- Repository mapping: Infrastructure adapts entity fields to database schema
- Background execution: Django runs via make start with logs to /tmp/django.log

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

**Initial Status (Pre-Phase 0)**: ✅ PASS - No constitution file found. Project does not enforce formal constitution gates.

**Post-Phase 1 Re-Evaluation**: ✅ PASS - Architecture compliant with established principles.

**Compliance Review**:
- ✅ **Clean Architecture**: Domain layer has no dependencies on infrastructure/application
- ✅ **Hexagonal Pattern**: Ports (interfaces) separate domain from infrastructure adapters
- ✅ **Test-Driven Development**: Test structure (unit/integration/e2e) defined in research.md
- ✅ **Domain-Driven Design**: 8 entities with clear boundaries and relationships
- ✅ **Dependency Inversion**: Services depend on port interfaces, not concrete implementations
- ✅ **Simplicity First**: No premature abstraction, no unnecessary patterns, no overengineering

**Constitutional Principles Added** (see research.md):
- I. Test-Driven Development (TDD) - MANDATORY
- II. Hexagonal Architecture Integrity - NO framework code in src/core/
- III. Simplicity Over Cleverness - YAGNI principle
- IV. Domain Logic Clarity - Business rules visible and documented
- V. Incremental Delivery - Small, testable increments

**Ambiguities Resolved**:
- ✅ "Support 100+ concurrent sessions" removed - single user, no concurrency needed
- ✅ Performance metrics made concrete: 200ms questions, 500ms stats
- ✅ Testing "comprehensive" → specific: 80%+ coverage with unit/integration/e2e split
- ✅ Made explicit: NO caching, NO async, NO microservices (avoid overengineering)

**Note**: While no formal constitution exists, all design decisions in data-model.md, research.md, and contracts/ follow established patterns without introducing unnecessary complexity.

## Project Structure

### Documentation (this feature)

```text
specs/[###-feature]/
├── plan.md              # This file (/speckit.plan command output)
├── research.md          # Phase 0 output (/speckit.plan command)
├── data-model.md        # Phase 1 output (/speckit.plan command)
├── quickstart.md        # Phase 1 output (/speckit.plan command)
├── contracts/           # Phase 1 output (/speckit.plan command)
└── tasks.md             # Phase 2 output (/speckit.tasks command - NOT created by /speckit.plan)
```

### Source Code (repository root)

```text
src/
├── core/                           # Domain layer (innermost)
│   ├── domains/                    # Domain entities (dataclasses)
│   │   ├── question.py
│   │   ├── question_attempt.py     # NEW - to implement
│   │   ├── flashcard.py
│   │   ├── quiz_session.py
│   │   ├── user_stats.py
│   │   ├── domain_stats.py
│   │   └── topic_stats.py
│   ├── ports/                      # Interfaces (ABC)
│   │   ├── question_repository.py
│   │   ├── question_attempt_repository.py  # NEW - to implement
│   │   ├── flashcard_repository.py
│   │   ├── session_repository.py
│   │   ├── user_stats_repository.py
│   │   ├── quiz_service.py
│   │   ├── stats_service.py
│   │   └── flashcard_service.py
│   ├── services/                   # Business logic implementations
│   │   ├── quiz_service.py
│   │   ├── stats_service.py
│   │   └── flashcard_service.py
│   └── commons/                    # Shared domain concepts
│       ├── constants.py
│       └── enums.py
├── infrastructure/                 # Infrastructure layer (adapters)
│   ├── adapters/
│   │   └── repositories/           # PostgreSQL implementations
│   │       ├── postgres_question_repository.py
│   │       ├── postgres_attempt_repository.py  # NEW - to implement
│   │       ├── postgres_flashcard_repository.py
│   │       ├── postgres_session_repository.py
│   │       └── postgres_user_stats_repository.py
│   ├── database/
│   │   ├── connection.py
│   │   └── session.py
│   ├── config.py                   # Environment variables
│   └── dependencies.py             # DI container
└── application/                    # Application layer (Django)
    └── quiz/
        ├── management/
        │   └── commands/
        │       ├── seed_questions.py  # Existing
        │       └── seed_from_resources.py  # NEW - to implement
        ├── migrations/
        ├── templates/
        ├── views.py
        ├── serializers.py
        ├── urls.py
        └── apps.py

tests/
├── unit/
│   ├── domains/                   # Entity tests
│   ├── services/                  # Service logic tests
│   └── repositories/              # Repository tests (with mocks)
├── integration/
│   ├── repositories/              # Real database tests
│   ├── services/                  # Service integration tests
│   └── end_to_end/               # Full workflow tests
└── fixtures/                      # Test data

resources/                         # Source content for seeding
└── Exams/
    └── Developer-Associate/       # 533 markdown files
        ├── 2.Security/
        ├── 3.Deployment/
        └── *.md
```

**Structure Decision**: Web application with Clean Architecture layering. Backend-only (Django serves both API and HTML templates). Three-layer architecture: Domain (core/) → Infrastructure (infrastructure/) → Application (application/). Resources directory exists for seeding, separate from source code.

**Clarifications**:
- src/core/ MUST be framework-agnostic (no Django/psycopg2 imports allowed)
- Services in src/core/services/ implement business logic using ONLY domain entities and ports
- Repositories in src/infrastructure/ handle database-specific code
- Django views in src/application/ orchestrate services and return HTTP responses
- Constants like 60%, 80% thresholds live in src/core/commons/constants.py with explanatory comments

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

**N/A** - No constitution violations. Project follows established architectural patterns without introducing unnecessary complexity.

## Domain Layer (src/core/) Code Quality Standards

To ensure src/core/ remains clean, testable, and understandable:

### Business Logic Transparency
```python
# Constants with business context
WEAK_AREA_ACCURACY_THRESHOLD = 0.60  # Below 60% indicates learning difficulty
MASTERED_AREA_ACCURACY_THRESHOLD = 0.80  # Above 80% indicates mastery
MIN_ATTEMPTS_FOR_CLASSIFICATION = 3  # Avoid false positives from few attempts
RECENT_ATTEMPTS_WINDOW_DAYS = 30  # Only consider recent learning activity

# Clear method names that describe business intent
def identify_weak_areas(self, user_id: int) -> list[str]:
    """Identify domains where user accuracy < 60% with >= 3 attempts in last 30 days"""

def has_mastered_domain(self, user_id: int, domain: str) -> bool:
    """Check if user has >= 80% accuracy with >= 5 attempts in this domain"""
```

### Method Complexity Limits
- **Maximum 20 lines per method** - Split longer logic into helper functions
- **Maximum 3 parameters** - More indicates need for data structure
- **Maximum 2 nesting levels** - Deep nesting suggests missing abstraction
- **No boolean parameters** - Use separate methods or enums instead

### Error Handling
```python
# Explicit validation with clear error messages
if len(attempts) < MIN_ATTEMPTS_FOR_CLASSIFICATION:
    raise InsufficientDataError(
        f"Need at least {MIN_ATTEMPTS_FOR_CLASSIFICATION} attempts, got {len(attempts)}"
    )

# Guard clauses at method start
def calculate_accuracy(self, attempts: list[QuestionAttempt]) -> float:
    if not attempts:
        return 0.0  # Empty list edge case

    correct = sum(1 for a in attempts if a.is_correct)
    return (correct / len(attempts)) * 100.0
```

### Testing Requirements
- **Every method needs tests** - Including edge cases (empty lists, None values)
- **Test names describe scenarios** - `test_weak_area_requires_minimum_attempts()`
- **Arrange-Act-Assert structure** - Clear test organization
- **No mocking in unit tests** - Test pure logic with real data structures
