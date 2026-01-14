# Implementation Plan: Flashcard Spaced Repetition Learning System

**Branch**: `004-flashcard-learning` | **Date**: 2026-01-13 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `/specs/004-flashcard-learning/spec.md`

## Summary

Implement a flashcard-based spaced repetition learning system that extracts AWS exam concepts from structured markdown files and enables efficient memorization through the SM-2 algorithm. The system automatically schedules card reviews based on recall quality, with correctly recalled concepts appearing less frequently over time. User Story 1 (flashcard seeding) is **COMPLETED** with 33 flashcards successfully created. Remaining work includes web UI for study sessions (US2), flashcard browsing interface (US3), and progress tracking dashboard (US4).

## Technical Context

**Language/Version**: Python 3.12
**Primary Dependencies**: Django 5.1, PostgreSQL 16, psycopg2 (database adapter)
**Storage**: PostgreSQL with existing flashcards table (card_id, front, back, domain, topics[], ease_factor, interval_days, review_count, last_reviewed, next_review)
**Testing**: pytest with Django test client, existing test infrastructure
**Target Platform**: Linux server (Docker containers), web browser UI
**Project Type**: Web application (Django backend with HTML templates)
**Performance Goals**: Study session loads in <2s for 100+ cards, seed command completes in <30s for 50 files
**Constraints**: Front text ≤1000 chars, back text ≤2000 chars, topics array ≤5 tags, SM-2 intervals capped at 365 days
**Scale/Scope**: 100+ flashcards from concept markdown files, global flashcard state (not user-specific), 4 domains (Development, Security, Deployment, Troubleshooting)

## Constitution Check

*GATE: Constitution file is a template placeholder - no project-specific principles defined yet. Proceeding with standard Django best practices and existing project patterns.*

**Architectural Alignment**:
- ✅ Follows existing hexagonal architecture: Domain entities (FlashCard), Repository ports, Service implementations
- ✅ Reuses existing infrastructure: PostgreSQLFlashcardRepository, FlashcardServiceImpl with SM-2 algorithm
- ✅ Django management command pattern matches seed_from_resources.py convention
- ✅ No new external dependencies required

**Testing Requirements**:
- ✅ SM-2 algorithm already has comprehensive unit tests (tests/unit/services/test_flashcard_service.py)
- ✅ E2E spaced repetition tests exist (tests/integration/end_to_end/test_spaced_repetition.py)
- ⚠️  Web UI views will need new integration tests (to be created in Phase 2)

**Simplicity Check**:
- ✅ Leverages existing FlashCard entity, no schema changes needed
- ✅ Seed command is single-purpose: parse markdown → create flashcards
- ✅ No complex state management: flashcard state is persisted in database
- ⚠️  Review: Parser uses regex for YAML frontmatter - acceptable for structured known format

**Post-Design Re-check** (after Phase 1): Will verify web UI design follows Django template patterns and doesn't introduce unnecessary complexity.

## Project Structure

### Documentation (this feature)

```text
specs/004-flashcard-learning/
├── plan.md              # This file (implementation strategy)
├── spec.md              # Feature specification (completed)
├── research.md          # Phase 0: Research findings (if needed)
├── data-model.md        # Phase 1: Data structures and contracts
├── quickstart.md        # Phase 1: Usage guide and examples
└── tasks.md             # Phase 2: Detailed task breakdown (created by /speckit.tasks)
```

### Source Code (existing Django application)

