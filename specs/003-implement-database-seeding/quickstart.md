# Quickstart Guide: Database Seeding & Admin Interface

**Feature**: 003-implement-database-seeding  
**Audience**: Developers setting up the AWS exam prep system  
**Time to Complete**: 30 minutes (including exam guide validation)

---

## ⚠️ CRITICAL FIRST STEP: Exam Guide Validation

**STOP**: Before running any seeding commands, you **MUST** complete the exam guide validation.

### Step 0: Validate Question Content

1. **Download the official AWS exam guide**:
   ```bash
   wget https://docs.aws.amazon.com/pdfs/aws-certification/latest/examguides/aws-certification-exam-guides.pdf
   # Or open in browser and save
   ```

2. **Review pages 50-68** (AWS Certified Developer Associate DVA-C02 section)

3. **Fill out the validation document**:
   ```bash
   # Open the template
   $EDITOR specs/003-implement-database-seeding/exam-guide-validation.md
   
   # Complete all sections:
   # - Official domain names and percentages
   # - Task statement coverage mapping
   # - AWS services in-scope checklist
   # - Question quality assessment
   # - Recommendations
   ```

4. **Get approval** from team before proceeding

**Why This Matters**: Ensures seeded questions match the actual AWS certification exam scope, domains, and service coverage.

---

## Prerequisites

Before starting, verify these requirements are met:

### System Requirements

- [x] **Python 3.12+** installed
- [x] **PostgreSQL 16** running
- [x] **Docker** (if using containerized PostgreSQL)
- [x] **Git** for version control

### Project Setup

```bash
# Check Python version
python --version  # Should be 3.12+

# Check PostgreSQL is running
docker ps | grep postgres  # Or use: pg_isready -h localhost -p 5433

# Check database exists
psql -h localhost -p 5433 -U aws_exam_user -d aws_exam -c "SELECT 1;"
# Password: aws_exam_pass_2026
```

### Django Setup

```bash
# Navigate to project root
cd /home/fortune/aws_exam

# Activate virtual environment (if using one)
source .venv/bin/activate  # or: source venv/bin/activate

# Install dependencies
pip install -e .  # or: uv pip install -e .

# Verify Django is installed
python -c "import django; print(django.get_version())"  # Should be 6.0.1+
```

---

## Quick Start (5 Minutes)

Once exam validation is approved:

### 1. Run Database Seeding

```bash
cd src/application
python manage.py seed_questions
```

**Expected Output**:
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

### 2. Verify Seeding Success

```bash
# Using Django shell
python manage.py shell

>>> from quiz.models import Question
>>> Question.objects.count()
1307  # 65 existing + 1242 seeded

>>> Question.objects.filter(source_file__isnull=False).count()
1242  # Seeded questions have source_file

>>> # Check distribution by domain
>>> from django.db.models import Count
>>> Question.objects.values('domain').annotate(count=Count('id')).order_by('-count')
[{'domain': 'Development', 'count': 519},
 {'domain': 'Security', 'count': 315},
 {'domain': 'Deployment', 'count': 263},
 {'domain': 'Troubleshooting', 'count': 210}]

>>> exit()
```

### 3. Create Admin Superuser (If Not Already Created)

```bash
python manage.py createsuperuser

# Follow prompts:
# Username: admin
# Email: admin@example.com
# Password: [choose secure password]
# Password (again): [repeat password]
```

### 4. Access Django Admin

```bash
# Start Django development server (if not already running)
python manage.py runserver 0.0.0.0:8000

# Open browser to:
# http://localhost:8000/admin/

# Login with superuser credentials
# Navigate to: Quiz → Questions
```

---

## Step-by-Step Guide (30 Minutes)

### Step 1: Understand the Data Source (5 min)

**Markdown Files Location**:
```bash
ls -lh resources/Exams/Developer-Associate/

# Output:
# Development question.md   (2050 lines, ~500 questions)
# Security question.md      (1258 lines, ~300 questions)
# Deployment question.md    (983 lines, ~250 questions)
# Optimization question.md  (882 lines, ~200 questions)
```

**Sample Question Format**:
```bash
head -n 30 resources/Exams/Developer-Associate/Development\ question.md
```

Expected format:
```
1. Question text here...

A. Option A text
B. Option B text
C. Option C text
D. Option D text

Answer

Correct Answer: B

✔ B is correct: Explanation...
✖ A: Why wrong...
✖ C: Why wrong...
✖ D: Why wrong...
```

### Step 2: Verify Database Connection (2 min)

