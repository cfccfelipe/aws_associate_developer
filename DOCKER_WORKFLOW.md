# Docker Container Workflow

## Overview

This project uses a **hybrid approach**:
- **PostgreSQL** runs in Docker container (always)
- **Django** runs locally via `uv` (Python package manager)

This gives you the best of both worlds: fast Django development with hot-reload, plus consistent database environment.

---

## Quick Start

### Initial Setup
```bash
make install    # Install dependencies
make setup      # Initialize database and seed questions
```

### Starting Development

**Regular Start** (when containers are already configured):
```bash
make start
```
- Starts PostgreSQL container
- Starts Django development server in background
- Access at: http://localhost:8000

**Fresh Start** (after code/config changes or first time):
```bash
make start-fresh
```
- Stops any running containers
- Rebuilds containers (applies configuration changes)
- Starts PostgreSQL container
- Starts Django development server
- **Use this when you update Docker-related files**

**Console Mode** (see live logs):
```bash
make start-console
```
- Starts in foreground with console output
- Press Ctrl+C to stop

### Stopping Development

```bash
make stop
```
- Stops Django server
- Stops PostgreSQL container
- Cleans up processes

### Restarting After Changes

**After making changes:**

| Change Type | Command | Why |
|-------------|---------|-----|
| Python code changes | `make start-console` or just reload | Django auto-reloads |
| Configuration changes | `make restart` | Rebuilds containers |
| Database schema | `make migrate` then `make start` | Apply migrations |
| Docker compose changes | `make restart` | Rebuilds containers |
| New dependencies | `make install` then `make restart` | Install + rebuild |

**Quick Restart with Rebuild:**
```bash
make restart
```
Equivalent to: `make stop` → rebuild containers → `make start-fresh`

---

## Container Management Commands

### Docker Commands

| Command | Purpose | When to Use |
|---------|---------|-------------|
| `make docker-up` | Start PostgreSQL only | Internal - called by `start` |
| `make docker-down` | Stop all containers | Internal - called by `stop` |
| `make docker-rebuild` | Rebuild containers | After Docker config changes |
| `make docker-restart` | Restart running containers | Quick restart without rebuild |
| `make docker-logs` | View container logs | Debugging |
| `make docker-clean` | Remove all containers & volumes | Complete reset |

### Database Commands

```bash
# PostgreSQL shell
make docker-db-shell

# Django migrations
make migrate

# Seed questions
make seed
```

---

## Understanding the Workflow

### Why This Setup?

1. **PostgreSQL in Docker**:
   - Consistent database version across team
   - Easy cleanup and reset
   - Isolated from host system
   - Data persists in Docker volume

2. **Django Runs Locally**:
   - Fast hot-reload during development
   - No container restart needed for code changes
   - Direct access to Python debugger
   - Faster startup time

### Container Lifecycle

```
┌─────────────────────────────────────────────┐
│  make start-fresh (First time / changes)    │
├─────────────────────────────────────────────┤
│  1. Stop existing containers                │
│  2. Rebuild images (docker-compose build)   │
│  3. Start PostgreSQL container              │
│  4. Start Django locally (via uv)           │
└─────────────────────────────────────────────┘

┌─────────────────────────────────────────────┐
│  make start (Subsequent times)              │
├─────────────────────────────────────────────┤
│  1. Start PostgreSQL container              │
│  2. Start Django locally (via uv)           │
└─────────────────────────────────────────────┘

┌─────────────────────────────────────────────┐
│  make stop                                  │
├─────────────────────────────────────────────┤
│  1. Kill Django process                     │
│  2. Stop PostgreSQL container               │
└─────────────────────────────────────────────┘
```

### When Containers Need Rebuilding

Rebuild containers (`make restart` or `make start-fresh`) when you:
- ✅ Change `docker-compose.yml`
- ✅ Change `Dockerfile`
- ✅ Change PostgreSQL configuration
- ✅ Change environment variables in docker-compose
- ✅ First time setup
- ❌ Change Python code (Django auto-reloads)
- ❌ Change templates/static files (served by Django)

---

## Troubleshooting

### Containers Not Updating?

**Problem**: "I made changes but don't see them"

**Solution**:
```bash
make restart  # Forces container rebuild + restart
```

### Port Already in Use?

**Problem**: "Address already in use: 5433"

**Solution**:
```bash
make stop              # Stop everything
docker ps              # Verify containers stopped
lsof -i :5433          # Check what's using port
make start-fresh       # Start clean
```

### Database Connection Refused?

**Problem**: "could not connect to server"

**Solution**:
```bash
docker ps              # Check if postgres running
make docker-logs       # Check postgres logs
make docker-db-shell   # Test connection directly
```

### Django Not Starting?

**Check logs**:
```bash
tail -f /tmp/django.log
```

**Common issues**:
1. Port 8000 in use: `lsof -i :8000` then kill process
2. Database not ready: Wait 5 seconds after `make start`
3. Missing dependencies: Run `make install`

### Clean Slate Reset

**Full reset** (deletes all data):
```bash
make docker-clean      # Remove containers and volumes
make install           # Reinstall dependencies
make setup             # Reinitialize and seed database
make start             # Start fresh
```

---

## Development Workflow Examples

### Example 1: Daily Development

```bash
# Morning: Start work
make start

# Work on features...
# Django auto-reloads on code changes

# End of day
make stop
```

### Example 2: After Pulling Changes

```bash
# Pull latest code
git pull origin main

# If requirements changed
make install

# If migrations added
make migrate

# If database schema/Docker changed
make restart

# Otherwise
make start
```

### Example 3: Switching Branches

```bash
# Stop current work
make stop

# Switch branch
git checkout feature/new-quiz-mode

# Check for dependency changes
make install

# Check for migrations
make migrate

# Start fresh with new code
make start-fresh
```

### Example 4: Testing Database Changes

```bash
# Make schema changes in models.py

# Create migration
cd src/application && uv run python manage.py makemigrations

# Apply migration (requires running database)
make migrate

# Restart Django to load new models
make stop
make start
```

---

## Advanced: Full Docker Mode

If you want to run Django in Docker too (not recommended for development):

```bash
# Start all services including web container
docker compose up -d

# Access Django logs
docker compose logs -f web

# Stop all
docker compose down
```

**Why not use this for development?**
- Slower hot-reload
- Need to rebuild container for every code change
- Harder to debug
- Extra complexity

---

## Quick Reference

**Most Common Commands:**

```bash
make start-fresh    # First time / after changes
make start          # Regular development
make stop           # End session
make restart        # Rebuild + restart
make migrate        # Apply database migrations
make seed           # Load questions
```

**Check Status:**
```bash
docker ps           # Running containers
make help           # All available commands
tail -f /tmp/django.log  # Django logs
```

**Ports:**
- Django: http://localhost:8000
- Django Admin: http://localhost:8000/admin
- PostgreSQL: localhost:5433
- pgAdmin: http://localhost:5050 (if started)

---

## Summary

| Scenario | Command |
|----------|---------|
| 🚀 First time setup | `make setup` |
| 🔄 Start development | `make start` |
| 🆕 After config changes | `make start-fresh` or `make restart` |
| 🛑 Stop working | `make stop` |
| 📝 Code changes | Just save - Django auto-reloads |
| 🗄️ Database changes | `make migrate` |
| 🧹 Clean everything | `make docker-clean` |
| 🔍 Debug | `tail -f /tmp/django.log` |

The key takeaway: **Use `make restart` or `make start-fresh` whenever you change Docker/config files. Regular code changes work automatically.**
