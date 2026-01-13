# Feature Specification: Complete Learning Entity Model for AWS Developer Exam

**Feature Branch**: `001-complete-learning-entities`
**Created**: January 12, 2026
**Status**: Draft
**Input**: User description: "Create comprehensive entity model for AWS Developer exam learning application including questions, study sessions, progress tracking, spaced repetition flashcards, user statistics, topic mastery, performance analytics, and domain knowledge tracking to enable effective learning and exam preparation"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Track Question Attempts and Performance (Priority: P1)

A learner takes practice questions across different AWS domains and topics. The system tracks each attempt, whether it was correct, time spent, and aggregates this data to show overall performance, weak areas, and mastery levels by domain and topic.

**Why this priority**: Core learning loop - without tracking attempts, there's no feedback mechanism or progress measurement. This is the foundation for all other learning features.

**Independent Test**: Can be fully tested by answering 10 questions across 3 domains, verifying that accuracy percentages, weak areas (domains < 60% accuracy), and mastered areas (domains >= 80%) are correctly calculated and displayed.

**Acceptance Scenarios**:

1. **Given** a learner has answered questions in "Lambda" (8/10 correct) and "DynamoDB" (3/10 correct), **When** viewing statistics, **Then** Lambda shows 80% (mastered) and DynamoDB shows 30% (weak area)
2. **Given** a learner answers a question correctly, **When** the attempt is recorded, **Then** both domain and topic statistics are updated with correct count
3. **Given** a learner has attempted 50 questions across 5 domains, **When** viewing performance dashboard, **Then** see breakdown by domain with accuracy, total attempts, and trend indicators
4. **Given** a learner has < 3 attempts in a domain, **When** viewing weak areas, **Then** that domain is NOT shown (insufficient data)

---

### User Story 2 - Study with Spaced Repetition Flashcards (Priority: P1)

A learner reviews flashcards for concepts they struggled with. The system schedules reviews using spaced repetition algorithm - cards answered correctly appear less frequently, while cards answered incorrectly appear sooner. Each card tracks ease factor, review interval, and repetition count.

**Why this priority**: Spaced repetition is proven to maximize retention and is critical for exam preparation. This complements question practice by reinforcing weak concepts.

**Independent Test**: Create 5 flashcards, review them with mixed correct/incorrect answers, verify that cards with correct answers have longer intervals (3+ days) while incorrect ones are due immediately or next day.

**Acceptance Scenarios**:

1. **Given** a new flashcard created from a missed question, **When** initially reviewed, **Then** card scheduled for review in 1 day
2. **Given** a flashcard answered correctly twice, **When** reviewing for 3rd time, **Then** card is marked "learning" and scheduled for 3 days
3. **Given** a flashcard answered correctly 3+ times, **When** viewing stats, **Then** card is marked "mastered" and scheduled for 7+ days
4. **Given** a flashcard answered incorrectly, **When** reviewing, **Then** card resets to 1-day interval regardless of previous progress
5. **Given** 10 flashcards due for review, **When** opening flashcard mode, **Then** see only cards with next_review <= today

---

### User Story 3 - Complete Quiz Sessions with Answer Tracking (Priority: P2)

A learner starts a quiz session by selecting domain, topics (optional), difficulty, and number of questions. The system tracks the session lifecycle: active → recording answers → completed, storing question IDs, answers, correctness, time spent per question, and final score.

**Why this priority**: Structured quiz sessions provide focused practice and clear completion milestones. Essential for exam simulation and targeted study.

**Independent Test**: Start a quiz with 5 questions, answer 3 correctly and 2 incorrectly, complete the session, verify final score is 60%, all answers are stored, and session status is "completed".

**Acceptance Scenarios**:

1. **Given** learner selects "Lambda" domain with "medium" difficulty and 10 questions, **When** starting quiz, **Then** session created with 10 unique questions from Lambda domain
2. **Given** an active quiz session, **When** learner submits answer for question 3, **Then** answer recorded with timestamp, correctness, and current question incremented to 4
3. **Given** learner completes all 10 questions, **When** clicking finish, **Then** session status changes to "completed", completed_at timestamp set, and score calculated
4. **Given** learner has 3 completed sessions in "S3" domain, **When** viewing session history, **Then** see average score, total sessions, and trend over time
5. **Given** learner abandons session mid-way, **When** starting new quiz, **Then** old session marked "abandoned" and new session starts fresh

