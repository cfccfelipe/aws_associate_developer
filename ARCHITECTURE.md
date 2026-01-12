# 🏗️ Architecture Overview

## Clean Architecture with Ports & Adapters Pattern

This application follows **Clean Architecture** (Hexagonal Architecture) principles to separate business logic from infrastructure concerns.

---

## 📂 Project Structure

```
aws_exam/
├── src/                          # Core application logic
│   ├── models/                   # Domain models (entities)
│   │   ├── question.py          # Question entity
│   │   ├── flashcard.py         # Flashcard entity
│   │   └── session.py           # Session and statistics entities
│   │
│   ├── ports/                    # Interfaces (contracts)
│   │   ├── quiz_service.py      # Quiz service interface
│   │   ├── flashcard_service.py # Flashcard service interface
│   │   ├── stats_service.py     # Statistics service interface
│   │   └── question_repository.py # Data access interface
│   │
│   ├── adapters/                 # Implementations
│   │   ├── json_repository.py   # JSON file-based storage
│   │   ├── quiz_service_impl.py # Quiz service implementation
│   │   └── ...
│   │
│   ├── parser.py                # Question markdown parser
│   ├── config.py                # Configuration management
│   └── main.py                  # CLI entry point
│
├── web/                         # Django web application
│   ├── aws_exam_web/           # Django project settings
│   │   ├── settings.py         # Django configuration
│   │   ├── urls.py             # Main URL routing
│   │   └── wsgi.py             # WSGI application
│   │
│   ├── quiz/                   # Quiz Django app
│   │   ├── views.py            # Quiz views (API + Web)
│   │   ├── urls.py             # Quiz URL routing
│   │   └── templates/          # Quiz HTML templates
│   │
│   ├── flashcards/             # Flashcards Django app
│   ├── stats/                  # Statistics Django app
│   ├── templates/              # Shared templates
│   │   ├── base.html           # Base template
│   │   └── home.html           # Home page
│   └── manage.py               # Django management script
│
├── resources/                   # Study materials (Obsidian vault)
│   └── Exams/Developer-Associate/
│       ├── 1.Development/      # Domain 1 materials
│       ├── 2.Security/         # Domain 2 materials
│       ├── 3.Deployment/       # Domain 3 materials
│       ├── 4.Troubleshooting and Optimization/
│       ├── Services.md         # Service quick reference
│       └── SERVICE_FEATURES.md # Detailed service features
│
├── Makefile                    # Build and run commands
├── requirements.txt            # Python dependencies
├── EXAM_GUIDE.md              # Official exam structure
├── STUDY_PLAN.md              # 6-day study schedule
└── GETTING_STARTED.md         # Quick start guide
```

---

## 🎯 Architectural Layers

### 1. Domain Layer (`src/models/`)

**Pure business logic, no dependencies**

- **Question**: Exam question entity with validation
- **FlashCard**: Flashcard with spaced repetition logic
- **QuizSession**: Quiz session state and scoring
- **UserStats**: User performance tracking

**Key Principles:**
- No external dependencies
- Contains business rules
- Can be tested in isolation

### 2. Application Layer (`src/ports/`)

**Defines what the application does (interfaces)**

- **QuizServicePort**: Quiz operations interface
  - `create_quiz_session()` - Generate quiz with filters
  - `submit_answer()` - Evaluate answer
  - `get_review_questions()` - Get questions for review

- **FlashcardServicePort**: Flashcard operations interface
  - `get_due_cards()` - Get cards for review
  - `review_card()` - Update spaced repetition schedule
  - `get_study_recommendations()` - Personalized recommendations

- **StatsServicePort**: Statistics interface
  - `get_overall_stats()` - Overall performance
  - `get_weak_areas()` - Identify improvement areas
  - `get_exam_readiness_score()` - Calculate readiness

- **QuestionRepositoryPort**: Data access interface
  - `get_questions_by_filters()` - Query questions
  - `reload_from_source()` - Parse markdown files
  - `get_repository_stats()` - Question database stats

**Key Principles:**
- Define contracts (what, not how)
- Abstract business operations
- Technology-agnostic

### 3. Infrastructure Layer (`src/adapters/`)

**How things are implemented**

- **JSON Repository**: File-based storage adapter
- **Quiz Service**: Implementation of quiz logic
- **Flashcard Service**: Implementation with algorithm
- **Stats Service**: Analytics implementation

**Key Principles:**
- Implements port interfaces
- Handles external systems
- Can be swapped without changing business logic

### 4. Presentation Layer (`web/`)

**User interfaces (Web + CLI)**

#### Web Interface (Django)
- RESTful API endpoints
- HTML templates
- Real-time interactions

#### CLI Interface (Click)
- Interactive terminal application
- Rich text formatting
- Batch operations

---

## 🔌 Ports & Adapters Pattern

### What are Ports?

**Ports** are interfaces that define how the application communicates:
- **Inbound Ports**: How external world calls the application (use cases)
- **Outbound Ports**: How application calls external world (repositories)

```python
# Example: Quiz Service Port (Inbound)
class QuizServicePort(ABC):
    @abstractmethod
    def create_quiz_session(self, count, domain, topic):
        """Create a new quiz session"""
        pass
```

### What are Adapters?

