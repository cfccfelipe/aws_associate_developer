# Quickstart Guide: AWS Developer Exam Learning System

## Overview

This guide helps new developers get started with the AWS Developer Associate exam preparation system. The application uses Clean Architecture with Django, PostgreSQL, and domain-driven design.

## Prerequisites

- Python 3.12+
- Docker and Docker Compose (for PostgreSQL)
- UV package manager (for Python dependencies)
- Git
- 4GB+ RAM
- Linux/macOS (Windows via WSL)

## Quick Setup (5 minutes)

### 1. Clone and Enter Directory

```bash
cd /home/fortune/aws_exam
```

### 2. Install Dependencies

```bash
# UV package manager handles dependencies from pyproject.toml
uv sync
```

### 3. Start PostgreSQL Database

```bash
make docker-up
```

This starts PostgreSQL 16-alpine on `localhost:5433`.

### 4. Initialize Database Schema

```bash
make migrations
make migrate
```

### 5. Seed Questions from Resources

```bash
# Seed all questions from resources/Exams/Developer-Associate/ directory
make seed

# Or use the Django management command directly:
cd src/application
python manage.py seed_from_resources

# Clear existing questions before seeding (fresh start):
make seed-clear
# or
python manage.py seed_from_resources --clear

# Dry run (preview without saving to database):
python manage.py seed_from_resources --dry-run

# Seed only specific domain:
python manage.py seed_from_resources --domain security
python manage.py seed_from_resources --domain development
```

**What happens during seeding:**
1. Walks `resources/Exams/Developer-Associate/` directory recursively
2. Discovers all `.md` (markdown) files across all subdirectories
3. Parses questions using the infrastructure `QuestionParser`
4. Extracts domain from directory structure (e.g., `1.Development` → `Development`)
5. Saves questions to PostgreSQL database with unique IDs
6. Displays statistics by domain and total count

**Expected output:**
```
======================================================================
Seeding Questions from Resources
======================================================================

📁 Resources directory: /home/fortune/aws_exam/resources/Exams/Developer-Associate
🗄️  Database: PostgreSQL

📖 Discovering markdown files...
   Found 53 markdown files

   Processing: 1.Development/lambda.md
   Domain: Development
   ✓ Parsed 15 questions

   Processing: 2.Security/iam.md
   Domain: Security
   ✓ Parsed 12 questions

   ... (continues for all files)

📊 Parsing Summary:
   Files processed: 53
   Files skipped: 0
   Total questions parsed: 500+

💾 Saving questions to database...

✓ Saved 500+ questions

📊 Question Statistics:
--------------------------------------------------
  Development                         150 questions
  Security                            130 questions
  Deployment                          120 questions
  Troubleshooting and Optimization     100 questions
--------------------------------------------------
  Total                               500 questions

✅ Successfully seeded 500+ questions!

💡 Next steps:
   • Start a quiz: python manage.py start_quiz
   • View questions: Visit http://localhost:8000/quiz/
   • Run tests: make test
======================================================================
```

### 6. Start Application

```bash
make start
```

Application runs at: **http://localhost:8000**
View logs: `tail -f /tmp/django.log`

### 7. Verify Setup

```bash
# Check database
make db-shell

# Inside psql:
\dt                          # List tables
SELECT COUNT(*) FROM questions;  # Should return ~533
\q                          # Exit
```

Visit http://localhost:8000 in browser - you should see the quiz interface.

---

## Project Structure

```
aws_exam/
├── src/
│   ├── core/                          # Domain layer (business logic)
│   │   ├── domains/                   # Entities (dataclasses)
│   │   │   ├── question.py
│   │   │   ├── question_attempt.py
│   │   │   ├── flashcard.py
│   │   │   ├── quiz_session.py
│   │   │   └── user_stats.py
│   │   ├── ports/                     # Interfaces (ABC)
│   │   │   ├── *_repository.py
│   │   │   └── *_service.py
│   │   ├── services/                  # Business logic implementations
│   │   └── commons/                   # Shared domain concepts
│   ├── infrastructure/                # Infrastructure layer (adapters)
│   │   ├── adapters/repositories/     # PostgreSQL implementations
│   │   ├── database/                  # DB connection management
│   │   ├── config.py                  # Environment variables
│   │   └── dependencies.py            # Dependency injection container
│   └── application/                   # Application layer (Django)
│       └── quiz/
│           ├── views.py               # HTTP handlers
│           ├── serializers.py         # JSON serialization
│           ├── urls.py                # URL routing
│           ├── templates/             # HTML templates
│           └── management/commands/   # CLI commands
├── tests/
│   ├── unit/                          # Entity & service tests
│   ├── integration/                   # Repository tests (real DB)
│   └── fixtures/                      # Test data
├── resources/
│   └── Exams/Developer-Associate/     # 533 markdown question files
├── specs/
│   └── 001-complete-learning-entities/ # Feature specification
├── Makefile                           # Common commands
└── pyproject.toml                     # Python dependencies
```

