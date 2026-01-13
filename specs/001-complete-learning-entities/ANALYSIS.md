# Domain Model Analysis & Implementation Plan

## Current State Assessment

### ✅ Entities (Domains) - COMPLETE
Located in `src/core/domains/`

1. **Question** ✅ (question.py)
   - id, domain, question_text, options, correct_answer, explanation
   - Methods: to_dict(), from_dict(), is_correct(), get_explanation_for()

2. **FlashCard** ✅ (flashcard.py)
   - id, category, front, back, difficulty, last_reviewed, next_review
   - Spaced repetition fields: review_count, correct_count

3. **QuizSession** ✅ (session.py)
   - session_id, user_id, domain, topics, difficulty, total_questions
   - Progress tracking: status, start_time, end_time, questions_attempted, answers

4. **UserStats** ✅ (user_stats.py)
   - user_id, total_questions_attempted, correct_answers
   - by_domain{}, by_topic{}, question_history[], sessions[]

5. **DomainStats** ✅ (stats.py) - Value Object
   - domain, total, correct, accuracy methods

6. **TopicStats** ✅ (stats.py) - Value Object
   - topic, total, correct, accuracy methods

### ❌ MISSING: QuestionAttempt Entity

**Problem**: Currently question attempts are embedded in UserStats.question_history as dicts
**Needed**: Separate QuestionAttempt entity for proper tracking

**Should contain**:
- attempt_id (unique)
- question_id (FK)
- user_id
- answer_given
- is_correct
- domain (denormalized)
- topic (denormalized)
- time_spent_seconds
- timestamp

**Why important**:
- Enables proper audit trail
- Allows querying individual attempts
- Supports analytics without parsing UserStats arrays

---

### ✅ Repository Ports - COMPLETE
Located in `src/core/ports/`

1. **QuestionRepositoryPort** ✅ (question_repository.py)
2. **FlashcardRepositoryPort** ✅ (flashcard_repository.py)
3. **SessionRepositoryPort** ✅ (session_repository.py)
4. **UserStatsRepositoryPort** ✅ (user_stats_repository.py)

### ❌ MISSING: QuestionAttemptRepositoryPort

**Needed methods**:
```python
class QuestionAttemptRepositoryPort(ABC):
    # CREATE
    @abstractmethod
    def record_attempt(self, attempt: QuestionAttempt) -> QuestionAttempt: pass

    @abstractmethod
    def record_attempts(self, attempts: list[QuestionAttempt]) -> int: pass

    # READ
    @abstractmethod
    def get_by_id(self, attempt_id: str) -> QuestionAttempt | None: pass

    @abstractmethod
    def get_by_user(self, user_id: int, limit: int = 50) -> list[QuestionAttempt]: pass

    @abstractmethod
    def get_by_question(self, question_id: str) -> list[QuestionAttempt]: pass

    @abstractmethod
    def get_by_domain(self, user_id: int, domain: str) -> list[QuestionAttempt]: pass

    @abstractmethod
    def get_by_topic(self, user_id: int, topic: str) -> list[QuestionAttempt]: pass

    # QUERY
    @abstractmethod
    def get_recent_attempts(self, user_id: int, days: int = 7) -> list[QuestionAttempt]: pass

    @abstractmethod
    def get_incorrect_attempts(self, user_id: int) -> list[QuestionAttempt]: pass

    @abstractmethod
    def count_attempts(self, user_id: int, domain: str | None = None) -> int: pass

    # STATS
    @abstractmethod
    def get_accuracy_by_domain(self, user_id: int) -> dict[str, float]: pass

    @abstractmethod
    def get_accuracy_by_topic(self, user_id: int) -> dict[str, float]: pass
```

---

### ✅ Service Ports - COMPLETE
Located in `src/core/ports/`

1. **QuizServicePort** ✅ (quiz_service.py)
2. **FlashcardServicePort** ✅ (flashcard_service.py)
3. **StatsServicePort** ✅ (stats_service.py)

### ⚠️ NEEDS ENHANCEMENT: Service Ports

#### QuizServicePort - Missing Methods
```python
# Missing from current implementation:
@abstractmethod
def abandon_session(self, session_id: str) -> QuizSession:
    """Abandon an active session"""
    pass

@abstractmethod
def get_session_history(self, user_id: int, limit: int = 10) -> list[QuizSession]:
    """Get past quiz sessions"""
    pass

@abstractmethod
def get_session_stats(self, user_id: int) -> dict:
    """Get aggregated session statistics"""
    pass
```

#### StatsServicePort - Missing Methods
```python
# Missing from current implementation:
@abstractmethod
def get_weak_areas(self, user_id: int, threshold: float = 60.0) -> list[dict]:
    """Get domains/topics below accuracy threshold"""
    pass

@abstractmethod
def get_mastered_areas(self, user_id: int, threshold: float = 80.0) -> list[dict]:
    """Get domains/topics above mastery threshold"""
    pass

@abstractmethod
def get_learning_streaks(self, user_id: int) -> dict:
    """Get study streaks and consistency metrics"""
    pass

@abstractmethod
def get_progress_trend(self, user_id: int, days: int = 30) -> dict:
    """Get performance trend over time"""
    pass
```

