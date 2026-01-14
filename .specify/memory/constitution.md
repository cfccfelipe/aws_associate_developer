# AWS Exam Study System Constitution

## Core Principles

### I. Hexagonal Architecture (Ports & Adapters)
The system strictly enforces separation of concerns through hexagonal architecture:
- **Core Domain**: Pure business logic with zero external dependencies (entities, services, ports)
- **Application Layer**: Django views orchestrating use cases, handling HTTP concerns
- **Infrastructure Layer**: PostgreSQL repositories, markdown parsers, external adapters
- **Testability**: Core domain must be testable without infrastructure dependencies

### II. Spaced Repetition Science
All flashcard learning follows the SM-2 (SuperMemo 2) algorithm:
- Quality ratings 0-5 determine interval adjustments
- Ease factor ranges from 1.3 to 2.5
- Intervals: 1 day → 6 days → interval * ease_factor
- Reset to 1 day interval on quality < 3
- No shortcuts or modifications to proven algorithm

### III. Data Integrity & Persistence
Every user interaction must persist immediately:
- Flashcard ratings save to database on submission
- Quiz answers saved to question_attempts table
- Progress tracking updates in real-time
- No client-side-only state for learning progress
- Idempotent operations where possible

### IV. User Experience Clarity
Interface must be self-explanatory without external documentation:
- Clear labels: "Total Cards", "Cards Due", "Mastered Cards" (not ambiguous "Total", "Due")
- Explicit quiz stats: "X correct out of Y questions (Z%)" not just percentages
- Progress levels: 😓 Struggling → 📚 Learning → 🌱 Progressing → ✅ Mastered
- Domain-specific breakdowns for both flashcards and quizzes
- No hidden functionality or unclear state transitions

### V. Template Standards
Django templates must follow strict syntax rules:
- Comparison operators require spaces: `{% if var == value %}` not `{% if var==value %}`
- Template variables on single lines: `{{ var|filter }}` not split across lines
- Comments explain non-obvious Django requirements
- Test template rendering after every change

## Architecture Constraints

### Database Layer
- PostgreSQL 16 as single source of truth
- RealDictCursor returns dictionaries, access with `row['column']` not `row[0]`
- All queries use parameterized statements (prevent SQL injection)
- Transactions for multi-step operations
- Connection pooling via DatabaseSessionManager

### Service Layer
- Services implement domain interfaces (ports)
- Business logic stays in core/services, not in views
- Repository pattern for data access
- No direct database access from views
- Dependency injection via constructor

### View Layer
- Views orchestrate, don't implement business logic
- Handle HTTP concerns: request parsing, response formatting
- Template context preparation
- Error handling and status code mapping
- No database queries directly in views

## Testing Requirements

### Test-First for Core Features
- Write tests before implementation for new features
- TDD cycle: Red (failing test) → Green (minimal implementation) → Refactor
- 177 tests minimum, maintain >35% coverage
- Core business logic >70% coverage preferred

### Integration Testing
- Test repository implementations against real PostgreSQL
- Test view endpoints with Django test client
- Verify template rendering
- Test SM-2 algorithm calculations with edge cases

## Development Workflow

### Feature Development
1. Create spec in specs/XXX-feature-name/
2. Write spec.md with user stories and acceptance criteria
3. Create plan.md with technical approach
4. Write tests first (TDD)
5. Implement following architecture layers: domain → service → repository → view
6. Verify all tests pass
7. Update README if public-facing changes

### Code Quality
- Type hints required throughout codebase
- Ruff for formatting and linting
- No warnings in production logs
- Docker compose for consistent environment
- Environment variables for configuration

### Deployment Standards
- Docker Compose for all environments
- Volume mounts for development
- Database persistence via Docker volumes
- Health checks for all services
- Graceful shutdown handling

## Content Standards

### Flashcard Quality
- Front: Concept summary or question (concise)
- Back: Best practices + key insights + common pitfalls
- Domain classification required
- Topics array for granular categorization
- Sourced from official AWS documentation

### Quiz Questions
- Multiple choice with 4 options
- Single correct answer (no multi-select)
- Detailed explanations for correct answers
- Domain and topic classification
- Difficulty level tracking

## Governance

### Constitution Authority
- Constitution supersedes coding preferences
- Architecture decisions require justification
- Breaking changes need migration plan
- All code reviews verify constitutional compliance

### Amendment Process
- Amendments require team consensus
- Version updates in constitution header
- Migration guide for breaking changes
- Backward compatibility preferred

**Version**: 2.1.0 | **Ratified**: 2026-01-13 | **Last Amended**: 2026-01-13
