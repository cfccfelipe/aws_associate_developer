# 🚀 Quick Docker Start

## One-Command Setup

```bash
# Build and start everything
make docker-build
make docker-dev

# Access at: http://localhost:8000
```

## What Gets Created

1. **PostgreSQL Container** - Database on port 5432
2. **Django Container** - Web app on port 8000
3. **Persistent Volume** - Database data survives restarts

## Common Commands

```bash
# Start/Stop
make docker-up          # Start all services
make docker-down        # Stop all services
make docker-restart     # Restart services

# Logs & Shell
make docker-logs        # View logs (Ctrl+C to exit)
make docker-shell       # Open Django shell
make docker-db-shell    # Open PostgreSQL shell

# Database
make docker-migrate            # Run Django migrations
make docker-parse-questions    # Load questions into DB
make docker-create-superuser   # Create admin user

# Clean Up
make docker-clean       # Remove everything (careful!)
```

## Verify It's Working

```bash
# Check containers are running
docker ps

# Should see:
# - aws_exam_postgres (healthy)
# - aws_exam_web      (up)

# Test web app
curl http://localhost:8000

# Test database
docker compose exec postgres psql -U aws_exam_user -d aws_exam -c "SELECT 1;"
```

## Troubleshooting

### Port 8000 already in use
```bash
# Find and kill the process
lsof -i :8000
kill -9 <PID>

# Or change port in docker-compose.yml
ports:
  - "8001:8000"
```

### Database connection error
```bash
# Wait for PostgreSQL to be ready
docker compose logs postgres

# Look for: "database system is ready to accept connections"
```

### Permission denied
```bash
# Rebuild with sudo
sudo make docker-build
```

## Development Workflow

```bash
# 1. Start services
make docker-up

# 2. Make code changes (auto-reloaded in container)
# Edit files in web/ or src/

# 3. View logs
make docker-logs

# 4. Restart if needed
make docker-restart

# 5. Stop when done
make docker-down
```

## Data Persistence

Your data persists across container restarts:
- Questions → PostgreSQL volume
- User progress → PostgreSQL volume
- Flashcards → PostgreSQL volume

To reset everything:
```bash
make docker-clean
make docker-build
make docker-dev
```

---

**Full documentation: [DOCKER_GUIDE.md](DOCKER_GUIDE.md)**
