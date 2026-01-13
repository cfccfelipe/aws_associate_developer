# Tasks: Database Seeding & Admin Interface

**Feature Branch**: `003-implement-database-seeding`
**Created**: 2026-01-13
**Input**: Design documents from `/specs/003-implement-database-seeding/`
**Prerequisites**: plan.md ✅, spec.md ✅, research.md ✅, data-model.md ✅, contracts/ ✅

**Tests**: Not explicitly requested in specification - focusing on implementation only per feature requirements.

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

---

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US0, US1, US2, US3)
- All paths shown are relative to repository root: `/home/fortune/aws_exam/`

---

## Phase 1: Setup (Project Structure)

**Purpose**: Ensure directory structure exists for new management command

- [ ] T001 Create Django management command directory structure at `src/application/quiz/management/commands/` if not exists

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Critical validation that MUST be complete before ANY implementation begins

**⚠️ CRITICAL**: No coding work can begin until User Story 0 (P0) is complete

- [ ] T002 [US0] Download AWS Developer Associate exam guide PDF from https://docs.aws.amazon.com/pdfs/aws-certification/latest/examguides/aws-certification-exam-guides.pdf
- [ ] T003 [US0] Review exam guide pages 50-68 and document official exam domains with percentage breakdown in `specs/003-implement-database-seeding/exam-guide-validation.md`
- [ ] T004 [US0] Create comparison table in exam-guide-validation.md mapping official task statements to markdown file coverage
- [ ] T005 [US0] Document required AWS services list from exam guide in exam-guide-validation.md
- [ ] T006 [US0] Identify any gaps or misalignments in existing markdown questions and document recommendations
- [ ] T007 [US0] Complete all 8 acceptance criteria checkboxes in exam-guide-validation.md and get approval before proceeding

**Checkpoint**: Exam validation complete - implementation can now begin

---

## Phase 3: User Story 1 - Seed Database from Markdown Files (Priority: P1) 🎯 MVP

**Goal**: Parse 1800+ AWS exam questions from 4 markdown files and populate PostgreSQL database with upsert behavior

**Independent Test**: Run `python manage.py seed_questions` and verify database contains questions via `SELECT COUNT(*) FROM questions;` or Django shell. Success = 1600+ questions after seeding (accounting for <10% parsing errors).

### Implementation for User Story 1

- [ ] T008 [P] [US1] Create management command file `src/application/quiz/management/commands/seed_questions.py` with BaseCommand boilerplate and help text
- [ ] T009 [P] [US1] Implement regex patterns for markdown parsing in seed_questions.py (question start: `^\d+\.`, options: `^[A-D]\.`, answer: `^Correct Answer: ([A-D])$`, explanation: `^[✔✖]`)
- [ ] T010 [US1] Implement state machine parser with 5 states (SEEKING_QUESTION, IN_QUESTION, IN_OPTIONS, IN_ANSWER, COMPLETE) in seed_questions.py
- [ ] T011 [US1] Implement parse_question_block() function that extracts question text, 4 options, correct answer, and explanation from markdown lines
- [ ] T012 [US1] Implement generate_question_id() function that creates format `{Domain}_{number}` (e.g., "Development_001")
- [ ] T013 [US1] Implement parse_markdown_file() function that reads file line-by-line, uses state machine, returns List[Question] domain objects
- [ ] T014 [US1] Implement error handling for parsing errors (missing options, invalid answer, empty text) with logging to stderr
- [ ] T015 [US1] Implement domain inference from filename (Development question.md → "Development", Optimization question.md → "Troubleshooting and Optimization")
- [ ] T016 [US1] Implement Command.handle() method that processes all 4 markdown files: Development question.md (2050 lines), Security question.md (1258 lines), Deployment question.md (983 lines), Optimization question.md (882 lines)
- [ ] T017 [US1] Add transaction.atomic() wrapper around repository.save_many() call for atomic bulk insert with upsert
- [ ] T018 [US1] Add progress logging (stdout) showing processing status per file: questions found, parsed, skipped
- [ ] T019 [US1] Add summary statistics output: total processed, successfully saved, skipped errors, time elapsed
- [ ] T020 [US1] Implement exit code logic: 0 (success), 1 (partial with >10% errors), 2 (database error), 3 (file error)
- [ ] T021 [US1] Test command by running: `cd src/application && python manage.py seed_questions` and verify database populated
- [ ] T022 [US1] Verify upsert behavior by running command twice and confirming no duplicates: `SELECT id, COUNT(*) FROM questions GROUP BY id HAVING COUNT(*) > 1;`
- [ ] T023 [US1] Verify question distribution matches spec: Development (450-550), Security (280-330), Deployment (230-280), Troubleshooting and Optimization (180-230)

**Checkpoint**: At this point, database should contain 1600+ questions from markdown files, command is idempotent

---

## Phase 4: User Story 2 - Browse Questions in Django Admin (Priority: P2)

**Goal**: Provide Django admin interface for viewing and filtering questions with pagination, domain/difficulty filters, and text search

