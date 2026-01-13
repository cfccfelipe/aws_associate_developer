# Research: Database Seeding & Admin Interface

**Feature**: 003-implement-database-seeding  
**Date**: 2026-01-13  
**Status**: Phase 0 - Research Complete

---

## Critical Pre-Requisite: Exam Guide Validation

**Status**: ⚠️ **REQUIRED BEFORE IMPLEMENTATION**

See separate document: [exam-guide-validation.md](./exam-guide-validation.md)

**Summary**: Must review AWS Certified Developer Associate (DVA-C02) exam guide pages 50-68 to verify markdown questions align with:
- Official domain names and percentages (32%, 26%, 24%, 18%)
- AWS services listed in task statements
- Question difficulty and depth matching exam scope

**Blocker**: Implementation cannot proceed until validation document is created and approved.

---

## Management Command Patterns

### Decision
Use Django's `BaseCommand` class with `handle()` method, wrap bulk inserts in `transaction.atomic()` for rollback on error, use `self.stdout.write()` for progress logging.

### Rationale
- **Django Standard**: BaseCommand is the idiomatic way to create management commands
- **Transaction Safety**: `transaction.atomic()` ensures all-or-nothing for bulk inserts, preventing partial data on errors
- **Progress Feedback**: `self.stdout.write()` provides real-time feedback during long-running operations
- **Error Handling**: BaseCommand automatically catches exceptions and formats error output
- **Testing**: BaseCommand instances can be instantiated and tested directly

### Implementation Pattern
```python
from django.core.management.base import BaseCommand
from django.db import transaction
from core.domains.question import Question
from infrastructure.adapters.repositories.postgres_question_repository import PostgreSQLQuestionRepository

class Command(BaseCommand):
    help = "Seed database with AWS exam questions from markdown files"
    
    def handle(self, *args, **options):
        self.stdout.write("Starting question seeding...")
        
        with transaction.atomic():
            questions = self.parse_all_markdown_files()
            self.repository.save_many(questions)
            
        self.stdout.write(self.style.SUCCESS(
            f"Successfully seeded {len(questions)} questions"
        ))
```

### Alternatives Considered
- **Custom Python Scripts**: Rejected because they don't integrate with Django's app ecosystem (no access to models, settings)
- **Celery Tasks**: Rejected as overkill for one-time seeding operation, adds unnecessary complexity
- **Django Fixtures**: Rejected because markdown is source of truth, not JSON fixtures

### Best Practices Applied
- Use `self.add_arguments()` for optional command-line flags
- Log progress every N questions (e.g., every 100)
- Use `self.style.SUCCESS()` and `self.style.ERROR()` for colored output
- Handle exceptions gracefully, log errors but continue processing

---

## Markdown Parsing Strategy

### Decision
Use Python's standard library `re` module with compiled regex patterns to extract question blocks, iterate line-by-line for memory efficiency.

### Rationale
- **Simple Format**: AWS question markdown follows strict, predictable format
- **Performance**: Compiled regex patterns are fast for 6000+ lines
- **No Dependencies**: Uses Python stdlib only, no external parsers needed
- **Memory Efficient**: Line-by-line reading avoids loading entire 2MB+ files into memory

### Markdown Format Analysis
**File**: `resources/Exams/Developer-Associate/Development question.md` (2050 lines)

**Structure Pattern**:
```
1. Question text here...
   Can span multiple lines.

A. Option A text
B. Option B text
C. Option C text
D. Option D text

Answer

Correct Answer: B

✔ B is correct: Explanation why B is correct...
✖ A: Explanation why A is wrong...
✖ C: Explanation why C is wrong...
✖ D: Explanation why D is wrong...
```

**Regex Patterns**:
```python
QUESTION_START = re.compile(r'^\d+\.\s+(.+)$')        # "1. Question text..."
OPTION_LINE = re.compile(r'^([A-D])\.\s+(.+)$')      # "A. Option text"
ANSWER_LINE = re.compile(r'^Correct Answer:\s*([A-D])$')  # "Correct Answer: B"
EXPLANATION_CHECK = re.compile(r'^✔\s+([A-D])\s+is correct:\s+(.+)$')
EXPLANATION_CROSS = re.compile(r'^✖\s+([A-D]):\s+(.+)$')
```

