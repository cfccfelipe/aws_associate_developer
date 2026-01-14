# Contributing to AWS Exam Study System

Thank you for your interest in contributing! This document provides guidelines and instructions for contributing to the project.

## 🚀 Getting Started

1. **Fork the repository**
   ```bash
   git clone <your-fork-url>
   cd aws_exam
   ```

2. **Set up development environment**
   ```bash
   make install        # Install dependencies
   make start          # Start application
   make test           # Run tests
   ```

3. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

## 📋 Development Guidelines

### Code Standards

- **Python Style**: Follow PEP 8 guidelines
- **Linting**: Code must pass `make lint` (ruff)
- **Formatting**: Use `make format` to auto-format
- **Type Hints**: Add type annotations to all functions

### Testing Requirements

- **Coverage**: All new code must have tests
- **Minimum Coverage**: 75% overall coverage required
- **Test Types**: Write unit, integration, and API tests as appropriate
- **Run Tests**: `make test` must pass before submitting PR

### Commit Messages

Follow conventional commits format:

```
type(scope): brief description

- Detailed change 1
- Detailed change 2
```

**Types**: `feat`, `fix`, `docs`, `refactor`, `test`, `chore`

**Examples**:
- `feat(quiz): add timed quiz mode`
- `fix(flashcards): correct SM-2 interval calculation`
- `docs(readme): update installation instructions`
- `test(services): add quiz service integration tests`

### Pull Request Process

1. **Update tests**: Add/update tests for your changes
2. **Run checks**: Ensure `make test` and `make lint` pass
3. **Update documentation**: Update README.md if needed
4. **Create PR**: Provide clear description of changes
5. **Address feedback**: Respond to review comments promptly

### Pre-Commit Checks

Before pushing your changes, run the CI/CD checks locally to ensure they will pass on the server:

```bash
make ci-local
```

This command runs the exact same checks as the GitLab CI pipeline:
- All tests (177 tests with 50% coverage)
- Code linting (ruff)
- Format checking (optional, non-blocking)

If `make ci-local` passes, your commit is ready to push! 🚀

**Note**: If you installed `uv` differently (e.g., via pip), you can override the UV path:
```bash
make ci-local UV=uv
```

## 🧪 Testing

### Running Tests

```bash
make test              # All tests
make test-unit         # Unit tests only
make test-integration  # Integration tests only
make test-api          # API tests only
make test-coverage     # With coverage report
```

### Writing Tests

- Place unit tests in `tests/unit/`
- Place integration tests in `tests/integration/`
- Place API tests in `tests/api/`
- Follow existing test patterns
- Use descriptive test names: `test_method_scenario_expectedResult`

## 🏗️ Architecture

The project follows **Hexagonal Architecture**:

- **Domain Layer** (`src/core/domains/`): Business entities
- **Application Layer** (`src/application/`): Use cases and orchestration
- **Infrastructure Layer** (`src/infrastructure/`): Technical implementations

When adding features:
1. Define domain entities in `src/core/domains/`
2. Create ports (interfaces) in `src/core/ports/`
3. Implement services in `src/core/services/`
4. Add repositories in `src/infrastructure/adapters/repositories/`
5. Expose via Django views in `src/application/`

## 📊 Adding Questions/Flashcards

### Questions Format

Questions should be in the backup SQL format:

```sql
INSERT INTO questions (question_id, question_text, option_a, option_b, option_c, option_d, correct_answer, explanation, domain, topic)
VALUES ('unique-id', 'Question text?', 'Option A', 'Option B', 'Option C', 'Option D', 'A', 'Detailed explanation', 'Development', 'Lambda');
```

### Flashcards Format

```sql
INSERT INTO flashcards (flashcard_id, front, back, domain, topic)
VALUES ('unique-id', 'Front text', 'Back text with detailed answer', 'Security', 'IAM');
```

### Guidelines

- Ensure questions are exam-relevant
- Provide detailed explanations with AWS documentation references
- Map to official exam domains: Development, Security, Deployment, Optimization
- Avoid duplicates - check existing content first

## 🐛 Reporting Issues

When reporting bugs:

1. **Check existing issues** first
2. **Provide details**:
   - OS and Docker version
   - Steps to reproduce
   - Expected vs actual behavior
   - Error messages/logs
3. **Use issue templates** if available

## 💡 Feature Requests

Feature requests are welcome! Please:

1. Check if feature already exists or is planned
2. Describe the use case clearly
3. Explain how it benefits exam preparation
4. Consider if it fits the project scope

## 📞 Questions?

- Open a discussion for general questions
- Check documentation first
- Review closed issues for similar topics

## 🙏 Code of Conduct

- Be respectful and inclusive
- Focus on constructive feedback
- Help others learn and grow
- Maintain professional communication

---

Thank you for contributing to help others prepare for their AWS certification! 🎓
