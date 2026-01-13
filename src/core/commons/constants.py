"""Domain Constants and Configuration

⚠️  PRODUCTION NOTE:
In production systems, domain configuration should come from:
- Database tables (domains, topics, difficulty_levels, thresholds)
- Feature flags / configuration service (AWS AppConfig, LaunchDarkly)
- Environment-specific config files with validation
- Admin interface for business users to modify

Current approach (hard-coded constants) is acceptable for:
- Development and testing
- Small applications
- When business rules rarely change

Migration path to production:
1. Create database schema: domains, topics, difficulty_levels, settings
2. Create admin interface for managing configuration
3. Add caching layer (Redis) for performance
4. Version configuration changes for audit trail
"""

# ============================================================================
# EXAM DOMAIN CONFIGURATION
# TODO: Move to database table 'domains' in production
# ============================================================================

DOMAINS = {
    "development": {
        "name": "Development with AWS Services",
        "weight": 0.32,  # 32% of exam
        "questions_file": "Exams/Developer-Associate/Development question.md",
        "description": "Developing applications using AWS services, SDKs, and APIs",
    },
    "security": {
        "name": "Security",
        "weight": 0.26,  # 26% of exam
        "questions_file": "Exams/Developer-Associate/Security question.md",
        "description": "Implementing security best practices and AWS security services",
    },
    "deployment": {
        "name": "Deployment",
        "weight": 0.24,  # 24% of exam
        "questions_file": "Exams/Developer-Associate/Deployment question.md",
        "description": "Deploying applications using CI/CD and infrastructure as code",
    },
    "optimization": {
        "name": "Troubleshooting and Optimization",
        "weight": 0.18,  # 18% of exam
        "questions_file": "Exams/Developer-Associate/Optimization question.md",
        "description": "Optimizing and troubleshooting applications on AWS",
    },
}

# ============================================================================
# DIFFICULTY LEVELS
# TODO: Move to enum or database table in production
# ============================================================================

DIFFICULTY_LEVELS = ["easy", "medium", "hard"]

# ============================================================================
# QUIZ SETTINGS
# TODO: Move to database table 'settings' or feature flags
# ============================================================================

# Default number of questions per quiz
DEFAULT_QUIZ_SIZE = 20

# Default difficulty if not specified
DEFAULT_DIFFICULTY = "medium"

# Minimum questions required per quiz
MIN_QUIZ_SIZE = 5

# Maximum questions allowed per quiz
MAX_QUIZ_SIZE = 100

# ============================================================================
# FLASHCARD SETTINGS (Spaced Repetition)
# Based on SuperMemo SM-2 algorithm
# TODO: Make configurable per user in production
# ============================================================================

FLASHCARD_INTERVALS = {
    "again": 0.0,  # Review immediately (failed)
    "hard": 1.0,  # 1 day (difficult but remembered)
    "good": 3.0,  # 3 days (correctly remembered)
    "easy": 7.0,  # 1 week (very easy)
}

# Interval multiplier for consecutive correct answers
FLASHCARD_EASE_FACTOR = 2.5

# ============================================================================
# STATISTICS THRESHOLDS
# TODO: Make configurable by admin in production
# ============================================================================

# Below 60% accuracy indicates learning difficulty - learner needs focused practice
WEAK_AREA_ACCURACY_THRESHOLD = 0.60

# Above 80% accuracy indicates mastery - learner has strong understanding
MASTERED_AREA_ACCURACY_THRESHOLD = 0.80

# Minimum 3 attempts required to avoid false positives from single wrong/right answers
MIN_ATTEMPTS_FOR_CLASSIFICATION = 3

# Minimum 5 attempts for mastery to ensure statistical significance
MIN_ATTEMPTS_FOR_MASTERY = 5

# Only consider attempts from last 30 days to focus on recent learning activity
RECENT_ATTEMPTS_WINDOW_DAYS = 30

# Percentage considered "mastered" a topic (legacy, use MASTERED_AREA_ACCURACY_THRESHOLD)
MASTERY_THRESHOLD = 80

# Below this percentage is considered "weak" (legacy, use WEAK_AREA_ACCURACY_THRESHOLD)
WEAK_THRESHOLD = 60

# Minimum attempts required to calculate meaningful stats (legacy, use MIN_ATTEMPTS_FOR_CLASSIFICATION)
MIN_ATTEMPTS_FOR_STATS = 3

# ============================================================================
# PERFORMANCE SETTINGS
# ============================================================================

# Cache TTL for domain configuration (seconds)
DOMAIN_CONFIG_CACHE_TTL = 3600  # 1 hour

# Maximum questions to load in memory at once
MAX_QUESTIONS_IN_MEMORY = 10000
