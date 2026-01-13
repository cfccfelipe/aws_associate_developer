# Feature Specification: Database Seeding & Admin Interface for AWS Exam Questions

**Feature Branch**: `003-implement-database-seeding`  
**Created**: 2026-01-13  
**Status**: Draft  
**Input**: User description: "Implement database seeding system to parse AWS exam questions from markdown files and populate PostgreSQL database. Add Django admin interface for question management."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Seed Database from Markdown Files (Priority: P1)

Administrator runs a command to import AWS exam questions from existing markdown files into the PostgreSQL database. The system parses 2000+ questions from 4 domain files (Development, Security, Deployment, Troubleshooting), extracts question text, 4 multiple-choice options, correct answer, and explanation, then inserts them into the database.

**Why this priority**: This is the foundation - without seeded data, the quiz application has no questions to serve. Delivers immediate value by populating the empty database with actual AWS exam content.

**Independent Test**: Can be fully tested by running `python manage.py seed_questions` command and verifying questions appear in database via SQL query or Django shell. Delivers 2000+ usable questions for the quiz feature.

**Acceptance Scenarios**:

1. **Given** markdown files exist in `resources/Exams/Developer-Associate/` with proper format, **When** admin runs `python manage.py seed_questions`, **Then** all questions are parsed and inserted into `questions` table with correct domain, options, answer, and explanation
2. **Given** database already contains some questions, **When** admin runs seed command again, **Then** duplicate questions are skipped or updated (upsert behavior), no errors occur
3. **Given** a markdown file has malformed question (missing options or answer), **When** seed command runs, **Then** system logs error for that question, skips it, and continues processing remaining questions
4. **Given** seed command completes successfully, **When** admin queries database, **Then** questions are distributed correctly: Development (~500 questions), Security (~300), Deployment (~250), Troubleshooting (~200)

---

### User Story 2 - Browse Questions in Django Admin (Priority: P2)

Administrator logs into Django admin interface at `/admin/` and views list of all questions with filtering by domain, difficulty, and search by text. Each question row shows ID, domain, first 50 characters of text, difficulty, and created date.

**Why this priority**: Provides visibility into what's in the database. Essential for verifying seed operation worked correctly and for managing question content.

**Independent Test**: Can be tested by accessing `/admin/quiz/question/` with admin credentials, seeing list of questions, and using filter sidebar. Delivers read-only database inspection capability.

**Acceptance Scenarios**:

1. **Given** admin user is logged into Django admin, **When** they navigate to Questions section, **Then** they see paginated list of all questions (50 per page) with columns: ID, Domain, Text (truncated), Difficulty, Created Date
2. **Given** admin is on questions list page, **When** they use domain filter in sidebar, **Then** list shows only questions for selected domain
3. **Given** admin is on questions list page, **When** they enter search term in search box, **Then** results show only questions where search term appears in question text or explanation
4. **Given** question list shows 2000+ questions, **When** admin clicks on a question row, **Then** detail page shows full question text, all 4 options, correct answer, explanation, domain, topics, difficulty, source file

---

### User Story 3 - Create New Question via Admin (Priority: P3)

Administrator creates a new AWS exam question through Django admin form by entering question text, 4 options (A, B, C, D), correct answer, explanation, selecting domain from dropdown, entering topics as comma-separated list, and selecting difficulty level.

**Why this priority**: Allows admins to expand question bank beyond markdown files. Lower priority because seeding handles initial content.

**Independent Test**: Can be tested by clicking "Add Question" in admin, filling form, saving, and verifying new question appears in quiz.

**Acceptance Scenarios**:

1. **Given** admin is on Questions list page, **When** they click "Add Question" button, **Then** form appears with required fields
2. **Given** admin fills all required fields correctly, **When** they click "Save", **Then** question is created with auto-generated ID, success message appears
3. **Given** admin leaves required field empty, **When** they try to save, **Then** validation error appears
4. **Given** admin enters invalid correct answer (not A-D), **When** they try to save, **Then** validation error appears

---

### Edge Cases

- Empty markdown files: Log warning, continue
- Malformed markdown: Log error with line number, skip question
- Duplicate IDs: Append _v2, _v3 to make unique
- Unicode characters: Store correctly in PostgreSQL
- Very long questions: Display in textarea
- Concurrent seeding: Transaction handling prevents duplicates

## Requirements *(mandatory)*

### Functional Requirements

