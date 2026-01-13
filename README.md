# 🎓 AWS Developer Associate Exam Study System

An interactive learning system for AWS Developer Associate (DVA-C02) exam preparation, featuring practice quizzes, mock exams, spaced repetition flashcards, and comprehensive performance tracking.

**Architecture**: Hexagonal (Ports & Adapters) with Clean Architecture
**Version**: 2.0
**Tech Stack**: Python 3.12, Django 6.0, PostgreSQL, uv, pytest

## 📋 Table of Contents

- [Features](#-features)
- [Quick Start](#-quick-start)
- [Architecture](#-architecture)
- [API Documentation](#-api-documentation)
- [Documentation](#-documentation)
- [Development](#-development)
- [Testing](#-testing)
- [Project Structure](#-project-structure)

---

## ✨ Features

### 📝 Interactive Quiz System
- Practice quizzes by specific domains or mixed topics
- Real-time answer validation with detailed explanations
- Session management (pause, resume, abandon)
- Immediate feedback for active learning

### 📊 Performance Analytics
- **Overall Statistics**: Track accuracy, attempts, and study streaks
- **Domain Analysis**: Identify strong and weak domains
- **Topic-Level Insights**: Drill down to specific topic performance
- **Progress Trends**: Visualize improvement over time
- **Weak Area Detection**: Automatically identify areas needing focus (< 70% accuracy)
- **Mastery Tracking**: Celebrate topics you've mastered (> 85% accuracy)

### 🗂️ Spaced Repetition Flashcards
- **SM-2 Algorithm**: Scientifically proven for optimal retention
- **Intelligent Scheduling**: Reviews based on your performance
- **Quality Ratings**: 0-5 scale affects review intervals
- **Automatic Due Cards**: System prompts you when cards need review

### 🎯 Study Streak & History
- Track consecutive study days
- Session history with performance metrics
- 50+ session retention for trend analysis

### 🔒 Robust Error Handling
- Custom domain exceptions with clear error messages
- Comprehensive input validation
- HTTP status code mapping (404, 400, 409, 500)
- Detailed error logging for debugging

---

## 🏗️ Architecture

This project follows **Hexagonal Architecture** (Ports and Adapters) with **Clean Architecture** principles:

```
┌─────────────────────────────────────────────────────────────┐
│                      Presentation Layer                      │
│  ┌──────────────────┐              ┌────────────────────┐  │
│  │   Django Views   │              │   REST API (JSON)  │  │
│  │  (HTML/Templates)│              │    /api/* routes   │  │
│  └──────────────────┘              └────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                            │
┌─────────────────────────────────────────────────────────────┐
│                    Application Layer                        │
│  ┌──────────────────────────────────────────────────────┐  │
│  │  Application Services (Use Case Orchestration)      │  │
│  │  - QuizApplicationService                            │  │
│  │  - QuizStatisticsService                             │  │
│  │  - FlashcardApplicationService                       │  │
│  └──────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                            │
┌─────────────────────────────────────────────────────────────┐
│                      Domain Layer (Core)                     │
│  ┌─────────────┐  ┌──────────────┐  ┌──────────────────┐  │
│  │  Entities   │  │   Services   │  │   Exceptions     │  │
│  │  - Question │  │  - QuizSvc   │  │  - Validation    │  │
│  │  - Session  │  │  - StatsSvc  │  │  - NotFound      │  │
│  │  - FlashCard│  │  - Flashcard │  │  - InvalidState  │  │
│  │  - Attempt  │  │              │  │                  │  │
│  └─────────────┘  └──────────────┘  └──────────────────┘  │
│                                                              │
│  ┌──────────────────────────────────────────────────────┐  │
│  │  Ports (Interfaces)                                   │  │
│  │  - QuestionRepositoryPort                             │  │
│  │  - SessionRepositoryPort                              │  │
│  │  - FlashcardRepositoryPort                            │  │
│  │  - QuizServicePort, StatsServicePort, FlashcardSvc   │  │
│  └──────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                            │
┌─────────────────────────────────────────────────────────────┐
│                  Infrastructure Layer                        │
│  ┌────────────────────┐    ┌──────────────────────────┐    │
│  │  PostgreSQL        │    │  JSON/File Storage      │    │
│  │  Repositories      │    │  (Legacy/Dev)           │    │
│  │  - Django ORM      │    │  - JSON repositories    │    │
│  └────────────────────┘    └──────────────────────────┘    │
│                                                              │
│  ┌────────────────────┐    ┌──────────────────────────┐    │
│  │  Parsers           │    │  Exception Middleware    │    │
│  │  - Question Parser │    │  - HTTP Error Mapping    │    │
│  │  - Markdown        │    │  - Logging               │    │
│  └────────────────────┘    └──────────────────────────┘    │
└─────────────────────────────────────────────────────────────┘
```

### Key Architectural Principles

**1. Dependency Inversion**
- Core domain depends on NO external libraries
- All dependencies point inward toward domain
- Infrastructure depends on domain abstractions (ports)

**2. Separation of Concerns**
- **Domain Layer**: Pure business logic, entities, and ports
- **Application Layer**: Use case orchestration, DTOs
- **Infrastructure Layer**: Database, file I/O, external services
- **Presentation Layer**: HTTP, JSON serialization, templates

**3. Testability**
- Core business logic tested without database
- Services tested with mock repositories
- 91+ unit tests covering core functionality
- Integration tests for database operations

**4. Flexibility**
- Easy to swap PostgreSQL for DynamoDB
- Can add GraphQL API alongside REST
- Support multiple presentation layers (CLI, Web, Mobile API)

### Error Handling Architecture

```
View/API → Middleware → Service → Domain Logic
                ↓
         Exception Handler
                ↓
        HTTP Response (JSON)
            {
              "error": {
                "type": "ValidationError",
                "message": "...",
                "details": {...}
              }
            }
```

**Custom Exceptions:**
- `EntityNotFoundError` → 404
- `ValidationError` → 400
- `InsufficientDataError` → 409
- `InvalidStateError` → 409
- `RepositoryError` → 500
- `ConfigurationError` → 500

---

## 📚 Documentation

- **[API Documentation](docs/API.md)** - Complete REST API reference
- **[Project Constitution](docs/PROJECT_CONSTITUTION.md)** - Principles and standards
- **[Hexagonal Architecture](docs/HEXAGONAL_ARCHITECTURE.md)** - Architecture patterns
- **[Getting Started](docs/GETTING_STARTED.md)** - Detailed setup guide
- **[Quick Start Guide](specs/001-complete-learning-entities/quickstart.md)** - Development quickstart

---

## 🎬 Demo

Want to see the system in action? Run the interactive demo script:

```bash
# Start the server first
make start

# In another terminal, run the demo
python3 demo.py
```

The demo showcases all 5 user stories:
1. **Performance Tracking** - Overall stats, weak/mastered areas
2. **Spaced Repetition** - SM-2 flashcard scheduling
3. **Quiz Sessions** - Answer submission, completion
4. **Topic Analysis** - Topic-level performance insights
5. **Progress Trends** - History, streaks, trend visualization

Plus a bonus demonstration of error handling and input validation!

---

## 🧪 Testing

### Run Test Suite

```bash
# Run all tests
make test

# Run with coverage
make coverage

# Run specific test file
pytest tests/unit/services/test_quiz_service.py -v

# Run tests by marker
pytest -m "not slow" -v
```

### Test Structure

```
tests/
├── unit/                    # Unit tests (91 tests)
│   ├── commons/            # Exception tests
│   ├── services/           # Service logic tests
│   └── middleware/         # Middleware tests
├── integration/            # Database integration tests
└── fixtures/               # Test data
```

### Coverage Goals

- **Overall**: 80%+ coverage
- **Core Services**: 90%+ coverage
- **Current**: ~31% (infrastructure not fully tested)

---

## 🛠️ Development

### Project Setup

1. **Create virtual environment:**
   ```bash
   uv venv
   source .venv/bin/activate
   ```

2. **Install dev dependencies:**
   ```bash
   uv pip install -r requirements.txt
   uv pip install pytest pytest-cov pytest-django ruff
   ```

3. **Configure environment:**
   ```bash
   cp .env.example .env
   # Edit .env with your settings
   ```

### Code Quality

```bash
# Format code
make format

# Lint code
make lint

# Type check
make typecheck

# Run all quality checks
make quality
```

### Database Management

```bash
# Create new migration
python src/application/manage.py makemigrations

# Apply migrations
make migrate

# Access Django shell
python src/application/manage.py shell

# Access database shell
make db-shell
```

### Adding New Features

1. **Write tests first** (TDD)
2. **Implement in core domain** (no external dependencies)
3. **Add repository/adapter** (infrastructure)
4. **Create application service** (use case orchestration)
5. **Add API endpoint** (presentation layer)
6. **Update documentation**

---

## 🚀 Quick Start

### Prerequisites

- **Python 3.12+** - Modern Python with latest features
- **PostgreSQL 14+** - Database for production
- **uv** - Fast Python package manager (recommended)
- **Make** - For convenient commands (optional)

### Installation

1. **Clone and navigate to project:**
   ```bash
   cd /home/fortune/aws_exam
   ```

2. **Install uv (if not installed):**
   ```bash
   curl -LsSf https://astral.sh/uv/install.sh | sh
   ```

3. **Install dependencies:**
   ```bash
   uv pip install -r requirements.txt
   ```

4. **Set up database:**
   ```bash
   # Start PostgreSQL (if using Docker)
   make db

   # Or configure connection in settings
   # Edit src/application/aws_exam_web/settings.py
   ```

5. **Run migrations:**
   ```bash
   make migrate
   ```

6. **Seed sample data:**
   ```bash
   make seed
   ```

7. **Start the server:**
   ```bash
   make start
   # Server runs at http://localhost:8000
   ```

### Quick Commands (Make)

```bash
make help          # Show all available commands
make start         # Start Django dev server
make test          # Run test suite
make coverage      # Generate coverage report
make lint          # Run code quality checks
make migrate       # Run database migrations
make seed          # Load sample questions
```

### Verify Installation

```bash
# Check API is running
curl http://localhost:8000/quiz/api/stats/

# Should return JSON with statistics
```

---

## 🔗 API Documentation

Full API documentation available at: **[docs/API.md](docs/API.md)**

### Quick API Overview

**Performance Tracking:**
- `GET /api/stats/` - Overall statistics
- `GET /api/stats/weak-areas/` - Areas needing improvement
- `GET /api/stats/mastered-areas/` - Mastered topics

**Flashcards (Spaced Repetition):**
- `GET /api/flashcards/` - Get due cards
- `POST /api/flashcards/{id}/review/` - Record review

**Quiz Sessions:**
- `POST /api/sessions/{id}/answer/` - Submit answer
- `POST /api/sessions/{id}/complete/` - Complete session
- `POST /api/sessions/{id}/abandon/` - Abandon session

**Progress Tracking:**
- `GET /api/stats/history/` - Session history
- `GET /api/stats/trends/` - Progress trends

### Example API Call

```bash
# Get weak areas
curl "http://localhost:8000/quiz/api/stats/weak-areas/?threshold=0.70&min_attempts=5"

# Response
{
  "weak_areas": [
    {
      "type": "topic",
      "name": "DynamoDB Global Tables",
      "accuracy": 0.55,
      "attempts": 10,
      "recommendation": "Review replication patterns"
    }
  ],
  "count": 1
}
```

---

##  Project Structure

```
aws_exam/
├── README.md                           # This file
├── requirements.txt                    # Python dependencies
├── Makefile                           # Convenient commands
├── pyproject.toml                     # Python project config
│
├── docs/                              # Documentation
│   ├── API.md                         # API reference
│   ├── PROJECT_CONSTITUTION.md        # Principles
│   └── HEXAGONAL_ARCHITECTURE.md      # Architecture guide
│
├── specs/                             # Feature specifications
│   └── 001-complete-learning-entities/
│       ├── plan.md                    # Technical plan
│       ├── tasks.md                   # Task breakdown
│       ├── contracts/                 # API contracts
│       └── quickstart.md              # Development guide
│
├── src/
│   ├── core/                          # Domain Layer (Pure Python)
│   │   ├── commons/                   # Shared utilities
│   │   │   ├── constants.py           # Business constants
│   │   │   ├── enums.py               # Domain enums
│   │   │   └── exceptions.py          # Custom exceptions (8 types)
│   │   │
│   │   ├── domains/                   # Domain entities
│   │   │   ├── question.py            # Question entity
│   │   │   ├── session.py             # Quiz session entity
│   │   │   ├── question_attempt.py    # Attempt entity
│   │   │   ├── flashcard.py           # Flashcard entity
│   │   │   └── stats.py               # Statistics entity
│   │   │
│   │   ├── ports/                     # Interfaces (Dependency Inversion)
│   │   │   ├── question_repository.py
│   │   │   ├── session_repository.py
│   │   │   ├── flashcard_repository.py
│   │   │   ├── quiz_service.py
│   │   │   ├── stats_service.py
│   │   │   └── flashcard_service.py
│   │   │
│   │   └── services/                  # Domain services (Business Logic)
│   │       ├── quiz_service_impl.py   # Quiz management
│   │       ├── stats_service_impl.py  # Performance analytics
│   │       └── flashcard_service_impl.py  # Spaced repetition
│   │
│   ├── infrastructure/                # Infrastructure Layer
│   │   ├── database/
│   │   │   └── database_session_manager.py
│   │   ├── adapters/
│   │   │   └── repositories/          # Repository implementations
│   │   │       ├── postgres_attempt_repository.py
│   │   │       ├── postgres_flashcard_repository.py
│   │   │       ├── postgres_session_repository.py
│   │   │       └── postgres_user_stats_repository.py
│   │   ├── parsers/
│   │   │   └── question_parser.py     # Markdown parser
│   │   └── dependencies.py            # DI container
│   │
│   └── application/                   # Application Layer (Django)
│       ├── manage.py                  # Django CLI
│       ├── aws_exam_web/
│       │   ├── settings.py            # Django settings
│       │   ├── urls.py                # URL routing
│       │   └── wsgi.py                # WSGI config
│       │
│       ├── quiz/                      # Quiz application
│       │   ├── views.py               # 20 API endpoints
│       │   ├── urls.py                # URL patterns
│       │   ├── middleware.py          # Exception handling
│       │   ├── schemas.py             # DTOs
│       │   ├── services.py            # Application services
│       │   ├── management/
│       │   │   └── commands/
│       │   │       └── seed_from_resources.py  # Data seeding
│       │   └── templates/             # HTML templates
│       │
│       └── flashcards/                # Flashcard application
│           └── views.py
│
├── tests/                             # Test suite
│   ├── unit/                          # Unit tests (91 tests)
│   │   ├── commons/                   # Exception tests (23)
│   │   ├── services/                  # Service tests (76)
│   │   │   ├── test_quiz_service.py
│   │   │   ├── test_stats_service_*.py
│   │   │   └── test_flashcard_service.py
│   │   └── middleware/                # Middleware tests (15)
│   │       └── test_exception_middleware.py
│   └── integration/                   # Integration tests
│
└── resources/                         # Study materials
    ├── AWS Architecture.md
    ├── AWS Global Infrastructure.md
    ├── Compute/                       # Domain-organized content
    ├── Databases/
    ├── Networking/
    ├── Security/
    └── Exams/
        └── Developer-Associate/
            └── ... question files ...
```

### Key Files

- **`src/core/commons/exceptions.py`** - 8 custom exceptions
- **`src/core/services/*_service_impl.py`** - Core business logic
- **`src/application/quiz/middleware.py`** - Exception → HTTP mapping
- **`src/application/quiz/views.py`** - 20 REST API endpoints
- **`docs/API.md`** - Complete API documentation

---

## 🎯 System Capabilities

### User Stories Implemented

✅ **US1: Performance Tracking** - Track overall accuracy, domain stats, identify weak areas
✅ **US2: Spaced Repetition** - SM-2 flashcard system with automatic scheduling
✅ **US3: Quiz Session Management** - Create, answer, complete/abandon sessions
✅ **US4: Topic-Level Analysis** - Identify weak/mastered topics separately
✅ **US5: Progress Trends** - Session history, study streaks, trend visualization

### Technical Features

- **91 Unit Tests** - Comprehensive test coverage
- **Custom Exception Framework** - 8 domain exceptions with HTTP mapping
- **Input Validation** - Robust parameter validation across all services
- **Error Handling Middleware** - Automatic exception → JSON error conversion
- **Clean Architecture** - Framework-independent core domain
- **RESTful API** - 20 documented endpoints

---

## 🤝 Contributing

This is a learning project. Contributions welcome:

1. Fork the repository
2. Create feature branch (`git checkout -b feature/amazing-feature`)
3. Write tests first (TDD)
4. Implement feature following architecture patterns
5. Ensure tests pass (`make test`)
6. Run code quality checks (`make quality`)
7. Submit pull request

---

## 📄 License

This project is for educational purposes.

---

## 🙏 Acknowledgments

- AWS Documentation and Exam Guides
- Clean Architecture principles by Robert C. Martin
- Hexagonal Architecture (Ports and Adapters) by Alistair Cockburn
- SM-2 Spaced Repetition Algorithm by Piotr Wozniak

---

## 📞 Support

For issues or questions:
- Check [API Documentation](docs/API.md)
- Review [Architecture Guide](docs/HEXAGONAL_ARCHITECTURE.md)
- See [Quickstart Guide](specs/001-complete-learning-entities/quickstart.md)

---

**Built with ❤️ for AWS exam preparation**
