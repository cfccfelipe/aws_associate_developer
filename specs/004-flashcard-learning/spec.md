# Feature Specification: Flashcard Spaced Repetition Learning System

**Feature Branch**: `004-flashcard-learning`
**Created**: 2026-01-13
**Status**: Draft
**Input**: User description: "Implement flashcard spaced repetition learning system with concept extraction from markdown files, supporting study sessions, SM-2 algorithm for review scheduling, and progress tracking across AWS exam domains"

## User Scenarios & Testing

### User Story 1 - Seed Flashcards from Concept Files (Priority: P1) 🎯 MVP

A developer needs to populate the flashcard database with AWS concept explanations extracted from existing markdown resources. The system should parse structured markdown files containing concept summaries, best practices, key insights, and common pitfalls, then create flashcards with meaningful front/back content.

**Why this priority**: Without flashcards in the database, no learning can occur. This is the foundational data requirement that blocks all other user stories.

**Independent Test**: Run `python manage.py seed_flashcards`, verify database contains 30+ flashcards with properly formatted front (concept summary) and back (best practices + insights) content across Development, Security, Deployment, and Troubleshooting domains.

**Acceptance Scenarios**:

1. **Given** resources directory contains concept markdown files with YAML frontmatter, **When** seed_flashcards command runs, **Then** flashcards are created with extracted concept names, summaries, best practices, and insights
2. **Given** flashcard already exists with same card_id, **When** seed command runs again, **Then** flashcard content is updated (upsert behavior) without creating duplicates
3. **Given** markdown file lacks required fields (no t_summary), **When** parsing occurs, **Then** file is skipped with warning message and processing continues
4. **Given** --domain filter is specified, **When** seed command runs, **Then** only flashcards from that domain are processed
5. **Given** --dry-run flag is used, **When** command executes, **Then** statistics are displayed but no database changes occur
6. **Given** --clear flag is used, **When** command runs, **Then** existing flashcards are deleted before seeding new ones

---

### User Story 2 - Study Flashcards with Spaced Repetition (Priority: P2)

A learner wants to study AWS concepts using flashcards that automatically schedule reviews based on the SM-2 spaced repetition algorithm. After reviewing a card and rating their recall quality (0-5), the system calculates the next review date, with correctly recalled concepts appearing less frequently and difficult concepts appearing more often.

**Why this priority**: Core learning value proposition - enables efficient memorization through scientifically-proven spaced repetition methodology.

**Independent Test**: Study 5 flashcards, rate each with quality 0-5, verify interval calculations match SM-2 algorithm (first review: 1 day, second: 6 days, third: ~15 days for quality 4+). Verify only due cards appear in study sessions.

**Acceptance Scenarios**:

1. **Given** user opens study session, **When** flashcards are due for review, **Then** system shows cards with next_review <= current date, sorted by due date (oldest first)
2. **Given** user reviews a flashcard with quality rating 5 (perfect recall), **When** review is submitted, **Then** ease factor increases, interval extends according to SM-2, next_review date is calculated
3. **Given** user reviews a flashcard with quality rating < 3 (poor recall), **When** review is submitted, **Then** repetitions reset to 0, interval resets to 1 day, card reappears soon
4. **Given** user reviews a flashcard with quality rating 3-5, **When** it's the first successful repetition, **Then** next review is scheduled in 1 day
5. **Given** user reviews a flashcard with quality rating 3-5, **When** it's the second successful repetition, **Then** next review is scheduled in 6 days
6. **Given** user reviews a flashcard with quality rating 3-5, **When** it's the third+ successful repetition, **Then** next review is scheduled as (previous_interval * ease_factor) days
7. **Given** no flashcards are due, **When** user opens study session, **Then** system displays "No cards due for review today" with next review date
8. **Given** user is in study session, **When** reviewing a card, **Then** front is shown first, user can reveal back, then rate quality 0-5

---

### User Story 3 - Browse Flashcards by Domain (Priority: P3)

A learner wants to browse all available flashcards organized by domain (Development, Security, Deployment, Troubleshooting) to understand what concepts are covered and manually review specific topics without waiting for scheduled reviews.

**Why this priority**: Provides overview and manual control, but spaced repetition (US2) already enables effective learning. This adds convenience but isn't blocking core functionality.

**Independent Test**: Navigate to /flashcards/, verify list shows all flashcards with domain filters, search functionality, and pagination. Click on a card to view full content.

**Acceptance Scenarios**:

1. **Given** user navigates to flashcard browser, **When** page loads, **Then** flashcards are displayed in paginated list (20 per page) with domain, card ID, and front text preview
2. **Given** user selects domain filter, **When** filter is applied, **Then** only flashcards from selected domain appear
3. **Given** user enters search term, **When** search executes, **Then** flashcards matching front or back text are displayed
4. **Given** user clicks on a flashcard row, **When** detail view loads, **Then** full front, back, domain, topics, review stats, and next review date are shown
5. **Given** user is viewing flashcard list, **When** sorting by next_review, **Then** cards appear in order of urgency (soonest review first)

---

### User Story 4 - Track Learning Progress by Domain (Priority: P3)

A learner wants to see their learning progress statistics: total flashcards studied, review count by domain, average ease factor, cards in learning vs mastered state, and upcoming review schedule.

**Why this priority**: Provides motivation and insight but doesn't directly enable learning. Nice-to-have feature for engaged users.

**Independent Test**: Complete 10 flashcard reviews across multiple domains, navigate to progress dashboard, verify statistics show correct counts, ease factors, and review distribution.

**Acceptance Scenarios**:

1. **Given** user has reviewed flashcards, **When** progress page loads, **Then** dashboard displays: total cards, cards due today, cards reviewed in last 7 days, average ease factor
2. **Given** user views domain breakdown, **When** statistics load, **Then** each domain shows: total cards, cards in learning (repetitions < 3), cards mastered (repetitions >= 3), average ease factor
3. **Given** user views review calendar, **When** calendar renders, **Then** upcoming 30 days show count of cards due each day
4. **Given** user has no review history, **When** progress page loads, **Then** helpful message encourages starting first study session

---

### Edge Cases