**Independent Test**: Access `http://localhost:8000/admin/quiz/question/` with admin credentials, see paginated list of questions, use filters and search. Success = list displays correctly with 50 questions per page.

### Implementation for User Story 2

- [ ] T024 [US2] Open `src/application/quiz/admin.py` and import necessary Django admin modules (admin.ModelAdmin, admin.site.register)
- [ ] T025 [US2] Create QuestionAdmin class extending admin.ModelAdmin in admin.py
- [ ] T026 [P] [US2] Configure list_display in QuestionAdmin: ('id', 'domain', 'truncated_text', 'difficulty', 'created_at')
- [ ] T027 [P] [US2] Implement truncated_text() method in QuestionAdmin that returns first 80 characters of text with "..." suffix
- [ ] T028 [P] [US2] Configure list_filter in QuestionAdmin: ('domain', 'difficulty') for sidebar filtering
- [ ] T029 [P] [US2] Configure search_fields in QuestionAdmin: ('text', 'explanation') for text search functionality
- [ ] T030 [P] [US2] Configure list_per_page = 50 in QuestionAdmin for pagination
- [ ] T031 [P] [US2] Configure ordering = ('id',) in QuestionAdmin for default sort order
- [ ] T032 [US2] Register Question model with QuestionAdmin using admin.site.register(Question, QuestionAdmin)
- [ ] T033 [US2] Configure fieldsets in QuestionAdmin for detail view with 4 sections: Question Info, Options, Answer Details, Metadata
- [ ] T034 [US2] Set readonly_fields = ('id', 'created_at') in QuestionAdmin
- [ ] T035 [US2] Test admin list view by starting Django server and accessing /admin/quiz/question/
- [ ] T036 [US2] Verify domain filter shows 4 options: Development, Security, Deployment, Troubleshooting and Optimization
- [ ] T037 [US2] Verify difficulty filter shows 3 options: easy, medium, hard
- [ ] T038 [US2] Verify search functionality returns relevant questions when searching text
- [ ] T039 [US2] Verify pagination works correctly with Next/Previous links
- [ ] T040 [US2] Click on a question row and verify detail page shows all fields correctly formatted

**Checkpoint**: Admin interface fully functional for browsing and viewing questions

---

## Phase 5: User Story 3 - Create New Question via Admin (Priority: P3)

**Goal**: Allow administrators to create new questions through Django admin form with 4 separate option fields, domain dropdown, and validation

**Independent Test**: Click "Add Question" in admin, fill form with valid data, save, and verify new question appears in quiz application. Success = question created with ID format `Custom_{timestamp}`.

### Implementation for User Story 3

- [ ] T041 [P] [US3] Create QuestionAdminForm class extending forms.ModelForm in admin.py
- [ ] T042 [P] [US3] Add 4 separate form fields in QuestionAdminForm: option_a, option_b, option_c, option_d (all CharField with TextInput widget)
- [ ] T043 [US3] Override __init__() method in QuestionAdminForm to populate option_a/b/c/d from options JSONB field when editing existing question
- [ ] T044 [US3] Implement clean_correct_answer() method that validates answer is one of: A, B, C, D (raise ValidationError if not)
- [ ] T045 [US3] Override save() method in QuestionAdminForm to construct options JSONB dict from 4 separate fields: {"A": option_a, "B": option_b, "C": option_c, "D": option_d}
- [ ] T046 [US3] Implement auto-generate ID logic in save() for new questions: format `Custom_{timestamp}` using datetime.now().strftime('%Y%m%d%H%M%S')
- [ ] T047 [US3] Add form validation to ensure all 4 option fields are filled (required=True)
- [ ] T048 [US3] Add form validation to ensure question text is at least 10 characters
- [ ] T049 [US3] Configure QuestionAdmin to use QuestionAdminForm: form = QuestionAdminForm
- [ ] T050 [US3] Update fieldsets in QuestionAdmin to include option_a, option_b, option_c, option_d fields in Options section
- [ ] T051 [US3] Configure domain field as Select dropdown with 4 choices: Development, Security, Deployment, Troubleshooting and Optimization
- [ ] T052 [US3] Configure difficulty field as Select dropdown with 3 choices: easy, medium, hard
- [ ] T053 [US3] Set topics field as Textarea with help_text indicating empty array [] for manual questions
- [ ] T054 [US3] Test create functionality by clicking "Add Question" and filling all fields
- [ ] T055 [US3] Verify auto-generated ID follows Custom_{timestamp} format
- [ ] T056 [US3] Verify validation errors appear when: correct_answer is invalid, required fields empty, text too short
- [ ] T057 [US3] Create test question and verify it appears in admin list and is accessible via quiz application
- [ ] T058 [US3] Test edit functionality by modifying existing question, saving, and verifying changes persist
- [ ] T059 [US3] Verify options JSONB is correctly reconstructed from 4 separate fields on save

**Checkpoint**: Admin interface fully supports CRUD operations for questions

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Final verification, documentation, and cleanup