```bash
# Test PostgreSQL connection
psql -h localhost -p 5433 -U aws_exam_user -d aws_exam -c "\dt"

# Expected output should include:
#  Schema |   Name    | Type  |     Owner
# --------+-----------+-------+----------------
#  public | questions | table | aws_exam_user
#  public | sessions  | table | aws_exam_user
#  public | attempts  | table | aws_exam_user

# Check existing question count
psql -h localhost -p 5433 -U aws_exam_user -d aws_exam \
  -c "SELECT COUNT(*) FROM questions;"

# Should show: 65 (existing questions from previous features)
```

### Step 3: Run Seeding Command (5 min)

```bash
cd src/application

# Run with verbose output
python manage.py seed_questions

# Command does:
# 1. Parse 4 markdown files (6-8 seconds)
# 2. Extract questions using regex
# 3. Create Question domain objects
# 4. Bulk insert to PostgreSQL (2-3 seconds)
```

**If Errors Occur**:
```bash
# Check logs
tail -f logs/django.log  # or wherever Django logs go

# Common issues:
# - File not found: Check resources/ path relative to manage.py
# - Database connection: Verify PostgreSQL running on port 5433
# - Permission denied: Check file permissions on markdown files
```

### Step 4: Verify Data Integrity (5 min)

```bash
python manage.py shell
```

**Verification Queries**:
```python
from quiz.models import Question
from django.db.models import Count

# Total count
total = Question.objects.count()
print(f"Total questions: {total}")  # Should be ~1307

# Seeded questions (have source_file)
seeded = Question.objects.filter(source_file__isnull=False).count()
print(f"Seeded questions: {seeded}")  # Should be ~1242

# Distribution by domain
distribution = Question.objects.values('domain').annotate(
    count=Count('id')
).order_by('domain')
for item in distribution:
    print(f"{item['domain']}: {item['count']}")

# Expected output:
# Development: ~519 (32% of 1242)
# Deployment: ~263 (24% of 1242)
# Security: ~315 (26% of 1242)
# Troubleshooting: ~210 (18% of 1242)

# Sample a seeded question
question = Question.objects.filter(source_file__isnull=False).first()
print(f"\nSample Question:")
print(f"ID: {question.id}")
print(f"Domain: {question.domain}")
print(f"Text: {question.text[:100]}...")
print(f"Options: {question.options}")
print(f"Correct Answer: {question.correct_answer}")
print(f"Source: {question.source_file}")

exit()
```

### Step 5: Explore Django Admin Interface (10 min)

**Access Admin**:
1. Navigate to `http://localhost:8000/admin/`
2. Login with superuser credentials
3. Click **Quiz → Questions**

**Test List View**:
- [ ] See list of questions with ID, Domain, Text, Difficulty, Created Date
- [ ] Try domain filter: Click "Development" in sidebar
- [ ] Try search: Enter "Lambda" in search box, press Enter
- [ ] Verify pagination: Click "Next" at bottom (if > 50 questions)

**Test Edit View**:
- [ ] Click on any question ID
- [ ] See full question details in form
- [ ] Modify question text (e.g., add "EDITED:" prefix)
- [ ] Click "Save"
- [ ] Verify change appears in list view

**Test Create View**:
- [ ] Click "Add Question" button (top right)
- [ ] Fill in required fields:
  - Question Text: "Test question about AWS service?"
  - Option A: "Use Service A"
  - Option B: "Use Service B"
  - Option C: "Use Service C"
  - Option D: "Use Service D"
  - Correct Answer: B
  - Explanation: "Service B is correct because..."
  - Domain: Development
  - Difficulty: Medium
- [ ] Click "Save"
- [ ] Verify question appears in list

**Test Delete**:
- [ ] Select the test question just created
- [ ] Click "Delete selected questions" action
- [ ] Confirm deletion
- [ ] Verify question removed

### Step 6: Test Questions in Quiz App (5 min)

```bash
# Start Django server (if not running)
python manage.py runserver 0.0.0.0:8000

# Open browser to quiz homepage:
# http://localhost:8000/
```

**Test Flow**:
1. Click "Development" domain card
2. Start quiz
3. Verify questions include newly seeded ones (check source_file in DB)
4. Answer a question
5. Submit and see explanation
6. Verify explanation matches markdown source

---

## Troubleshooting

### Issue: "File not found" Error

**Symptom**:
```
FileNotFoundError: resources/Exams/Developer-Associate/Development question.md
```

**Solution**:
```bash
# Check current directory
pwd  # Should be: /home/fortune/aws_exam/src/application

# Check relative path
ls ../../resources/Exams/Developer-Associate/

# If files not found, adjust path in management command
# Or run from project root instead
```

### Issue: Database Connection Failed

**Symptom**:
```
psycopg2.OperationalError: could not connect to server
```

