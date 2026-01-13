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

### 1. Hexagonal Architecture (Ports & Adapters)
```
┌─────────────────────────────────────────────────────┐
│  src/application/                                    │
│  ├── Django views (HTTP adapters)                   │
│  ├── REST API endpoints                             │
│  └── DEPENDS ON ↓                                   │
├─────────────────────────────────────────────────────┤
│  src/core/                                          │
│  ├── domains/ (Question, Session, Stats)           │
│  ├── ports/ (interfaces)                           │
│  ├── services/ (business logic)                    │
│  └── NO EXTERNAL DEPENDENCIES                      │
├─────────────────────────────────────────────────────┤
│  src/infrastructure/                                │
│  ├── adapters/repositories/ (PostgreSQL)           │
│  ├── database/ (session manager)                   │
│  ├── parsers/ (question parser)                    │
│  └── IMPLEMENTS core/ports/                        │
└─────────────────────────────────────────────────────┘
```

**Rule**: Application and Infrastructure depend on Core. Core depends on NOTHING.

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

### 3. Simplicity Over Abstraction
- Use direct SQL in repositories (no ORM magic)
- Use dataclasses, not complex class hierarchies
- Single responsibility: one file = one clear purpose
- No premature optimization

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
**Goal**: Load AWS exam questions from resources/ directory

Tasks:
1. Analyze resources/ structure (markdown files with questions)
2. Create question loader script (Python)
3. Parse markdown → extract questions → insert into PostgreSQL
4. Add `make seed` command
5. Add seed data validation
6. Test: Questions appear in API

**Verification**: `make seed` populates database, API returns questions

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
│   ├── manage.py
│   └── settings.py
├── core/
│   ├── domains/              # Domain entities (dataclasses)
│   ├── ports/                # Interfaces
│   ├── services/             # Business logic
│   └── commons/              # Constants, exceptions
└── infrastructure/
    ├── adapters/repositories/  # PostgreSQL implementations
    ├── database/               # Session manager
    ├── parsers/                # Question parser
    └── dependencies.py         # DI container

scripts/
├── init_db.sql              # Database schema
└── seed_questions.py        # Load from resources/

tests/                       # Mirror src/ structure

Makefile                     # Reliable commands
docker-compose.yml           # Container definitions
```

**Removed**:
- ❌ src/application/quiz/models.py
- ❌ src/application/quiz/serializers.py
- ❌ src/application/quiz/migrations/
- ❌ src/application/quiz/management/commands/
- ❌ src/application/quiz/services/ (duplicate of core/services/)
- ❌ src/application/flashcards/ (if unused)
- ❌ src/application/stats/ (if unused)

---

## Validation Checklist

Before marking complete, verify:

- [ ] Zero Django migration files exist
- [ ] Zero Django models.py files exist
- [ ] Zero serializers.py files exist
- [ ] Zero TODO comments in code
- [ ] `make start` works reliably
- [ ] `make stop` terminates cleanly
- [ ] `make seed` populates questions
- [ ] `make test` passes (all tests)
- [ ] All templates work or are removed
- [ ] Hexagonal architecture enforced (import checker)
- [ ] Can study AWS questions via API/UI
- [ ] Documentation updated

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