- [ ] T060 [P] Verify all 65 existing questions from feature 002 are still present after seeding (check for IDs that don't match seeded pattern)
- [ ] T061 [P] Run performance benchmark: seed command should complete in <30 seconds for 1800 questions
- [ ] T062 [P] Verify admin list page loads in <3 seconds with pagination
- [ ] T063 Update quickstart.md with actual command output examples from testing
- [ ] T064 [P] Verify all acceptance criteria from spec.md are met for User Stories 1, 2, 3
- [ ] T065 [P] Check code follows Django conventions: management command location, admin registration, form validation
- [ ] T066 Run final verification: seed command + admin access + create question + verify in database
- [ ] T067 Update plan.md with Phase 2 completion summary and metrics (tasks completed, lines of code, test results)

---

## Dependencies & Execution Order

### Phase Dependencies

1. **Setup (Phase 1)**: No dependencies - can start immediately
2. **Foundational (Phase 2 - US0)**: Depends on Setup completion - **BLOCKS all implementation work**
3. **User Story 1 (Phase 3)**: Depends on Foundational phase completion - Core MVP functionality
4. **User Story 2 (Phase 4)**: Depends on US1 completion (needs seeded data to display)
5. **User Story 3 (Phase 5)**: Depends on US2 completion (extends existing admin interface)
6. **Polish (Phase 6)**: Depends on all user stories being complete

### Critical Path

```
T001 (Setup) 
  → T002-T007 (US0 Exam Validation - BLOCKER) 
    → T008-T023 (US1 Seeding - MVP) 
      → T024-T040 (US2 Browse Admin) 
        → T041-T059 (US3 Create Admin) 
          → T060-T067 (Polish)
```

### User Story Independence

- **US1 (Seeding)**: Fully independent once US0 complete - delivers standalone value
- **US2 (Browse)**: Depends on US1 for data to display, but interface is independent
- **US3 (Create)**: Builds on US2 admin interface, adds write capability

### Parallel Opportunities Within Each Phase

**Phase 3 (US1) Parallelizable Tasks**:
- T008 (command file creation) and T009 (regex patterns) can run simultaneously
- T026-T031 in Phase 4 (admin configuration) are all independent

**Phase 4 (US2) Parallelizable Tasks**:
- T026, T027, T028, T029, T030, T031 (all admin list configurations) are independent

**Phase 5 (US3) Parallelizable Tasks**:
- T041, T042 (form class and fields) can run in parallel

**Phase 6 (Polish) Parallelizable Tasks**:
- T060, T061, T062, T064, T065 (all verification tasks) are independent

---

## Implementation Strategy

### MVP-First Approach

**Minimum Viable Product**: User Story 1 (Phase 3) alone delivers core value
- Admin can seed 1800+ questions from markdown files
- Database populated with exam content
- Quiz application has questions to serve users

**Incremental Delivery**:
1. **Week 1**: US0 validation + US1 seeding = Database populated
2. **Week 2**: US2 browse admin = Visibility into questions
3. **Week 3**: US3 create admin = Full CRUD capability

### Risk Mitigation

**Blocker**: Exam validation (US0) MUST complete before coding starts
- **Mitigation**: Schedule US0 first, get approval, then proceed with implementation

**Risk**: Markdown parsing errors above 10% threshold
- **Mitigation**: Implement robust error handling, skip malformed questions, log errors

**Risk**: Performance degrades with 1800+ questions
- **Mitigation**: Use bulk insert, pagination, database indexes

---

## Success Metrics

- ✅ **US0**: Exam validation completed, 8 checkboxes approved
- ✅ **US1**: 1600+ questions seeded successfully (<10% parsing errors)
- ✅ **US2**: Admin list page loads in <3 seconds, filters work correctly
- ✅ **US3**: New questions can be created with auto-generated IDs
- ✅ **Performance**: Seed command completes in <30 seconds
- ✅ **Quality**: No database duplicates, upsert behavior works correctly
- ✅ **Integration**: All 65 existing questions preserved after seeding

---

## Estimated Effort

| Phase | Tasks | Estimated Time |
|-------|-------|----------------|
| Phase 1: Setup | 1 task | 5 minutes |
| Phase 2: Foundational (US0) | 6 tasks | 2-4 hours |
| Phase 3: User Story 1 (Seeding) | 16 tasks | 6-8 hours |
| Phase 4: User Story 2 (Browse) | 17 tasks | 3-4 hours |
| Phase 5: User Story 3 (Create) | 19 tasks | 4-5 hours |
| Phase 6: Polish | 8 tasks | 1-2 hours |
| **Total** | **67 tasks** | **16-23 hours** |

---

## Notes

- **Tests not included**: Specification does not explicitly request test tasks. Focus is on implementation and verification through manual testing.
- **Existing infrastructure reused**: Question model, PostgreSQL repository, Django admin framework all exist. This feature adds management command and customizes admin interface.
- **Idempotent design**: Seed command can be run multiple times safely thanks to upsert behavior (ON CONFLICT DO UPDATE).
- **Performance optimized**: Bulk insert with single transaction, pre-compiled regex, streaming file reading.
- **Path conventions**: All paths relative to repo root `/home/fortune/aws_exam/`