**Solution**:
```bash
# Check PostgreSQL is running
docker ps | grep postgres

# If not running, start it
docker-compose up -d postgres

# Or check connection settings in settings.py
cat src/application/aws_exam_web/settings.py | grep DATABASE

# Verify credentials
psql -h localhost -p 5433 -U aws_exam_user -d aws_exam
```

### Issue: Permission Denied on Questions Table

**Symptom**:
```
psycopg2.ProgrammingError: permission denied for table questions
```

**Solution**:
```bash
# Grant permissions to user
psql -h localhost -p 5433 -U postgres -d aws_exam -c "
GRANT ALL PRIVILEGES ON TABLE questions TO aws_exam_user;
"
```

### Issue: Parsing Errors (Many Questions Skipped)

**Symptom**:
```
WARNING: Development question.md:142 - Missing option D, skipping question
WARNING: Security question.md:87 - Invalid answer 'E', skipping question
[... 50+ warnings ...]
```

**Solution**:
```bash
# Check markdown file format
head -n 50 resources/Exams/Developer-Associate/Development\ question.md

# Verify format matches expected structure (see data-model.md)
# If format is different, update regex patterns in management command

# Or: Fix markdown files to match expected format
```

### Issue: Seeding Takes Too Long (> 60 seconds)

**Symptom**: Command runs but takes several minutes

**Solution**:
```bash
# Check database performance
psql -h localhost -p 5433 -U aws_exam_user -d aws_exam -c "
EXPLAIN ANALYZE 
INSERT INTO questions (id, text, options, correct_answer, explanation, domain, topics, difficulty)
VALUES ('test_123', 'test', '{\"A\":\"a\"}'::jsonb, 'A', 'test', 'Development', ARRAY['test'], 'medium');
"

# If slow, check indexes exist
psql -h localhost -p 5433 -U aws_exam_user -d aws_exam -c "\d questions"

# Rebuild indexes if needed
psql -h localhost -p 5433 -U aws_exam_user -d aws_exam -c "
REINDEX TABLE questions;
"
```

---

## Re-Running Seeding (Idempotent)

**Safe to run multiple times**:
```bash
python manage.py seed_questions
```

**What happens**:
- Existing questions with same ID are **updated** (not duplicated)
- Uses PostgreSQL `ON CONFLICT DO UPDATE` upsert logic
- New questions are inserted
- Deleted questions stay deleted (seeding doesn't delete)

**To completely re-seed** (delete and re-import):
```bash
# WARNING: This deletes ALL questions including manually created ones!
python manage.py shell -c "
from quiz.models import Question
Question.objects.all().delete()
print('All questions deleted')
"

# Then re-run seeding
python manage.py seed_questions
```

---

## Next Steps

After successful seeding:

1. **Review exam guide validation**: Ensure [exam-guide-validation.md](./exam-guide-validation.md) is complete and approved
2. **Test quiz functionality**: Verify seeded questions appear in quiz
3. **Explore admin interface**: Browse, search, edit questions
4. **Monitor performance**: Check quiz load times with 1300+ questions
5. **Document any issues**: Report parsing errors or data quality issues
6. **Plan maintenance**: Schedule periodic re-seeding if markdown files updated

---

## Useful Commands

```bash
# Count questions by domain
python manage.py shell -c "
from quiz.models import Question
from django.db.models import Count
print(Question.objects.values('domain').annotate(count=Count('id')))
"

# Export questions to JSON (for backup)
python manage.py dumpdata quiz.Question --indent 2 > questions_backup.json

# Import questions from JSON
python manage.py loaddata questions_backup.json

# Check for duplicate IDs
python manage.py shell -c "
from quiz.models import Question
from django.db.models import Count
duplicates = Question.objects.values('id').annotate(count=Count('id')).filter(count__gt=1)
print(f'Duplicates: {duplicates.count()}')
"

# List seeded questions by file
python manage.py shell -c "
from quiz.models import Question
from django.db.models import Count
by_file = Question.objects.filter(source_file__isnull=False).values('source_file').annotate(count=Count('id'))
for item in by_file:
    print(f\"{item['source_file']}: {item['count']} questions\")
"
```

---

## Resources

- **Feature Specification**: [spec.md](./spec.md)
- **Implementation Plan**: [plan.md](./plan.md)
- **Research Document**: [research.md](./research.md)
- **Data Model**: [data-model.md](./data-model.md)
- **Exam Validation**: [exam-guide-validation.md](./exam-guide-validation.md)
- **Django Admin Docs**: https://docs.djangoproject.com/en/6.0/ref/contrib/admin/
- **PostgreSQL JSONB**: https://www.postgresql.org/docs/16/datatype-json.html