```text
src/application/quiz/
├── management/commands/
│   ├── seed_flashcards.py         # ✅ COMPLETED - Parses markdown, creates flashcards
│   └── seed_from_resources.py     # Existing question seeding command
├── templates/quiz/
│   ├── flashcards/
│   │   ├── study.html             # TODO Phase 1 - Study session view
│   │   ├── list.html              # TODO Phase 1 - Browse flashcards
│   │   ├── detail.html            # TODO Phase 1 - Flashcard detail view
│   │   └── progress.html          # TODO Phase 1 - Progress dashboard
│   ├── index.html
│   └── question.html
├── views.py                        # TODO Phase 1 - Add flashcard views
├── urls.py                         # TODO Phase 1 - Add flashcard routes
├── schemas.py                      # Existing API schemas
└── services/
    └── quiz_service.py            # Existing quiz business logic

src/core/
├── domains/
│   └── flashcard.py               # ✅ EXISTS - FlashCard entity with SM-2 algorithm
├── services/
│   └── flashcard_service_impl.py  # ✅ EXISTS - review_card(), get_due_cards()
└── ports/
    ├── flashcard_service.py       # ✅ EXISTS - Service interface
    └── flashcard_repository.py    # ✅ EXISTS - Repository interface

src/infrastructure/
└── adapters/repositories/
    └── postgres_flashcard_repository.py  # ✅ COMPLETED - Fixed add_flashcard() for schema

tests/
├── unit/services/
│   └── test_flashcard_service.py  # ✅ EXISTS - SM-2 algorithm tests
├── integration/end_to_end/
│   └── test_spaced_repetition.py  # ✅ EXISTS - E2E spaced repetition tests
└── api/
    └── test_flashcard_views.py    # TODO Phase 1 - Web UI integration tests

resources/Exams/Developer-Associate/
├── 1.Development/Apps/            # ✅ 10 concept files parsed
├── 1.Development/Data Stores/     # ✅ 11 concept files parsed
├── 2.Security/Auth and Authorization/
├── 2.Security/Encryption/         # ✅ 5 concept files parsed
├── 3.Deployment/CICD/            # ✅ 3 concept files parsed
└── 4.Troubleshooting and Optimization/  # ✅ 2 concept files parsed
```

**Structure Decision**: Extends existing Django quiz application. Flashcard functionality integrates alongside existing quiz features. Management command follows established seed_from_resources.py pattern. Web UI will use Django templates with HTMX for interactive study sessions. Repository and service layers already exist from feature 001-complete-learning-entities.

## Complexity Tracking

*No constitution violations requiring justification. Project follows existing Django/hexagonal architecture patterns.*

---

## Phase 0: Research & Discovery ✅ COMPLETED

**Status**: Completed during implementation
**Deliverable**: `research.md` - Not needed, technical context already clear

**Findings Summary**:
- ✅ SM-2 algorithm already implemented in FlashCard.review() method
- ✅ PostgreSQL flashcards table schema confirmed (card_id, front, back, domain, topics[], SM-2 fields)
- ✅ Repository pattern exists with add_flashcard() method (required minor schema alignment fix)
- ✅ Concept markdown files use YAML frontmatter with t_summary, t_best_practice, t_insight, t_pitfall fields
- ✅ Django template infrastructure exists for rendering HTML views
- ✅ HTMX library available for interactive front-end without heavy JavaScript

**Technology Decisions**:
- Parser: Python regex for YAML frontmatter (adequate for known structured format)
- Web UI: Django templates + HTMX for study session interactivity
- No additional dependencies required

---

## Phase 1: Design & Contracts

**Status**: In Progress
**Deliverables**: `data-model.md`, `quickstart.md`, web UI designs

### Phase 1.1: Data Model Design

**Input**: FlashCard entity specification, database schema
**Output**: `data-model.md`

**Content to document**:

1. **FlashCard Entity** (already exists, document for completeness):
   ```python
   @dataclass
   class FlashCard:
       id: str                      # card_id from database
       category: str                # domain (Development, Security, etc.)
       front: str                   # Concept title + summary
       back: str                    # Best practices + insights + pitfalls
       ease_factor: float = 2.5     # SM-2 difficulty multiplier
       interval_days: int = 0       # Days until next review
       review_count: int = 0        # Total reviews
       repetitions: int = 0         # Consecutive successful reviews
       last_reviewed: str | None    # ISO timestamp
       next_review: str | None      # ISO timestamp
   ```

