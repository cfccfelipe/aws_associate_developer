# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2026-01-14

### Added
- **Flashcard Learning System** with SM-2 spaced repetition algorithm
  - 447 flashcards across 5 AWS domains (Security, Development, Networking, Deployment, Troubleshooting)
  - Smart scheduling based on performance (Struggling → Learning → Progressing → Mastered)
  - Progress tracking with visual status indicators
  - Browse flashcards by domain with statistics
  
- **Practice Quiz System** with 349 questions
  - 4 exam domains: Development (229), Security (52), Deployment (32), Optimization (36)
  - Real-time answer validation with detailed explanations
  - Session management and progress tracking
  
- **Hexagonal Architecture Implementation**
  - Clean separation of domain, application, and infrastructure layers
  - Repository pattern for data persistence
  - Domain-driven design with clear boundaries
  
- **Database & Infrastructure**
  - PostgreSQL 16 with automatic seeding
  - Docker Compose setup for local development
  - pgAdmin for database management
  - Makefile with common tasks (start, stop, clean, migrate, lint)
  
- **Development Tools**
  - Python 3.12 with uv package manager
  - Django 6.0 web framework
  - Ruff for linting
  - pytest for testing
  - Batch loading scripts for questions and flashcards

### Fixed
- Django template syntax errors and JavaScript validation
- Session management for answer validation
- Flashcard domain entity attribute mapping
- Admin panel configuration errors
- Database seeding consistency

### Changed
- Refactored flashcards to follow hexagonal architecture pattern
- Consolidated seed commands and removed obsolete fixtures
- Simplified README documentation
- Cleaned up unused files in application layer

### Removed
- Duplicate questions from database
- Obsolete seed commands and management files
- Large markdown resource files (moved externally)