**Adapters** are implementations that connect to real systems:
- **Primary Adapters**: Receive requests (Web UI, CLI, API)
- **Secondary Adapters**: Perform operations (Database, File System, External APIs)

```python
# Example: JSON Repository Adapter (Outbound)
class JSONQuestionRepository(QuestionRepositoryPort):
    def get_questions_by_filters(self, domain, topic):
        """Implementation using JSON files"""
        # Read from JSON, filter, return
        pass
```

---

## 🌊 Data Flow

### Quiz Session Flow

```
User Request (Web/CLI)
    ↓
Django View / CLI Command (Primary Adapter)
    ↓
QuizService.create_quiz_session() (Port)
    ↓
QuizServiceImpl (Adapter)
    ↓
QuestionRepository.get_questions_by_filters() (Port)
    ↓
JSONQuestionRepository (Secondary Adapter)
    ↓
JSON Files (Data Source)
    ↓
Return Questions through layers
    ↓
Present to User
```

### Answer Submission Flow

```
User submits answer
    ↓
View validates input
    ↓
QuizService.submit_answer()
    ↓
Question.is_correct() (Domain logic)
    ↓
Session.add_answer() (Domain logic)
    ↓
UserStats.add_attempt() (Domain logic)
    ↓
StatsService.save() (Persistence)
    ↓
Return feedback to user
```

---

## 🎨 Design Benefits

### 1. **Testability**
```python
# Mock the repository port, test service in isolation
mock_repo = Mock(QuestionRepositoryPort)
service = QuizServiceImpl(mock_repo)
```

### 2. **Flexibility**
- Switch from JSON to PostgreSQL? Implement new adapter
- Add GraphQL API? Create new primary adapter
- No changes to business logic!

### 3. **Maintainability**
- Clear separation of concerns
- Changes isolated to specific layers
- Easy to understand and modify

### 4. **Scalability**
- Add new features through new ports
- Extend without modifying existing code
- Multiple implementations for different contexts

---

## 🚀 Common Operations

### Adding a New Feature

1. **Define the Port** (if new capability needed)
```python
# src/ports/recommendation_service.py
class RecommendationServicePort(ABC):
    @abstractmethod
    def get_personalized_study_plan(self):
        pass
```

2. **Implement the Adapter**
```python
# src/adapters/recommendation_service_impl.py
class RecommendationServiceImpl(RecommendationServicePort):
    def get_personalized_study_plan(self):
        # Implementation
        pass
```

3. **Use in Presentation Layer**
```python
# web/quiz/views.py
def study_plan(request):
    service = RecommendationServiceImpl()
    plan = service.get_personalized_study_plan()
    return render(request, 'plan.html', {'plan': plan})
```

### Changing Data Storage

1. **Implement new repository adapter**
```python
# src/adapters/postgres_repository.py
class PostgreSQLQuestionRepository(QuestionRepositoryPort):
    def get_all_questions(self):
        # PostgreSQL implementation
        pass
```

2. **Update dependency injection**
```python
# In your application bootstrap
repository = PostgreSQLQuestionRepository()  # Changed from JSON
quiz_service = QuizServiceImpl(repository)
```

3. **Business logic unchanged!**

---

## 📖 Obsidian Integration

The `resources/` directory is an **Obsidian vault** with linked notes:

```
resources/
├── Exams/Developer-Associate/
│   ├── 1.Development/          # [[Links]] to Lambda, DynamoDB, etc.
│   ├── 2.Security/             # [[Links]] to IAM, KMS, etc.
│   └── Services.md             # Quick reference with tags
```

**Features:**
- Bidirectional links between concepts
- Tags for categorization (#dva, #lambda, #security)
- Graph view of knowledge connections
- Markdown-based for git version control

**Workflow:**
1. Study materials in Obsidian (visual connections)
2. Practice with Django web app (interactive)
3. Quick review with CLI (terminal)
4. Track progress with statistics

---

## 🛠️ Technology Stack

### Backend
- **Python 3.12+**: Core language
- **Django 6.0**: Web framework
- **Django REST Framework**: API development
- **Click**: CLI framework
- **Rich**: Terminal formatting

### Storage
- **JSON**: Question database (parsed from markdown)
- **SQLite**: Django default (user sessions, stats)
- **Markdown**: Study materials (Obsidian compatible)

### Frontend
- **HTML/CSS**: Templates
- **Vanilla JavaScript**: Interactivity
- **Django Templates**: Server-side rendering

---

## 🔄 Development Workflow

```bash
# 1. Setup
make install          # Install dependencies
make parse-questions  # Parse markdown to JSON
make migrate          # Setup database

# 2. Development
make run              # Start web server
make cli              # Run CLI application

# 3. Testing
make test             # Run all tests
make lint             # Check code quality

# 4. Deployment
make run-prod         # Production server
```

---

## 📚 Further Reading

- [Clean Architecture (Robert C. Martin)](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Ports and Adapters Pattern](https://alistair.cockburn.us/hexagonal-architecture/)
- [Django Best Practices](https://docs.djangoproject.com/en/stable/misc/design-philosophies/)
- [Domain-Driven Design](https://martinfowler.com/bliki/DomainDrivenDesign.html)

---

**This architecture ensures the application is maintainable, testable, and scalable for future enhancements.**
