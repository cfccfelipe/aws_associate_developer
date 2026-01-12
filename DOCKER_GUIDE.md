# 🐳 Docker Deployment Guide

## Quick Start

```bash
# 1. Build containers
make docker-build

# 2. Start all services (PostgreSQL + Django)
make docker-up

# 3. Run migrations and parse questions
make docker-migrate
make docker-parse-questions

# 4. Access the application
# Web: http://localhost:8000
# PostgreSQL: localhost:5432
```

## Container Architecture

```
┌─────────────────────────────────────────────────┐
│                 User Browser                    │
└────────────────┬────────────────────────────────┘
                 │ HTTP :8000
                 ▼
┌─────────────────────────────────────────────────┐
│        Django Web Container (web)               │
│  - Python 3.12                                  │
│  - Django 6.0                                   │
│  - Gunicorn WSGI Server                         │
│  - Port: 8000                                   │
└────────────────┬────────────────────────────────┘
                 │ PostgreSQL Protocol
                 ▼
┌─────────────────────────────────────────────────┐
│      PostgreSQL Container (postgres)            │
│  - PostgreSQL 16 Alpine                         │
│  - Database: aws_exam                           │
│  - Port: 5432                                   │
│  - Persistent Volume                            │
└─────────────────────────────────────────────────┘
```

## Services

### 1. PostgreSQL Database (`postgres`)
- **Image**: `postgres:16-alpine`
- **Port**: `5432`
- **Database**: `aws_exam`
- **User**: `aws_exam_user`
- **Volume**: `postgres_data` (persistent storage)
- **Health Check**: Automatic readiness check

### 2. Django Web Application (`web`)
- **Build**: Custom Dockerfile (Python 3.12 slim)
- **Port**: `8000`
- **Workers**: 3 Gunicorn workers
- **Volumes**:
  - Source code (development)
  - Static files
  - Media files

### 3. Nginx (Optional - Production)
- **Image**: `nginx:alpine`
- **Port**: `80`
- **Profile**: `production`
- **Purpose**: Reverse proxy, static file serving

## Docker Commands

### Basic Operations

```bash
# Start services
make docker-up

# Stop services
make docker-down

# Restart services
make docker-restart

# View logs
make docker-logs

# Clean everything
make docker-clean
```

### Development Workflow

```bash
# Full development setup
make docker-dev

# This runs:
# 1. docker-up      - Start containers
# 2. docker-migrate - Run Django migrations
# 3. docker-parse-questions - Load questions
```

### Container Access

```bash
# Django shell
make docker-shell

# PostgreSQL shell
make docker-db-shell

# Python manage.py shell
docker-compose exec web python manage.py shell
```

### Database Management

```bash
# Run migrations
make docker-migrate

# Create superuser
make docker-create-superuser

# Backup database
docker-compose exec postgres pg_dump -U aws_exam_user aws_exam > backup.sql

# Restore database
cat backup.sql | docker-compose exec -T postgres psql -U aws_exam_user aws_exam
```

## Environment Variables

Create `.env` file from example:

```bash
cp .env.example .env
```

Key variables:
```env
DEBUG=1
SECRET_KEY=your-secret-key
DATABASE_URL=postgresql://aws_exam_user:aws_exam_pass_2026@postgres:5432/aws_exam
ALLOWED_HOSTS=localhost,127.0.0.1
```

## Production Deployment

### With Nginx

```bash
# Start with Nginx reverse proxy
docker-compose --profile production up -d

# Access via:
# - Nginx: http://localhost:80
# - Django: http://localhost:8000 (direct)
```

### SSL/HTTPS Setup

1. Update `nginx/nginx.conf` with SSL configuration
2. Mount SSL certificates:
```yaml
volumes:
  - ./certs:/etc/nginx/certs:ro
```

## Volume Management

### Persistent Data

```bash
# List volumes
docker volume ls

# Inspect postgres volume
docker volume inspect aws_exam_postgres_data

# Backup volume
docker run --rm -v aws_exam_postgres_data:/data -v $(pwd):/backup \
  alpine tar czf /backup/postgres_backup.tar.gz -C /data .

# Restore volume
docker run --rm -v aws_exam_postgres_data:/data -v $(pwd):/backup \
  alpine sh -c "cd /data && tar xzf /backup/postgres_backup.tar.gz"
```

## Troubleshooting

### Container won't start

```bash
# Check logs
docker-compose logs web
docker-compose logs postgres

# Check health
docker-compose ps
```

### Database connection issues

```bash
# Verify PostgreSQL is ready
docker-compose exec postgres pg_isready -U aws_exam_user

# Test connection
docker-compose exec web python -c "import psycopg2; psycopg2.connect('postgresql://aws_exam_user:aws_exam_pass_2026@postgres:5432/aws_exam')"
```

### Port already in use

```bash
# Find process using port 8000
lsof -i :8000

# Kill process
kill -9 <PID>

# Or change port in docker-compose.yml
ports:
  - "8001:8000"  # Host:Container
```

### Reset everything

```bash
# Nuclear option - remove everything
make docker-clean
docker system prune -a --volumes

# Then rebuild
make docker-build
make docker-dev
```

## Development vs Production

### Development Mode

```yaml
# docker-compose.yml
services:
  web:
    environment:
      - DEBUG=1
    volumes:
      - ./web:/app/web  # Live code reload
```

### Production Mode

```bash
# Set environment
DEBUG=0
SECRET_KEY=$(python -c 'from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())')

# Use proper WSGI server settings
# Update Dockerfile CMD or docker-compose command
```

## Multi-Stage Build Benefits

1. **Smaller Image**: ~150MB vs ~1GB
2. **Faster Builds**: Cached layers
3. **Security**: No build tools in production
4. **Dependencies**: Separate build/runtime

## Health Checks

### Django Health Check

```bash
# Built-in health check
curl http://localhost:8000/

# Expected: 200 OK
```

### PostgreSQL Health Check

```bash
# Container health
docker-compose ps

# Manual check
docker-compose exec postgres pg_isready
```

## Performance Tuning

### Gunicorn Workers

```python
# Formula: (2 x CPU cores) + 1
workers = 3  # For 1 CPU core

# In docker-compose.yml:
command: gunicorn aws_exam_web.wsgi:application --workers 3 --timeout 120
```

### PostgreSQL Tuning

```sql
-- In init_db.sql or psql
ALTER SYSTEM SET shared_buffers = '256MB';
ALTER SYSTEM SET effective_cache_size = '1GB';
```

## Monitoring

### Resource Usage

```bash
# Container stats
docker stats

# Specific container
docker stats aws_exam_web
```

### Logs

```bash
# Follow all logs
docker-compose logs -f

# Specific service
docker-compose logs -f web

# Last 100 lines
docker-compose logs --tail=100 web
```

## CI/CD Integration

### GitHub Actions Example

```yaml
name: Docker Build
on: [push]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Build containers
        run: docker-compose build
      - name: Run tests
        run: docker-compose run web python manage.py test
```

## Cost Optimization

### Local Development
- **Costs**: $0 (runs on your machine)
- **Resources**: ~500MB RAM, ~2GB disk

### Cloud Deployment (AWS ECS)
- **t3.small**: ~$15/month (Django)
- **db.t3.micro RDS**: ~$15/month (PostgreSQL)
- **Total**: ~$30/month

## Next Steps

1. **Start Development**: `make docker-dev`
2. **Access Application**: http://localhost:8000
3. **View Database**: `make docker-db-shell`
4. **Check Logs**: `make docker-logs`

---

**Ready to containerize! 🐳**
