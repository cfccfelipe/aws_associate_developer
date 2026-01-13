# Management Command Contract: seed_questions

**Command Name**: `seed_questions`  
**Location**: `src/application/quiz/management/commands/seed_questions.py`  
**Type**: Django Management Command (extends `BaseCommand`)

---

## Command Interface

### Invocation

```bash
cd src/application
python manage.py seed_questions
```

### Arguments

**None** - Command runs with default settings (seeds all 4 markdown files).

### Options

**None** - Future enhancement could add:
- `--file <filename>`: Seed specific file only
- `--dry-run`: Parse and validate without inserting
- `--force`: Delete existing questions before seeding (dangerous)

---

## Input Specification

### Input Files

**Required Files** (relative to Django project root):
```
resources/Exams/Developer-Associate/
├── Development question.md
├── Security question.md
├── Deployment question.md
└── Optimization question.md
```

**File Encoding**: UTF-8  
**File Format**: Markdown with structured question blocks (see data-model.md)

### Environment Requirements

- PostgreSQL database running at configured host/port
- Database `aws_exam` exists
- User has INSERT/UPDATE permissions on `questions` table
- Files readable by Django process user

---

## Output Specification

### Success Output (stdout)

```
Starting question seeding...

Processing: Development question.md
  ✓ Found 500 questions
  ✓ Parsed 498 valid questions (2 skipped due to errors)

Processing: Security question.md
  ✓ Found 300 questions
  ✓ Parsed 298 valid questions (2 skipped due to errors)

Processing: Deployment question.md
  ✓ Found 250 questions
  ✓ Parsed 248 valid questions (2 skipped due to errors)

Processing: Optimization question.md
  ✓ Found 200 questions
  ✓ Parsed 198 valid questions (2 skipped due to errors)

Saving 1242 questions to database...
  ✓ Successfully saved 1242 questions

Summary:
  Total questions processed: 1250
  Successfully saved: 1242
  Skipped (errors): 8
  Time elapsed: 8.3 seconds

✓ Seeding complete!
```

### Error Output (stderr)

**Parsing Errors**:
```
WARNING: Development question.md:142 - Missing option D, skipping question
ERROR: Security question.md:87 - Invalid answer 'E' (must be A-D), skipping question
WARNING: Deployment question.md:345 - No explanation found, using empty string
```

**Database Errors**:
```
ERROR: Database connection failed: could not connect to server
ERROR: Permission denied for table questions
ERROR: Transaction failed: [PostgreSQL error message]
```

### Exit Codes

| Code | Meaning |
|------|---------|
| 0 | Success - all files processed, questions saved |
| 1 | Partial success - some questions skipped due to parsing errors (but > 90% succeeded) |
| 2 | Failure - database error, transaction rolled back |
| 3 | Failure - file not found or unreadable |

---

## Processing Logic

### Flow Diagram

```
START
  │
  ├─> For each markdown file:
  │     ├─> Open file with UTF-8 encoding
  │     ├─> Initialize question list
  │     ├─> Parse line by line (state machine)
  │     │     ├─> Detect question start (^\d+\.)
  │     │     ├─> Extract question text
  │     │     ├─> Extract 4 options (A-D)
  │     │     ├─> Extract correct answer
  │     │     ├─> Extract explanation
  │     │     └─> Create Question object
  │     ├─> Handle parsing errors (log, skip, continue)
  │     └─> Add valid questions to batch
  │
  ├─> Bulk save with transaction.atomic():
  │     ├─> Call repository.save_many(questions)
  │     ├─> PostgreSQL INSERT ... ON CONFLICT DO UPDATE
  │     └─> Commit transaction
  │
  ├─> Print summary statistics
  └─> EXIT with appropriate code
```

### State Machine (Parsing)

**States**:
1. `SEEKING_QUESTION`: Looking for question start pattern
2. `IN_QUESTION`: Reading question text (multi-line)
3. `IN_OPTIONS`: Reading options A-D
4. `IN_ANSWER`: Reading answer and explanation
5. `COMPLETE`: Question parsed, ready to save

**Transitions**:
- `SEEKING_QUESTION` → `IN_QUESTION`: Match `^\d+\.\s`
- `IN_QUESTION` → `IN_OPTIONS`: Match `^[A-D]\.\s`
- `IN_OPTIONS` → `IN_ANSWER`: Match `^Answer$`
- `IN_ANSWER` → `COMPLETE`: Next question detected or EOF
- `COMPLETE` → `SEEKING_QUESTION`: Reset for next question

---

## Error Handling

### Parsing Errors (Non-Fatal)