- What happens when flashcard markdown file has malformed YAML frontmatter? (Skip file with warning, continue processing)
- How does system handle flashcard with extremely long front/back text? (Truncate to database limits: front 1000 chars, back 2000 chars)
- What if all flashcards have been mastered and none are due? (Show congratulations message with date of next review)
- How does system handle invalid quality ratings (< 0 or > 5)? (Return validation error, don't update flashcard)
- What if seeding command is interrupted mid-process? (Use transactions per flashcard to ensure atomicity)
- What if user reviews same flashcard multiple times in rapid succession? (Allow it - SM-2 algorithm accounts for this naturally)
- What if concept markdown files are updated after seeding? (Re-run seed command with upsert to update existing flashcards)

## Requirements

### Functional Requirements

- **FR-001**: System MUST parse markdown files in resources/Exams/Developer-Associate/ with YAML frontmatter containing t_summary, t_best_practice, t_insight, t_pitfall fields
- **FR-002**: System MUST create flashcards with front = concept title + summary, back = best practices + insights + pitfalls + AWS services
- **FR-003**: System MUST generate unique card_id from file path (e.g., fc_developer_associate_1_development_apps_idempotency_in_serverless_md)
- **FR-004**: System MUST implement upsert behavior using ON CONFLICT clause to update existing flashcards without creating duplicates
- **FR-005**: System MUST implement SM-2 spaced repetition algorithm for calculating next review intervals
- **FR-006**: System MUST support quality ratings 0-5 where 0-2 reset progress, 3-5 advance the card
- **FR-007**: System MUST calculate intervals: first review = 1 day, second = 6 days, subsequent = previous_interval * ease_factor
- **FR-008**: System MUST adjust ease_factor based on quality: increase for quality 5, maintain for quality 4, decrease for quality 3, reset for quality < 3
- **FR-009**: System MUST filter flashcards by next_review <= current_timestamp to show only due cards
- **FR-010**: System MUST track review_count (total reviews) and repetitions (consecutive successful reviews)
- **FR-011**: System MUST provide --dry-run, --clear, and --domain filter options for seed command
- **FR-012**: System MUST exclude question files (patterns: *question*.md, *Question*.md, Concepts.md) from flashcard seeding
- **FR-013**: System MUST extract domain from directory structure (1.Development, 2.Security, 3.Deployment, 4.Troubleshooting and Optimization)
- **FR-014**: System MUST store flashcards with card_id, front, back, domain, topics (array), ease_factor, interval_days, review_count, last_reviewed, next_review timestamps
- **FR-015**: System MUST display flashcard front first, allow user to reveal back, then collect quality rating

### Key Entities

- **Flashcard**: Represents a single concept for spaced repetition learning
  - card_id (unique identifier derived from file path)
  - front (concept question/prompt: title + summary)
  - back (concept answer/explanation: best practices + insights + pitfalls + tools)
  - domain (Development, Security, Deployment, Troubleshooting and Optimization)
  - topics (array of related tags/keywords)
  - SM-2 algorithm fields:
    - ease_factor (2.5 default, adjusts based on recall quality)
    - interval_days (days until next review)
    - review_count (total number of reviews)
    - repetitions (consecutive successful reviews, resets on failure)
    - last_reviewed (timestamp of most recent review)
    - next_review (timestamp when card becomes due)

- **Concept Markdown File**: Source material for flashcard creation
  - YAML frontmatter with structured fields (t_summary, t_best_practice, t_insight, t_pitfall, t_element, tags)
  - Located in resources/Exams/Developer-Associate/ subdirectories
  - One file may generate one flashcard

- **Study Session**: User interaction with due flashcards (implicit, not persisted)
  - Loads flashcards where next_review <= current time
  - Presents one card at a time: front → reveal back → quality rating
  - Updates flashcard SM-2 fields after each review

## Success Criteria

### Measurable Outcomes

- **SC-001**: Seed command processes 30+ concept markdown files and creates flashcards in under 10 seconds
- **SC-002**: Flashcard front text contains concept title and clear summary (100-500 characters)
- **SC-003**: Flashcard back text contains at least 2 of: best practices, key insights, common pitfalls, AWS services (200-1500 characters)
- **SC-004**: SM-2 algorithm correctly calculates intervals for quality ratings 0-5 (unit tests verify 15+ scenarios)
- **SC-005**: Study session loads only cards with next_review <= current date (no future cards shown)
- **SC-006**: User can complete review of 10 flashcards in under 5 minutes
- **SC-007**: Database maintains unique constraint on card_id (no duplicates)
- **SC-008**: Re-running seed command with same files results in 0 new flashcards (upsert updates existing)
- **SC-009**: Flashcards with quality rating < 3 reset to 1-day interval and appear in next day's study session
- **SC-010**: Flashcards with quality rating >= 4 increase ease_factor and extend interval according to SM-2 formula
- **SC-011**: System handles 100+ flashcards in database with study session load time < 2 seconds
- **SC-012**: Domain distribution reflects content structure: Development (50-60%), Security (15-20%), Deployment (15-20%), Troubleshooting (5-10%)

## Assumptions

- Markdown files follow existing YAML frontmatter structure with t_* prefixed fields
- SM-2 algorithm implementation follows SuperMemo-2 specification (ease_factor range 1.3-2.5, intervals calculated as described)
- Flashcards are global (not user-specific) - all users see same flashcard set
- Review history may be user-specific in future but for MVP tracks globally in flashcard table
- PostgreSQL database already has flashcards table with correct schema (card_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review)
- FlashCard domain entity and PostgreSQLFlashcardRepository already exist
- Concept markdown files contain sufficient structured content for meaningful flashcards

## Out of Scope

- User-specific flashcard progress tracking (all reviews update global flashcard state)
- Manual flashcard creation via web UI (admin can add via Django admin if needed)
- Flashcard editing after creation (re-run seed command to update)
- Mobile app or offline access
- Gamification (streaks, points, leaderboards)
- Social features (sharing flashcards, collaborative study)
- Advanced scheduling algorithms beyond SM-2 (no custom algorithms)
- Exporting flashcards to other formats (Anki, Quizlet)
- Audio pronunciations or images in flashcards
- AI-generated flashcards from arbitrary text

## Dependencies & Constraints

### Technical Dependencies

- Existing FlashCard domain entity (src/core/domains/flashcard.py)
- Existing PostgreSQLFlashcardRepository (src/infrastructure/adapters/repositories/postgres_flashcard_repository.py)
- Existing flashcards table in PostgreSQL database
- Django management command framework
- Python regex for YAML frontmatter parsing

### External Dependencies

- Concept markdown files in resources/Exams/Developer-Associate/ directory structure
- Files must have YAML frontmatter with at least t_summary field

### Constraints

- Flashcard front text limited to 1000 characters
- Flashcard back text limited to 2000 characters
- Topics array limited to 5 tags per flashcard
- Seed command must complete in under 30 seconds for 50 files
- Study session must load in under 2 seconds for 100+ flashcards
- SM-2 algorithm intervals capped at 365 days maximum

## Notes

- Feature leverages existing spaced repetition infrastructure (FlashCard entity, SM-2 algorithm implementation)
- Management command follows Django conventions and existing seed_from_resources.py pattern
- Repository already has add_flashcard() method but required schema alignment fixes
- Concept files use wiki-link style [[references]] that are cleaned during extraction
- Some concept files lack complete structured metadata - parser handles gracefully by skipping
- Future enhancement: track user-specific progress separately from global flashcard scheduling
- US1 (seed flashcards) is **COMPLETED** - 33 flashcards successfully seeded from resources
- US2-4 are in specification phase, ready for planning and implementation
