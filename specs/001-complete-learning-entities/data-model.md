# Data Model: Learning Entity Model

## Overview

This document defines the domain entities, their relationships, validation rules, and state transitions for the AWS Developer Associate exam preparation system.

## Entity Relationship Diagram

```
┌─────────────────────────────────────────────────────────────────────────┐
│                          LEARNING SYSTEM                                │
└─────────────────────────────────────────────────────────────────────────┘

┌──────────────┐                  ┌────────────────────┐
│   Question   │◄─────────────────│  QuestionAttempt   │
│              │                  │                    │
│ - id         │                  │ - attempt_id       │
│ - domain     │                  │ - question_id (FK) │
│ - topic      │                  │ - user_id          │
│ - text       │                  │ - answer_given     │
│ - options    │                  │ - is_correct       │
│ - correct    │                  │ - timestamp        │
│ - difficulty │                  │ - domain (denorm)  │
└──────────────┘                  │ - topic (denorm)   │
       │                          └────────────────────┘
       │ creates                             │
       ▼                                     │ aggregates
┌──────────────┐                            ▼
│  FlashCard   │                  ┌────────────────────┐
│              │                  │    UserStats       │
│ - id         │                  │                    │
│ - category   │                  │ - user_id          │
│ - front      │                  │ - total_questions  │
│ - back       │                  │ - correct_answers  │
│ - difficulty │                  │ - by_domain{}      │
│ - ease_factor│                  │ - by_topic{}       │
│ - interval   │                  │ - sessions[]       │
│ - repetitions│                  └────────────────────┘
│ - next_review│                             ▲
└──────────────┘                             │
                                             │ updates
                               ┌─────────────┴──────────┐
                               │    QuizSession         │
                               │                        │
                               │ - session_id           │
                               │ - user_id              │
                               │ - domain               │
                               │ - difficulty           │
                               │ - status               │
                               │ - questions_attempted  │
                               │ - answers[]            │
                               │ - start_time           │
                               │ - end_time             │
                               └────────────────────────┘
```

## Core Entities

### 1. Question

**Purpose**: Represents a single exam question with multiple-choice options.

**Fields**:
```python
@dataclass
class Question:
    id: str                    # Unique identifier (e.g., "lambda_event_sources_001")
    domain: str                # AWS service domain (e.g., "Lambda", "DynamoDB")
    question_text: str         # The actual question content
    options: dict[str, str]    # {"A": "Option 1", "B": "Option 2", ...}
    correct_answer: str        # Correct option letter ("A", "B", "C", or "D")
    explanation: str | None    # Why correct answer is right
    difficulty: str            # "easy", "medium", "hard"
    topic: str | None          # Specific topic (e.g., "Event Sources")
    tags: list[str]            # Additional categorization
```

**Validation Rules**:
- `id`: Required, unique, format: `{domain}_{topic}_{number}`
- `domain`: Required, must be valid AWS service
- `question_text`: Required, minimum 20 characters
- `options`: Required, exactly 4 options (A, B, C, D)
- `correct_answer`: Required, must be one of option keys
- `difficulty`: Must be "easy", "medium", or "hard"
- `tags`: Optional, maximum 5 tags

**Business Rules**:
- Questions are immutable once created (except for corrections)
- Questions can be used in multiple quiz sessions
- Questions can generate flashcards for incorrect answers

**State**: Stateless (no lifecycle)

---

### 2. QuestionAttempt

**Purpose**: Records individual attempts at answering questions for audit trail and analytics.

**Fields**:
```python
@dataclass
class QuestionAttempt:
    attempt_id: str                # Unique identifier (UUID)
    question_id: str               # FK to Question
    user_id: int                   # User identifier (0 for single-user mode)
    answer_given: str              # User's answer ("A", "B", "C", or "D")
    is_correct: bool               # Whether answer was correct
    domain: str                    # Denormalized from Question
    topic: str | None              # Denormalized from Question
    time_spent_seconds: float | None  # Time to answer
    timestamp: str                 # ISO format datetime
```

**Validation Rules**:
- `attempt_id`: Required, unique, UUID format
- `question_id`: Required, must reference existing Question
- `answer_given`: Required, must be "A", "B", "C", or "D"
- `timestamp`: Auto-generated if not provided

**Business Rules**:
- Attempts are immutable (audit trail)
- Multiple attempts allowed for same question
- Denormalized fields (domain, topic) enable fast analytics queries
- Used to calculate weak/mastered areas