2. **StudySession (UI State)** - Not persisted, rendered in template:
   - Current flashcard being reviewed
   - Cards remaining in session
   - Domain filter (optional)
   - Review history for current session

3. **ReviewRequest (Form Data)**:
   ```python
   class ReviewRequest:
       card_id: str
       quality: int  # 0-5 rating
   ```

4. **ProgressStats (Derived Data)**:
   - Total flashcards count
   - Cards due today
   - Cards reviewed in last 7 days
   - Average ease factor
   - Per-domain breakdown (total, learning, mastered)

### Phase 1.2: API Contracts

**Input**: User story acceptance scenarios
**Output**: Web route definitions and view signatures

**Routes** (add to `src/application/quiz/urls.py`):
```python
flashcards_patterns = [
    path('study/', views.flashcard_study, name='flashcard_study'),          # GET: Load due cards, POST: Submit review
    path('browse/', views.flashcard_list, name='flashcard_list'),          # GET: List with filters
    path('detail/<str:card_id>/', views.flashcard_detail, name='detail'),  # GET: Show full card
    path('progress/', views.flashcard_progress, name='progress'),          # GET: Statistics dashboard
]
```

**View Signatures**:
```python
def flashcard_study(request):
    # GET: Load next due flashcard
    # POST: Submit quality rating, advance to next card
    # Returns: study.html with flashcard data

def flashcard_list(request):
    # GET params: domain (filter), search (text), page
    # Returns: list.html with paginated flashcards

def flashcard_detail(request, card_id):
    # Returns: detail.html with full flashcard content + stats

def flashcard_progress(request):
    # Returns: progress.html with statistics by domain
```

### Phase 1.3: Quickstart Guide

**Output**: `quickstart.md`

**Content**:
1. **Setup** (already complete):
   ```bash
   # Flashcards already seeded
   docker exec -it aws_exam_web bash -c "cd src/application && python manage.py seed_flashcards"
   # Result: 33 flashcards created
   ```

2. **Study Session**:
   ```bash
   # Navigate to http://localhost:8000/flashcards/study/
   # - View front of card
   # - Click "Reveal Answer"
   # - Rate quality 0-5
   # - Next card appears automatically
   ```

3. **Browse Flashcards**:
   ```bash
   # Navigate to http://localhost:8000/flashcards/browse/
   # - Filter by domain
   # - Search by content
   # - Click card to view details
   ```

4. **View Progress**:
   ```bash
   # Navigate to http://localhost:8000/flashcards/progress/
   # - See total/due/reviewed counts
   # - Domain breakdown with mastery levels
   # - Upcoming review calendar
   ```

5. **Re-seed After Content Updates**:
   ```bash
   python manage.py seed_flashcards  # Updates existing flashcards via upsert
   ```

### Phase 1.4: Template Wireframes

**Output**: HTML template structure (details in data-model.md)

**study.html**:
- Card front (prominent text)
- "Reveal Answer" button
- Card back (hidden initially, shown after reveal)
- Quality rating buttons (0-5 with labels: Again, Hard, Good, Easy, Perfect)
- Progress indicator (X of Y cards remaining)
- Domain badge

**list.html**:
- Domain filter dropdown
- Search input
- Table: Card ID | Domain | Front (truncated) | Next Review | Actions
- Pagination controls
- "Start Study Session" button

**detail.html**:
- Full front text
- Full back text
- Metadata: Domain, Topics, Ease Factor, Interval, Review Count
- Review history graph (optional enhancement)
- "Study This Card" button

**progress.html**:
- Summary cards: Total, Due Today, Reviewed (7d), Avg Ease
- Domain breakdown table: Domain | Total | Learning | Mastered | Avg Ease
- Calendar view: Next 30 days with counts
- Study recommendations: "Focus on Security (5 cards due)"

---

## Phase 2: Implementation Tasks

**Status**: Not started (will be created by `/speckit.tasks` command)
**Deliverable**: `tasks.md`

