# 🚀 UV & Ruff Quick Reference

## UV Package Manager

**UV** is a blazingly fast Python package installer and project manager (10-100x faster than pip).

### Installation
```bash
# Already installed at: ~/.local/bin/uv
uv --version  # v0.9.24
```

### Project Structure

This project uses `pyproject.toml` for dependency management:

```toml
[project]
name = "aws-developer-associate-exam-prep"
requires-python = ">=3.12"
dependencies = [
    "django>=6.0.1",
    "djangorestframework>=3.16.1",
    "psycopg2-binary>=2.9.9",
]

[dependency-groups]
dev = [
    "ruff>=0.8.0",
]
```

### Usage in Project

```bash
# Install all dependencies (production + dev)
uv sync

# Run commands with uv (automatically uses .venv)
uv run python src/main.py
uv run ruff check src/
uv run django-admin --version

# Add new dependency
uv add <package>

# Add dev dependency
uv add --dev <package>

# Remove dependency
uv remove <package>
```

### Benefits
- ⚡ **10-100x faster** than pip
- 🔒 Better dependency resolution
- 💾 Disk space efficient (shared cache)
- 📦 Manages virtual environments automatically
- 🎯 Uses `pyproject.toml` (modern Python standard)
- 🔄 Lockfile support with `uv.lock`

---

## Ruff Linter & Formatter

**Ruff** is a fast Python linter and formatter (10-100x faster than pylint/black).

### Installed Version
```bash
ruff --version  # 0.14.11
```

### Quick Commands

```bash
# Lint code
make lint

# Auto-fix issues
make lint-fix

# Format code
make format

# Check formatting (no changes)
make format-check
```

### What Ruff Checks

1. **Code Style** (E, W)
   - Indentation, line length, whitespace
   - PEP 8 compliance

2. **Code Errors** (F)
   - Unused imports, variables
   - Undefined names

3. **Type Annotations** (UP)
   - Modern type hints (PEP 585, PEP 604)
   - `list[str]` instead of `List[str]`

4. **Import Sorting** (I)
   - Organized import statements
   - Standard library → third-party → local

5. **Code Simplifications** (SIM)
   - Simplify boolean expressions
   - Remove unnecessary code

### Auto-Fixed in This Project

✅ 162 issues auto-fixed:
- 75 - Updated type annotations (list → list, dict → dict)
- 49 - Simplified Optional annotations
- 21 - Updated deprecated imports
- 4 - Removed redundant file modes
- More...

### Configuration

Configured in [pyproject.toml](pyproject.toml):
```toml
[tool.ruff]
target-version = "py312"
line-length = 100

[tool.ruff.lint]
select = ["E", "W", "F", "I", "N", "UP", "B", "C4", "SIM"]

[tool.ruff.format]
quote-style = "double"
indent-style = "space"
```

No separate `ruff.toml` needed - everything is in `pyproject.toml`!

### Manual Fixes Needed

2 issues require manual attention:
1. `src/adapters/repositories/json_question_repository.py:123`
   - Use set comprehension instead of generator

2. `src/services/stats_service_impl.py:247`
   - Rename unused variable `question_id` → `_question_id`

---

## Development Workflow

### 1. Before Committing
```bash
# Format code
make format

# Check for issues
make lint

# Auto-fix what's possible
make lint-fix

# Run tests
make test
```

### 2. CI/CD Integration
```bash
# In CI pipeline
make format-check  # Fail if not formatted
make lint          # Fail if linting errors
make test          # Fail if tests fail
```

### 3. VS Code Integration

Add to `.vscode/settings.json`:
```json
{
  "[python]": {
    "editor.defaultFormatter": "charliermarsh.ruff",
    "editor.formatOnSave": true,
    "editor.codeActionsOnSave": {
      "source.fixAll": true,
      "source.organizeImports": true
    }
  },
  "ruff.lint.enable": true,
  "ruff.format.enable": true
}
```

---

## Performance Comparison

| Tool | Speed | Notes |
|------|-------|-------|
| **pip** | 1x | Traditional |
| **uv** | 10-100x faster | ⚡ Rust-based |
| **pylint** | 1x | Comprehensive |
| **ruff** | 10-100x faster | ⚡ Rust-based |
| **black** | 1x | Opinionated formatter |
| **ruff format** | 10x faster | ⚡ Compatible with black |

---

## Migration from pip to uv

This project now uses **uv** instead of pip! Key changes:

### What Changed
1. **`requirements.txt` → `pyproject.toml`**: All dependencies now in `pyproject.toml`
2. **`ruff.toml` → `pyproject.toml`**: Ruff configuration merged into `pyproject.toml`
3. **`venv/` → `.venv/`**: UV creates `.venv` by default
4. **`uv.lock`**: Lockfile for reproducible builds (like `package-lock.json`)
5. **`.python-version`**: Specifies Python 3.12 for uv

### Old vs New Commands

| Old (pip) | New (uv) |
|-----------|----------|
| `pip install -r requirements.txt` | `uv sync` |
| `source venv/bin/activate && python` | `uv run python` |
| `pip install <package>` | `uv add <package>` |
| `pip freeze > requirements.txt` | `uv lock` |
| `venv/bin/ruff check` | `uv run ruff check` |

### Why UV?
- ⚡ **10-100x faster** installs
- 🔒 **Better dependency resolution**  
- 💾 **Shared cache** across projects
- 📦 **Automatic venv management**
- 🎯 **Modern Python standard** (pyproject.toml)
- 🔄 **Lockfile support** (reproducible builds)

---

## Common Commands

```bash
# Initial setup
uv sync

# Install dependencies
make install

# Run Python with uv
uv run python src/main.py

# Lint code
make lint

# Format code
make format

# Fix and format
make lint-fix && make format

# Check everything
make format-check && make lint && make test
```

---

## Resources

- **UV**: https://github.com/astral-sh/uv
- **Ruff**: https://github.com/astral-sh/ruff
- **Ruff Rules**: https://docs.astral.sh/ruff/rules/

---

**Fast, modern Python tooling! ⚡**
