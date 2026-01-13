# Phase 0: Research & Best Practices

## Overview

This document captures research findings and best practices for implementing a comprehensive learning entity model for AWS Developer Associate exam preparation. It addresses spaced repetition algorithms, learning analytics, database seeding strategies, and testing patterns.

## Constitutional Principles (NON-NEGOTIABLE)

### I. Test-Driven Development (TDD)
**MANDATE**: Write tests BEFORE implementation. No production code without failing test first.

**Rules**:
- RED: Write a failing test that defines desired behavior
- GREEN: Write minimal code to make test pass
- REFACTOR: Improve code while keeping tests green
- NO EXCEPTIONS: Every entity method, service function, repository operation must have tests

**Enforcement**: CI/CD must fail if test coverage < 80%

---

### II. Hexagonal Architecture Integrity
**MANDATE**: Domain layer (src/core/) MUST be framework-agnostic and free of infrastructure concerns.

**Rules**:
- Domain entities: Pure Python dataclasses, no ORM annotations
- Ports (interfaces): Abstract base classes only, no concrete implementations
- Services: Depend only on ports, never on adapters
- NO Django, NO psycopg2, NO external libraries in src/core/

**Enforcement**: Import analysis tool rejects any infrastructure imports in core/

---

### III. Simplicity Over Cleverness
**MANDATE**: Choose the simplest solution that solves the problem. YAGNI (You Aren't Gonna Need It).

**Rules**:
- Single-user mode: No multi-tenancy until required
- Flat file parsing: No LLM/ML for structured markdown
- Direct SQL: No ORM complexity in repositories
- Inline logic: No separate strategy/factory patterns unless proven necessary

**Reject**:
- Microservices (monolith is sufficient)
- Event sourcing (direct updates are fine)
- CQRS (single database model is enough)
- Complex caching layers (database is fast enough)

---

### IV. Domain Logic Clarity in src/core/
**MANDATE**: Domain layer code must be readable by non-programmers with domain knowledge.

**Rules**:
- Method names describe business actions: `calculate_weak_areas()`, not `process_stats()`
- Business rules visible: Thresholds like 60%, 80% must be named constants with comments
- No clever algorithms: Comment WHY, not just WHAT
- Single Responsibility: Each service method does ONE thing

**Example**:
```python
# BAD - Unclear what this does
def proc(u, d): return sum(x.c for x in self.repo.get(u, d)) / len(...)

# GOOD - Business logic is obvious
WEAK_AREA_THRESHOLD = 0.60  # Below 60% accuracy indicates weakness
MIN_ATTEMPTS_FOR_ANALYSIS = 3  # Avoid false positives from single answers

def calculate_weak_areas(self, user_id: int, domain: str) -> bool:
    """Determine if user struggles with this domain based on attempt history"""
    attempts = self.attempt_repo.get_by_domain(user_id, domain)

    if len(attempts) < MIN_ATTEMPTS_FOR_ANALYSIS:
        return False  # Not enough data

    accuracy = sum(1 for a in attempts if a.is_correct) / len(attempts)
    return accuracy < WEAK_AREA_THRESHOLD
```

---

### V. Incremental Delivery
**MANDATE**: Deliver working features in small, testable increments. No "big bang" implementations.

**Phases**:
1. Core entities + repositories (testable CRUD)
2. Basic services (one method at a time)
3. API endpoints (one route at a time)
4. Advanced features (weak areas, spaced repetition)

**Each phase must**:
- Have passing tests
- Be demonstrable to users
- Be deployable (even if incomplete)

---

### VI. Type Safety & Static Analysis (Pylance)
**MANDATE**: All code must pass Pylance strict type checking with zero errors.

**Rules**:
- Type hints required for all function signatures (args + return types)
- Use `Any` from typing module, never lowercase `any`
- Generic types properly specified: `dict[str, Any]`, `list[int]`
- Add `# type: ignore[...]` with specific reason only when unavoidable
- Pylance `typeCheckingMode` set to `"strict"` in VS Code settings

**Enforcement**:
- `make lint` must include Pylance checks
- CI/CD fails on Pylance errors
- VS Code shows errors in real-time

**Example**:
```python
# BAD - No type hints, using lowercase 'any'
def get_stats(user):
    return {"total": 10, "data": any}

# GOOD - Proper type hints with Any from typing
from typing import Any

def get_stats(user_id: int) -> dict[str, Any]:
    return {"total": 10, "data": []}
```

---

## 1. Spaced Repetition Algorithms

### Decision: SM-2 Algorithm (SuperMemo 2)

**What it is**: A simple yet effective algorithm for calculating optimal review intervals based on recall quality.

**Core Formula**:
```
EF' = EF + (0.1 - (5-q) * (0.08 + (5-q) * 0.02))

Where:
- EF = Ease Factor (difficulty multiplier, starts at 2.5)
- q = quality of recall (0-5 scale)
- EF' = new Ease Factor

Intervals:
- I(1) = 1 day (first repetition)
- I(2) = 6 days (second repetition)
- I(n) = I(n-1) * EF (subsequent repetitions)
```

**Implementation in FlashCard entity**:
```python
@dataclass
class FlashCard:
    ease_factor: float = 2.5  # Initial ease (2.0 - 4.0 range)
    interval_days: int = 0     # Days until next review
    repetitions: int = 0       # Number of successful reviews

    def review(self, quality: int) -> None:
        """
        Update card based on review quality (0-5):
        - 0-2: Fail (reset to beginning)
        - 3-5: Pass (increase interval)
        """
        if quality < 3:
            self.repetitions = 0
            self.interval_days = 1
        else:
            if self.repetitions == 0:
                self.interval_days = 1
            elif self.repetitions == 1:
                self.interval_days = 6
            else:
                self.interval_days = round(self.interval_days * self.ease_factor)

            self.repetitions += 1

        # Update ease factor
        self.ease_factor = max(1.3, self.ease_factor + (0.1 - (5 - quality) * (0.08 + (5 - quality) * 0.02)))
```

**Rationale**:
- Proven algorithm used by Anki (most popular SRS)
- Simple to implement (no machine learning required)
- Effective for long-term retention
- Well-documented with decades of research

**Alternatives Considered**:
- **SM-5/SM-8**: Too complex for initial implementation, marginal gains
- **Leitner System**: Less sophisticated, fixed intervals don't adapt to individual learning
- **Custom algorithm**: Would require A/B testing and user data, premature optimization

**References**:
- SuperMemo algorithm: https://www.supermemo.com/en/archives1990-2015/english/ol/sm2
- Anki manual: https://docs.ankiweb.net/deck-options.html

---

## 2. Learning Analytics & Progress Tracking

### Decision: Threshold-Based Area Classification

**Weak Areas** (domains/topics needing focus):
- Accuracy < 60%
- Minimum 3 attempts (avoid false positives from single wrong answer)
- Last attempt within 30 days (exclude stale data)

**Mastered Areas** (domains/topics already learned):
- Accuracy >= 80%
- Minimum 5 attempts (ensure statistical significance)
- Recent accuracy (last 10 attempts) >= 75% (confirm retained knowledge)

**Struggling Areas** (more severe than weak):
- Accuracy < 40%
- Minimum 5 attempts
- No improvement over last 5 attempts

**Implementation in StatsServicePort**:
```python
@abstractmethod
def get_weak_areas(self, user_id: int, limit: int = 5) -> list[dict]:
    """
    Returns: [
        {
            "domain": "Lambda",
            "topic": "Event Sources",
            "accuracy": 45.0,
            "attempts": 8,
            "last_attempt_date": "2025-01-20"
        },
        ...
    ]
    """
    pass

@abstractmethod
def get_mastered_areas(self, user_id: int, limit: int = 10) -> list[dict]:
    """Similar to weak_areas but accuracy >= 80%, attempts >= 5"""
    pass
```

**Rationale**:
- Simple thresholds easy to understand for users
- Minimum attempt counts prevent misleading statistics
- Recency filters ensure relevance

**Alternatives Considered**:
- **Machine learning classification**: Overkill for single-user application
- **Fixed difficulty ratings**: Doesn't adapt to individual progress
- **Time-based tracking only**: Ignores actual performance

---

## 3. Database Seeding from Markdown Files

### Decision: Parse-On-Demand with Caching

**Strategy**: Parse markdown files incrementally during seed command, extract structured data, cache parsing results.

**Markdown Structure in resources/Exams/Developer-Associate/**:
```markdown
22. TechBank Solutions is implementing...

A. Option A description
B. Option B description
C. Option C description
D. Option D description

Answer
Correct Answer: A

✔ A is correct: Explanation...
✖ B: Why wrong...
```

**Parser Implementation**:
```python
# src/application/quiz/management/commands/seed_from_resources.py

import re
from pathlib import Path
from src.core.domains import Question

class ResourceParser:
    def parse_question_file(self, file_path: Path) -> list[Question]:
        """Parse single markdown file, return Question entities"""
        content = file_path.read_text()

        # Extract domain/topic from file path
        # resources/Exams/Developer-Associate/2.Security/Encryption/KMS.md
        parts = file_path.parts
        domain = parts[-2] if len(parts) >= 2 else "General"
        topic = file_path.stem  # Filename without extension

        questions = []
        # Split on question numbers (e.g., "22. ", "23. ")
        question_blocks = re.split(r'\n\d+\.\s+', content)

        for block in question_blocks:
            if not block.strip():
                continue

            # Extract components
            question_text = self._extract_question_text(block)
            options = self._extract_options(block)
            correct_answer = self._extract_correct_answer(block)
            explanation = self._extract_explanation(block)

            if question_text and options and correct_answer:
                question = Question(
                    id=f"{domain.lower()}_{topic.lower()}_{len(questions)}",
                    domain=domain,
                    question_text=question_text,
                    options=options,
                    correct_answer=correct_answer,
                    explanation=explanation,
                    difficulty="medium",  # Default, can be adjusted
                    topic=topic,
                    tags=[domain, topic]
                )
                questions.append(question)

        return questions
```

**Seeding Command**:
```bash
python manage.py seed_from_resources --path resources/Exams/Developer-Associate
```

**Rationale**:
- Files already well-structured and organized
- Domain/topic extractable from directory structure
- Incremental parsing supports partial seeding
- No external dependencies required

**Alternatives Considered**:
- **Manual data entry**: 533 files = impractical
- **LLM-based parsing**: Expensive, unnecessary for structured content
- **Pre-compiled database**: Loses traceability to source files

**Database Performance**:
- Bulk insert using psycopg2 `executemany()`: ~1000 questions in < 2 seconds
- Transaction batching: Insert in chunks of 100 questions
- Index creation after seeding (not before) for faster inserts

---

## 4. Test-Driven Development Patterns

### Decision: Test Pyramid with Domain Focus

**Test Distribution**:
- **70% Unit Tests**: Domain entities, services, value objects
- **20% Integration Tests**: Repository implementations, database interactions
- **10% End-to-End Tests**: Full workflows (quiz session, flashcard review)

**Unit Test Structure** (tests/unit/domains/):
```python
# tests/unit/domains/test_question_attempt.py

import pytest
from src.core.domains import QuestionAttempt

class TestQuestionAttempt:
    def test_create_attempt_with_defaults(self):
        attempt = QuestionAttempt(
            attempt_id="test_001",
            question_id="q_001",
            user_id=0,
            answer_given="A",
            is_correct=True,
            domain="Lambda",
            topic="Event Sources"
        )

        assert attempt.accuracy == 100.0
        assert attempt.timestamp is not None

    def test_accuracy_property(self):
        correct = QuestionAttempt(..., is_correct=True)
        incorrect = QuestionAttempt(..., is_correct=False)

        assert correct.accuracy == 100.0
        assert incorrect.accuracy == 0.0

    def test_matches_domain(self):
        attempt = QuestionAttempt(..., domain="Lambda")

        assert attempt.matches_domain("Lambda") is True
        assert attempt.matches_domain("DynamoDB") is False
```

**Integration Test Structure** (tests/integration/repositories/):
```python
# tests/integration/repositories/test_postgres_attempt_repository.py

import pytest
from src.infrastructure.adapters.repositories import PostgreSQLQuestionAttemptRepository

@pytest.fixture
def db_session():
    """Provide test database session"""
    # Setup test DB connection
    ...
    yield session
    # Teardown

@pytest.fixture
def attempt_repo(db_session):
    return PostgreSQLQuestionAttemptRepository(db_session)

class TestPostgreSQLQuestionAttemptRepository:
    def test_record_attempt(self, attempt_repo):
        attempt = QuestionAttempt(...)

        result = attempt_repo.record_attempt(attempt)

        assert result.attempt_id == attempt.attempt_id

        # Verify in database
        retrieved = attempt_repo.get_by_id(attempt.attempt_id)
        assert retrieved is not None
        assert retrieved.question_id == attempt.question_id

    def test_get_accuracy_by_domain(self, attempt_repo):
        # Insert test data
        attempts = [
            QuestionAttempt(..., domain="Lambda", is_correct=True),
            QuestionAttempt(..., domain="Lambda", is_correct=False),
            QuestionAttempt(..., domain="DynamoDB", is_correct=True),
        ]
        for a in attempts:
            attempt_repo.record_attempt(a)

        # Test
        accuracy = attempt_repo.get_accuracy_by_domain(user_id=0)

        assert "Lambda" in accuracy
        assert accuracy["Lambda"]["accuracy"] == 50.0
        assert accuracy["Lambda"]["total"] == 2
```

**Test Database Setup**:
```python
# conftest.py

import pytest
import psycopg2
from src.infrastructure.database.connection import DatabaseConnection

@pytest.fixture(scope="session")
def test_db():
    """Create test database once per session"""
    conn = psycopg2.connect(
        host="localhost",
        port=5433,
        database="postgres",
        user="aws_exam_user",
        password="postgres"
    )
    conn.autocommit = True
    cursor = conn.cursor()

    # Create test database
    cursor.execute("DROP DATABASE IF EXISTS aws_exam_test")
    cursor.execute("CREATE DATABASE aws_exam_test")

    cursor.close()
    conn.close()

    yield "aws_exam_test"

    # Cleanup
    conn = psycopg2.connect(...)
    cursor = conn.cursor()
    cursor.execute("DROP DATABASE aws_exam_test")
```

**Rationale**:
- Domain tests are fast, comprehensive, and framework-independent
- Integration tests verify database mappings work correctly
- E2E tests ensure user flows function end-to-end
- Test database isolation prevents pollution

**Alternatives Considered**:
- **100% integration tests**: Too slow, hard to debug
- **Mocking database in all tests**: Doesn't catch SQL errors or schema issues
- **Manual testing only**: Not sustainable for regression

---

## 5. Transaction Management & Error Handling

### Decision: Context Manager Pattern with Explicit Transactions

**Repository Pattern**:
```python
# src/infrastructure/adapters/repositories/base.py

from contextlib import contextmanager

class BaseRepository:
    def __init__(self, session):
        self.session = session

    @contextmanager
    def transaction(self):
        """Context manager for explicit transaction control"""
        try:
            yield
            self.session.commit()
        except Exception as e:
            self.session.rollback()
            raise RepositoryError(f"Transaction failed: {e}") from e

# Usage in service
class QuizService:
    def complete_session(self, session_id: str) -> QuizSession:
        with self.session_repo.transaction():
            session = self.session_repo.get_by_id(session_id)
            session.status = "completed"
            session.end_time = datetime.now()

            # Record all attempts
            for answer in session.answers:
                attempt = self._create_attempt(session, answer)
                self.attempt_repo.record_attempt(attempt)

            # Update stats
            self.stats_service.update_stats(session.user_id, session)

            return self.session_repo.update(session)
```

**Error Handling Strategy**:
```python
# src/core/commons/exceptions.py

class DomainError(Exception):
    """Base exception for domain errors"""
    pass

class EntityNotFoundError(DomainError):
    """Entity does not exist"""
    pass

class ValidationError(DomainError):
    """Entity validation failed"""
    pass

class RepositoryError(Exception):
    """Base exception for repository errors"""
    pass

# In repositories
def get_by_id(self, entity_id: str) -> Question | None:
    try:
        result = self.session.execute(query, {"id": entity_id})
        row = result.fetchone()
        return self._row_to_entity(row) if row else None
    except psycopg2.Error as e:
        raise RepositoryError(f"Failed to fetch question {entity_id}") from e
```

**Rationale**:
- Explicit transactions prevent partial updates
- Context managers ensure cleanup on errors
- Custom exceptions provide clear error types
- Repositories handle infrastructure errors, domain handles business errors

---

## 6. Performance Optimizations

### Database Indexing Strategy

**Indexes to Create**:
```sql
-- question_attempts table
CREATE INDEX idx_attempts_user_id ON question_attempts(user_id);
CREATE INDEX idx_attempts_question_id ON question_attempts(question_id);
CREATE INDEX idx_attempts_domain ON question_attempts(domain);
CREATE INDEX idx_attempts_timestamp ON question_attempts(timestamp DESC);
CREATE INDEX idx_attempts_user_domain ON question_attempts(user_id, domain);

-- Composite index for weak areas query
CREATE INDEX idx_attempts_analytics ON question_attempts(user_id, domain, topic, is_correct, timestamp DESC);

-- flashcards table
CREATE INDEX idx_flashcards_next_review ON flashcards(next_review_date);
CREATE INDEX idx_flashcards_category ON flashcards(domain);
```

**Query Optimization**:
- Use `EXPLAIN ANALYZE` to verify index usage
- Limit result sets with `LIMIT` clauses
- Use `COUNT(*)` for existence checks instead of fetching rows
- Batch inserts with `executemany()` for seeding

**Caching Strategy**:
- Cache question list by domain (invalidate on seed)
- Cache user stats (invalidate on attempt recording)
- Use Django's cache framework with Redis (future enhancement)

---

## Summary of Decisions

| Area | Decision | Rationale |
|------|----------|-----------|
| **Spaced Repetition** | SM-2 Algorithm | Simple, proven, used by Anki |
| **Weak Areas** | < 60% accuracy, >= 3 attempts | Balance false positives/negatives |
| **Mastered Areas** | >= 80% accuracy, >= 5 attempts | Ensure statistical significance |
| **Database Seeding** | Parse-on-demand from markdown | Leverages existing structure |
| **Testing** | 70% unit, 20% integration, 10% E2E | Focus on domain logic |
| **Transactions** | Context manager with explicit control | Prevent partial updates |
| **Error Handling** | Custom exception hierarchy | Clear error types |
| **Performance** | Strategic indexing + query optimization | Handle 1000+ questions efficiently |

## Anti-Patterns to Avoid (Overengineering)

### 1. ❌ Premature Abstraction
**DON'T**: Create generic `BaseEntity`, `BaseService`, `BaseRepository` classes "for future flexibility"
**DO**: Create concrete implementations first, extract common patterns only when you see 3+ duplications

### 2. ❌ Excessive Layering
**DON'T**: Add DTOs, ViewModels, Mappers between every layer
**DO**: Entities serve as data carriers across layers (serializers only at API boundary)

### 3. ❌ Design Patterns Showcase
**DON'T**: Implement Strategy, Factory, Builder, Observer "because they're best practices"
**DO**: Use patterns only when they solve actual complexity problems

### 4. ❌ Distributed System Complexity
**DON'T**: Plan for event buses, message queues, eventual consistency
**DO**: Direct database transactions are sufficient for single-user application

### 5. ❌ Configuration Overload
**DON'T**: Make everything configurable via environment variables, feature flags, admin panels
**DO**: Hardcode business rules (60%, 80% thresholds) as constants with comments

### 6. ❌ Clever Optimizations
**DON'T**: Implement caching, connection pooling, read replicas on day one
**DO**: Measure actual performance first, optimize only proven bottlenecks

## Code Review Checklist for src/core/

Before merging ANY code in src/core/, verify:

- [ ] **No framework imports**: No Django, psycopg2, Flask, requests, etc.
- [ ] **Tests exist**: Every method has at least one test (TDD principle)
- [ ] **Business rules visible**: Magic numbers replaced with named constants
- [ ] **Methods under 20 lines**: Long methods split into smaller functions
- [ ] **Clear naming**: `calculate_accuracy()` not `calc()`, `is_weak_area()` not `check()`
- [ ] **Type hints present**: All parameters and return types annotated
- [ ] **Docstrings exist**: Every class and public method documented
- [ ] **Single responsibility**: Each method does ONE thing
- [ ] **No clever tricks**: Code reads like English, not mathematical notation
- [ ] **Error cases handled**: None checks, empty list handling, validation

## Next Steps (Phase 1)

1. ✅ Research complete - all NEEDS CLARIFICATION resolved
2. ✅ Constitutional principles established
3. → Generate data-model.md with entity relationships
4. → Create API contracts in /contracts/
5. → Write quickstart.md for developer onboarding
6. → Update agent context with new technologies/patterns
7. → Re-evaluate constitution compliance
