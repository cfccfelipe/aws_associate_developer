# 🚀 UV & Ruff Quick Reference

## UV Package Manager

**UV** is a blazingly fast Python package installer (10-100x faster than pip).

### Installation
```bash
# Already installed at: ~/.local/bin/uv
uv --version  # v0.9.24
```

### Usage in Project
```bash
# Install dependencies (via Makefile)
make install

# Direct uv commands
uv pip install --python venv/bin/python <package>
uv pip list --python venv/bin/python
uv pip freeze --python venv/bin/python
```

### Benefits
- ⚡ **10-100x faster** than pip
- 🔒 Better dependency resolution
- 💾 Disk space efficient (shared cache)
- 🎯 Drop-in replacement for pip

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

See [ruff.toml](ruff.toml):
- Line length: 100
- Target: Python 3.12
- Auto-fix enabled
- Excludes: venv, migrations, data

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

## Common Commands

```bash
# Install dependencies
make install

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