| Error Type | Detection | Action |
|------------|-----------|--------|
| Missing options | Less than 4 options found | Log warning, skip question, continue |
| Invalid answer | Answer not A-D | Log error, skip question, continue |
| Missing answer | No "Correct Answer:" line | Log error, skip question, continue |
| Empty text | Question text is blank | Log warning, skip question, continue |
| Missing explanation | No ✔/✖ lines | Log warning, use empty string, continue |

**Threshold**: If > 10% of questions fail parsing in a file, abort and exit code 1.

### Database Errors (Fatal)

| Error Type | Detection | Action |
|------------|-----------|--------|
| Connection failure | psycopg2.OperationalError | Print error, exit code 2 |
| Permission denied | psycopg2.ProgrammingError | Print error, exit code 2 |
| Transaction failure | Exception during commit | Rollback, print error, exit code 2 |
| Table not found | psycopg2.ProgrammingError | Print error, exit code 2 |

**Rollback**: All database errors trigger `transaction.rollback()` - no partial data committed.

### File Errors (Fatal)

| Error Type | Detection | Action |
|------------|-----------|--------|
| File not found | FileNotFoundError | Print error, exit code 3 |
| Permission denied | PermissionError | Print error, exit code 3 |
| Encoding error | UnicodeDecodeError | Print error, exit code 3 |

---

## Transaction Semantics

### Atomicity

**All-or-nothing per batch**:
```python
with transaction.atomic():
    repository.save_many(questions)
```

**Effect**:
- If any question in batch fails, entire batch rolls back
- Existing questions remain unchanged
- Database stays in consistent state

### Idempotency

**Re-running command is safe**:
- Uses `ON CONFLICT (id) DO UPDATE` upsert logic
- Existing questions with same ID are updated, not duplicated
- Can be run multiple times without creating duplicates

### Isolation

**Default PostgreSQL isolation level** (READ COMMITTED):
- Other transactions can read questions table during seeding
- Locks acquired during INSERT are released immediately after each row
- No long-running locks that block quiz application

---

## Performance Expectations

### Benchmarks (Target)

| Metric | Target | Measurement |
|--------|--------|-------------|
| Parse rate | > 200 questions/sec | Questions parsed ÷ parse time |
| Insert rate | > 500 questions/sec | Questions inserted ÷ DB time |
| Total time | < 30 seconds | Start to finish for 1250 questions |
| Memory usage | < 100 MB | Peak RSS during execution |
| CPU usage | < 50% single core | Average during parsing |

### Optimization Techniques

1. **Pre-compile regex patterns** at module level
2. **Stream file reading** (line by line, not full file load)
3. **Bulk insert** via `save_many()` (not loop of `save()`)
4. **Single transaction** for all inserts
5. **No ORM overhead** - repository uses raw psycopg2

---

## Testing Contract

### Unit Tests

**File**: `tests/unit/test_seed_questions_parser.py`

```python
def test_parse_single_question()
    # Given markdown with 1 valid question
    # When parse_question() called
    # Then returns Question object with correct fields

def test_parse_multiline_question()
    # Given question text spanning 3 lines
    # When parsed
    # Then text concatenated with spaces

def test_missing_option_skips_question()
    # Given question with only 3 options
    # When parsed
    # Then question is None, error logged

def test_invalid_answer_skips_question()
    # Given "Correct Answer: E"
    # When parsed
    # Then question is None, error logged
```

### Integration Tests

**File**: `tests/integration/test_seed_questions_command.py`

```python
@pytest.mark.django_db
def test_command_seeds_database()
    # Given empty questions table
    # When command executed
    # Then database contains seeded questions

@pytest.mark.django_db
def test_command_is_idempotent()
    # Given questions already seeded
    # When command run again
    # Then no duplicates, same count

@pytest.mark.django_db
def test_command_updates_existing()
    # Given question with ID "Development_001"
    # When seeded with different text
    # Then question updated, not duplicated
```

---

## Dependencies

### Required Python Packages
- `django>=6.0.1` (BaseCommand, transaction)
- `psycopg2-binary>=2.9.9` (PostgreSQL driver)
- Python stdlib: `re` (regex), `pathlib` (file paths), `logging` (error logging)

### Required Infrastructure
- PostgreSQL 16 database at configured host:port
- `questions` table with correct schema
- Read access to `resources/` directory

### Required Domain Objects
- `Question` entity from `core.domains.question`
- `PostgreSQLQuestionRepository` from `infrastructure.adapters.repositories`

---

## Security Considerations

### Input Validation
- File paths are hardcoded (no user input)
- Markdown content is parsed with regex (no code execution)
- Question text sanitized via Django ORM (SQL injection prevention)

### Permissions
- Command requires database INSERT/UPDATE permissions
- No admin user authentication required (runs as Django process user)
- File system access limited to `resources/` directory

### Audit Trail
- All seeded questions have `source_file` field for traceability
- Logs include timestamps and error details
- Database `created_at` timestamp tracks when question was first added
