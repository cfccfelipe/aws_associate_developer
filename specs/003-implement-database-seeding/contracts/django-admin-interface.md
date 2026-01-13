# Django Admin Interface Contract: Question Management

**Admin Site**: `/admin/quiz/question/`  
**Model**: `Question` from `quiz.models`  
**Admin Class**: `QuestionAdmin` in `quiz/admin.py`

---

## List View: `/admin/quiz/question/`

### Display Columns

| Column | Source Field | Display Format | Sortable | Width |
|--------|-------------|----------------|----------|-------|
| ID | `id` | Plain text, clickable link | Yes | 150px |
| Domain | `domain` | Plain text, colored badge | Yes | 120px |
| Question Text | `text` | Truncated to 80 chars + "..." | No | Auto |
| Difficulty | `difficulty` | Colored badge | Yes | 100px |
| Created Date | `created_at` | "MMM DD, YYYY HH:MM" | Yes | 140px |

### Sidebar Filters

**Domain Filter** (choice filter):
```
All
Development (500)
Security (300)
Deployment (250)
Troubleshooting (200)
```

**Difficulty Filter** (choice filter):
```
All
Easy (200)
Medium (900)
Hard (150)
```

### Search Functionality

**Search Fields**: `text`, `explanation`  
**Search Type**: Case-insensitive substring match (PostgreSQL ILIKE)  
**Search Box Placeholder**: "Search questions by text or explanation..."

**Example Searches**:
- "Lambda" → Questions mentioning AWS Lambda
- "DynamoDB" → Questions about DynamoDB
- "API Gateway" → Questions about API Gateway
- "timeout" → Questions about timeout issues

### Pagination

**Items Per Page**: 50  
**Navigation**: Django default pagination (First, Previous, Next, Last)  
**Display Format**: "Showing 1-50 of 1,250 questions"

### Actions

**Bulk Actions Dropdown**:
- Delete selected questions (requires confirmation)

### Performance

**Load Time**: < 3 seconds for 50 questions  
**Query Optimization**:
- Use `only()` to fetch minimal fields
- Leverage existing indexes on `domain`, `difficulty`
- Pagination limits queryset size

---

## Detail/Edit View: `/admin/quiz/question/<id>/change/`

### URL Format

- Edit existing: `/admin/quiz/question/Development_001/change/`
- View-only fields grayed out (ID, created_at)

### Form Structure (Fieldsets)

#### Fieldset 1: Question

**Fields**:
- **ID**: TextInput (read-only, grayed out)
- **Question Text**: Textarea (rows=5, required)

#### Fieldset 2: Options

**Fields**:
- **Option A**: TextInput (max_length=500, required)
- **Option B**: TextInput (max_length=500, required)
- **Option C**: TextInput (max_length=500, required)
- **Option D**: TextInput (max_length=500, required)
- **Correct Answer**: Select dropdown (choices: A, B, C, D, required)

#### Fieldset 3: Details

**Fields**:
- **Explanation**: Textarea (rows=8, required)
- **Domain**: Select dropdown (4 choices, required)
- **Topics**: Textarea (rows=2, placeholder="Comma-separated: Lambda, DynamoDB, S3")
- **Difficulty**: Select dropdown (choices: easy, medium, hard, required)
- **Source File**: TextInput (optional, shows markdown filename if seeded)

#### Fieldset 4: Metadata (Collapsible)

**Fields**:
- **Created At**: DateTimeField (read-only, format: "Jan 13, 2026, 2:30 PM")

### Form Validation

**Field-Level Validation**:

| Field | Validation Rule | Error Message |
|-------|----------------|---------------|
| Question Text | Min 10 characters | "Question must be at least 10 characters" |
| Option A/B/C/D | Non-empty | "This field is required" |
| Correct Answer | Must be A, B, C, or D | "Correct answer must be A, B, C, or D" |
| Domain | Must be valid choice | "Select a valid choice" |
| Difficulty | Must be valid choice | "Select a valid choice" |

**Form-Level Validation**:
- All 4 options must be distinct (no duplicates)
- Correct answer must match one of the option letters

### Save Behavior

**Save Button** → Insert/Update question in database  
**Save and continue editing** → Save + stay on same page  
**Save and add another** → Save + redirect to create form

**On Success**:
- Green success message: "The question 'Development_001' was changed successfully."
- Redirect to list view (or stay on page if "continue editing")

**On Validation Error**:
- Red error banner at top
- Inline field errors highlighted in red
- Form data preserved (no data loss)

---

## Create View: `/admin/quiz/question/add/`

### URL

`/admin/quiz/question/add/`

### Differences from Edit View

1. **ID Field**: Not displayed (auto-generated on save)
2. **Created At**: Not displayed (auto-generated on save)
3. **All Fields Empty**: User fills from scratch
4. **Success Message**: "The question 'Custom_001' was added successfully."

### ID Generation Strategy

**Format**: `Custom_{counter}` or `Manual_{timestamp}`