#### Markdown Parsing & Seeding (P1)

- **FR-001**: System MUST provide Django management command `seed_questions`
- **FR-002**: Command MUST parse markdown files from `resources/Exams/Developer-Associate/`
- **FR-003**: Parser MUST extract question blocks with numbered format, A-D options, answer section
- **FR-004**: System MUST generate unique question ID format `{Domain}_{number}`
- **FR-005**: System MUST store options as JSONB `{"A": "text", "B": "text", ...}`
- **FR-006**: System MUST extract correct answer as single letter A-D
- **FR-007**: System MUST extract explanation combining check/cross bullet points
- **FR-008**: System MUST infer domain from filename
- **FR-009**: System MUST set difficulty to "medium" by default
- **FR-010**: System MUST store source filename
- **FR-011**: Command MUST use upsert logic for re-running
- **FR-012**: Command MUST log progress
- **FR-013**: Command MUST handle errors gracefully
- **FR-014**: Command MUST preserve existing 65 questions

#### Django Admin Interface (P2-P3)

- **FR-015**: System MUST register Question model in Django admin
- **FR-016**: Admin list MUST display: ID, Domain, Text (80 chars), Difficulty, Created Date
- **FR-017**: Admin list MUST provide domain and difficulty filters
- **FR-018**: Admin list MUST provide search on text and explanation
- **FR-019**: Admin list MUST paginate 50 per page
- **FR-020**: Admin form MUST display 4 separate option fields
- **FR-021**: Admin form MUST validate correct_answer is A, B, C, or D
- **FR-022**: Admin MUST require authentication with is_staff=True

### Key Entities

**Question** (existing):
- `id`: VARCHAR(255) primary key, format `{Domain}_{number}`
- `text`: TEXT, question content
- `options`: JSONB, `{"A": "...", "B": "...", "C": "...", "D": "..."}`
- `correct_answer`: VARCHAR(10), A, B, C, or D
- `explanation`: TEXT, detailed explanation
- `domain`: VARCHAR(100), exam domain
- `topics`: TEXT[], AWS services/concepts
- `difficulty`: VARCHAR(20), easy/medium/hard
- `source_file`: TEXT, markdown filename
- `created_at`: TIMESTAMP

## Success Criteria *(mandatory)*

1. **Database Population**: 1800+ questions after seed (2000+ minus <10% parsing errors)
2. **Domain Distribution**: Development 30-35%, Security 20-25%, Deployment 20-25%, Troubleshooting 15-20%
3. **Data Quality**: All questions have text, 4 options, valid answer A-D, explanation
4. **Seed Performance**: < 30 seconds for 2000 questions
5. **Admin Usability**: Find question via search in < 5 seconds
6. **Form Validation**: 100% invalid submissions rejected with clear errors
7. **Quiz Integration**: New questions appear in quiz within 1 second

## Assumptions *(mandatory)*

1. Markdown format is consistent across all files
2. PostgreSQL running at localhost:5433
3. Django configured with quiz app and Question model
4. Python has read access to resources/ directory
5. Admin user creation is manual step
6. Questions are text-only, no images
7. Re-seeding entire database is acceptable

## Dependencies *(optional)*

- Feature 002-architectural-cleanup (completed)
- PostgreSQL database running
- Python standard library `re` for parsing
- Django 6.0.1 admin framework

## Scope Boundaries *(optional)*

### In Scope
- Parse 4 markdown files
- Seed database via management command
- Django admin CRUD interface
- Basic validation
- Error logging

### Out of Scope
- Advanced markdown parsing (tables, images)
- Bulk import from CSV/JSON
- Question versioning
- ML-based difficulty classification
- Multi-language support
- Question analytics
- API endpoints

## Technical Constraints *(optional)*

- Seed must handle 2000+ questions without memory issues
- Admin list load in < 3 seconds with pagination
- Use Django ORM, no raw SQL in admin
- Compatible with Python 3.12.3, Django 6.0.1, PostgreSQL 16

## Open Questions *(optional)*

All have suggested defaults to avoid blocking:

1. **Existing IDs**: Keep as-is, don't renumber
2. **Duplicates**: Skip, log "already exists"
3. **Topics**: Leave empty, admin adds later
4. **Difficulty**: Default "medium"
5. **Options UI**: 4 separate input fields
6. **Command flags**: No flags, seed all files
7. **Malformed**: Skip entirely, log error
8. **Superuser**: Separate manual step