**State**: Append-only (never updated or deleted)

---

### 3. FlashCard

**Purpose**: Represents a flashcard for spaced repetition learning.

**Fields**:
```python
@dataclass
class FlashCard:
    id: str                    # Unique identifier
    category: str              # AWS service domain (maps to domain in DB)
    front: str                 # Question/prompt
    back: str                  # Answer/explanation
    difficulty: str            # "easy", "medium", "hard"
    ease_factor: float         # SM-2 ease factor (2.0 - 4.0)
    interval_days: int         # Days until next review
    repetitions: int           # Number of successful reviews (review_count in DB)
    last_reviewed: str | None  # ISO format datetime
    next_review: str | None    # ISO format datetime
    correct_count: int         # Total correct reviews
```

**Validation Rules**:
- `ease_factor`: Range [1.3, 4.0], default 2.5
- `interval_days`: >= 0
- `repetitions`: >= 0
- `difficulty`: Must be "easy", "medium", or "hard"

**Business Rules**:
- **Spaced Repetition (SM-2)**:
  - Review quality 0-2: Reset repetitions to 0, interval to 1 day
  - Review quality 3-5: Increase interval exponentially
  - Formula: `ease_factor' = ease_factor + (0.1 - (5-q) * (0.08 + (5-q) * 0.02))`
- Flashcards can be created from incorrect question attempts
- Next review date determines when card appears in study queue

**State Transitions**:
```
NEW → LEARNING → REVIEW → MASTERED
  ↓      ↓          ↓
  └──────┴──────────┴──→ LAPSED (if failed)
```

---

### 4. QuizSession

**Purpose**: Tracks an active or completed quiz session.

**Fields**:
```python
@dataclass
class QuizSession:
    session_id: str            # Unique identifier
    user_id: int               # User identifier
    domain: str | None         # Filter by domain (None = all)
    topics: list[str]          # Filter by topics
    difficulty: str | None     # "easy", "medium", "hard", or None
    total_questions: int       # Number of questions in session
    questions_attempted: int   # Number answered so far
    status: str                # "active", "completed", "abandoned"
    start_time: str            # ISO format datetime (started_at in DB)
    end_time: str | None       # ISO format datetime (completed_at in DB)
    answers: dict[str, str]    # {question_id: answer} (JSONB array in DB)
```

**Validation Rules**:
- `total_questions`: Range [5, 50]
- `questions_attempted`: <= `total_questions`
- `status`: Must be "active", "completed", or "abandoned"
- `end_time`: Required if status is "completed" or "abandoned"

**Business Rules**:
- Only one active session per user at a time
- Sessions auto-abandon after 24 hours of inactivity
- Completing a session creates QuestionAttempt records
- Completing a session updates UserStats

**State Transitions**:
```
active → completed (normal flow)
   ↓
   └─→ abandoned (timeout or explicit action)
```

---

### 5. UserStats

**Purpose**: Aggregates user performance statistics across all attempts.

**Fields**:
```python
@dataclass
class UserStats:
    user_id: int                          # Unique user identifier
    total_questions_attempted: int        # Total questions answered
    correct_answers: int                  # Total correct answers
    by_domain: dict[str, DomainStats]    # Stats per domain
    by_topic: dict[str, TopicStats]      # Stats per topic
    question_history: list[dict]          # Recent attempts (limited to last 100)
    sessions: list[str]                   # Session IDs (last 50)
```

**Validation Rules**:
- `total_questions_attempted`: >= 0
- `correct_answers`: <= `total_questions_attempted`
- `question_history`: Maximum 100 entries
- `sessions`: Maximum 50 entries

**Business Rules**:
- Updated after each QuizSession completion
- Used to calculate overall accuracy
- `by_domain` and `by_topic` enable weak area identification
- History pruned to prevent unbounded growth

**State**: Continuously updated (mutable aggregate)

---

### 6. DomainStats (Value Object)

**Purpose**: Embedded value object for domain-level statistics.

**Fields**:
```python
@dataclass
class DomainStats:
    domain: str                # Domain name
    total: int                 # Total attempts in this domain
    correct: int               # Correct attempts in this domain
    accuracy: float            # Percentage (0-100)
    last_attempt_date: str | None  # ISO format datetime
```

**Validation Rules**:
- `correct`: <= `total`
- `accuracy`: Range [0.0, 100.0]

