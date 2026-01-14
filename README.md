# 🎓 AWS Developer Associate Exam Study System

A comprehensive learning platform for AWS Developer Associate (DVA-C02) exam preparation with **447 flashcards** and **310 practice questions** featuring spaced repetition learning (SM-2 algorithm).

**Tech Stack**: Python 3.12 | Django 6.0 | PostgreSQL 16 | Docker | uv
**Last Updated**: January 2026

---

## 🚀 Quick Start

```bash
# Clone and start
git clone <repository-url>
cd aws_exam
make start

# Access the application
#   Web App:  http://localhost:8000
#   pgAdmin:  http://localhost:5050 (admin@admin.com / admin)

# Stop
make stop
```

**Database is automatically seeded** with 310 questions + 447 flashcards on first start.

---

## ✨ Features

### 🎴 Flashcards (447 cards)
- **SM-2 Spaced Repetition**: Scientifically proven optimal retention
- **4 AWS Domains**: Security, Development, Deployment, Troubleshooting & Optimization
- **Smart Scheduling**: Cards return at optimal intervals based on performance
- **Progress Tracking**: Struggling → Learning → Progressing → Mastered

### 📝 Practice Quizzes (310 questions)
- **4 Exam Domains**: Development (174), Security (55), Deployment (38), Optimization (43)
- **Real-time Feedback**: Immediate answer validation with detailed explanations
- **Session Management**: Save, pause, resume, or abandon quiz sessions
- **Comprehensive Coverage**: CodeBuild, CodeDeploy, Step Functions, CloudWatch, SNS, Kinesis, ElastiCache
- **Quality**: Zero duplicates, AWS exam-style scenarios, detailed explanations

### 📊 Progress Analytics
- **Unified Dashboard**: Flashcard and quiz progress by domain
- **Performance Tracking**: Accuracy, mastery levels, weak areas identification
- **Domain-Specific Stats**: See progress side-by-side per domain

---

## 🛠️ Development

### Prerequisites
- Docker & Docker Compose
- Python 3.12+
- uv (package manager)

### Common Commands

```bash
# Start application
make start              # Start all services (web + database)
make start-console      # Start with logs in foreground

# Database management
make reset-db           # Reset database and reseed from backups
make seed-db            # Seed database from backups/final/
make seed-questions     # Load 349 questions only
make seed-flashcards    # Load 447 flashcards only

# Testing & Quality
make test               # Run all tests (177 tests, 49% coverage)
make lint               # Run code linting (ruff)

# Utilities
make stop               # Stop all services
make restart            # Rebuild and restart application
docker compose logs -f web  # View live logs
```

### Manual Database Restore

```bash
# Load questions from backup
./scripts/load_questions_batch.sh

# Load flashcards from backup
./scripts/load_flashcards_batch.sh
```

**Backups Location**: `backups/final/`
- `questions_final.sql` (456KB, 349 questions with full explanations, no duplicates)
- `flashcards_final.sql` (832KB, 447 flashcards with SM-2 data)

---

## 📁 Project Structure

```
aws_exam/
├── src/application/          # Django web application
│   ├── quiz/                 # Quiz domain (questions, sessions)
│   ├── flashcards/           # Flashcards domain (cards, reviews)
│   └── aws_exam_web/         # Web interface (views, templates)
├── src/core/                 # Domain logic (hexagonal architecture)
│   ├── domains/              # Domain entities
│   ├── ports/                # Interfaces (repositories, services)
│   └── services/             # Business logic implementations
├── src/infrastructure/       # Technical implementation
│   └── adapters/             # PostgreSQL repositories
├── backups/final/            # Production backups (seeded on install)
├── scripts/                  # Utility scripts (load_questions_batch.sh, etc.)
├── docker-compose.yml        # Container orchestration
└── Makefile                  # Development commands
```

---

## 🎯 Usage

### Study Flashcards
1. Visit http://localhost:8000/flashcards/study/
2. Rate cards 0-5 based on recall difficulty
3. Algorithm automatically schedules next review

### Practice Quizzes
1. Visit http://localhost:8000/quiz/
2. Select domain or start mixed quiz
3. Get instant feedback with explanations

### Track Progress
- Dashboard: http://localhost:8000/
- Flashcard Progress: http://localhost:8000/flashcards/progress/
- Quiz History: http://localhost:8000/quiz/history/

---

## 🧪 Testing

```bash
# Run all tests
make test

# Run with coverage report
docker compose exec -w /app/src/application -T web pytest --cov=. --cov-report=html

# View coverage report
open htmlcov/index.html
```

**Current Coverage**: 50% (177 passing tests)

---

## 📚 Data Sources

Questions and flashcards sourced from:
- AWS Certified Developer Associate Exam Guide (DVA-C02)
- AWS Official Documentation
- CloudFluently Practice Exams

**Validation**: All questions mapped to AWS Certified Developer Associate Exam Guide pages 50-68 (domains, task statements, AWS services).

---

## 🔧 Troubleshooting

### Database Issues
```bash
# Reset database completely
make reset-db

# Check database status
docker compose exec -T postgres psql -U aws_exam_user -d aws_exam -c "SELECT COUNT(*) FROM questions;"
docker compose exec -T postgres psql -U aws_exam_user -d aws_exam -c "SELECT COUNT(*) FROM flashcards;"
```

### Application Issues
```bash
# View logs
docker compose logs -f web

# Restart application
make restart

# Rebuild containers
docker compose down
docker compose build
make start
```

---

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🤝 Contributing

Contributions are welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on how to contribute to this project.