**Examples**:
- `Custom_001`
- `Custom_002`
- `Manual_20260113143052`

**Uniqueness**: Check existing IDs, increment counter until unique ID found.

---

## Delete Confirmation: `/admin/quiz/question/<id>/delete/`

### Confirmation Screen

**Warning Message**:
```
Are you sure you want to delete the question "Development_001"?

This action cannot be undone.

Question details:
- ID: Development_001
- Domain: Development
- Text: "A developer is building a serverless application..."

Objects to be deleted:
- 1 Question
```

**Buttons**:
- [ No, take me back ] (secondary button)
- [ Yes, I'm sure ] (danger button, red)

### Cascade Behavior

**None**: Questions have no related objects to cascade delete.

### Success Message

"Successfully deleted 1 question."

---

## Permissions

### Required User Permissions

**View Questions**: `quiz.view_question`  
**Add Questions**: `quiz.add_question`  
**Change Questions**: `quiz.change_question`  
**Delete Questions**: `quiz.delete_question`

### Staff User Requirement

**Admin Access**: `is_staff=True` required to access `/admin/` site

### Superuser Bypass

**Superusers** (`is_superuser=True`) have all permissions by default.

---

## Data Representation

### Options Field Handling

**Storage**: PostgreSQL JSONB as `{"A": "...", "B": "...", "C": "...", "D": "..."}`

**Form Display**: 4 separate TextInput fields (option_a, option_b, option_c, option_d)

**Form Loading** (`__init__`):
```python
if self.instance and self.instance.options:
    self.fields['option_a'].initial = self.instance.options.get('A', '')
    self.fields['option_b'].initial = self.instance.options.get('B', '')
    self.fields['option_c'].initial = self.instance.options.get('C', '')
    self.fields['option_d'].initial = self.instance.options.get('D', '')
```

**Form Saving** (`save`):
```python
question.options = {
    'A': self.cleaned_data['option_a'],
    'B': self.cleaned_data['option_b'],
    'C': self.cleaned_data['option_c'],
    'D': self.cleaned_data['option_d'],
}
```

### Topics Field Handling

**Storage**: PostgreSQL TEXT[] as `["Lambda", "DynamoDB", "S3"]`

**Form Display**: Textarea with placeholder "Comma-separated"

**Form Processing**:
- **Load**: Join array with ", " → `"Lambda, DynamoDB, S3"`
- **Save**: Split by ", " and strip whitespace → `["Lambda", "DynamoDB", "S3"]`

---

## Styling & UX

### Color Coding

**Domain Badges**:
- Development: Blue (#2196F3)
- Security: Red (#F44336)
- Deployment: Green (#4CAF50)
- Troubleshooting: Orange (#FF9800)

**Difficulty Badges**:
- Easy: Green (#4CAF50)
- Medium: Yellow (#FFC107)
- Hard: Red (#F44336)

### Responsive Design

**Mobile Support**: Django admin default responsive layout  
**Minimum Width**: 320px (mobile)  
**Optimal Width**: 1024px+ (desktop)

### Accessibility

**ARIA Labels**: Django admin default accessibility  
**Keyboard Navigation**: Tab order, Enter to submit  
**Screen Reader Support**: Form labels, error messages

---

## Error Handling

### Database Errors

**Connection Lost**:
- Error message: "Database connection lost. Please try again."
- Form data preserved in session
- Retry mechanism available

**Constraint Violations**:
- Duplicate ID: "Question with this ID already exists"
- Invalid JSONB: "Invalid options format"

### Network Errors

**Timeout** (> 30 seconds):
- Error message: "Request timeout. Please check your connection."
- Option to retry

---

## Testing Scenarios

### Manual Testing Checklist

- [ ] Load list view with 50 questions in < 3 seconds
- [ ] Filter by domain shows correct subset
- [ ] Search for "Lambda" returns relevant questions
- [ ] Click question opens edit form with all fields populated
- [ ] Modify question text, save, verify change persisted
- [ ] Create new question, verify appears in list
- [ ] Delete question, verify removed from list and database
- [ ] Validation error displays clearly (e.g., empty required field)
- [ ] Pagination works (navigate to page 2, 3, etc.)

### Automated Testing

**File**: `tests/integration/test_admin_interface.py`

```python
@pytest.mark.django_db
def test_admin_list_view_displays_questions()
    # Given 50 questions in database
    # When admin accesses list view
    # Then sees 50 questions with correct columns

@pytest.mark.django_db
def test_admin_create_question()
    # Given admin on create form
    # When fills all required fields and saves
    # Then question created in database

@pytest.mark.django_db
def test_admin_edit_question_updates_database()
    # Given existing question
    # When admin modifies text and saves
    # Then database reflects changes
```

---

## Future Enhancements (Out of Scope)

- Bulk import from CSV
- Export questions to JSON
- Question preview mode
- Rich text editor for explanation
- Image upload for questions
- Question versioning/history
- Duplicate question detection
- Question tagging system
