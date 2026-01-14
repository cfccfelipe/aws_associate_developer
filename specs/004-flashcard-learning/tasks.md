# Tasks: Flashcard Spaced Repetition Learning System

**Feature Branch**: `004-flashcard-learning`
**Created**: 2026-01-13
**Input**: Design documents from `/specs/004-flashcard-learning/`
**Prerequisites**: plan.md ✅, spec.md ✅

**Tests**: Not explicitly requested in specification - focusing on implementation with integration tests for web UI.

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

---

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3, US4)
- All paths shown are relative to repository root: `/home/fortune/aws_exam/`

---

## Phase 1: User Story 1 - Seed Flashcards from Concept Files ✅ COMPLETED

**Goal**: Parse markdown files with YAML frontmatter and populate flashcards table with concept explanations

**Status**: COMPLETED - 33 flashcards successfully seeded

**Summary of Completed Work**:
- [X] T001 [US1] Created management command `src/application/quiz/management/commands/seed_flashcards.py`
- [X] T002 [US1] Implemented YAML frontmatter parsing with regex for t_summary, t_best_practice, t_insight, t_pitfall fields
- [X] T003 [US1] Implemented file discovery excluding question files (*question*.md, Concepts.md, etc.)
- [X] T004 [US1] Implemented domain extraction from directory structure (1.Development, 2.Security, etc.)
- [X] T005 [US1] Implemented flashcard front/back content generation with cleaned wiki-links
- [X] T006 [US1] Implemented card_id generation from file path
- [X] T007 [US1] Added --dry-run, --clear, --domain filter options
- [X] T008 [US1] Fixed PostgreSQLFlashcardRepository.add_flashcard() to match database schema (card_id vs user_id)
- [X] T009 [US1] Added ON CONFLICT upsert behavior for idempotent seeding
- [X] T010 [US1] Verified 33 flashcards created with proper domain distribution

**Result**:
- Development: 21 flashcards
- Security: 5 flashcards
- Deployment: 5 flashcards
- Troubleshooting: 2 flashcards

---

## Phase 2: User Story 2 - Study Flashcards with Spaced Repetition (Priority: P2) ✅ COMPLETED

**Goal**: Implement web UI for studying due flashcards with quality rating and SM-2 algorithm integration

**Independent Test**: Navigate to `/flashcards/study/`, see next due flashcard, reveal answer, rate quality 0-5, verify next flashcard loads and SM-2 intervals update correctly.

### URL Routing & Views

- [X] T011 [P] [US2] Add flashcard URL patterns to `src/application/flashcards/urls.py` with namespace 'flashcards'
- [X] T012 [P] [US2] Create flashcard_study view function in `src/application/flashcards/views.py` handling GET (load due card) and POST (submit review)
- [X] T013 [US2] Implement get_next_due_flashcard() logic: query flashcards where next_review <= now, order by next_review ASC, limit 1
- [X] T014 [US2] Implement review submission handling: validate quality 0-5, call FlashcardServiceImpl.review_card(), redirect to next card

### Templates - Study Session

- [X] T015 [P] [US2] Create template `src/application/quiz/templates/flashcards/study.html` extending base.html
- [X] T016 [US2] Implement flashcard display: front text in large card with "Reveal Answer" button
- [X] T017 [US2] Implement back text display (hidden initially, shown via JavaScript toggle)
- [X] T018 [US2] Add quality rating buttons: 0 (Again), 1 (Hard), 2 (Difficult), 3 (Good), 4 (Easy), 5 (Perfect) with tooltips
- [X] T019 [US2] Add progress indicator showing cards remaining in session
- [X] T020 [US2] Add domain badge displaying flashcard category
- [X] T021 [US2] Implement "No cards due" message with next review date when queue is empty
- [X] T022 [US2] Add keyboard shortcuts: Space = reveal answer, 0-5 keys = rate quality

### Service Integration

- [X] T023 [US2] Verify FlashcardServiceImpl.review_card() correctly updates ease_factor, interval_days, repetitions, next_review
- [X] T024 [US2] Verify FlashcardServiceImpl.get_due_cards() returns only cards with next_review <= current timestamp
- [X] T025 [US2] Add error handling for invalid card_id or quality rating out of range

### Testing