**Business Rules**:
- Calculated from QuestionAttempt records
- Used to identify weak domains (< 60%, >= 3 attempts)
- Used to identify mastered domains (>= 80%, >= 5 attempts)

---

### 7. TopicStats (Value Object)

**Purpose**: Embedded value object for topic-level statistics.

**Fields**:
```python
@dataclass
class TopicStats:
    topic: str                 # Topic name
    total: int                 # Total attempts in this topic
    correct: int               # Correct attempts in this topic
    accuracy: float            # Percentage (0-100)
    last_attempt_date: str | None  # ISO format datetime
```

**Validation Rules**: Same as DomainStats

**Business Rules**: Same as DomainStats, but at topic level

---

## Entity Relationships

### One-to-Many
- `Question` → `QuestionAttempt`: One question can have many attempts
- `User` → `QuestionAttempt`: One user can have many attempts
- `User` → `QuizSession`: One user can have many sessions
- `User` → `FlashCard`: One user can have many flashcards

### Aggregations
- `UserStats` aggregates `QuestionAttempt` records
- `QuizSession` contains multiple `Question` references (via answers dict)

### Denormalization
- `QuestionAttempt` stores `domain` and `topic` from `Question` for fast analytics
- Avoids JOIN operations in statistics queries

---

## Database Schema Mapping

### questions table
```sql
CREATE TABLE questions (
    id VARCHAR(255) PRIMARY KEY,
    domain VARCHAR(100) NOT NULL,
    question_text TEXT NOT NULL,
    options JSONB NOT NULL,          -- {"A": "...", "B": "...", ...}
    correct_answer VARCHAR(1) NOT NULL,
    explanation TEXT,
    difficulty VARCHAR(20) NOT NULL,
    topic VARCHAR(255),
    tags TEXT[],                     -- PostgreSQL array
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_questions_domain ON questions(domain);
CREATE INDEX idx_questions_topic ON questions(topic);
CREATE INDEX idx_questions_difficulty ON questions(difficulty);
```

### question_attempts table
```sql
CREATE TABLE question_attempts (
    attempt_id VARCHAR(36) PRIMARY KEY,  -- UUID
    question_id VARCHAR(255) NOT NULL REFERENCES questions(id),
    user_id INTEGER NOT NULL,
    answer_given VARCHAR(1) NOT NULL,
    is_correct BOOLEAN NOT NULL,
    domain VARCHAR(100) NOT NULL,        -- Denormalized
    topic VARCHAR(255),                  -- Denormalized
    time_spent_seconds REAL,
    timestamp TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_attempts_user_id ON question_attempts(user_id);
CREATE INDEX idx_attempts_question_id ON question_attempts(question_id);
CREATE INDEX idx_attempts_domain ON question_attempts(domain);
CREATE INDEX idx_attempts_timestamp ON question_attempts(timestamp DESC);
CREATE INDEX idx_attempts_analytics ON question_attempts(user_id, domain, topic, is_correct, timestamp DESC);
```

### flashcards table
```sql
CREATE TABLE flashcards (
    id VARCHAR(36) PRIMARY KEY,
    domain VARCHAR(100) NOT NULL,       -- Maps to FlashCard.category
    front TEXT NOT NULL,
    back TEXT NOT NULL,
    difficulty VARCHAR(20) NOT NULL,
    ease_factor REAL NOT NULL DEFAULT 2.5,
    interval_days INTEGER NOT NULL DEFAULT 0,
    repetitions INTEGER NOT NULL DEFAULT 0,  -- Maps to FlashCard.review_count
    last_reviewed_at TIMESTAMP,             -- Maps to FlashCard.last_reviewed
    next_review_date TIMESTAMP,             -- Maps to FlashCard.next_review
    correct_count INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_flashcards_domain ON flashcards(domain);
CREATE INDEX idx_flashcards_next_review ON flashcards(next_review_date);
```

### quiz_sessions table
```sql
CREATE TABLE quiz_sessions (
    session_id VARCHAR(36) PRIMARY KEY,
    user_id INTEGER NOT NULL,
    domain VARCHAR(100),
    topics TEXT[],
    difficulty VARCHAR(20),
    total_questions INTEGER NOT NULL,
    questions_attempted INTEGER NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL,
    started_at TIMESTAMP NOT NULL,        -- Maps to QuizSession.start_time
    completed_at TIMESTAMP,               -- Maps to QuizSession.end_time
    answers JSONB NOT NULL DEFAULT '[]'   -- [{question_id, answer}]
);

CREATE INDEX idx_sessions_user_id ON quiz_sessions(user_id);
CREATE INDEX idx_sessions_status ON quiz_sessions(status);
```

