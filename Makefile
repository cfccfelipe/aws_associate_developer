.PHONY: help install setup run test clean migrate shell parse-questions docker-build docker-up docker-down docker-logs start stop test-unit test-integration test-api

# Colors for output
BLUE := \033[0;34m
GREEN := \033[0;32m
YELLOW := \033[0;33m
RED := \033[0;31m
NC := \033[0m # No Color

help: ## Show this help message
	@echo "$(BLUE)AWS Developer Associate Exam Preparation - Available Commands$(NC)"
	@echo ""
	@echo "$(YELLOW)Docker Commands:$(NC)"
	@echo "  $(GREEN)docker-build$(NC)      - Build Docker containers"
	@echo "  $(GREEN)docker-up$(NC)         - Start all services (PostgreSQL + Django)"
	@echo "  $(GREEN)docker-down$(NC)       - Stop all services"
	@echo "  $(GREEN)docker-logs$(NC)       - View container logs"
	@echo "  $(GREEN)docker-shell$(NC)      - Open shell in Django container"
	@echo "  $(GREEN)docker-db-shell$(NC)   - Open PostgreSQL shell"
	@echo ""
	@echo "$(YELLOW)Local Development:$(NC)"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  $(GREEN)%-20s$(NC) %s\n", $$1, $$2}'
	@echo ""

install: ## Install all dependencies with uv
	@echo "$(BLUE)Installing dependencies with uv...$(NC)"
	~/.local/bin/uv sync
	@echo "$(GREEN)✓ Dependencies installed$(NC)"

setup: install parse-questions migrate ## Complete setup (install, parse questions, migrate DB)
	@echo "$(GREEN)✓ Setup complete!$(NC)"
	@echo ""
	@echo "Run '$(YELLOW)make start$(NC)' to start the application"

start: docker-up ## Start the complete application (database + web server)
	@echo "$(BLUE)Starting AWS Exam application...$(NC)"
	@sleep 3
	@echo "$(YELLOW)Starting Django in background...$(NC)"
	@cd src/application && ~/.local/bin/uv run python manage.py runserver > /tmp/django.log 2>&1 &
	@echo "$(GREEN)✓ Application started in background$(NC)"
	@echo "$(YELLOW)Access the application at: http://localhost:8000$(NC)"
	@echo "$(YELLOW)View logs: tail -f /tmp/django.log$(NC)"

start-fresh: docker-rebuild ## Stop, rebuild containers, and start fresh (use after code changes)
	@echo "$(BLUE)Starting AWS Exam application fresh...$(NC)"
	@sleep 3
	@echo "$(YELLOW)Starting Django in background...$(NC)"
	@cd src/application && ~/.local/bin/uv run python manage.py runserver > /tmp/django.log 2>&1 &
	@echo "$(GREEN)✓ Application started fresh$(NC)"
	@echo "$(YELLOW)Access the application at: http://localhost:8000$(NC)"
	@echo "$(YELLOW)View logs: tail -f /tmp/django.log$(NC)"

start-console: docker-up ## Start with logs in console (foreground)
	@echo "$(BLUE)Starting AWS Exam application with console logs...$(NC)"
	@sleep 3
	@echo "$(YELLOW)Starting Django server (press Ctrl+C to stop)...$(NC)"
	@cd src/application && ~/.local/bin/uv run python manage.py runserver

stop: ## Stop the application and database
	@echo "$(BLUE)Stopping AWS Exam application...$(NC)"
	@pkill -9 -f "manage.py runserver" || true
	@pkill -9 -f "uv run python manage.py" || true
	@sleep 1
	@$(MAKE) docker-down
	@echo "$(GREEN)✓ Application stopped$(NC)"

restart: stop start-fresh ## Restart with container rebuild (recommended for code/config changes)

parse-questions: ## Parse markdown questions into database
	@echo "$(BLUE)Parsing questions from markdown...$(NC)"
	cd src/application && ~/.local/bin/uv run python manage.py load_questions
	@echo "$(GREEN)✓ Questions parsed$(NC)"

seed: ## Seed database from resources/Exams directory (walks all markdown files)
	@echo "$(BLUE)Seeding questions from resources...$(NC)"
	cd src/application && ~/.local/bin/uv run python manage.py seed_from_resources
	@echo "$(GREEN)✓ Database seeded$(NC)"

seed-clear: ## Seed database after clearing existing questions
	@echo "$(BLUE)Clearing and seeding questions...$(NC)"
	cd src/application && ~/.local/bin/uv run python manage.py seed_from_resources --clear
	@echo "$(GREEN)✓ Database cleared and seeded$(NC)"

migrate: ## Run Django database migrations
	@echo "$(BLUE)Running database migrations...$(NC)"
	cd src/application && ~/.local/bin/uv run python manage.py makemigrations
	cd src/application && ~/.local/bin/uv run python manage.py migrate
	@echo "$(GREEN)✓ Database migrated$(NC)"

run: ## Start the Django development server
	@echo "$(BLUE)Starting Django development server...$(NC)"
	@echo "$(YELLOW)Access the application at: http://localhost:8000$(NC)"
	cd src/application && ~/.local/bin/uv run python manage.py runserver

run-prod: ## Start the Django server for production (with gunicorn)
	@echo "$(BLUE)Starting production server...$(NC)"
	cd src/application && ~/.local/bin/uv run gunicorn aws_exam_web.wsgi:application --bind 0.0.0.0:8000

shell: ## Open Django shell
	cd src/application && ~/.local/bin/uv run python manage.py shell

createsuperuser: ## Create Django admin superuser
	cd src/application && ~/.local/bin/uv run python manage.py createsuperuser

test: ## Run all tests with pytest
	@echo "$(BLUE)Running all tests with pytest...$(NC)"
	~/.local/bin/uv run pytest
	@echo "$(GREEN)✓ All tests complete$(NC)"

test-unit: ## Run unit tests (domain logic only)
	@echo "$(BLUE)Running unit tests...$(NC)"
	~/.local/bin/uv run pytest -m unit
	@echo "$(GREEN)✓ Unit tests complete$(NC)"

test-integration: ## Run integration tests (with test database)
	@echo "$(BLUE)Running integration tests...$(NC)"
	~/.local/bin/uv run pytest -m integration
	@echo "$(GREEN)✓ Integration tests complete$(NC)"

test-api: ## Run API tests (Django views/endpoints)
	@echo "$(BLUE)Running API tests...$(NC)"
	~/.local/bin/uv run pytest -m api
	@echo "$(GREEN)✓ API tests complete$(NC)"

test-coverage: ## Run tests with coverage report
	@echo "$(BLUE)Running tests with coverage...$(NC)"
	~/.local/bin/uv run pytest --cov=src --cov-report=term-missing --cov-report=html
	@echo "$(GREEN)✓ Coverage report complete. Open htmlcov/index.html to view$(NC)"

lint: ## Run ruff linter and Pylance type checker
	@echo "$(BLUE)Running ruff linter...$(NC)"
	~/.local/bin/uv run ruff check src/
	@echo "$(BLUE)Running Pylance type checker...$(NC)"
	@echo "$(YELLOW)Note: Pylance runs in VS Code. Run in editor for real-time feedback.$(NC)"
	@echo "$(YELLOW)To check errors: Open VS Code and view Problems panel$(NC)"
	@echo "$(GREEN)✓ Linting complete$(NC)"

format: ## Format code with ruff
	@echo "$(BLUE)Formatting code with ruff...$(NC)"
	~/.local/bin/uv run ruff format src/
	@echo "$(GREEN)✓ Formatting complete$(NC)"

format-check: ## Check code formatting without changes
	@echo "$(BLUE)Checking code formatting...$(NC)"
	~/.local/bin/uv run ruff format --check src/

lint-types: ## Check type errors with pyright (Pylance CLI)
	@echo "$(BLUE)Running pyright type checker...$(NC)"
	@if command -v pyright >/dev/null 2>&1; then \
		pyright src/; \
	else \
		echo "$(YELLOW)pyright not installed. Install with: npm install -g pyright$(NC)"; \
		echo "$(YELLOW)Or check types in VS Code with Pylance extension$(NC)"; \
	fi
	@echo "$(GREEN)✓ Type checking complete$(NC)"

lint-types: ## Check type errors with pyright (Pylance CLI)
	@echo "$(BLUE)Running pyright type checker...$(NC)"
	@if command -v pyright >/dev/null 2>&1; then \
		pyright src/; \
	else \
		echo "$(YELLOW)pyright not installed. Install with: npm install -g pyright$(NC)"; \
		echo "$(YELLOW)Or check types in VS Code with Pylance extension$(NC)"; \
	fi
	@echo "$(GREEN)✓ Type checking complete$(NC)"

lint-fix: ## Run ruff linter and auto-fix issues
	@echo "$(BLUE)Running ruff linter with auto-fix...$(NC)"
	~/.local/bin/uv run ruff check --fix src/
	@echo "$(GREEN)✓ Linting and fixes complete$(NC)"

clean: ## Clean up generated files and cache
	@echo "$(BLUE)Cleaning up...$(NC)"
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete
	find . -type f -name "*.pyo" -delete
	find . -type d -name "*.egg-info" -exec rm -rf {} + 2>/dev/null || true
	rm -rf .pytest_cache 2>/dev/null || true
	rm -rf htmlcov 2>/dev/null || true
	rm -rf .coverage 2>/dev/null || true
	@echo "$(GREEN)✓ Cleaned$(NC)"

clean-all: clean ## Deep clean (including venv and database)
	@echo "$(YELLOW)Warning: This will remove virtual environment and database$(NC)"
	@read -p "Are you sure? [y/N] " -n 1 -r; \
	echo; \
	if [[ $$REPLY =~ ^[Yy]$$ ]]; then \
		rm -rf venv .venv; \
		rm -f apps/v1/aws_exam_app/web/db.sqlite3; \
		echo "$(GREEN)✓ Deep clean complete$(NC)"; \
	fi

check: lint lint-types test ## Run all checks (lint + types + test)

dev-setup: ## Add development dependencies
	~/.local/bin/uv add --dev pytest pytest-django ipython gunicorn
	@echo "$(GREEN)✓ Development tools installed$(NC)"


logs: ## Show recent Django logs (if running in background)
	@tail -f web/logs/*.log 2>/dev/null || echo "No log files found"

db-reset: ## Reset database (WARNING: deletes all data)
	@echo "$(YELLOW)Warning: This will delete all database data$(NC)"
	@read -p "Are you sure? [y/N] " -n 1 -r; \
	echo; \
	if [[ $$REPLY =~ ^[Yy]$$ ]]; then \
		rm -f web/db.sqlite3; \
		cd web && ~/.local/bin/uv run python manage.py migrate; \
		echo "$(GREEN)✓ Database reset$(NC)"; \
	fi

backup: ## Backup the database
	@echo "$(BLUE)Backing up database...$(NC)"
	@mkdir -p backups
	@cp web/db.sqlite3 backups/db_backup_$$(date +%Y%m%d_%H%M%S).sqlite3 2>/dev/null || echo "No database found"
	@echo "$(GREEN)✓ Database backed up$(NC)"

git-setup: ## Setup git repository
	@echo "$(BLUE)Setting up git repository...$(NC)"
	git init
	git add .
	git commit -m "Initial commit: AWS Developer Associate exam prep application"
	@echo "$(GREEN)✓ Git repository initialized$(NC)"

git-status: ## Show git status
	@git status

update-docs: ## Update documentation
	@echo "$(BLUE)Updating documentation...$(NC)"
	@echo "Last updated: $$(date)" >> CHANGELOG.md
	@echo "$(GREEN)✓ Documentation updated$(NC)"

study-day1: ## Start Day 1 study plan (Lambda & Event-Driven)
	@echo "$(BLUE)Day 1: Lambda & Event-Driven Architecture$(NC)"
	@echo "Read materials in: resources/Exams/Developer-Associate/1.Development/Lambda/"
	~/.local/bin/uv run python src/main.py quiz --domain development --topic lambda --count 30

study-day2: ## Start Day 2 study plan (DynamoDB & Data Stores)
	@echo "$(BLUE)Day 2: DynamoDB & Data Stores$(NC)"
	~/.local/bin/uv run python src/main.py quiz --domain development --topic dynamodb --count 30

study-day3: ## Start Day 3 study plan (API Gateway & Integration)
	@echo "$(BLUE)Day 3: API Gateway & Integration$(NC)"
	~/.local/bin/uv run python src/main.py quiz --domain development --topic api --count 30

study-day4: ## Start Day 4 study plan (Security)
	@echo "$(BLUE)Day 4: Security (IAM, Cognito, KMS)$(NC)"
	~/.local/bin/uv run python src/main.py quiz --domain security --count 40

study-day5: ## Start Day 5 study plan (Encryption + CI/CD)
	@echo "$(BLUE)Day 5: Encryption + CI/CD$(NC)"
	~/.local/bin/uv run python src/main.py quiz --domain security --count 15
	~/.local/bin/uv run python src/main.py quiz --domain deployment --count 30

study-day6: ## Start Day 6 study plan (Deployment + Troubleshooting)
	@echo "$(BLUE)Day 6: Deployment + Troubleshooting$(NC)"
	~/.local/bin/uv run python src/main.py quiz --domain deployment --count 10
	~/.local/bin/uv run python src/main.py quiz --domain optimization --count 35

mock-exam: ## Run a full mock exam (65 questions, timed)
	@echo "$(BLUE)Starting Mock Exam (65 questions, 130 minutes)$(NC)"
	@echo "$(YELLOW)Good luck!$(NC)"
	./venv/bin/python src/main.py quiz --count 65 --timed

# ==========================================
# Docker Commands
# ==========================================

docker-build: ## Build Docker containers
	@echo "$(BLUE)Building Docker containers...$(NC)"
	docker compose build
	@echo "$(GREEN)✓ Containers built$(NC)"

docker-up: ## Start PostgreSQL database only
	@echo "$(BLUE)Starting PostgreSQL database...$(NC)"
	docker compose up -d postgres
	@echo "$(GREEN)✓ PostgreSQL started$(NC)"
	@echo "$(YELLOW)PostgreSQL: localhost:5433$(NC)"

docker-down: ## Stop all services
	@echo "$(BLUE)Stopping services...$(NC)"
	docker compose down
	@echo "$(GREEN)✓ Services stopped$(NC)"

docker-rebuild: ## Rebuild and restart containers (for code changes)
	@echo "$(BLUE)Rebuilding containers...$(NC)"
	docker compose down
	docker compose pull postgres
	docker compose up -d postgres
	@echo "$(GREEN)✓ Containers rebuilt and started$(NC)"
	@echo "$(YELLOW)PostgreSQL: localhost:5433$(NC)"

docker-logs: ## View container logs
	docker compose logs -f

docker-shell: ## Open shell in Django container
	@echo "$(BLUE)Opening Django container shell...$(NC)"
	docker compose exec web bash

docker-db-shell: ## Open PostgreSQL shell
	@echo "$(BLUE)Opening PostgreSQL shell...$(NC)"
	docker compose exec postgres psql -U aws_exam_user -d aws_exam

docker-restart: ## Restart all services
	@echo "$(BLUE)Restarting services...$(NC)"
	docker compose restart
	@echo "$(GREEN)✓ Services restarted$(NC)"

docker-clean: ## Stop and remove all containers, volumes, and images
	@echo "$(RED)Removing all containers, volumes, and images...$(NC)"
	docker compose down -v --rmi all
	@echo "$(GREEN)✓ Cleaned$(NC)"

docker-migrate: ## Run Django migrations in container
	@echo "$(BLUE)Running migrations...$(NC)"
	docker compose exec web python manage.py migrate
	@echo "$(GREEN)✓ Migrations complete$(NC)"

docker-parse-questions: ## Parse questions in container
	@echo "$(BLUE)Parsing questions...$(NC)"
	docker compose exec web python src/parser.py
	@echo "$(GREEN)✓ Questions parsed$(NC)"

docker-create-superuser: ## Create Django superuser in container
	docker compose exec web python manage.py createsuperuser

docker-dev: docker-up docker-migrate docker-parse-questions ## Start development environment
	@echo "$(GREEN)✓ Development environment ready!$(NC)"
	@echo "$(YELLOW)Access at: http://localhost:8000$(NC)"

version: ## Show version information
	@echo "$(BLUE)AWS Developer Associate Exam Prep System$(NC)"
	@echo "Version: 1.0.0"
	@echo "Python: $$(./venv/bin/python --version)"
	@echo "Django: $$(./venv/bin/python -c 'import django; print(django.get_version())')"
	@echo "Questions: $$(grep -r "Correct Answer:" resources/Exams/Developer-Associate/*question.md | wc -l)"

# Default target
.DEFAULT_GOAL := help
