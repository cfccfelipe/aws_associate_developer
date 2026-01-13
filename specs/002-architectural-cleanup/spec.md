# Feature Specification: Architectural Cleanup & Simplification

**Feature ID**: 002-architectural-cleanup
**Priority**: P0 (Critical - Technical Debt)
**Status**: Planned
**Dependencies**: 001-complete-learning-entities (completed)

---

## Problem Statement

The current implementation has architectural drift and unnecessary complexity that hinders the primary goal: **learning AWS Developer Associate exam content**. The application has:

- ❌ **Conflicting data layers**: Django migrations + init_db.sql + repository schemas
- ❌ **Triple duplication**: Django models + schemas + serializers doing the same thing
- ❌ **Unused abstractions**: Management commands when we use database manager directly
- ❌ **Broken hexagonal architecture**: Application layer depends on infrastructure, not core
- ❌ **Messy Makefile**: Commands don't terminate correctly, Docker issues
- ❌ **Unclear template usage**: May not need Django templates at all
- ❌ **TODO comments everywhere**: Incomplete implementations
- ❌ **No data seeding**: Can't populate questions from resources/ directory
- ❌ **Over-engineered**: Focus on architecture > focus on learning AWS

**Core Issue**: We're building a complex framework instead of a simple learning tool.

---

## Code Review Findings

### Root-Level Issues
1. **conftest.py** (347 lines)
   - ❌ Pytest fixtures for database setup in project root
   - ❌ Should be in tests/ directory, not root
   - Contains: test DB setup, session fixtures, repository fixtures
   - **Action**: Move to `tests/conftest.py`

2. **demo.py** (446 lines)
   - ⚠️ In project root, should be in scripts/ or docs/
   - **Action**: Move to `scripts/demo.py`

### Application Layer Problems