---

### User Story 4 - Identify Weak and Mastered Topics (Priority: P2)

System analyzes learner's performance across topics and domains to automatically identify weak areas (< 60% accuracy) and mastered areas (>= 80% accuracy), with minimum 3 attempts required for statistical significance.

**Why this priority**: Automated identification of weak/strong areas guides learners where to focus study efforts without manual analysis. Critical for efficient exam prep.

**Independent Test**: Answer questions achieving 90% in "IAM", 50% in "SQS", 70% in "EC2" (each with 5+ attempts), verify IAM shows as mastered, SQS as weak area, EC2 in neither category.

**Acceptance Scenarios**:

1. **Given** learner has 85% accuracy in "CloudFormation" with 12 attempts, **When** viewing mastered topics, **Then** CloudFormation appears with 85% badge
2. **Given** learner has 45% accuracy in "Step Functions" with 8 attempts, **When** viewing weak areas, **Then** Step Functions appears with 45% badge and "needs practice" indicator
3. **Given** learner has 2 attempts in "Cognito", **When** viewing weak/mastered lists, **Then** Cognito does NOT appear (< 3 attempts threshold)
4. **Given** learner improves from 55% to 75% in "DynamoDB" over 20 attempts, **When** refreshing stats, **Then** DynamoDB moves from weak areas to neither (in progress)

---

### User Story 5 - Track Study Sessions and Progress Over Time (Priority: P3)

System maintains historical record of all study sessions, tracking when they occurred, how many questions, final scores, and domains covered. Learners can view progress trends, streaks, and session history.

**Why this priority**: Motivational - seeing progress over time encourages continued study. Useful but not critical for core learning functionality.

**Independent Test**: Complete 3 quiz sessions over 3 days, verify session history shows all 3 with dates, scores, domains, and trend line shows improvement.

**Acceptance Scenarios**:

1. **Given** learner completes sessions scoring 60%, 70%, 80% over 3 days, **When** viewing progress chart, **Then** see upward trend line
2. **Given** learner has studied 5 consecutive days, **When** viewing stats, **Then** see "5-day streak" badge
3. **Given** learner views session history, **When** filtering by domain "Lambda", **Then** see only sessions that included Lambda questions
4. **Given** learner completes 50 total questions, **When** viewing milestones, **Then** see "50 Questions" achievement unlocked

---

### Edge Cases

- **What happens when learner starts quiz but closes browser?** Session remains "active" until either completed or 24 hours pass (auto-abandon)
- **How does system handle duplicate flashcard creation?** Check by question_id - if flashcard already exists for that question, return existing instead of creating duplicate
- **What if learner changes answer before submitting quiz question?** Only the final submitted answer counts; previous selections are not tracked
- **How are statistics calculated when domain/topic names change?** Statistics are tied to domain/topic strings - renaming creates separate category (historical data preserved under old name)
- **What happens when learner has 0 attempts?** All statistics show "No data yet" with call-to-action to start practicing
- **How are tie-breakers handled for "due" flashcards?** Cards with earlier next_review date shown first; if same date, sort by last_reviewed (oldest first)
- **What if flashcard difficulty rating is invalid?** System validates rating 1-5; invalid ratings default to 3 (medium)

## Requirements *(mandatory)*

### Functional Requirements

#### Question Tracking
- **FR-001**: System MUST store each question attempt with: question_id, user_id, answer_given, is_correct, time_spent, domain, topic, timestamp
- **FR-002**: System MUST aggregate attempts by domain showing: total_attempts, correct_count, accuracy_percentage
- **FR-003**: System MUST aggregate attempts by topic showing: total_attempts, correct_count, accuracy_percentage
- **FR-004**: System MUST maintain question history array with all past attempts for audit trail
- **FR-005**: System MUST calculate overall accuracy as: (total_correct / total_attempts * 100)

