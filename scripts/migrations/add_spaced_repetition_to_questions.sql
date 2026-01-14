-- Migration: Add spaced repetition fields to questions table
-- Purpose: Enable SM-2 algorithm for quiz questions to optimize learning

ALTER TABLE questions
    ADD COLUMN IF NOT EXISTS ease_factor DECIMAL(3,2) DEFAULT 2.5,
    ADD COLUMN IF NOT EXISTS interval_days INTEGER DEFAULT 0,
    ADD COLUMN IF NOT EXISTS repetitions INTEGER DEFAULT 0,
    ADD COLUMN IF NOT EXISTS last_reviewed TIMESTAMP,
    ADD COLUMN IF NOT EXISTS next_review TIMESTAMP,
    ADD COLUMN IF NOT EXISTS review_count INTEGER DEFAULT 0,
    ADD COLUMN IF NOT EXISTS correct_count INTEGER DEFAULT 0;

CREATE INDEX IF NOT EXISTS idx_questions_next_review ON questions(next_review);
CREATE INDEX IF NOT EXISTS idx_questions_review_count ON questions(review_count);

COMMENT ON COLUMN questions.ease_factor IS 'SM-2 difficulty multiplier (1.3-4.0)';
COMMENT ON COLUMN questions.interval_days IS 'Days until next review';
COMMENT ON COLUMN questions.repetitions IS 'Consecutive successful reviews';
COMMENT ON COLUMN questions.last_reviewed IS 'Timestamp of last answer';
COMMENT ON COLUMN questions.next_review IS 'When question becomes due';
COMMENT ON COLUMN questions.review_count IS 'Total times answered';
COMMENT ON COLUMN questions.correct_count IS 'Total correct answers';
