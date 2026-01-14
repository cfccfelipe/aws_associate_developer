# 🎓 AWS Developer Associate Exam Study System

A comprehensive learning platform for AWS Developer Associate (DVA-C02) exam preparation with **447 flashcards**, **337 practice questions**, and spaced repetition learning powered by the SM-2 algorithm.

**Architecture**: Hexagonal (Ports & Adapters) with Clean Architecture
**Version**: 2.1
**Tech Stack**: Python 3.12, Django 6.0, PostgreSQL 16, Docker, uv, pytest
**Last Updated**: January 2026

## 📋 Table of Contents

- [Features](#-features)
- [Quick Start](#-quick-start)
- [Architecture](#-architecture)
- [Content Coverage](#-content-coverage)
- [Development](#-development)
- [Testing](#-testing)
- [Project Structure](#-project-structure)

---

## ✨ Features

### 🎴 Spaced Repetition Flashcards (447 Cards)
- **SM-2 Algorithm**: Scientifically proven spaced repetition for optimal retention
- **5 AWS Domains**: Security (115), Development (218), Networking (53), Deployment (21), Troubleshooting (40)
- **Quality Ratings**: Rate cards 0-5 to adjust review intervals dynamically
- **Smart Scheduling**: Cards automatically return at optimal intervals based on performance
- **Progress Tracking**: 4-level progress system (Struggling/Learning/Progressing/Mastered)
- **Study Interface**: Interactive web interface with reveal animation and instant feedback
- **Browse & Search**: Filter by domain, search by keyword, sort by urgency or domain
- **Detailed View**: See individual card statistics, review history, and SM-2 parameters

### 📝 Practice Quizzes (337 Questions)
- **6 Exam Domains**: Development (178), Security (66), Deployment (45), Troubleshooting (46), Storage (1), General (1)
- **Real-time Feedback**: Immediate answer validation with detailed explanations
- **Session Management**: Save progress, pause, resume, or abandon sessions
- **Question Bank**: Curated from AWS Developer Associate exam resources + CloudFluently practice exams
- **Progress Persistence**: All quiz attempts saved to database for analytics

### 📊 Performance Analytics
- **Unified Dashboard**: Consolidated view of flashcard and quiz progress by domain
- **Flashcard Stats**: Total cards, cards due, mastered cards, study streaks
- **Progress Levels**: Visual breakdown of Struggling/Learning/Progressing/Mastered cards
- **Quiz Performance**: Track accuracy by domain with correct/total attempts and percentages
- **Domain-Specific View**: See flashcard progress and quiz performance side-by-side per domain
- **Real-time Updates**: Progress saves immediately on every card rating and quiz answer

### 🏗️ Production-Ready Architecture
- **Hexagonal Architecture**: Clean separation of concerns
- **PostgreSQL 16**: Robust data persistence
- **Docker Compose**: Full containerized stack (web, database, pgAdmin)
- **Type Safety**: Full type hints throughout codebase
- **Testing**: 177 passing tests (39% coverage)
- **Error Handling**: Custom domain exceptions with HTTP mapping

---

## 🚀 Quick Start

### Prerequisites
- Docker and Docker Compose
- Python 3.12+ (for local development)
- PostgreSQL 16 (for local development)

### Running with Docker (Recommended)

```bash
# Clone and start the application
git clone <repository-url>
cd aws_exam

# Start all services (PostgreSQL + Django web app)
make start

# Access the application
# Web App:  http://localhost:8000
# pgAdmin:  http://localhost:5050
#   Email: admin@admin.com
#   Password: admin

# View logs
docker compose logs -f web

# Stop all services
make stop
```

### Initial Setup

```bash
# The database is automatically seeded with all content on first start
# 447 flashcards + 337 questions are ready to use

# To manually reseed the database:
cd src/application && ~/.local/bin/uv run python manage.py seed_all_resources

# Start studying immediately:
# - Flashcards: http://localhost:8000/flashcards/study/
# - Browse:     http://localhost:8000/flashcards/browse/
# - Progress:   http://localhost:8000/flashcards/progress/
# - Quizzes:    http://localhost:8000/quiz/
```

---

## 📚 Content Coverage

### Flashcard Topics (447 Total)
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

### Run Test Suite| Domain | Flashcards | Topics Covered |
|--------|-----------|----------------|
| **Security** | 115 | IAM, Cognito, KMS, Encryption, GuardDuty, Secrets Manager, Security Hub |
| **Development** | 218 | Lambda, DynamoDB, API Gateway, S3, ECS, EKS, EventBridge |
| **Networking** | 53 | VPC, CloudFront, Route 53, Load Balancers, Direct Connect |
| **Deployment** | 21 | CodePipeline, CodeBuild, CodeDeploy, CloudFormation, CDK |
| **Troubleshooting** | 40 | CloudWatch, X-Ray, CloudTrail, Systems Manager |

### Practice Questions (337 Total)

| Domain | Questions | Percentage |
|--------|-----------|------------|
| **Development** | 178 | 53% |
| **Security** | 66 | 20% |
| **Deployment** | 45 | 13% |
| **Troubleshooting** | 46 | 14% |
| **Storage** | 1 | <1% |
| **General** | 1 | <1% |

### Resource Coverage

All content sourced from official AWS documentation and exam resources across:
- **Security**: 118 files (IAM, encryption, compliance)
- **Compute**: 66 files (EC2, Lambda, containers)
- **Networking**: 64 files (VPC, CDN, DNS)
- **Serverless**: 48 files (Lambda, API Gateway, DynamoDB)
- **Observability**: 40 files (CloudWatch, X-Ray, logs)
- **Databases**: 38 files (RDS, DynamoDB, ElastiCache)
- **Storage**: 34 files (S3, EBS, EFS, FSx)
- **CI/CD**: 10 files (CodePipeline, CodeBuild, CodeDeploy)

---

## 🏗️ Architecture

Hexagonal Architecture with Clean Architecture principles:

```
┌─────────────────────────────────────────────────────────────┐
│                      Presentation Layer                      │
│           Django Views (HTML) + Templates                    │
└─────────────────────────────────────────────────────────────┘
                            │
┌─────────────────────────────────────────────────────────────┐
│                    Application Layer                        │
│     Use Case Orchestration (Quiz/Flashcard Services)       │
└─────────────────────────────────────────────────────────────┘
                            │
┌─────────────────────────────────────────────────────────────┐
│                 Domain Layer (Pure Business Logic)          │
│  Entities: Question, FlashCard, Session                     │
│  Services: QuizServiceImpl, FlashcardServiceImpl            │
│  Ports: Repository interfaces                                │
└─────────────────────────────────────────────────────────────┘
                            │
┌─────────────────────────────────────────────────────────────┐
│                  Infrastructure Layer                        │
│  PostgreSQL Repositories + Markdown Parsers                 │
└─────────────────────────────────────────────────────────────┘
```

**Key Benefits:**
- ✅ Core domain has zero external dependencies
- ✅ Easy to swap PostgreSQL for other databases
- ✅ Testable without infrastructure
- ✅ Clear separation of concerns

---

## 🧪 Testing

```bash
# Run all tests (177 passing)
make test

# Run with coverage report
pytest --cov=src --cov-report=html

# Run specific tests
pytest tests/unit/services/test_flashcard_service.py -v
```

### Test Coverage
- **177 tests passing** ✅
- **38% code coverage** (core business logic well-tested)
- Unit tests for services, entities, and business rules
- Integration tests for repository implementations
- Focus on domain logic and critical user paths

---

## 🛠️ Development

### Local Development Setup

```bash
# Install dependencies with uv
~/.local/bin/uv sync

# Run database migrations
cd src/application && ~/.local/bin/uv run python manage.py migrate

# Seed all content (447 flashcards + 253 questions)
cd src/application && ~/.local/bin/uv run python manage.py seed_all_resources

# Start development server
make start

# View logs
docker compose logs -f web
```

### Available Commands

```bash
# Docker operations
make start          # Start all services
make stop           # Stop all services
make restart        # Restart with fresh build
make start-web      # Start only web app
make start-db       # Start only PostgreSQL

# Database operations
make migrate        # Run Django migrations
make seed           # Seed questions only
make db-shell       # Open PostgreSQL shell

# Development
make test           # Run all tests
make format         # Format code with ruff
make lint           # Lint code
```

### Project Structure

```
aws_exam/
├── src/
│   ├── core/                      # Domain layer (business logic)
│   │   ├── domains/              # Entities
│   │   ├── services/             # Business services
│   │   ├── ports/                # Repository interfaces
│   │   └── commons/              # Shared utilities
│   ├── infrastructure/            # External concerns
│   │   ├── adapters/             # Repository implementations
│   │   ├── database/             # DB configuration
│   │   └── parsers/              # Markdown parsers
│   └── application/               # Django web app
│       ├── flashcards/           # Flashcard views
│       ├── quiz/                 # Quiz views
│       └── templates/            # HTML templates
├── resources/                     # Learning content
│   ├── Security/                 # 118 security files
│   ├── Compute/                  # 66 compute files
│   ├── Networking/               # 64 networking files
│   └── ...                       # More topics
├── tests/                        # Test suite
│   ├── unit/                     # Unit tests
│   └── integration/              # Integration tests
├── docker-compose.yml            # Container orchestration
├── Makefile                      # Development commands
└── README.md                     # This file
```

---

## 📖 Usage

### Study Flashcards

1. Navigate to http://localhost:8000/flashcards/
2. View your progress: cards mastered, due today, study days
3. Click "Start Studying"
4. Review cards and rate 0-5 based on recall quality:
   - **0**: No recall (review soon)
   - **1-2**: Barely familiar (review tomorrow)
   - **3**: Correct with effort (good interval)
   - **4-5**: Easy recall (longer interval)
5. SM-2 algorithm automatically schedules next review

### Practice Quizzes

1. Navigate to http://localhost:8000/quiz/
2. Start a quiz session
3. Answer questions with immediate feedback
4. Review explanations for each answer
5. Track your performance by domain

### Monitor Progress

- **Flashcard Dashboard**: `/flashcards/` - See mastery stats
- **Stats Page**: `/stats/` - Overall performance (coming soon)

---

## 🔧 Configuration

### Environment Variables

Create `config_files/.env`:

```bash
# Database
POSTGRES_DB=aws_exam
POSTGRES_USER=postgres
POSTGRES_PASSWORD=postgres
DATABASE_HOST=postgres
DATABASE_PORT=5432

# Django
DJANGO_SECRET_KEY=your-secret-key-here
DJANGO_DEBUG=True
DJANGO_ALLOWED_HOSTS=localhost,127.0.0.1
```

### Database Schema

The application uses PostgreSQL with three main tables:
- `flashcards`: Spaced repetition data (447 cards)
- `questions`: Quiz questions (253 items)
- `quiz_sessions`: User quiz history

---

## 📚 Resources

- [AWS Developer Associate Exam](https://aws.amazon.com/certification/certified-developer-associate/)
- [AWS Documentation](https://docs.aws.amazon.com/)
- [Exam Guide (DVA-C02)](https://d1.awsstatic.com/training-and-certification/docs-dev-associate/AWS-Certified-Developer-Associate_Exam-Guide.pdf)

---

## 🤝 Contributing

1. Write tests first (TDD approach)
2. Follow hexagonal architecture patterns
3. Keep domain logic pure (no external dependencies)
4. Update documentation
5. Run `make test` and `make lint` before committing

---

## 📄 License

This project is for educational purposes.

---

## 🎯 Exam Information

**AWS Certified Developer Associate (DVA-C02)**

- **Duration**: 130 minutes
- **Questions**: 65 (scored) + 15 (unscored)
- **Format**: Multiple choice and multiple response
- **Passing Score**: 720/1000
- **Validity**: 3 years
- **Cost**: $150 USD

**Exam Domains:**
1. **Development** (32%): Lambda, API Gateway, DynamoDB, S3
2. **Security** (26%): IAM, Cognito, KMS, Secrets Manager
3. **Deployment** (24%): CI/CD, CloudFormation, Elastic Beanstalk
4. **Troubleshooting** (18%): CloudWatch, X-Ray, CloudTrail

---

**Built with ❤️ for AWS certification success**### Quick Commands (Make)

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

**Phase 1-3: Quiz System**
✅ **US1: Performance Tracking** - Track overall accuracy, domain stats, identify weak areas
✅ **US2: Quiz Session Management** - Create, answer, complete/abandon sessions
✅ **US3: Topic-Level Analysis** - Identify weak/mastered topics separately
✅ **US4: Progress Trends** - Session history, study streaks, trend visualization

**Phase 4: Flashcard Learning System**
✅ **US1: Seed Flashcards** - Extract concepts from markdown resources (447 cards)
✅ **US2: Spaced Repetition Study** - SM-2 algorithm with quality ratings 0-5
✅ **US3: Browse Interface** - Filter by domain, search, sort, pagination
✅ **US4: Progress Dashboard** - Unified view of flashcard + quiz progress by domain
✅ **US5: Flashcard Details** - Individual card stats and review history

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