#### FlashcardServicePort - Missing Methods
```python
# Missing from current implementation:
@abstractmethod
def create_from_question(self, question_id: str, user_id: int = 0) -> FlashCard:
    """Create flashcard from a missed question"""
    pass

@abstractmethod
def get_due_count(self, user_id: int = 0) -> int:
    """Get count of flashcards due for review"""
    pass

@abstractmethod
def reset_card(self, flashcard_id: str) -> FlashCard:
    """Reset spaced repetition progress"""
    pass
```

---

### ✅ Service Implementations - COMPLETE (but need enhancement)
Located in `src/core/services/`

1. **QuizServiceImpl** ✅ (quiz_service_impl.py)
2. **FlashcardServiceImpl** ✅ (flashcard_service_impl.py)
3. **StatsServiceImpl** ✅ (stats_service_impl.py)

**Status**: Implementations exist but need to be updated with missing methods from ports

---

## Missing Business Rules

Based on the specification, these business rules need implementation:

### 1. Spaced Repetition Algorithm
**Location**: FlashcardServiceImpl
**Current**: Basic implementation
**Needed**:
- SM-2 algorithm with ease_factor calculation
- Interval progression: 1 → 3 → 7 → 14 → 30 days
- Reset on incorrect (interval back to 1 day)
- Classification: new (0 reps), learning (1-2 reps), mastered (3+ reps)

### 2. Weak Area Identification
**Location**: StatsServiceImpl
**Current**: Missing
**Needed**:
- Threshold: < 60% accuracy
- Minimum attempts: >= 3
- Return: domain/topic name, accuracy, total attempts, classification

### 3. Mastered Area Identification
**Location**: StatsServiceImpl
**Current**: Missing
**Needed**:
- Threshold: >= 80% accuracy
- Minimum attempts: >= 3
- Return: domain/topic name, accuracy, total attempts, classification

### 4. Session Auto-Abandon
**Location**: QuizServiceImpl or SessionRepository
**Current**: Missing
**Needed**:
- Auto-abandon sessions after 24 hours of inactivity
- Background job or check on session retrieval

### 5. Single Active Session Enforcement
**Location**: QuizServiceImpl
**Current**: Missing
**Needed**:
- Check for active session before creating new one
- Auto-abandon old session if starting new one

### 6. Question Attempt Tracking
**Location**: New service or StatsServiceImpl
**Current**: Embedded in UserStats
**Needed**:
- Separate QuestionAttempt entities
- Atomic recording with timestamp
- Update UserStats aggregates after recording

---

## Test Coverage Gaps

### Unit Tests Needed

#### Domain Entities
```
tests/unit/domain/entities/
├── test_question.py ✅ (minimal)
├── test_flashcard.py ❌ MISSING
├── test_quiz_session.py ❌ MISSING
├── test_user_stats.py ❌ MISSING
├── test_domain_stats.py ❌ MISSING
├── test_topic_stats.py ❌ MISSING
└── test_question_attempt.py ❌ MISSING (entity doesn't exist yet)
```

**Test cases needed**:
- Entity creation with defaults
- Validation (invalid data)
- to_dict() / from_dict() serialization
- Business logic methods (is_correct(), mark_correct(), etc.)
- Edge cases (empty strings, None values, boundaries)

#### Services
```
tests/unit/domain/services/
├── test_quiz_service.py ✅ EXISTS (needs expansion)
├── test_stats_service.py ✅ EXISTS (needs expansion)
├── test_flashcard_service.py ❌ MISSING
└── test_attempt_service.py ❌ MISSING (service doesn't exist yet)
```

**Test cases needed**:
- Each service method with mock repositories
- Business rule validation
- Error handling (not found, invalid input)
- Edge cases (empty results, concurrent access)
- Spaced repetition algorithm accuracy

#### Repositories (with mocks)
```
tests/unit/infrastructure/repositories/
├── test_postgres_question_repository.py ❌ MISSING
├── test_postgres_flashcard_repository.py ❌ MISSING
├── test_postgres_session_repository.py ❌ MISSING
├── test_postgres_user_stats_repository.py ❌ MISSING
└── test_postgres_attempt_repository.py ❌ MISSING
```

### Integration Tests Needed

#### End-to-End Flows
```
tests/integration/
├── test_quiz_integration.py ✅ EXISTS (needs expansion)
├── test_flashcard_learning_flow.py ❌ MISSING
├── test_stats_aggregation_flow.py ❌ MISSING
├── test_session_lifecycle.py ❌ MISSING
└── test_attempt_tracking_flow.py ❌ MISSING
```

**Critical flows to test**:
1. **Complete Quiz Flow**:
   - Start session → answer questions → complete → verify stats updated