#### Empty Django Apps
3. **src/application/flashcards/** - Unused Django app
   - Empty models.py (3 lines: comments only)
   - Empty admin.py (3 lines: comments only)
   - 2 stub views that just render templates
   - Empty migrations folder
   - **Action**: DELETE entire app (flashcard logic is in core/services/)

4. **src/application/load_config/** - Unnecessary app
   - Only purpose: Load .env files via Django app
   - Empty models.py (3 lines: comments only)
   - Empty migrations folder
   - **Action**: DELETE app, move .env loading to settings.py directly

#### Duplication
5. **Serializers.py exists but duplicates domain entities**
   - `QuestionSerializer.to_dict()` → same as `Question.to_dict()`
   - `StatsSerializer.to_dict()` → same as `UserStats.to_dict()`
   - **Action**: DELETE serializers.py, use domain entities directly

6. **Empty models.py files everywhere**
   - `quiz/models.py` - 2 lines (comment only)
   - `flashcards/models.py` - 3 lines (comment only)
   - `load_config/models.py` - 3 lines (comment only)
   - **Action**: DELETE all models.py files

7. **Django migrations exist but conflict with init_db.sql**
   - `quiz/migrations/0001_create_question_attempts_table.py`
   - Duplicates table creation already in `scripts/init_db.sql`
   - **Action**: DELETE all migration folders

8. **Duplicate service layer**
   - `src/application/quiz/services/quiz_service.py` - application services
   - `src/core/services/` - domain services
   - QuizApplicationService wraps QuizServiceImpl (extra layer)
   - **Action**: Flatten - use core/services directly in views

#### Management Commands
9. **src/application/quiz/management/commands/**
   - `load_questions.py` - Django command
   - `seed_from_resources.py` - Django command
   - **Issue**: We call these via Makefile anyway, don't need Django BaseCommand
   - **Action**: Move to `scripts/` as plain Python scripts

#### TODOs (3 found)
10. **quiz/services/quiz_service.py**
    - Line 102: `# TODO: Persist answer to database with user_id and session_id`
    - Line 122: `# TODO: In production, retrieve session from database`
    - Line 190: `# TODO: Add identify_strong_areas to stats service`
    - **Action**: Implement or document as future work

### Template Confusion
11. **Multiple template directories**
    - `src/application/templates/` (3 files: base.html, home.html, stats.html)
    - `src/application/quiz/templates/quiz/` (6 files)
    - `src/application/flashcards/templates/flashcards/` (2 files)
    - **Total**: 11 template files
    - **Action**: Audit which are actually used, delete unused

### Makefile Issues
12. **migrate command conflicts with architecture**
    ```makefile
    migrate: ## Run Django database migrations
        cd src/application && uv run python manage.py makemigrations
        cd src/application && uv run python manage.py migrate
    ```
    - ❌ We don't use Django migrations (we use init_db.sql)
    - **Action**: DELETE migrate target

13. **stop command incomplete - doesn't stop containers**
    ```makefile
    stop: ## Stop the application and database
        @pkill -9 -f "manage.py runserver" || true
        @pkill -9 -f "uv run python manage.py" || true
        @sleep 1
        @$(MAKE) docker-down  # ← This line exists but may fail silently
    ```
    - ❌ `pkill -9` kills Django process forcefully (may leave orphans)
    - ❌ Users report containers still running after `make stop`
    - ❌ No verification that containers actually stopped
    - **Issue**: docker-down may fail but || true hides errors
    - **Action**:
      1. Add explicit docker container checks
      2. Improve error reporting
      3. Add retry logic for stubborn containers
      4. Use graceful shutdown (SIGTERM before SIGKILL)

14. **start command uses background process with /tmp/django.log**
    ```makefile
    start: docker-up
        @cd src/application && uv run python manage.py runserver > /tmp/django.log 2>&1 &
    ```
    - ⚠️ Background process with log redirection
    - Hard to debug when things go wrong
    - No PID tracking for clean shutdown
    - **Action**: Use Docker Compose service instead, or track PID properly

15. **docker-up vs docker-down inconsistency**
    - `docker-up` starts only PostgreSQL (not Django)
    - `docker-down` stops all services
    - Naming doesn't match behavior
    - **Action**: Rename or clarify what each does

16. **No health checks**
    - Commands don't verify services are ready
    - `make start` returns immediately, but PostgreSQL may still be initializing
    - **Action**: Add wait-for-healthy checks

### Architecture Violations
17. **Core layer is clean** ✅
    - No imports of application/ or infrastructure/
    - Good separation maintained

18. **Application services duplicate core services**
    - QuizApplicationService → wraps QuizServiceImpl
    - QuizStatisticsService → wraps StatsServiceImpl
    - **Action**: Simplify - views should call core services directly via DI

---

## File Deletion Checklist

These files provide NO value and should be deleted:

### Complete Directories to Delete
- [ ] `src/application/flashcards/` (entire app - 9 files)
- [ ] `src/application/load_config/` (entire app - 6 files)
- [ ] `src/application/quiz/migrations/` (conflicts with init_db.sql)
- [ ] `src/application/quiz/management/` (use plain scripts instead)

### Individual Files to Delete
- [ ] `src/application/quiz/models.py` (empty)
- [ ] `src/application/quiz/serializers.py` (duplicates domain entities)
- [ ] `src/application/quiz/services/quiz_service.py` (duplicates core/services)

### Files to Move
- [ ] `conftest.py` → `tests/conftest.py`
- [ ] `demo.py` → `scripts/demo.py`
- [ ] `management/commands/*.py` → `scripts/`

### Makefile Targets to Remove
- [ ] `migrate` target (we don't use Django migrations)

### Makefile Targets to Fix
- [ ] `stop` - doesn't stop Docker containers reliably
- [ ] `start` - background process hard to debug, no health checks
- [ ] `docker-up` / `docker-down` - naming inconsistency

**Estimated cleanup**: Remove ~30+ files, ~3000+ lines of unused code

---

## Success Criteria

### Must Have
1. ✅ **Single source of truth for data**: Remove migrations, keep init_db.sql only
2. ✅ **Single data representation**: Choose ONE (schemas OR models OR serializers), remove others
3. ✅ **Clean hexagonal architecture**: application/ → core/ → infrastructure/ (proper dependency flow)
4. ✅ **Working Makefile**: All commands terminate correctly, Docker commands reliable
5. ✅ **Database seeding**: Load questions from resources/ into PostgreSQL
6. ✅ **No TODOs**: Remove or implement all TODO comments
7. ✅ **Template decision**: Keep only if truly needed for UI, else pure API

### Should Have
8. ✅ **Simplified application layer**: Remove duplicate service implementations
9. ✅ **Clean Docker setup**: Containers start/stop reliably
10. ✅ **Clear documentation**: How to seed data, run app, study effectively

### Could Have
11. ⭕ **Performance optimizations**: If blocking user experience
12. ⭕ **Better error messages**: User-friendly feedback

---

## Architectural Principles

### 1. Clean Architecture & Onion Architecture (Domain-Centric)

**Based on Domain-Driven Design (DDD)**:
- Domain entities represent business concepts (Question, Session, QuizAttempt)
- Ubiquitous language: code matches business terminology
- Bounded contexts: each domain has clear boundaries
- Aggregates: entities + value objects that change together
- Domain services: business logic that doesn't fit in entities

```
┌─────────────────────────────────────────────────────┐
│  src/application/                                    │
│  ├── use_cases/ (if complex workflows)              │
│  ├── views.py (HTTP adapters)                       │
│  ├── REST API endpoints                             │
│  └── DEPENDS ON ↓ (via dependency injection)       │
├─────────────────────────────────────────────────────┤
│  src/core/ (DOMAIN LAYER - INNERMOST)              │
│  ├── domains/ (Question, Session, Stats)           │
│  │   └── Pure business entities (dataclasses)      │
│  │   └── Rich domain models (methods, validation)  │
│  ├── ports/ (interfaces - dependency inversion)    │
│  │   └── Repository interfaces, service interfaces │
│  ├── services/ (business logic)                    │
│  │   └── Domain services (orchestrate entities)    │
│  └── NO EXTERNAL DEPENDENCIES                      │
│      (No Django, no PostgreSQL, no HTTP)           │
├─────────────────────────────────────────────────────┤
│  src/infrastructure/ (OUTERMOST)                   │
│  ├── adapters/repositories/ (PostgreSQL impl)      │
│  ├── database/ (session manager)                   │
│  ├── parsers/ (question parser)                    │
│  └── IMPLEMENTS core/ports/ interfaces            │
└─────────────────────────────────────────────────────┘
```

**Dependency Rule (Onion Architecture)**:
- ✅ Application → Core (allowed)
- ✅ Infrastructure → Core (allowed)
- ❌ Core → Application (FORBIDDEN)
- ❌ Core → Infrastructure (FORBIDDEN)
- ✅ All dependencies point INWARD toward domain

**Dependency Injection**:
- Use `src/infrastructure/dependencies.py` as DI container
- Views get services via `get_*_service()` functions
- Services get repositories via constructor injection
- NO direct instantiation in business logic

### 2. Data Layer Simplification
**Current (wrong)**:
- Django models.py (ORM)
- Pydantic schemas.py (validation)
- DRF serializers.py (API)
- Repository classes (SQL)
- init_db.sql (schema)

**Target (correct)**:
- ✅ `init_db.sql` - Database schema (PostgreSQL DDL)
- ✅ `core/domains/*.py` - Domain entities (dataclasses)
- ✅ `infrastructure/adapters/repositories/*.py` - SQL adapters
- ❌ Remove: models.py, serializers.py (use domain entities directly)
- ⚠️ Keep: schemas.py (only for API request/response validation if needed)

### 3. SOLID Principles & Design Patterns

**Apply When Needed (Avoid Over-Engineering)**:
- **Single Responsibility**: One class = one reason to change
- **Open/Closed**: Extend via composition, not modification
- **Liskov Substitution**: Interfaces define contracts
- **Interface Segregation**: Ports should be focused (not god interfaces)
- **Dependency Inversion**: Depend on abstractions (ports), not concretions

**Design Patterns to Use**:
1. ✅ **Repository Pattern** - Already implemented for data access
2. ✅ **Dependency Injection** - Via dependencies.py container
3. ✅ **Factory Pattern** - For complex object creation (if needed)
4. ⚠️ **Strategy Pattern** - Only if multiple algorithms needed
5. ❌ **Singleton** - Avoid global state (use DI instead)

**CQRS (Command Query Responsibility Segregation)**:
- ⚠️ **Evaluate if needed**: Separate read/write models
- Current approach: Same model for reads and writes (simpler)
- **Consider CQRS if**:
  - Read queries become complex (joins, aggregations)
  - Write operations need different validation than reads
  - Performance bottlenecks emerge
- **For now**: KISS - don't implement until proven necessary

**Rule**: Simplicity first, then design patterns. Don't apply patterns "because textbook says so".

### 4. DRY (Don't Repeat Yourself) & KISS (Keep It Simple)

**DRY Principle**:
- ❌ No duplicate code across files
- ❌ No copy-paste programming
- ✅ Extract common logic into shared functions/classes
- ✅ Use inheritance or composition for shared behavior
- ⚠️ But don't over-DRY: some duplication better than wrong abstraction

**Examples of DRY violations to fix**:
```python
# BAD - Duplicate serialization logic
class QuestionSerializer:
    def to_dict(question): return {...}

class Question:
    def to_dict(self): return {...}  # Same logic!

# GOOD - Single source of truth
class Question:
    def to_dict(self): return {...}
# Views use Question.to_dict() directly
```

**KISS Principle (Keep It Simple, Stupid)**:
- ✅ Simple solutions over clever solutions
- ✅ Readable code over optimized code (optimize later)
- ✅ Direct approach over abstracted approach (until complexity requires it)
- ❌ No premature optimization
- ❌ No unnecessary abstractions

**KISS Examples**:
```python
# BAD - Over-engineered
class QuestionFactoryStrategyBuilder:
    def build_with_strategy(self, strategy_type):
        factory = self._get_factory(strategy_type)
        return factory.create()

# GOOD - Simple and clear
def create_question(data: dict) -> Question:
    return Question(**data)
```

**Balance**: DRY reduces duplication, KISS reduces complexity. When they conflict, favor KISS.

### 4. Use Cases in Application Layer

**When to Create use_cases/**:
- ✅ Complex workflows spanning multiple services
- ✅ Cross-cutting concerns (logging, transactions)
- ✅ Application-specific orchestration
- ❌ Simple CRUD - views can call services directly

**Example Structure** (only if complexity justifies it):
```
src/application/
├── use_cases/
│   ├── complete_quiz_session.py      # Complex workflow
│   ├── generate_study_recommendations.py
│   └── track_learning_progress.py
└── views.py  # Simple operations call services directly
```

**Current Status**: NOT NEEDED YET - keep views simple for now

### 5. Simplicity Over Abstraction (KISS + DRY Balance)

**Core Principles**:
- Use direct SQL in repositories (no ORM magic)
- Use dataclasses, not complex class hierarchies
- Single responsibility: one file = one clear purpose
- No premature optimization
- **Refactor to patterns only when pain points emerge**

**Decision Framework**:
```
Is the code duplicated? → Consider DRY (extract common logic)
Is the code complex? → Consider KISS (simplify first)
Is abstraction needed? → Only if complexity is proven
Does pattern solve real problem? → Apply pattern
Is it "just in case"? → DON'T DO IT
```

**Examples**:
```python
# ❌ Over-abstracted (premature DRY)
class AbstractBaseRepositoryFactory:
    def create_repository(self, type):
        # Complex factory for 2 repositories

# ✅ Simple and clear (KISS)
def get_question_repository():
    return PostgreSQLQuestionRepository(db_manager)

# ❌ Duplicated logic (violates DRY)
# In 3 files: same validation logic copy-pasted

# ✅ Extracted common logic (DRY)
# In validators.py: validate_question(data)
# In 3 files: call validators.validate_question(data)
```

---

## Content & Data Strategy

### resources/ Directory - Initial Seeding Only

**Current Problem**:
- resources/ contains raw markdown files
- Mixed content quality
- No clear organization
- Acts as ongoing "source of truth"

**Target Approach**:
1. ✅ **Initial Seeding**: Use resources/ to populate database ONCE
2. ✅ **Archive After Seeding**: Move to resources_archive/ or delete
3. ✅ **Database as Source of Truth**: All questions live in PostgreSQL
4. ✅ **Content Management**: Add/edit questions via admin interface or scripts

**Workflow**:
```bash
# One-time setup
make seed                    # Load from resources/ → PostgreSQL
mv resources/ resources_archive/  # Archive original files
# Database now owns the data
```

### Question Content Improvements

**Phase 1: Common Question Sets**
Add curated question collections:
- ✅ AWS SAA-C03 practice questions (300-500 questions)
- ✅ AWS Developer Associate dumps (ethical sources)
- ✅ Official AWS sample questions
- ✅ Community-contributed questions (verified)

**Storage Options**:
```
content/                      # NEW - High-quality curated content
├── aws_official/            # AWS official practice exams
├── community_verified/      # Vetted community questions
├── topic_deep_dives/        # Detailed explanations
└── exam_strategies/         # Test-taking tips

scripts/
├── seed_from_resources.py   # Migrate old resources/
├── import_aws_official.py   # Import official questions
└── validate_questions.py    # Quality checks
```

**Phase 2: Content Quality**
Enhance database with:
- ✅ Detailed explanations (not just correct answer)
- ✅ Links to AWS documentation
- ✅ Real-world scenarios
- ✅ Common pitfalls and gotchas
- ✅ Related services and concepts
- ✅ Difficulty ratings (beginner/intermediate/advanced)

**Database Schema Enhancement**:
```sql
ALTER TABLE questions ADD COLUMN aws_doc_link TEXT;
ALTER TABLE questions ADD COLUMN related_services TEXT[];
ALTER TABLE questions ADD COLUMN common_pitfalls TEXT;
ALTER TABLE questions ADD COLUMN real_world_scenario TEXT;
ALTER TABLE questions ADD COLUMN verified BOOLEAN DEFAULT false;
ALTER TABLE questions ADD COLUMN quality_score INTEGER;
ALTER TABLE questions ADD COLUMN last_reviewed_at TIMESTAMP;
```

**Phase 3: Content Sources**
- AWS Official Documentation
- AWS Skill Builder
- AWS Whitepapers
- Linux Academy / A Cloud Guru content (with permission)
- Community platforms (Reddit r/AWSCertifications)
- Tutorial Dojo practice exams

### Study Materials Organization

**New Folder Structure**:
```
study_materials/              # NEW - Structured learning resources
├── domains/
│   ├── compute/
│   │   ├── ec2_guide.md
│   │   ├── lambda_guide.md
│   │   └── ecs_guide.md
│   ├── storage/
│   ├── database/
│   └── networking/
├── whitepapers/             # Key AWS whitepapers
├── cheatsheets/             # Quick reference guides
├── exam_tips/               # Test-taking strategies
└── practice_labs/           # Hands-on exercises

resources_archive/           # OLD resources/ moved here after seeding
```

---

## Technical Decisions

### ✅ Keep
1. **PostgreSQL** - Direct SQL via psycopg2
2. **init_db.sql** - Single source of truth for schema
3. **Domain entities** - Pure Python dataclasses in core/domains/
4. **Repository pattern** - Infrastructure adapters implementing core ports
5. **Django** - Only for HTTP routing and API views (not ORM, not admin, not migrations)

### ❌ Remove
1. **Django migrations** - Conflicts with init_db.sql
2. **Django models** - We use direct SQL repositories
3. **DRF serializers** - Duplicate of domain entities
4. **Management commands** - Use make targets instead
5. **Django admin** - Not needed for learning tool
6. **Unused templates** - If we're pure API

### ⚠️ Decide
1. **Templates vs Pure API**:
   - Option A: Keep minimal templates for simple UI (dashboard, quiz page)
   - Option B: Remove all templates, pure REST API + separate frontend later
   - **Decision**: Option A (keep 3-4 essential templates for MVP)

2. **Schemas usage**:
   - Keep only for API request/response validation
   - Use domain entities everywhere else

---

## .specify Configuration Updates

### Constitution.md Updates

Add architectural rules to `.specify/memory/constitution.md`:

```markdown
## Architectural Principles

### Clean Architecture & Dependency Rules
1. **Onion Architecture + DDD**: All dependencies point INWARD toward domain
   - Core (domain) has ZERO external dependencies
   - Application and Infrastructure depend on Core, never the reverse
   - Use ports (interfaces) for dependency inversion
   - Domain entities represent business concepts (ubiquitous language)
   - Rich domain models with behavior, not just data containers

2. **Dependency Injection**
   - NO direct instantiation of repositories or services in business logic
   - Use `infrastructure/dependencies.py` as DI container
   - Views get services via `get_*_service()` functions
   - Services receive dependencies via constructor injection

3. **Domain-Centric Design**
   - Domain entities are pure Python (dataclasses)
   - No framework dependencies in core/
   - Business rules live in core/services/
   - Validation in domain entities, not database or API layer

### SOLID Principles
1. **Single Responsibility**: One class, one reason to change
2. **Open/Closed**: Extend via interfaces, not modification
3. **Liskov Substitution**: Interfaces define contracts
4. **Interface Segregation**: Focused ports, not god interfaces
5. **Dependency Inversion**: Depend on abstractions (ports)

### DRY (Don't Repeat Yourself)
1. **No duplicate code** across files or modules
2. **Extract common logic** into shared utilities
3. **Single source of truth** for business rules
4. **BUT**: Don't over-DRY - wrong abstraction worse than duplication
5. **Rule**: Duplicate once = OK, duplicate twice = refactor

### KISS (Keep It Simple, Stupid)
1. **Simple solutions over clever** solutions
2. **Readable code over optimized** code (optimize when proven necessary)
3. **Direct approach first**, abstract only when complexity requires
4. **No premature optimization** or abstraction
5. **Rule**: If you can't explain it simply, it's too complex

### Design Pattern Guidelines
1. **Simplicity First**: Don't apply patterns "because textbook"
2. **Refactor to Patterns**: Only when pain points emerge
3. **Approved Patterns**:
   - Repository Pattern (data access)
   - Dependency Injection (loose coupling)
   - Factory Pattern (complex object creation, if needed)
   - Strategy Pattern (multiple algorithms, if needed)
4. **Avoid**:
   - Singleton (use DI instead)
   - God classes
   - Deep inheritance hierarchies
5. **CQRS**: Evaluate if read/write separation needed (probably not for MVP)

### Balance Framework
```
Problem: Duplicate code
→ DRY: Extract common logic
→ But: Don't create wrong abstraction

Problem: Complex code
→ KISS: Simplify first
→ If still complex: Apply appropriate pattern

Problem: Need flexibility
→ Use interfaces (dependency inversion)
→ But: Don't create interfaces "just in case"

Decision: Unsure?
→ Choose KISS
→ Refactor to DRY/patterns later when pain is proven
```

### Use Cases Layer
- Create `application/use_cases/` ONLY for complex workflows
- Simple CRUD: views call services directly
- Complex workflows: use_case orchestrates multiple services
- Don't create use cases prematurely

### Code Quality Rules
1. No TODO comments in committed code (implement or document as issue)
2. No duplicate code (DRY principle)
3. No over-abstraction (KISS principle)
4. No unused imports or variables (ruff enforced)
5. Clear naming: intention-revealing, not implementation-revealing
6. Functions: <20 lines, single responsibility
7. Classes: <200 lines, focused purpose
8. Complexity: Cyclomatic complexity <10 per function

### Repository Structure Flexibility
- Willing to adjust folder structure for clarity
- Refactor when structure hinders understanding
- Document major structural changes in ARCHITECTURE.md
```

### Agent Instructions Update

Add to agent context files:

```markdown
## Code Review Checklist

Before accepting any implementation:

✅ **Architecture**
- [ ] Core layer has no external dependencies
- [ ] Dependency injection used (no direct instantiation)
- [ ] All dependencies point inward
- [ ] Interfaces (ports) properly defined
- [ ] Domain entities use ubiquitous language

✅ **SOLID**
- [ ] Single responsibility per class/function
- [ ] Open for extension, closed for modification
- [ ] Dependencies inverted via interfaces

✅ **DRY (Don't Repeat Yourself)**
- [ ] No duplicate code across files
- [ ] Common logic extracted to shared utilities
- [ ] Single source of truth for business rules
- [ ] BUT: No wrong abstractions (some duplication OK if abstraction unclear)

✅ **KISS (Keep It Simple)**
- [ ] Simple solution chosen over clever solution
- [ ] No premature optimization
- [ ] No unnecessary abstractions
- [ ] Design patterns only when justified
- [ ] Code is readable and maintainable

✅ **Quality**
- [ ] No TODO comments
- [ ] No duplicate code (DRY)
- [ ] No over-abstraction (KISS)
- [ ] Meaningful names
- [ ] Functions < 20 lines
- [ ] Cyclomatic complexity < 10
- [ ] Tests covering business logic

✅ **Decision Framework Applied**
- [ ] Complexity justified before abstraction
- [ ] Pattern solves real problem, not "just in case"
- [ ] KISS favored when DRY conflicts with simplicity
```

---

## Implementation Phases

### Phase 1: Data Layer Cleanup (2-3 hours)
**Goal**: Single source of truth for data

Tasks:
1. Audit current data representations (models, schemas, serializers, domains)
2. Remove Django models.py from all apps
3. Remove serializers.py
4. Keep core/domains/ entities only
5. Update views to use domain entities directly
6. Remove all migration files
7. Test: Database operations work with init_db.sql only

**Verification**: `make test` passes, no migrations exist

---

### Phase 2: Dependency Alignment (1-2 hours)
**Goal**: Fix hexagonal architecture violations

Tasks:
1. Audit imports: application/ should only import from core/
2. Remove any infrastructure imports from application layer
3. Ensure core/ has zero external dependencies
4. Use dependency injection in views (get_*_service() functions)
5. Test: Dependency graph is clean

**Verification**: `ruff check` passes, no circular imports

---

### Phase 3: Makefile & Docker Fixes (1 hour)
**Goal**: Reliable development commands

Tasks:
1. Fix `make stop` - properly stop Django process AND Docker containers
   - Add verification that containers stopped
   - Use graceful shutdown (SIGTERM) before force kill
   - Report any errors clearly (don't hide with || true)
2. Fix `make start` - add health checks, wait for PostgreSQL ready
3. Improve background process management - track PID or use Docker service
4. Fix `make test` - run in isolated environment
5. Add `make seed` - load questions from resources/
6. Improve Docker compose reliability
7. Add container health checks to docker-compose.yml
8. Remove `make migrate` target

**Verification**: All make commands work on fresh install, containers stop when expected

---

### Phase 4: Database Seeding (2-3 hours)
**Goal**: Load AWS exam questions from resources/ directory AND archive original files

Tasks:
1. Analyze resources/ structure (markdown files with questions)
2. Create question loader script (Python)
3. Parse markdown → extract questions → insert into PostgreSQL
4. Add `make seed` command
5. Add seed data validation
6. Test: Questions appear in API
7. **Archive resources/ after seeding** → move to resources_archive/
8. Update documentation: database is now source of truth

**Verification**: `make seed` populates database, API returns questions, resources/ archived

---

### Phase 8: Content Enhancement (Optional - Post-MVP)
**Goal**: Improve question quality with better sources

Tasks:
1. Create `content/` directory structure
2. Import AWS official sample questions
3. Add community-verified questions
4. Enhance database schema (aws_doc_link, related_services, etc.)
5. Create `study_materials/` organization
6. Add quality scoring system
7. Implement content verification workflow

**Verification**: High-quality questions available, students report better learning outcomes

---

### Phase 9: Architecture Validation
**Goal**: Ensure clean architecture rules are followed

Tasks:
1. Run dependency analysis (check imports)
2. Verify core/ has no external dependencies
3. Audit dependency injection usage
4. Check SOLID principle violations
5. Remove any remaining god classes
6. Update `.specify/memory/constitution.md` with rules
7. Add automated architecture tests

**Verification**: `make lint-architecture` passes (new command)

---

### Phase 5: TODO Cleanup (1-2 hours)
**Goal**: No incomplete implementations

Tasks:
1. Search all .py files for TODO comments
2. Implement or remove each TODO
3. Document decisions in comments
4. Test affected areas

**Verification**: `grep -r "TODO" src/` returns nothing

---

### Phase 6: Template Audit (1 hour)
**Goal**: Minimal, purposeful UI

Tasks:
1. List all templates
2. Test each template route
3. Remove unused templates
4. Simplify remaining templates
5. Ensure templates work with domain entities

**Verification**: All template routes work or are removed

---

### Phase 7: Application Layer Simplification (2 hours)
**Goal**: Remove duplication, clarify responsibilities

Tasks:
1. Audit src/application/ structure
2. Remove duplicate service files (keep only core/services/)
3. Simplify views.py (less logic, delegate to core services)
4. Remove unused apps (flashcards? stats?)
5. Consolidate into single quiz app if possible

**Verification**: Clean application structure, minimal files

---

## File Structure (After Cleanup)

```
src/
├── application/
│   ├── quiz/
│   │   ├── views.py          # HTTP handlers only
│   │   ├── urls.py           # Routes
│   │   └── templates/        # 3-4 minimal templates
│   ├── use_cases/            # ONLY if complexity requires (not yet)
│   │   └── (empty for now)
│   ├── manage.py
│   └── settings.py
├── core/                      # DOMAIN LAYER - No external deps
│   ├── domains/              # Domain entities (dataclasses)
│   ├── ports/                # Interfaces (dependency inversion)
│   ├── services/             # Business logic
│   └── commons/              # Constants, exceptions
└── infrastructure/            # OUTER LAYER
    ├── adapters/repositories/  # PostgreSQL implementations
    ├── database/               # Session manager
    ├── parsers/                # Question parser
    └── dependencies.py         # DI container

scripts/
├── init_db.sql              # Database schema
├── seed_from_resources.py   # One-time migration
├── import_aws_official.py   # Import curated content
└── validate_questions.py    # Quality checks

content/                     # NEW - Curated high-quality content
├── aws_official/
├── community_verified/
└── topic_deep_dives/

study_materials/             # NEW - Structured learning
├── domains/
├── whitepapers/
├── cheatsheets/
└── exam_tips/

resources_archive/           # OLD resources/ after seeding

tests/                       # Mirror src/ structure
├── architecture/            # NEW - Verify clean architecture
│   └── test_dependencies.py

.specify/
└── memory/
    └── constitution.md      # UPDATED with architecture rules

Makefile                     # Reliable commands (fixed)
docker-compose.yml           # Container definitions (health checks)
```

**Removed**:
- ❌ src/application/quiz/models.py
- ❌ src/application/quiz/serializers.py
- ❌ src/application/quiz/migrations/
- ❌ src/application/quiz/management/commands/
- ❌ src/application/quiz/services/ (duplicate of core/services/)
- ❌ src/application/flashcards/ (entire app - 9 files)
- ❌ src/application/load_config/ (entire app - 6 files)
- ❌ conftest.py (moved to tests/)
- ❌ demo.py (moved to scripts/)

---

## Validation Checklist

Before marking complete, verify:

- [ ] Zero Django migration files exist
- [ ] Zero Django models.py files exist
- [ ] Zero serializers.py files exist
- [ ] Zero TODO comments in code
- [ ] Core layer has no external dependencies (verified by tests)
- [ ] Dependency injection used throughout (no direct instantiation)
- [ ] SOLID principles followed (single responsibility evident)
- [ ] `make start` works reliably
- [ ] `make stop` terminates cleanly AND stops containers
- [ ] `make seed` populates questions
- [ ] `make test` passes (all tests)
- [ ] `make lint-architecture` passes (new command)
- [ ] All templates work or are removed
- [ ] resources/ archived to resources_archive/
- [ ] Database is source of truth (not markdown files)
- [ ] Can study AWS questions via API/UI
- [ ] Documentation updated (.specify/memory/constitution.md)
- [ ] content/ and study_materials/ directories created (if Phase 8 done)

---

## Risks & Mitigation

| Risk | Impact | Mitigation |
|------|--------|------------|
| Breaking existing tests | High | Run tests after each phase |
| Losing functionality | High | Document what each file does before deleting |
| Docker issues persist | Medium | Test on fresh install, add health checks |
| Seeding script complexity | Medium | Start simple (parse one file), iterate |
| Template removal breaks UI | Low | Test routes, keep minimal templates |

---

## Success Metrics

1. **Simplicity**: src/ file count reduced by 30%+
2. **Reliability**: `make start/stop/test` 100% success rate
3. **Clarity**: New developer can understand structure in 10 minutes
4. **Functionality**: All 5 user stories still work
5. **Learning**: Can start studying AWS questions immediately after `make seed`

---

## Out of Scope

- Frontend framework (React/Vue) - pure API or minimal Django templates
- Authentication/authorization - single user mode
- Production deployment - development environment only
- Performance optimization - unless blocking
- Mobile app - web only

---

## Definition of Done

1. All tasks in phases 1-7 completed
2. All validation checklist items checked
3. Documentation updated (README.md)
4. Tests pass (176+ tests)
5. Demo script works
6. Git branch merged to main

**Estimated Effort**: 10-14 hours
**Priority**: P0 (blocks effective learning)
