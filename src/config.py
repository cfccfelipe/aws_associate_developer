"""Configuration settings for the AWS exam study tool"""

from pathlib import Path

# Project paths
ROOT_DIR = Path(__file__).parent.parent
RESOURCES_DIR = ROOT_DIR / "resources" / "Exams" / "Developer-Associate"
DATA_DIR = ROOT_DIR / "src" / "data"
USER_DATA_DIR = ROOT_DIR / "src" / "user_data"

# Ensure directories exist
DATA_DIR.mkdir(parents=True, exist_ok=True)
USER_DATA_DIR.mkdir(parents=True, exist_ok=True)

# Data files
QUESTIONS_DB = DATA_DIR / "questions.json"
FLASHCARDS_DB = DATA_DIR / "flashcards.json"
USER_PROGRESS = USER_DATA_DIR / "progress.json"
USER_HISTORY = USER_DATA_DIR / "history.json"

# Exam domains
DOMAINS = {
    "development": {
        "name": "Development with AWS Services",
        "weight": 0.32,
        "questions_file": "Development question.md",
    },
    "security": {
        "name": "Security",
        "weight": 0.26,
        "questions_file": "Security question.md",
    },
    "deployment": {
        "name": "Deployment",
        "weight": 0.24,
        "questions_file": "Deployment question.md",
    },
    "optimization": {
        "name": "Troubleshooting and Optimization",
        "weight": 0.18,
        "questions_file": "Optimization question.md",
    },
}

# Quiz settings
MOCK_EXAM_QUESTIONS = 65
MOCK_EXAM_TIME_MINUTES = 130
QUESTIONS_PER_PRACTICE = 30

# Spaced repetition settings (in days)
REPETITION_INTERVALS = [1, 3, 7, 14, 30]