---

## Common Tasks

### Run Tests

```bash
# All tests
make test

# Unit tests only (fast)
pytest tests/unit/

# Integration tests (requires DB)
pytest tests/integration/

# With coverage report
pytest --cov=src --cov-report=html
```

### Database Management

```bash
# Connect to database
make db-shell

# Reset database (WARNING: deletes all data)
make db-reset

# Create migration after model changes
make migrations

# Apply migrations
make migrate
```

### Development Workflow

```bash
# Start everything (DB + Django)
make start

# Stop application
make stop

# View logs
tail -f /tmp/django.log

# Lint code
make lint

# Format code
make format
```

### Seed Data

```bash
# Primary method: Seed questions from resources/ directory
# This walks all markdown files in resources/Exams/Developer-Associate/
make seed

# Alternative: Use Django management command directly
cd src/application
python manage.py seed_from_resources

# Advanced seeding options:
python manage.py seed_from_resources --clear      # Clear database before seeding
python manage.py seed_from_resources --dry-run    # Preview without saving
python manage.py seed_from_resources --domain security  # Seed only one domain

# Legacy method (uses config-based DOMAINS):
python manage.py load_questions

# Verify seeding worked:
make db-shell
# Inside psql:
SELECT domain, COUNT(*) FROM questions GROUP BY domain;
```

**Seeding Process:**
- Discovers all `.md` files in `resources/Exams/Developer-Associate/`
- Parses questions using `QuestionParser` from infrastructure layer
- Extracts domain from directory structure (e.g., `1.Development`, `2.Security`)
- Saves to database with unique IDs (format: `domain_number`)
- Handles errors gracefully, reports statistics

**Directory Structure Expected:**
```
resources/Exams/Developer-Associate/
├── 1.Development/
│   ├── lambda.md
│   ├── stepfunctions.md
│   └── ...
├── 2.Security/
│   ├── iam.md
│   ├── kms.md
│   └── Auth and Authorization/
│       └── cognito.md
├── 3.Deployment/
│   └── CICD/
│       └── codepipeline.md
└── 4.Troubleshooting and Optimization/
    └── cloudwatch.md
```

---

## Architecture Concepts

### Clean Architecture Layers

**Domain Layer** (`src/core/`):
- **Entities**: Business objects (Question, FlashCard, QuizSession)
- **Ports**: Interfaces defining contracts (ABC classes)
- **Services**: Business logic implementations
- **No dependencies** on infrastructure or application layers

**Infrastructure Layer** (`src/infrastructure/`):
- **Repositories**: PostgreSQL implementations of port interfaces
- **Database**: Connection and session management
- **Config**: Environment variable loading
- **Adapts** domain entities to database schema

**Application Layer** (`src/application/`):
- **Django Views**: HTTP request handlers
- **Serializers**: Entity → JSON conversion
- **Templates**: HTML rendering
- **Commands**: CLI tools (seeding, migrations)

**Dependency Rule**: Inner layers never depend on outer layers.

```
Application (Django) → Infrastructure (PostgreSQL) → Domain (Entities)
       ↓                        ↓                          ↑
   depends on              depends on                 no dependencies
```

### Repository Pattern

Repositories abstract data persistence:

```python
# Domain defines interface
class QuestionRepositoryPort(ABC):
    @abstractmethod
    def get_by_id(self, question_id: str) -> Question | None:
        pass

# Infrastructure implements interface
class PostgreSQLQuestionRepository(QuestionRepositoryPort):
    def get_by_id(self, question_id: str) -> Question | None:
        # PostgreSQL-specific implementation
        ...
```

**Benefits**:
- Domain layer testable without database
- Easy to swap database (PostgreSQL → MongoDB)
- Clear separation of concerns

### Entity Mapping

Entities define business fields, repositories map to database schema:

**Entity** (domain/question.py):
```python
@dataclass
class Question:
    id: str
    question_text: str  # NOT "text"
    topic: str | None   # NOT "topics"
    # ... other fields
```

**Repository** (infrastructure/adapters/repositories/postgres_question_repository.py):
```python
def _row_to_entity(self, row) -> Question:
    return Question(
        id=row[0],
        question_text=row[2],  # Maps to "question_text" column in DB
        topic=row[7],          # Maps to "topic" column in DB
        # ...
    )
```

---

## API Endpoints

See [contracts/rest-api.yaml](./specs/001-complete-learning-entities/contracts/rest-api.yaml) for full API specification.

### Key Endpoints