- [ ] T026 [US2] Write integration test: GET /flashcards/study/ returns 200 with due flashcard
- [ ] T027 [US2] Write integration test: POST /flashcards/study/ with quality=5 updates flashcard and redirects
- [ ] T028 [US2] Write integration test: Quality rating < 3 resets interval to 1 day
- [ ] T029 [US2] Write integration test: Quality rating >= 4 increases ease_factor and extends interval
- [ ] T030 [US2] Write integration test: When no cards due, shows "No cards due" message
- [ ] T031 [US2] Verify study session workflow: load card → reveal → rate → next card → complete

**Checkpoint**: At this point, users can study flashcards with proper spaced repetition scheduling

---

## Phase 3: User Story 3 - Browse Flashcards by Domain (Priority: P3) ✅ COMPLETED

**Goal**: Provide browsing interface with domain filtering, search, and pagination

**Independent Test**: Navigate to `/flashcards/browse/`, verify list shows all flashcards, test domain filter and search, click card to see details.

### List View

- [X] T032 [P] [US3] Create flashcard_list view in `src/application/flashcards/views.py` with pagination (20 per page)
- [X] T033 [P] [US3] Implement domain filter: GET parameter ?domain=Development filters results
- [X] T034 [P] [US3] Implement search: GET parameter ?search=term searches front and back text
- [X] T035 [US3] Implement sorting: ?sort=next_review orders by urgency, ?sort=domain alphabetically
- [X] T036 [US3] Add "Start Study Session" button that redirects to study view with filtered cards

### List Template

- [X] T037 [P] [US3] Create template `src/application/flashcards/templates/flashcards/browse.html`
- [X] T038 [US3] Implement domain filter dropdown with options: All, Development, Security, Deployment, Troubleshooting
- [X] T039 [US3] Implement search input field with form submission
- [X] T040 [US3] Implement flashcard table: Card ID | Domain | Front (truncated 100 chars) | Next Review | Actions
- [X] T041 [US3] Add pagination controls: Previous, Page X of Y, Next
- [X] T042 [US3] Add "View Details" link for each flashcard row

### Detail View

- [X] T043 [P] [US3] Create flashcard_detail view in `src/application/flashcards/views.py` accepting card_id parameter
- [X] T044 [US3] Query flashcard by card_id, return 404 if not found
- [X] T045 [P] [US3] Create template `src/application/flashcards/templates/flashcards/detail.html`
- [X] T046 [US3] Display full front text without truncation
- [X] T047 [US3] Display full back text with proper formatting (markdown/line breaks)
- [X] T048 [US3] Display metadata: Domain, Topics (array), Ease Factor, Interval Days, Review Count, Repetitions
- [X] T049 [US3] Display timestamps: Last Reviewed, Next Review (formatted as human-readable dates)
- [X] T050 [US3] Add "Study This Card" button that starts study session with this specific card

### Testing

- [ ] T051 [US3] Write integration test: GET /flashcards/browse/ returns 200 with paginated list
- [ ] T052 [US3] Write integration test: Domain filter works correctly
- [ ] T053 [US3] Write integration test: Search returns matching flashcards
- [ ] T054 [US3] Write integration test: Pagination controls work (next/previous)
- [ ] T055 [US3] Write integration test: GET /flashcards/detail/<card_id>/ returns full flashcard
- [ ] T056 [US3] Write integration test: Detail view shows 404 for invalid card_id

**Checkpoint**: Users can browse all flashcards and access detailed information

---

## Phase 4: User Story 4 - Track Learning Progress by Domain (Priority: P3) ✅ COMPLETED

**Goal**: Display learning statistics and progress metrics to motivate continued study

**Independent Test**: Review 10 flashcards, navigate to `/flashcards/progress/`, verify statistics show correct counts, ease factors, and domain breakdown.

### Statistics Calculation

- [X] T057 [P] [US4] Implement get_flashcard_statistics() function in views or service layer
- [X] T058 [US4] Calculate total flashcards count
- [X] T059 [US4] Calculate cards due today (next_review <= current date)
- [X] T060 [US4] Calculate cards reviewed in last 7 days (last_reviewed >= 7 days ago)
- [X] T061 [US4] Calculate average ease_factor across all flashcards
- [X] T062 [US4] Calculate per-domain breakdown: total, learning (repetitions < 3), mastered (repetitions >= 3), avg ease_factor
- [X] T063 [US4] Calculate upcoming review calendar: count of cards due for next 30 days

### Progress Dashboard View

