#!/bin/bash
# Script to load flashcards in batch from SQL backup
# Usage: ./scripts/load_flashcards_batch.sh

set -e

BACKUP_DIR="backups/final"
FLASHCARDS_FILE="${BACKUP_DIR}/flashcards_final.sql"

if [ ! -f "$FLASHCARDS_FILE" ]; then
    echo "❌ Error: Flashcards backup file not found at $FLASHCARDS_FILE"
    exit 1
fi

echo "📊 Loading flashcards from backup..."
echo "File: $FLASHCARDS_FILE"
echo "Size: $(du -h $FLASHCARDS_FILE | cut -f1)"

# Clear existing flashcards
read -p "⚠️  This will DELETE all existing flashcards. Continue? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Aborted"
    exit 1
fi

echo "🗑️  Clearing existing flashcards..."
docker compose exec -T postgres psql -U aws_exam_user -d aws_exam -c "TRUNCATE flashcards CASCADE;"

echo "📥 Loading flashcards from backup..."
docker compose exec -T postgres psql -U aws_exam_user -d aws_exam < "$FLASHCARDS_FILE"

# Verify
COUNT=$(docker compose exec -T postgres psql -U aws_exam_user -d aws_exam -t -c "SELECT COUNT(*) FROM flashcards;")
echo "✅ Loaded $COUNT flashcards successfully!"

# Show distribution by domain
echo ""
echo "📈 Flashcards by domain:"
docker compose exec -T postgres psql -U aws_exam_user -d aws_exam -c "SELECT domain, COUNT(*) FROM flashcards GROUP BY domain ORDER BY domain;"