### Parsing Algorithm
```python
def parse_markdown_file(filepath: str, domain: str) -> List[Question]:
    questions = []
    current_question = None
    state = 'SEEKING_QUESTION'  # States: SEEKING_QUESTION, IN_QUESTION, IN_OPTIONS, IN_ANSWER
    
    with open(filepath, 'r', encoding='utf-8') as f:
        for line_num, line in enumerate(f, 1):
            line = line.strip()
            
            if not line:
                continue  # Skip blank lines
            
            if state == 'SEEKING_QUESTION':
                match = QUESTION_START.match(line)
                if match:
                    current_question = {
                        'text': match.group(1),
                        'options': {},
                        'domain': domain,
                        'line_number': line_num
                    }
                    state = 'IN_QUESTION'
            
            elif state == 'IN_QUESTION':
                option_match = OPTION_LINE.match(line)
                if option_match:
                    letter, text = option_match.groups()
                    current_question['options'][letter] = text
                    state = 'IN_OPTIONS'
                else:
                    # Continue multi-line question text
                    current_question['text'] += ' ' + line
            
            elif state == 'IN_OPTIONS':
                option_match = OPTION_LINE.match(line)
                if option_match:
                    letter, text = option_match.groups()
                    current_question['options'][letter] = text
                elif line == 'Answer':
                    state = 'IN_ANSWER'
            
            elif state == 'IN_ANSWER':
                answer_match = ANSWER_LINE.match(line)
                if answer_match:
                    current_question['correct_answer'] = answer_match.group(1)
                
                check_match = EXPLANATION_CHECK.match(line)
                cross_match = EXPLANATION_CROSS.match(line)
                if check_match or cross_match:
                    if 'explanation' not in current_question:
                        current_question['explanation'] = ''
                    current_question['explanation'] += line + '\n'
                
                # Check if next question starting
                if QUESTION_START.match(line):
                    questions.append(create_question_from_dict(current_question))
                    current_question = None
                    state = 'SEEKING_QUESTION'
                    # Re-process this line as new question
    
    # Don't forget last question
    if current_question:
        questions.append(create_question_from_dict(current_question))
    
    return questions
```

### Error Handling
- **Malformed Question**: Log warning with line number, skip question, continue
- **Missing Options**: If less than 4 options, log error, skip question
- **No Correct Answer**: Log error, skip question
- **Invalid Answer Letter**: If answer is not A-D, log error, skip question
- **Empty Explanation**: Log warning but proceed (explanation is optional in DB)

### Alternatives Considered
- **Markdown Parsers (mistune, markdown2)**: Rejected because they parse to HTML/AST, not structured question format
- **AST-based Parsing**: Rejected as over-engineering for simple line-by-line format
- **String Splitting**: Rejected because multi-line questions and explanations require stateful parsing

### Performance Expectations
- **6000 lines total** across 4 files
- **Estimated 10ms per question** (regex + object creation)
- **2000 questions × 10ms = 20 seconds** for parsing
- **Bulk insert 2000 questions < 10 seconds** (PostgreSQL upsert)
- **Total time < 30 seconds** (meets success criteria)

---

## Django Admin Patterns

### Decision
Use Django's `ModelAdmin` class with `list_display`, `list_filter`, `search_fields`, custom form with separate fields for each option (A-D), pagination set to 50 per page.

### Rationale
- **Django Standard**: ModelAdmin is the idiomatic way to customize admin interface
- **Performance**: Built-in pagination, indexed search, queryset optimization
- **User Experience**: Filters and search make finding questions fast among 2000+ records
- **Form Validation**: Django forms provide automatic validation

### Implementation Pattern
```python
# quiz/admin.py
from django.contrib import admin
from django import forms
from .models import Question

class QuestionAdminForm(forms.ModelForm):
    option_a = forms.CharField(max_length=500, required=True)
    option_b = forms.CharField(max_length=500, required=True)
    option_c = forms.CharField(max_length=500, required=True)
    option_d = forms.CharField(max_length=500, required=True)
    
    class Meta:
        model = Question
        fields = '__all__'
    
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        if self.instance and self.instance.options:
            self.fields['option_a'].initial = self.instance.options.get('A', '')
            self.fields['option_b'].initial = self.instance.options.get('B', '')
            self.fields['option_c'].initial = self.instance.options.get('C', '')
            self.fields['option_d'].initial = self.instance.options.get('D', '')
    
    def clean_correct_answer(self):
        answer = self.cleaned_data['correct_answer'].upper()
        if answer not in ['A', 'B', 'C', 'D']:
            raise forms.ValidationError("Correct answer must be A, B, C, or D")
        return answer
    
    def save(self, commit=True):
        question = super().save(commit=False)
        question.options = {
            'A': self.cleaned_data['option_a'],
            'B': self.cleaned_data['option_b'],
            'C': self.cleaned_data['option_c'],
            'D': self.cleaned_data['option_d'],
        }
        if commit:
            question.save()
        return question

@admin.register(Question)
class QuestionAdmin(admin.ModelAdmin):
    form = QuestionAdminForm
    
    list_display = ['id', 'domain', 'truncated_text', 'difficulty', 'created_at']
    list_filter = ['domain', 'difficulty']
    search_fields = ['text', 'explanation']
    list_per_page = 50
    
    readonly_fields = ['id', 'created_at']
    
    fieldsets = (
        ('Question', {
            'fields': ('id', 'text')
        }),
        ('Options', {
            'fields': ('option_a', 'option_b', 'option_c', 'option_d', 'correct_answer')
        }),
        ('Details', {
            'fields': ('explanation', 'domain', 'topics', 'difficulty', 'source_file')
        }),
        ('Metadata', {
            'fields': ('created_at',),
            'classes': ('collapse',)
        }),
    )
    
    def truncated_text(self, obj):
        return obj.text[:80] + '...' if len(obj.text) > 80 else obj.text
    truncated_text.short_description = 'Question Text'
```