- [X] T064 [P] [US4] Create flashcard_progress view in `src/application/flashcards/views.py`
- [X] T065 [US4] Query statistics using PostgreSQL aggregation functions (COUNT, AVG, GROUP BY)
- [X] T066 [P] [US4] Create template `src/application/flashcards/templates/flashcards/progress.html`

### Progress Template

- [X] T067 [US4] Implement summary cards: Total Flashcards, Due Today, Reviewed (7d), Avg Ease Factor
- [X] T068 [US4] Implement domain breakdown table: Domain | Total | Learning | Mastered | Avg Ease
- [X] T069 [US4] Implement upcoming review calendar: display next 30 days with card counts per day
- [X] T070 [US4] Add study recommendations: "Focus on Security (5 cards due)" based on due counts
- [X] T071 [US4] Add visual indicators: progress bars for mastery percentage per domain
- [X] T072 [US4] Show helpful message when no review history exists: "Start your first study session"

### Testing

- [ ] T073 [US4] Write integration test: GET /flashcards/progress/ returns 200 with statistics
- [ ] T074 [US4] Write integration test: Statistics calculations are accurate
- [ ] T075 [US4] Write integration test: Domain breakdown shows correct counts
- [ ] T076 [US4] Write integration test: Calendar shows correct due dates
- [ ] T077 [US4] Write integration test: Progress page handles zero reviews gracefully

**Checkpoint**: Users can track their learning progress and identify areas needing focus

---

## Phase 5: Polish & Cross-Cutting Concerns

**Purpose**: Final verification, optimization, and documentation

### Performance Optimization

- [ ] T078 [P] Add database index on flashcards.next_review for faster due card queries
- [ ] T079 [P] Add database index on flashcards.domain for faster filtering
- [ ] T080 [US2] Optimize study session query: ensure query plan uses indexes
- [ ] T081 [US3] Optimize browse list query with pagination: use LIMIT/OFFSET efficiently
- [ ] T082 [US4] Optimize statistics queries: use database aggregations instead of Python loops

### UI/UX Enhancements

- [ ] T083 [P] Add consistent navigation menu with links to Study, Browse, Progress
- [ ] T084 [P] Style flashcard templates with existing CSS framework (Bootstrap/Tailwind)
- [ ] T085 [US2] Add animations for card flip/reveal in study session
- [ ] T086 [US3] Add table sorting arrows for sortable columns
- [ ] T087 [US4] Add chart visualization for review calendar (optional: use Chart.js)

### Documentation

- [ ] T088 [P] Update `specs/004-flashcard-learning/quickstart.md` with actual usage examples
- [ ] T089 [P] Add screenshots to quickstart guide showing each view
- [ ] T090 [P] Document keyboard shortcuts in study session help text
- [ ] T091 Create README section explaining flashcard seeding workflow
- [ ] T092 Document SM-2 algorithm parameters and tuning options

### Final Verification

- [ ] T093 Run full test suite: pytest tests/api/test_flashcard_views.py
- [ ] T094 Verify all acceptance criteria from spec.md are met for US2, US3, US4
- [ ] T095 Test complete user journey: Seed → Study 10 cards → Browse → Check Progress
- [ ] T096 Verify responsive design: test on mobile/tablet screen sizes
- [ ] T097 Verify accessibility: keyboard navigation, screen reader labels
- [ ] T098 Load test: verify study session performs with 100+ flashcards
- [ ] T099 Verify seed command idempotency: re-run doesn't create duplicates
- [ ] T100 Final code review: check for code smells, improve readability

### Deployment Preparation

- [ ] T101 [P] Verify Docker compose configuration includes no new dependencies
- [ ] T102 [P] Verify database migrations (if any schema changes needed)
- [ ] T103 Update main navigation to include Flashcards menu item
- [ ] T104 Add flashcard feature flag (optional: for gradual rollout)
- [ ] T105 Document deployment steps in plan.md

---

## Dependencies & Execution Order

### Phase Dependencies

1. **User Story 1 (Phase 1)**: ✅ COMPLETED - Flashcards seeded
2. **User Story 2 (Phase 2)**: Depends on US1 completion - Core study functionality
3. **User Story 3 (Phase 3)**: Independent of US2 - Can implement in parallel
4. **User Story 4 (Phase 4)**: Depends on US2 (needs review history) - Statistics require actual usage data
5. **Polish (Phase 5)**: Depends on all user stories being complete

