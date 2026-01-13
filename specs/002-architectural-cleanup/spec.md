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
1. Fix `make start` - ensure clean startup
2. Fix `make stop` - properly kill processes
3. Fix `make test` - run in isolated environment
4. Add `make seed` - load questions from resources/
5. Improve Docker compose reliability
6. Add health checks

**Verification**: All make commands work on fresh install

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
