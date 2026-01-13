# Data Model: Database Seeding & Admin Interface

**Feature**: 003-implement-database-seeding
**Date**: 2026-01-13
**Status**: Phase 1 - Design

---

## Entity Overview

This feature uses the **existing Question entity** from the core domain. No new entities are required. The management command will parse markdown files and populate the Question entity using the existing PostgreSQL repository adapter.

---

## Question Entity (Existing - No Changes)

**Location**: `src/core/domains/question.py`
**Purpose**: Represent AWS exam questions with multiple-choice options, correct answer, and detailed explanation.

### Fields

| Field Name | Type | Constraints | Description |
|------------|------|-------------|-------------|
| `id` | VARCHAR(255) | PRIMARY KEY, NOT NULL | Unique identifier, format: `{Domain}_{number}` (e.g., "Development_001") |
| `text` | TEXT | NOT NULL | Full question text content (can be multi-line) |
| `options` | JSONB | NOT NULL | JSON object with 4 keys: `{"A": "...", "B": "...", "C": "...", "D": "..."}` |
| `correct_answer` | VARCHAR(10) | NOT NULL | Single letter: A, B, C, or D |
| `explanation` | TEXT | NULLABLE | Detailed explanation combining ✔ correct reasoning and ✖ incorrect option analysis |
| `domain` | VARCHAR(100) | NOT NULL | One of: "Development", "Security", "Deployment", "Troubleshooting" |
| `topics` | TEXT[] | NOT NULL | Array of AWS service/concept names (e.g., `["Lambda", "DynamoDB"]`) |
| `difficulty` | VARCHAR(20) | DEFAULT 'medium' | One of: "easy", "medium", "hard" |
| `source_file` | TEXT | NULLABLE | Original markdown filename for traceability |
| `created_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Auto-generated timestamp |

### Validation Rules

**Field-Level Validation**:
- `id`: Must be unique, non-empty string
- `text`: Cannot be empty or null
- `options`: Must be valid JSON with exactly 4 keys (A, B, C, D), each with non-empty string value
- `correct_answer`: Must be one of: "A", "B", "C", or "D" (case-sensitive)
- `domain`: Must be one of the 4 valid exam domains
- `topics`: Must be array (can be empty for seeded questions)
- `difficulty`: Must be one of: "easy", "medium", or "hard"

**Business Rules**:
- Question text should be at least 10 characters (avoid trivial questions)
- Each option (A-D) should be distinct (no duplicate options)
- Explanation should reference why correct answer is right and why others are wrong

### Relationships

**None**: Question is a standalone aggregate root with no foreign key relationships to other entities.

### State Transitions

**N/A**: Questions have no lifecycle states. They are simply created, read, updated, or deleted (CRUD operations only).

### Database Schema

```sql
CREATE TABLE questions (
    id VARCHAR(255) PRIMARY KEY,
    text TEXT NOT NULL,
    options JSONB NOT NULL,
    correct_answer VARCHAR(10) NOT NULL,
    explanation TEXT,
    domain VARCHAR(100) NOT NULL,
    topics TEXT[] NOT NULL,
    difficulty VARCHAR(20) DEFAULT 'medium',
    source_file TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Existing indexes (already created in migration)
CREATE INDEX idx_questions_domain ON questions(domain);
CREATE INDEX idx_questions_difficulty ON questions(difficulty);
CREATE INDEX idx_questions_topics ON questions USING GIN(topics);
```

**No additional indexes needed** for this feature (see research.md for rationale).

---

## Markdown File Format

### Source Files

**Location**: `resources/Exams/Developer-Associate/`

| File Name | Domain | Estimated Lines | Estimated Questions |
|-----------|--------|----------------|---------------------|
| Development question.md | Development with AWS Services | 2,050 | 450-550 |
| Security question.md | Security | 1,258 | 280-330 |
| Deployment question.md | Deployment | 983 | 230-280 |
| Optimization question.md | Troubleshooting and Optimization | 882 | 180-230 |

**Total**: ~6,096 lines, ~1,800 questions (estimated)

### Format Pattern

```
1. Question text here that may span multiple lines...
   And continue on next line if needed.

A. First option text
B. Second option text
C. Third option text
D. Fourth option text

Answer

Correct Answer: B

✔ B is correct: Detailed explanation of why B is the correct answer...
✖ A: Explanation of why A is incorrect...
✖ C: Explanation of why C is incorrect...
✖ D: Explanation of why D is incorrect...

2. Next question starts immediately...
```

### Parsing Rules

**Question Extraction**:
1. **Question Start**: Line matching `^\d+\.\s+(.+)$` (e.g., "1. ")
2. **Question Text**: All lines until options start (first line matching `^[A-D]\.\s`)
3. **Multi-line Support**: Concatenate lines with space separator

**Options Extraction**:
4. **Option Pattern**: Line matching `^([A-D])\.\s+(.+)$`
5. **Extract 4 Options**: Must find exactly A, B, C, D in order
6. **Stop Condition**: Empty line or "Answer" keyword

**Answer Extraction**:
7. **Answer Marker**: Line exactly matching "Answer" (case-sensitive)
8. **Correct Answer**: Line matching `^Correct Answer:\s*([A-D])$`

**Explanation Extraction**:
9. **Correct Reasoning**: Line matching `^✔\s+([A-D])\s+is correct:\s+(.+)$`
10. **Incorrect Reasoning**: Lines matching `^✖\s+([A-D]):\s+(.+)$`
11. **Combine**: Join all ✔ and ✖ lines with newlines

**Completion**:
12. **Next Question**: When next question number detected, finalize current question
13. **End of File**: Finalize last question when EOF reached

### Edge Cases

| Scenario | Handling |
|----------|----------|
| Multi-line question text | Concatenate with spaces |
| Multi-line option text | Concatenate with spaces |
| Missing option (less than 4) | Log error, skip question |
| Missing "Answer" section | Log error, skip question |
| Invalid answer (not A-D) | Log error, skip question |
| Missing explanation | Use empty string, log warning, continue |
| Duplicate question numbers | Use filename + line number for unique ID |
| Special characters (unicode) | Handle with UTF-8 encoding |
| Empty lines | Skip (act as delimiters) |

### ID Generation Strategy

**Format**: `{Domain}_{QuestionNumber}`

**Examples**:
- `Development_001`
- `Security_042`
- `Deployment_153`
- `Troubleshooting_099`

**Uniqueness**: If duplicate detected during seeding, append `_v2`, `_v3`, etc.

---

## Repository Operations

### Existing Methods (No Changes Required)

**From `PostgreSQLQuestionRepository`**:

```python
# Used by seed command
save_many(questions: List[Question]) -> List[Question]
    # Bulk insert/update with ON CONFLICT DO UPDATE
    # Transaction-safe, returns saved questions

# Used for verification
count(domain: Optional[str]) -> int
    # Count questions, optionally filtered by domain

get_stats() -> Dict
    # Get total count and breakdown by domain/difficulty

# Used by admin interface
get_by_id(question_id: str) -> Optional[Dict[str, Any]]
    # Retrieve single question by ID

get_all() -> List[Dict[str, Any]]
    # Retrieve all questions (for admin list)

save(question: Question) -> Question
    # Save single question (for admin create/update)

delete(question_id: str) -> bool
    # Delete question by ID (for admin)
```

**No new repository methods needed** - all required operations exist.

### Upsert Behavior

The `save_many()` method uses PostgreSQL's `ON CONFLICT DO UPDATE`:

```sql
INSERT INTO questions (id, text, options, ...)
VALUES (%s, %s, %s, ...)
ON CONFLICT (id) DO UPDATE SET
    text = EXCLUDED.text,
    options = EXCLUDED.options,
    -- etc.
```

**Effect**: Re-running seed command will **update** existing questions with same ID, not create duplicates.

---

## Data Flow Diagram

```
┌─────────────────────────────────────────────────────────────┐
│ resources/Exams/Developer-Associate/                         │
│   ├── Development question.md   (2050 lines)                │
│   ├── Security question.md      (1258 lines)                │
│   ├── Deployment question.md    (983 lines)                 │
│   └── Optimization question.md  (882 lines)                 │
└────────────────────┬────────────────────────────────────────┘
                     │ Read files
                     ▼
┌─────────────────────────────────────────────────────────────┐
│ Management Command: seed_questions                           │
│   ├── Parse markdown with regex                             │
│   ├── Extract question blocks                               │
│   ├── Create Question domain objects                        │
│   └── Collect in List[Question]                             │
└────────────────────┬────────────────────────────────────────┘
                     │ Bulk insert
                     ▼
┌─────────────────────────────────────────────────────────────┐
│ PostgreSQLQuestionRepository (Infrastructure Layer)          │
│   └── save_many(questions) with transaction.atomic()        │
└────────────────────┬────────────────────────────────────────┘
                     │ SQL INSERT ... ON CONFLICT DO UPDATE
                     ▼
┌─────────────────────────────────────────────────────────────┐
│ PostgreSQL Database (port 5433)                              │
│   └── questions table (existing + new seeded questions)     │
└─────────────────────────────────────────────────────────────┘
```

---

## Django Admin Data Model

### Admin Form Structure

**Custom Form**: `QuestionAdminForm` extends `ModelAdmin`

**Fields Mapping**:

| Admin Form Field | Database Field | Widget | Validation |
|-----------------|----------------|--------|------------|
| ID | `id` | TextInput (read-only) | N/A |
| Text | `text` | Textarea | Required, min 10 chars |
| Option A | `options['A']` | TextInput | Required |
| Option B | `options['B']` | TextInput | Required |
| Option C | `options['C']` | TextInput | Required |
| Option D | `options['D']` | TextInput | Required |
| Correct Answer | `correct_answer` | Select (A/B/C/D) | Required, must be A-D |
| Explanation | `explanation` | Textarea | Required |
| Domain | `domain` | Select dropdown | Required, 4 choices |
| Topics | `topics` | Textarea (comma-separated) | Optional |
| Difficulty | `difficulty` | Select dropdown | Required, 3 choices |
| Source File | `source_file` | TextInput | Optional |
| Created At | `created_at` | DateTimeField (read-only) | N/A |

### Form Processing Flow

**Create New Question**:
1. Admin clicks "Add Question"
2. Form displays with empty fields
3. Admin fills required fields
4. On save: `clean()` validates, `save()` constructs JSONB options, inserts to DB
5. Auto-generate ID in format `Custom_{timestamp}` or `Manual_{count}`

**Edit Existing Question**:
1. Admin clicks question in list
2. Form loads with `__init__()` populating option_a/b/c/d from JSONB
3. Admin modifies fields
4. On save: `save()` reconstructs JSONB from 4 separate fields, updates DB

**Validation Flow**:
```
Form Submit
    ├── Django Form.clean_correct_answer()
    │   └── Check if value in ['A', 'B', 'C', 'D']
    ├── Django Form.clean_text()
    │   └── Check if non-empty, min length
    └── Form.save()
        ├── Construct options JSONB from 4 fields
        ├── Save Question via repository
        └── Return to list view
```

---

## Validation Summary

### Database Constraints (PostgreSQL)
- Primary key uniqueness on `id`
- NOT NULL on required fields
- Check constraint on `correct_answer` (optional enhancement)
- Check constraint on `difficulty` (optional enhancement)

### Application Layer Validation
- Django model validation (Question model)
- Django admin form validation (QuestionAdminForm)
- Management command validation (skip malformed questions)

### Domain Validation
- Question entity ensures options have exactly 4 keys
- Correct answer must be one of the option keys
- No circular validation (questions are independent)

---

## Performance Considerations

### Seeding Performance

**Expected Metrics**:
- **Parse Rate**: ~200 questions/second (regex + object creation)
- **Insert Rate**: ~500 questions/second (bulk upsert with transaction)
- **Total Time**: 1800 questions ÷ 200/sec = ~9 seconds parsing + 4 seconds insert = **< 15 seconds total**

**Optimization Strategies**:
- Use `transaction.atomic()` for single commit
- Bulk insert via `save_many()` (not individual saves)
- Pre-compile regex patterns (done once at module load)
- Stream file reading (line-by-line, not full file in memory)

### Admin Query Performance

**List View** (50 questions per page):
- Uses Django pagination (LIMIT/OFFSET)
- Indexed on `domain` and `difficulty` for filters
- PostgreSQL full-text search on `text` and `explanation` fields
- Expected: < 500ms per page load

**Detail View** (single question):
- Primary key lookup on `id`
- Expected: < 50ms per query

---

## Migration Notes

**No database migration needed** - `questions` table already exists with correct schema from previous features.

**Verification After Seeding**:
```sql
-- Check total count
SELECT COUNT(*) FROM questions;

-- Check distribution by domain
SELECT domain, COUNT(*) as count
FROM questions
GROUP BY domain
ORDER BY count DESC;

-- Check seeded questions (have source_file)
SELECT COUNT(*)
FROM questions
WHERE source_file IS NOT NULL;

-- Sample seeded questions
SELECT id, LEFT(text, 50), domain, difficulty
FROM questions
WHERE source_file IS NOT NULL
LIMIT 10;
```