### UX Features
- **List View**: Shows ID, domain, truncated text (80 chars), difficulty, created date
- **Filters**: Sidebar with domain and difficulty dropdowns
- **Search**: Full-text search on question text and explanation (uses PostgreSQL indexes)
- **Pagination**: 50 questions per page for fast loading
- **Fieldsets**: Organized form with collapsible metadata section
- **Read-Only Fields**: ID and created_at cannot be modified

### Alternatives Considered
- **Single JSONB Field for Options**: Rejected because editing JSON in a text field is poor UX
- **Custom Admin Views**: Rejected because standard ModelAdmin handles all requirements
- **No Pagination**: Rejected because loading 2000+ rows would be slow
- **No Search**: Rejected because finding specific questions would be difficult

### Performance Considerations
- Django admin automatically uses `select_related()` and `prefetch_related()` where appropriate
- Search fields automatically use database indexes (created in migration)
- Pagination limits queryset to 50 records per request
- List view uses `only()` to fetch minimal fields

---

## PostgreSQL JSONB Strategy

### Decision
Store question options in JSONB field without additional indexes. Use PostgreSQL's native JSONB support for storage and retrieval.

### Rationale
- **Display-Only Field**: Options are only displayed in quiz UI, never queried in WHERE clauses
- **Structure Validation**: JSONB ensures data integrity (valid JSON)
- **Flexibility**: Easy to add new option formats in future (e.g., option E for some questions)
- **Django Support**: Django's JSONField maps directly to PostgreSQL JSONB

### Database Schema
```sql
CREATE TABLE questions (
    id VARCHAR(255) PRIMARY KEY,
    text TEXT NOT NULL,
    options JSONB NOT NULL,  -- {"A": "text", "B": "text", "C": "text", "D": "text"}
    correct_answer VARCHAR(10) NOT NULL,
    explanation TEXT,
    domain VARCHAR(100) NOT NULL,
    topics TEXT[] NOT NULL,
    difficulty VARCHAR(20) DEFAULT 'medium',
    source_file TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### No Additional Indexes Needed
**Existing Indexes** (from migration):
```sql
CREATE INDEX idx_questions_domain ON questions(domain);
CREATE INDEX idx_questions_difficulty ON questions(difficulty);
CREATE INDEX idx_questions_topics ON questions USING GIN(topics);
```

**JSONB Index NOT Created** because:
- Options are retrieved with entire question record (SELECT *)
- No queries filter or search within options field
- GIN index on JSONB would add overhead without performance benefit

### Query Patterns
```python
# Retrieve question with options (no JSONB indexing needed)
question = Question.objects.get(id='Development_001')
options = question.options  # {"A": "...", "B": "...", "C": "...", "D": "..."}

# Display in template
{% for letter, text in question.options.items %}
    <input type="radio" name="answer" value="{{ letter }}">{{ letter }}. {{ text }}
{% endfor %}
```

### Alternatives Considered
- **Separate Options Table**: Rejected because 1-to-4 relationship adds JOIN overhead
- **Four Separate Columns**: Rejected because inflexible (what if we add option E?)
- **JSON Text Field**: Rejected because JSONB provides validation and better performance
- **GIN Index on JSONB**: Rejected because no queries search within options

### Performance Verification
- **Insert 2000 questions**: < 10 seconds (bulk upsert)
- **Retrieve question with options**: < 1ms (primary key lookup)
- **Admin list view with 50 questions**: < 500ms (paginated)

---

## Summary & Next Steps

### Research Complete ✅
- [x] Management command patterns documented
- [x] Markdown parsing strategy defined
- [x] Django admin customization planned
- [x] PostgreSQL JSONB strategy confirmed

### Blocker: Exam Guide Validation ⚠️
- [ ] **MUST COMPLETE**: Review exam guide pages 50-68
- [ ] **MUST CREATE**: `exam-guide-validation.md` document
- [ ] **MUST APPROVE**: Verify markdown questions align with official exam scope

### Ready for Phase 1: Design
Once exam validation is approved, proceed to Phase 1 to generate:
- `data-model.md`: Question entity schema and markdown format spec
- `contracts/`: Django admin interface contract
- `quickstart.md`: Developer setup and usage guide

### Technology Stack Confirmed
- Django 6.0.1 management commands
- Python 3.12 stdlib `re` module
- PostgreSQL 16 JSONB
- Django admin framework
- pytest + pytest-django for testing

**No new dependencies required.**
