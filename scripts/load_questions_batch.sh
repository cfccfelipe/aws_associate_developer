#!/bin/bash
# Script to load questions in batch from SQL backup
# Usage: ./scripts/load_questions_batch.sh

set -e

BACKUP_DIR="backups/final"
QUESTIONS_FILE="${BACKUP_DIR}/questions_final.sql"

if [ ! -f "$QUESTIONS_FILE" ]; then
    echo "❌ Error: Questions backup file not found at $QUESTIONS_FILE"
    exit 1
fi

echo "📊 Loading questions from backup..."
echo "File: $QUESTIONS_FILE"
echo "Size: $(du -h $QUESTIONS_FILE | cut -f1)"

# Clear existing questions
read -p "⚠️  This will DELETE all existing questions. Continue? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Aborted"
    exit 1
fi

echo "🗑️  Clearing existing questions..."
docker compose exec -T postgres psql -U aws_exam_user -d aws_exam -c "TRUNCATE questions CASCADE;"

echo "📥 Loading questions from backup..."
docker compose exec -T postgres psql -U aws_exam_user -d aws_exam < "$QUESTIONS_FILE"

# Verify
COUNT=$(docker compose exec -T postgres psql -U aws_exam_user -d aws_exam -t -c "SELECT COUNT(*) FROM questions;")
echo "✅ Loaded $COUNT questions successfully!"

# Show distribution by domain
echo ""
echo "📈 Questions by domain:"
docker compose exec -T postgres psql -U aws_exam_user -d aws_exam -c "SELECT domain, COUNT(*) FROM questions GROUP BY domain ORDER BY domain;"