#### Performance Analytics
- **FR-006**: System MUST identify weak areas as domains/topics with < 60% accuracy AND >= 3 attempts
- **FR-007**: System MUST identify mastered areas as domains/topics with >= 80% accuracy AND >= 3 attempts
- **FR-008**: System MUST exclude domains/topics with < 3 attempts from weak/mastered categorization
- **FR-009**: System MUST provide performance breakdown showing: accuracy per domain, accuracy per topic, overall accuracy
- **FR-010**: System MUST track question history showing: which questions attempted, when, correctness, time spent

#### Flashcard System
- **FR-011**: System MUST store flashcards with: id, question_id, user_id, front (prompt), back (answer), category/domain, topic
- **FR-012**: System MUST implement spaced repetition with: ease_factor (default 2.5), interval_days (default 0), repetitions (default 0)
- **FR-013**: System MUST schedule reviews with: last_reviewed timestamp, next_review timestamp
- **FR-014**: System MUST update intervals based on review performance: correct → longer interval, incorrect → reset to day 1
- **FR-015**: System MUST classify flashcards as: "new" (0 reps), "learning" (1-2 reps), "mastered" (3+ reps with high ease)
- **FR-016**: System MUST retrieve due flashcards where: next_review <= current_date, ordered by next_review ASC
- **FR-017**: System MUST allow creating flashcards from: missed questions, manual creation with front/back text
- **FR-018**: System MUST provide flashcard statistics: total_cards, mastered_count, learning_count, due_today_count

#### Quiz Sessions
- **FR-019**: System MUST create sessions with: session_id, user_id, domain, topics[], difficulty, total_questions, status (active/completed/abandoned)
- **FR-020**: System MUST track session progress with: current_question (0-based index), correct_answers, questions_attempted[]
- **FR-021**: System MUST store session answers as: question_id → answer mapping with timestamps
- **FR-022**: System MUST record answer details with: question_id, answer_given, is_correct, time_spent_seconds
- **FR-023**: System MUST maintain session lifecycle: created (active) → answering questions → completed/abandoned
- **FR-024**: System MUST calculate session score as: (correct_answers / total_questions * 100)
- **FR-025**: System MUST allow only ONE active session per user at a time
- **FR-026**: System MUST track session timing with: started_at, completed_at timestamps
- **FR-027**: System MUST auto-abandon sessions after 24 hours of inactivity

#### User Statistics
- **FR-028**: System MUST maintain user stats with: user_id, total_questions_attempted, correct_answers, by_domain{}, by_topic{}
- **FR-029**: System MUST update stats atomically after each question attempt
- **FR-030**: System MUST associate sessions with user via: sessions[] array of session_ids
- **FR-031**: System MUST provide get_or_create functionality to initialize stats for new users
- **FR-032**: System MUST allow resetting statistics while preserving historical session data

#### Data Integrity
- **FR-033**: System MUST use unique IDs for: questions, flashcards, sessions, users
- **FR-034**: System MUST validate foreign key relationships: question_id exists before tracking attempt
- **FR-035**: System MUST handle concurrent updates with: optimistic locking or atomic operations
- **FR-036**: System MUST preserve historical data when: questions updated, domains/topics renamed
- **FR-037**: System MUST support single-user mode with: default user_id = 0 (no authentication required)

### Success Criteria

**These criteria are measurable, technology-agnostic outcomes that validate feature success:**

1. **Learning Effectiveness**: Learners achieve 15% improvement in accuracy between their first 10 and last 10 questions across any domain
2. **Spaced Repetition Adoption**: 70% of learners who miss questions create flashcards and review them at least once
3. **Study Consistency**: Learners complete average of 3 quiz sessions per week when actively studying
4. **Progress Visibility**: 90% of learners can correctly identify their top 3 weak areas without manual calculation
5. **Data Accuracy**: 100% of question attempts are correctly recorded with accurate domain/topic attribution
6. **Session Completion**: 85% of started quiz sessions are completed (not abandoned)
7. **Performance Tracking**: System calculates and displays statistics within 1 second of question submission
8. **Flashcard Retention**: Learners correctly answer 80% of "mastered" flashcards when reviewed
9. **Multi-domain Coverage**: Learners practice questions across average of 4+ different AWS domains
10. **Weak Area Improvement**: 60% of identified weak areas improve to >= 65% accuracy within 2 weeks of focused study