### user_stats table
```sql
CREATE TABLE user_stats (
    user_id INTEGER PRIMARY KEY,
    total_questions_attempted INTEGER NOT NULL DEFAULT 0,
    correct_answers INTEGER NOT NULL DEFAULT 0,
    by_domain JSONB NOT NULL DEFAULT '{}',    -- {domain: DomainStats}
    by_topic JSONB NOT NULL DEFAULT '{}',     -- {topic: TopicStats}
    question_history JSONB NOT NULL DEFAULT '[]',  -- Recent attempts
    sessions TEXT[] NOT NULL DEFAULT '{}',    -- Session IDs
    updated_at TIMESTAMP DEFAULT NOW()
);
```

---

## Validation Rules Summary

| Entity | Key Validations |
|--------|----------------|
| Question | `id` unique, `options` exactly 4, `correct_answer` in options |
| QuestionAttempt | `attempt_id` UUID, `answer_given` in [A,B,C,D], immutable |
| FlashCard | `ease_factor` [1.3, 4.0], `interval_days` >= 0 |
| QuizSession | `total_questions` [5, 50], `status` in valid states |
| UserStats | `correct_answers` <= `total_questions_attempted` |

---

## State Transition Rules

### QuizSession State Machine
```python
class SessionStatus(Enum):
    ACTIVE = "active"
    COMPLETED = "completed"
    ABANDONED = "abandoned"

def can_transition(from_status: SessionStatus, to_status: SessionStatus) -> bool:
    """Valid state transitions"""
    valid_transitions = {
        SessionStatus.ACTIVE: [SessionStatus.COMPLETED, SessionStatus.ABANDONED],
        SessionStatus.COMPLETED: [],  # Terminal state
        SessionStatus.ABANDONED: [],  # Terminal state
    }
    return to_status in valid_transitions[from_status]
```

### FlashCard Review Cycle
```python
def update_flashcard_state(card: FlashCard, quality: int) -> FlashCard:
    """Update flashcard based on review quality (0-5)"""
    if quality < 3:
        # Failed: Reset to beginning
        card.repetitions = 0
        card.interval_days = 1
    else:
        # Passed: Advance
        if card.repetitions == 0:
            card.interval_days = 1
        elif card.repetitions == 1:
            card.interval_days = 6
        else:
            card.interval_days = round(card.interval_days * card.ease_factor)

        card.repetitions += 1

    # Update ease factor (SM-2 formula)
    card.ease_factor = max(1.3,
        card.ease_factor + (0.1 - (5 - quality) * (0.08 + (5 - quality) * 0.02))
    )

    # Set next review date
    card.next_review = (datetime.now() + timedelta(days=card.interval_days)).isoformat()
    card.last_reviewed = datetime.now().isoformat()
    card.correct_count += 1 if quality >= 3 else 0

    return card
```

---

## Derived Metrics & Queries

### Weak Areas (< 60% accuracy, >= 3 attempts)
```python
# Query QuestionAttempt records grouped by domain/topic
weak_domains = get_accuracy_by_domain(user_id)
weak_areas = [
    domain_stat for domain_stat in weak_domains.values()
    if domain_stat.accuracy < 60.0 and domain_stat.total >= 3
    and is_recent(domain_stat.last_attempt_date, days=30)
]
```

### Mastered Areas (>= 80% accuracy, >= 5 attempts)
```python
mastered_domains = get_accuracy_by_domain(user_id)
mastered_areas = [
    domain_stat for domain_stat in mastered_domains.values()
    if domain_stat.accuracy >= 80.0 and domain_stat.total >= 5
    and recent_accuracy(domain, last_n=10) >= 75.0
]
```

### Learning Streaks
```python
# Consecutive days with at least one correct attempt
attempts = get_recent_attempts(user_id, days=90)
dates = [parse_date(a.timestamp).date() for a in attempts if a.is_correct]
streak = calculate_consecutive_days(dates)
```

---

## Next Steps

1. ✅ Data model complete with all entities defined
2. → Create API contracts in /contracts/
3. → Write quickstart.md for developer onboarding
4. → Update agent context