**Task Structure Preview**:

### Phase 2.1: User Story 1 - Seed Flashcards ✅ COMPLETED
- ✅ T001-T010: Management command, parsing logic, database integration
- ✅ Result: 33 flashcards seeded from concept markdown files

### Phase 2.2: User Story 2 - Study Sessions (P2 - Next Priority)
- T011-T020: Create study view, template, HTMX interactions
- T021-T025: Implement review submission, SM-2 calculation integration
- T026-T030: Add session state management, "no cards due" messaging

### Phase 2.3: User Story 3 - Browse Flashcards (P3)
- T031-T040: List view with pagination, filtering, search
- T041-T045: Detail view with full content display
- T046-T050: URL routing and navigation

### Phase 2.4: User Story 4 - Progress Dashboard (P3)
- T051-T060: Statistics calculation queries
- T061-T065: Progress dashboard template
- T066-T070: Domain breakdown and calendar visualization

### Phase 2.5: Testing & Polish
- T071-T080: Integration tests for web views
- T081-T085: E2E user journey tests
- T086-T090: Performance optimization (query caching, indexes)
- T091-T095: Documentation updates

**Estimated Effort**: 12-16 hours
- US2 Study Sessions: 4-5 hours (priority)
- US3 Browse Interface: 3-4 hours
- US4 Progress Dashboard: 3-4 hours
- Testing & Polish: 2-3 hours

---

## Phase 3: Deployment & Verification

**Deployment**:
- No new infrastructure required (uses existing Django app + PostgreSQL)
- Static files already configured
- Docker compose setup already working

**Verification Checklist**:
- [ ] 33+ flashcards exist in database with proper domain distribution
- [ ] Study session loads only due cards (next_review <= now)
- [ ] Quality rating 0-2 resets interval to 1 day
- [ ] Quality rating 3-5 advances card according to SM-2 algorithm
- [ ] Browse page shows all flashcards with working filters
- [ ] Progress dashboard displays accurate statistics
- [ ] Re-running seed command updates existing cards without duplicates
- [ ] All web views render properly with responsive design
- [ ] Integration tests pass for all user stories

**Success Metrics**:
- Study session loads in <2 seconds
- User can review 10 flashcards in <5 minutes
- Database queries optimized (use indexes on next_review, domain)
- SM-2 intervals match specification for all quality ratings

---

## Dependencies & Risks

### Completed Dependencies
- ✅ FlashCard entity with SM-2 algorithm
- ✅ PostgreSQLFlashcardRepository with add_flashcard()
- ✅ FlashcardServiceImpl with review_card() and get_due_cards()
- ✅ Concept markdown files with YAML frontmatter
- ✅ Seed command creating 33 flashcards

### Remaining Dependencies
- Django template system (already available)
- HTMX library for interactive study session (already included in project)
- CSS framework (Bootstrap/Tailwind already in use)

### Risks & Mitigations
1. **Risk**: YAML frontmatter inconsistencies across markdown files
   - **Mitigation**: Parser skips files without t_summary, logs warnings

2. **Risk**: Performance degradation with 100+ flashcards
   - **Mitigation**: Add database index on next_review column, use pagination

3. **Risk**: Users confused by quality rating scale (0-5)
   - **Mitigation**: Provide clear labels (Again, Hard, Good, Easy, Perfect) with tooltips

4. **Risk**: SM-2 algorithm edge cases (ease factor limits, interval caps)
   - **Mitigation**: Already handled in FlashCard.review() with unit tests

---

## Notes

- User Story 1 (seed flashcards) is **production-ready** - 33 flashcards successfully created
- Focus shifts to web UI implementation (US2-4) to enable actual learning workflows
- SM-2 algorithm and repository infrastructure already tested and working
- No schema changes needed - existing flashcards table has all required fields
- Future enhancement: User-specific progress tracking (currently global flashcard state)
- Consider adding keyboard shortcuts for study session (Space = reveal, 0-5 = rate quality)