### Key Entities *(mandatory for this feature)*

#### 1. Question
**Represents**: A single AWS exam practice question with metadata

**Core Attributes**:
- Unique identifier
- Domain (e.g., "Lambda", "DynamoDB", "S3")
- Topic (e.g., "Concurrency", "Partition Keys", "Lifecycle Policies")
- Question text and answer options
- Correct answer and explanation
- Difficulty level (easy, medium, hard)
- Service name (optional)
- Tags (optional metadata)

**Why needed**: Foundation of the learning system - questions are what learners practice against

---

#### 2. QuestionAttempt
**Represents**: A single attempt at answering a question by a learner

**Core Attributes**:
- Question identifier (foreign key)
- User identifier
- Answer given by learner
- Correctness (boolean)
- Domain and topic (denormalized for analytics)
- Time spent (seconds)
- Timestamp of attempt

**Why needed**: Raw data for all analytics, progress tracking, and performance calculations

---

#### 3. UserStats
**Represents**: Aggregated performance statistics for a learner

**Core Attributes**:
- User identifier (default 0 for single-user)
- Total questions attempted (count)
- Total correct answers (count)
- Overall accuracy (percentage)
- Performance by domain (map: domain → {total, correct, accuracy})
- Performance by topic (map: topic → {total, correct, accuracy})
- Question history (array of attempt references)
- Associated sessions (array of session IDs)

**Why needed**: Provides quick access to aggregated metrics without expensive real-time calculations

---

#### 4. FlashCard
**Represents**: A study flashcard for spaced repetition learning

**Core Attributes**:
- Unique identifier
- User identifier (owner)
- Optional question identifier (if created from missed question)
- Front (prompt/question text)
- Back (answer/explanation text)
- Category/domain classification
- Topic (optional)
- Spaced repetition metadata:
  - Ease factor (2.0-4.0, default 2.5)
  - Interval in days (0, 1, 3, 7, 14, 30...)
  - Repetition count (0 for new)
  - Last reviewed date
  - Next review date
- Difficulty level (derived from performance)
- Review count
- Correct count

**Why needed**: Enables spaced repetition learning system for concept reinforcement

---

#### 5. QuizSession
**Represents**: A structured practice quiz with multiple questions

**Core Attributes**:
- Unique session identifier
- User identifier
- Configuration:
  - Domain filter
  - Topic filters (array)
  - Difficulty level
  - Total questions planned
- Progress tracking:
  - Current question index
  - Correct answers count
  - Question IDs in session (ordered array)
  - Answers map (question_id → answer)
- Status (active, completed, abandoned)
- Timing:
  - Started at timestamp
  - Completed at timestamp
- Calculated score (percentage)

**Why needed**: Provides structured learning sessions with clear start/end and progress tracking

---

#### 6. DomainStats (Value Object, embedded in UserStats)
**Represents**: Performance statistics for a specific AWS domain

**Core Attributes**:
- Domain name (e.g., "Lambda", "DynamoDB")
- Total attempts in this domain
- Correct answers in this domain
- Accuracy percentage
- Classification (weak < 60%, in-progress 60-80%, mastered >= 80%)
- Last attempted timestamp

**Why needed**: Enables domain-level performance analysis and weak area identification

---

#### 7. TopicStats (Value Object, embedded in UserStats)
**Represents**: Performance statistics for a specific topic within a domain

**Core Attributes**:
- Topic name (e.g., "Lambda Concurrency", "DynamoDB GSI")
- Total attempts in this topic
- Correct answers in this topic
- Accuracy percentage
- Parent domain reference
- Classification (weak/in-progress/mastered)

**Why needed**: Enables granular topic-level performance analysis for targeted study

---

#### 8. ReviewSchedule (Value Object, embedded in FlashCard)
**Represents**: Spaced repetition scheduling data