| Endpoint | Method | Purpose |
|----------|--------|---------|
| `/api/questions` | GET | List questions (with filters) |
| `/api/sessions` | POST | Start new quiz session |
| `/api/sessions/{id}/answer` | POST | Submit answer |
| `/api/sessions/{id}/complete` | POST | Complete session |
| `/api/stats` | GET | Get user statistics |
| `/api/stats/weak-areas` | GET | Get weak domains/topics |
| `/api/flashcards` | GET | Get due flashcards |
| `/api/flashcards/{id}/review` | POST | Review flashcard |

**Example**: Start quiz session
```bash
curl -X POST http://localhost:8000/api/sessions \
  -H "Content-Type: application/json" \
  -d '{"total_questions": 10, "domain": "Lambda", "difficulty": "medium"}'
```

---

## Development Guidelines

### Adding a New Entity

1. **Create Entity** in `src/core/domains/`:
   ```python
   @dataclass
   class MyEntity:
       id: str
       field1: str
       # ... fields
   ```

2. **Create Repository Port** in `src/core/ports/`:
   ```python
   class MyEntityRepositoryPort(ABC):
       @abstractmethod
       def get_by_id(self, id: str) -> MyEntity | None:
           pass
   ```

3. **Implement Repository** in `src/infrastructure/adapters/repositories/`:
   ```python
   class PostgreSQLMyEntityRepository(MyEntityRepositoryPort):
       def get_by_id(self, id: str) -> MyEntity | None:
           # Implementation
   ```

4. **Register in DI Container** (`src/infrastructure/dependencies.py`):
   ```python
   def get_my_entity_repository() -> MyEntityRepositoryPort:
       return PostgreSQLMyEntityRepository(get_db_session())
   ```

5. **Create Migration**:
   ```bash
   make migrations
   make migrate
   ```

6. **Write Tests** in `tests/unit/domains/` and `tests/integration/repositories/`

### Testing Best Practices

- **Unit Tests**: Test entities and services without database
- **Integration Tests**: Test repositories with real PostgreSQL
- **Use Fixtures**: Reuse test data in `tests/fixtures/`
- **Test-Driven Development**: Write tests before implementation

**Example Unit Test**:
```python
def test_question_matches_domain():
    question = Question(domain="Lambda", ...)

    assert question.matches_domain("Lambda") is True
    assert question.matches_domain("DynamoDB") is False
```

**Example Integration Test**:
```python
@pytest.fixture
def question_repo(db_session):
    return PostgreSQLQuestionRepository(db_session)

def test_get_by_id(question_repo):
    question = Question(id="test_001", ...)
    question_repo.create(question)

    retrieved = question_repo.get_by_id("test_001")

    assert retrieved is not None
    assert retrieved.id == "test_001"
```

---

## Troubleshooting

### Application Won't Start

**Problem**: `make start` fails or Django errors
```bash
# Check if database is running
docker ps | grep postgres

# Check logs
tail -f /tmp/django.log

# Verify migrations applied
make migrate
```

### Database Connection Issues

**Problem**: `psycopg2.OperationalError: could not connect`
```bash
# Check PostgreSQL container
docker ps

# Restart PostgreSQL
make docker-down
make docker-up

# Verify connection
make db-shell
```

### Tests Failing

**Problem**: Integration tests fail
```bash
# Create test database
pytest tests/integration/ -v

# Check conftest.py for test DB setup
cat tests/conftest.py
```

### No Questions After Seeding

**Problem**: `SELECT COUNT(*) FROM questions;` returns 0
```bash
# Re-run seed command with verbose output
python src/application/manage.py seed_from_resources --verbosity 2

# Check resources/ directory exists
ls resources/Exams/Developer-Associate/
```

---

## Next Steps

1. **Read Feature Spec**: [specs/001-complete-learning-entities/spec.md](./specs/001-complete-learning-entities/spec.md)
2. **Review Data Model**: [specs/001-complete-learning-entities/data-model.md](./specs/001-complete-learning-entities/data-model.md)
3. **Explore API Contracts**: [specs/001-complete-learning-entities/contracts/rest-api.yaml](./specs/001-complete-learning-entities/contracts/rest-api.yaml)
4. **Read Research**: [specs/001-complete-learning-entities/research.md](./specs/001-complete-learning-entities/research.md)
5. **Browse Source**: Start with `src/core/domains/question.py`

---

## Resources

- **Django Documentation**: https://docs.djangoproject.com/
- **Clean Architecture**: https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html
- **PostgreSQL Docs**: https://www.postgresql.org/docs/
- **pytest Documentation**: https://docs.pytest.org/
- **AWS Developer Associate**: https://aws.amazon.com/certification/certified-developer-associate/

## Support

- **Issues**: Open GitHub issue
- **Questions**: Check existing documentation first
- **Contributing**: Follow development guidelines above

---

**Last Updated**: 2025-01-27
**Version**: 1.0.0