2. **Flashcard Learning Flow**:
   - Create card → review (correct) → verify interval increased → review again

3. **Weak Area Identification**:
   - Answer questions with low accuracy → verify weak areas computed correctly

4. **Stats Aggregation**:
   - Record multiple attempts → verify by_domain and by_topic aggregated correctly

5. **Session Abandonment**:
   - Start session → leave inactive → verify auto-abandoned after 24h

#### Repository Integration Tests (with real PostgreSQL)
```
tests/integration/repositories/
├── test_question_repo_postgres.py ❌ MISSING
├── test_flashcard_repo_postgres.py ❌ MISSING
├── test_session_repo_postgres.py ❌ MISSING
├── test_user_stats_repo_postgres.py ❌ MISSING
└── test_attempt_repo_postgres.py ❌ MISSING
```

**Test with real database**:
- CRUD operations
- Concurrent access
- Transactions and rollbacks
- Query performance
- Data integrity constraints

### API Tests
```
tests/api/
├── test_quiz_api_endpoints.py ✅ EXISTS
├── test_flashcard_views.py ✅ EXISTS
├── test_stats_views.py ✅ EXISTS
└── test_quiz_web_views.py ✅ EXISTS
```

**Status**: Exist but may need expansion for new business rules

---

## Implementation Priority

### Phase 1: Critical Missing Pieces (P0)
1. ✅ Create QuestionAttempt entity
2. ✅ Create QuestionAttemptRepositoryPort
3. ✅ Implement PostgreSQLQuestionAttemptRepository
4. ✅ Add missing methods to service ports
5. ✅ Update service implementations with missing methods

### Phase 2: Business Rules (P1)
1. ✅ Implement spaced repetition algorithm properly
2. ✅ Implement weak/mastered area identification
3. ✅ Implement session auto-abandon logic
4. ✅ Implement single active session enforcement

### Phase 3: Test Coverage (P1)
1. ✅ Unit tests for all entities
2. ✅ Unit tests for all services
3. ✅ Integration tests for critical flows
4. ✅ Repository integration tests

### Phase 4: Enhancements (P2)
1. Learning streaks
2. Progress trends
3. Performance optimizations
4. Caching strategies

---

## Files to Create

### Entities
```bash
# Already created - just ensure they're complete
src/core/domains/question_attempt.py ❌ NEW
```

### Ports
```bash
src/core/ports/question_attempt_repository.py ❌ NEW
```

### Repositories
```bash
src/infrastructure/adapters/repositories/postgres_attempt_repository.py ❌ NEW
```

### Services
```bash
# Update existing services - no new files needed
```

### Tests - Unit
```bash
tests/unit/domain/entities/test_flashcard.py ❌ NEW
tests/unit/domain/entities/test_quiz_session.py ❌ NEW
tests/unit/domain/entities/test_user_stats.py ❌ NEW
tests/unit/domain/entities/test_domain_stats.py ❌ NEW
tests/unit/domain/entities/test_topic_stats.py ❌ NEW
tests/unit/domain/entities/test_question_attempt.py ❌ NEW
tests/unit/domain/services/test_flashcard_service.py ❌ NEW
tests/unit/infrastructure/repositories/test_postgres_question_repository.py ❌ NEW
tests/unit/infrastructure/repositories/test_postgres_flashcard_repository.py ❌ NEW
tests/unit/infrastructure/repositories/test_postgres_session_repository.py ❌ NEW
tests/unit/infrastructure/repositories/test_postgres_user_stats_repository.py ❌ NEW
tests/unit/infrastructure/repositories/test_postgres_attempt_repository.py ❌ NEW
```

### Tests - Integration
```bash
tests/integration/test_flashcard_learning_flow.py ❌ NEW
tests/integration/test_stats_aggregation_flow.py ❌ NEW
tests/integration/test_session_lifecycle.py ❌ NEW
tests/integration/test_attempt_tracking_flow.py ❌ NEW
tests/integration/repositories/test_question_repo_postgres.py ❌ NEW
tests/integration/repositories/test_flashcard_repo_postgres.py ❌ NEW
tests/integration/repositories/test_session_repo_postgres.py ❌ NEW
tests/integration/repositories/test_user_stats_repo_postgres.py ❌ NEW
tests/integration/repositories/test_attempt_repo_postgres.py ❌ NEW
```

---

## Next Steps

1. **Review this analysis** - Confirm which pieces are priority
2. **Create QuestionAttempt entity** - Foundation for proper attempt tracking
3. **Add missing service methods** - Complete business rules
4. **Write unit tests** - Ensure correctness
5. **Write integration tests** - Ensure flows work end-to-end
6. **Update spec with findings** - Document current state vs ideal state

---

**Status**: Analysis complete - ready for implementation planning
**Estimated effort**:
- Phase 1 (Critical): 2-3 days
- Phase 2 (Business Rules): 2-3 days
- Phase 3 (Tests): 3-4 days
- Phase 4 (Enhancements): 2-3 days
**Total**: ~10-13 days for complete implementation