**Core Attributes**:
- Ease factor (algorithm parameter)
- Current interval in days
- Repetition count
- Last reviewed timestamp
- Next review timestamp
- Quality of last review (1-5 rating)

**Why needed**: Implements spaced repetition algorithm for optimal memory retention

---

### Entity Relationships

```
Question (1) ←─────→ (0..*) QuestionAttempt ─→ (1) UserStats
    │                                              │
    ↓                                              │
FlashCard (0..1)                                   │
    │                                              │
    └──────────────────────────────────────────────┘
                                                   │
QuizSession (1) ─→ (0..*) Question (references)   │
    │                                              │
    └──────────────────────────────────────────────┘

UserStats contains:
  - DomainStats (value object, multiple)
  - TopicStats (value object, multiple)

FlashCard contains:
  - ReviewSchedule (value object, single)
```

**Key Relationships**:
- One Question can have many Attempts (one per user per attempt)
- One Question may have zero or one FlashCard per user
- One QuizSession references many Questions
- One User has one UserStats aggregate
- UserStats aggregates many DomainStats and TopicStats
- FlashCard contains one ReviewSchedule

## Assumptions

1. **Single-user mode**: Application defaults to user_id = 0, supporting one learner without authentication
2. **Multi-user ready**: Entity model supports multiple users for future extension
3. **Question immutability**: Questions don't change after creation (no edit functionality in scope)
4. **Domain/topic stability**: Domain and topic names are relatively stable (infrequent changes)
5. **Statistical threshold**: Minimum 3 attempts required for meaningful accuracy metrics
6. **Session isolation**: One active quiz session per user at a time
7. **Data persistence**: All entities persist to database (no in-memory-only entities)
8. **Time zone handling**: All timestamps use ISO format strings, timezone-aware conversions handled at application boundary
9. **Spaced repetition algorithm**: SM-2 algorithm or similar (ease factor, intervals: 1, 3, 7, 14, 30+ days)
10. **Performance acceptable**: Statistics calculations complete in < 1 second for users with < 10,000 attempts

## Out of Scope

The following are explicitly NOT included in this feature:

- ❌ User authentication and authorization (future feature)
- ❌ Multi-user support in UI (architecture supports it, but UI is single-user)
- ❌ Question authoring/editing tools
- ❌ Collaborative features (sharing flashcards, leaderboards)
- ❌ Mobile native applications
- ❌ Offline mode / progressive web app features
- ❌ Export data to external formats (CSV, PDF)
- ❌ Integration with AWS certification system
- ❌ AI-generated questions or explanations
- ❌ Video content or multimedia resources
- ❌ Live instructor Q&A or support chat
- ❌ Gamification beyond basic milestones (no points, badges, levels)
- ❌ Social features (friends, study groups)
- ❌ Payment processing or premium features
- ❌ Custom flashcard decks or sharing

## Dependencies

- **Database system**: PostgreSQL or similar relational database for entity persistence
- **Data parsing**: Markdown parsing for question import (existing functionality)
- **Web framework**: Django for HTTP handling and templates (existing)
- **Frontend**: HTML/CSS/JavaScript for user interface (existing)

## Technical Constraints

- **Architecture**: Clean Architecture + Hexagonal (Ports & Adapters) pattern must be maintained
- **Layer separation**: Domain entities must remain framework-independent
- **Repository pattern**: All data access through repository interfaces (ports)
- **No ORM coupling**: Domain entities are dataclasses, not ORM models
- **Database schema**: Field name mapping handled in repository layer (infrastructure)
- **Concurrency**: Repository implementations must handle concurrent updates safely
- **Performance**: Statistics queries must use database aggregations, not in-memory calculations

## Notes

- **Current implementation status**: Entities largely exist but need validation against this spec
- **Missing entities**: QuestionAttempt is concept but not formalized as separate entity (currently embedded in UserStats.question_history)
- **Repository ports**: All 4 core repositories (Question, FlashCard, Session, UserStats) have defined ports
- **Repository implementations**: PostgreSQL implementations exist and tested
- **Architecture documentation**: Comprehensive ARCHITECTURE.md established with entity mappings
- **Next phase**: Planning and implementation based on this specification