### Critical Path

```
✅ US1 Complete (Seeding)
  → US2 (Study Sessions) - NEXT PRIORITY
    → US4 (Progress Dashboard) - Requires review data

  → US3 (Browse Interface) - Can start in parallel with US2
```

### User Story Independence

- **US1 (Seeding)**: ✅ Fully complete - 33 flashcards available
- **US2 (Study)**: Core learning workflow - highest priority for user value
- **US3 (Browse)**: Independent of US2 - can develop simultaneously
- **US4 (Progress)**: Depends on US2 for meaningful data but interface can be built first

### Parallel Opportunities Within Each Phase

**Phase 2 (US2) Parallelizable Tasks**:
- T011 (URL routing) and T012 (view function) can run simultaneously
- T015-T022 (template creation) are independent once view exists
- T026-T031 (tests) can be written in parallel with implementation

**Phase 3 (US3) Parallelizable Tasks**:
- T032, T033, T034 (list view logic) are independent
- T037-T042 (list template) can start once view exists
- T043-T050 (detail view + template) fully independent of list view
- T051-T056 (tests) can run in parallel

**Phase 4 (US4) Parallelizable Tasks**:
- T057-T063 (statistics calculations) can be prototyped independently
- T066 (template) can start with mock data before calculations complete
- T067-T072 (template sections) are independent components

**Phase 5 (Polish) Parallelizable Tasks**:
- T078, T079 (database indexes) are independent
- T083, T084, T085 (UI enhancements) can run simultaneously
- T088-T092 (documentation) fully parallelizable

---

## Implementation Strategy

### MVP-First Approach

**Minimum Viable Product**: User Story 2 (Study Sessions) delivers core value
- User can study due flashcards with spaced repetition
- Quality ratings properly update SM-2 intervals
- System tracks which cards are due for review

**Incremental Delivery**:
1. **Week 1**: US2 Study Sessions = Core learning workflow functional
2. **Week 2**: US3 Browse Interface = Discovery and exploration capability
3. **Week 3**: US4 Progress Dashboard = Motivation and tracking
4. **Week 4**: Polish & Optimization = Production-ready quality

### Risk Mitigation

**Risk**: HTMX/JavaScript complexity in study session
- **Mitigation**: Start with simple form POST, add progressive enhancement

**Risk**: Performance degradation with many due cards
- **Mitigation**: Implement pagination in study session, limit to 20 cards per session

**Risk**: Statistics queries slow with large dataset
- **Mitigation**: Use database aggregations, add indexes, consider caching

---

## Success Metrics

- ✅ **US1**: 33 flashcards seeded across 4 domains
- [ ] **US2**: Study session loads in <2 seconds, supports 10 cards/5 minutes
- [ ] **US3**: Browse page loads 100 flashcards with pagination in <2 seconds
- [ ] **US4**: Progress dashboard calculates stats in <1 second
- [ ] **Performance**: All pages responsive, queries use indexes
- [ ] **Quality**: All integration tests pass, code coverage >80%
- [ ] **UX**: Keyboard shortcuts work, responsive on mobile

---

## Estimated Effort

| Phase | Tasks | Estimated Time |
|-------|-------|----------------|
| Phase 1: US1 Seeding | ✅ Completed | 4 hours (done) |
| Phase 2: US2 Study Sessions | 21 tasks | 4-5 hours |
| Phase 3: US3 Browse Interface | 25 tasks | 3-4 hours |
| Phase 4: US4 Progress Dashboard | 21 tasks | 3-4 hours |
| Phase 5: Polish | 28 tasks | 2-3 hours |
| **Total** | **105 tasks** | **16-20 hours** |

**Remaining Work**: 12-16 hours (excluding completed US1)

---

## Notes

- **US1 is production-ready**: 33 flashcards successfully seeded, upsert behavior confirmed
- **Focus on US2 next**: Study sessions deliver immediate learning value
- **US3 can start in parallel**: Browse interface is independent of study workflow
- **US4 requires US2 data**: Progress stats meaningful only after reviews occur
- **SM-2 algorithm tested**: Unit and E2E tests already verify correct interval calculations
- **No schema changes needed**: Existing flashcards table supports all features
- **HTMX already available**: Project uses HTMX for dynamic interactions
- **Bootstrap styling**: Existing CSS framework provides consistent UI
- **Future enhancement**: User-specific progress (currently global flashcard state)
