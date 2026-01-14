-- Initialize AWS Exam Database
-- This script runs when the PostgreSQL container is first created

\c aws_exam;

-- Create extension for UUID generation
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Create tables for quiz sessions
CREATE TABLE IF NOT EXISTS quiz_sessions (
    id VARCHAR(255) PRIMARY KEY,
    user_id INTEGER NOT NULL DEFAULT 0,
    domain VARCHAR(100),
    topics TEXT[],
    difficulty VARCHAR(20),
    total_questions INTEGER NOT NULL,
    current_question INTEGER DEFAULT 0,
    correct_answers INTEGER DEFAULT 0,
    question_ids TEXT[],
    answers JSONB DEFAULT '[]'::jsonb,
    status VARCHAR(20) DEFAULT 'active',
    started_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create index on session_id for faster lookups
CREATE INDEX IF NOT EXISTS idx_sessions_user_id ON quiz_sessions(user_id);
CREATE INDEX IF NOT EXISTS idx_sessions_status ON quiz_sessions(user_id, status);
CREATE INDEX IF NOT EXISTS idx_sessions_domain ON quiz_sessions(user_id, domain);
CREATE INDEX IF NOT EXISTS idx_quiz_sessions_started_at ON quiz_sessions(started_at);

-- Create table for quiz answers
CREATE TABLE IF NOT EXISTS quiz_answers (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    session_id VARCHAR(255) REFERENCES quiz_sessions(id) ON DELETE CASCADE,
    question_id VARCHAR(255) NOT NULL,
    user_answer VARCHAR(10),
    correct_answer VARCHAR(10),
    is_correct BOOLEAN,
    answered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create index for quiz answers
CREATE INDEX IF NOT EXISTS idx_quiz_answers_session_id ON quiz_answers(session_id);
CREATE INDEX IF NOT EXISTS idx_quiz_answers_question_id ON quiz_answers(question_id);

-- Create table for user statistics
CREATE TABLE IF NOT EXISTS user_stats (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id VARCHAR(100) DEFAULT 'default_user',
    domain VARCHAR(100) NOT NULL,
    topic VARCHAR(100),
    total_attempts INTEGER DEFAULT 0,
    correct_attempts INTEGER DEFAULT 0,
    accuracy_percentage DECIMAL(5,2),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, domain, topic)
);

-- Create index for user stats
CREATE INDEX IF NOT EXISTS idx_user_stats_user_id ON user_stats(user_id);
CREATE INDEX IF NOT EXISTS idx_user_stats_domain ON user_stats(domain);

-- Create table for flashcards
CREATE TABLE IF NOT EXISTS flashcards (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    card_id VARCHAR(255) UNIQUE NOT NULL,
    question_id VARCHAR(255),
    front TEXT NOT NULL,
    back TEXT NOT NULL,
    domain VARCHAR(100),
    topics TEXT[],
    ease_factor DECIMAL(3,2) DEFAULT 2.5,
    interval_days INTEGER DEFAULT 1,
    review_count INTEGER DEFAULT 0,
    last_reviewed TIMESTAMP,
    next_review TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create index for flashcards
CREATE INDEX IF NOT EXISTS idx_flashcards_card_id ON flashcards(card_id);
CREATE INDEX IF NOT EXISTS idx_flashcards_next_review ON flashcards(next_review);
CREATE INDEX IF NOT EXISTS idx_flashcards_domain ON flashcards(domain);

-- Create table for study progress
CREATE TABLE IF NOT EXISTS study_progress (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id VARCHAR(100) DEFAULT 'default_user',
    study_date DATE DEFAULT CURRENT_DATE,
    minutes_studied INTEGER DEFAULT 0,
    questions_attempted INTEGER DEFAULT 0,
    flashcards_reviewed INTEGER DEFAULT 0,
    streak_days INTEGER DEFAULT 0,
    UNIQUE(user_id, study_date)
);

-- Create index for study progress
CREATE INDEX IF NOT EXISTS idx_study_progress_user_id ON study_progress(user_id);
CREATE INDEX IF NOT EXISTS idx_study_progress_study_date ON study_progress(study_date);

-- Create table for questions
CREATE TABLE IF NOT EXISTS questions (
    id VARCHAR(255) PRIMARY KEY,
    text TEXT NOT NULL,
    options JSONB NOT NULL,
    correct_answer VARCHAR(10) NOT NULL,
    explanation TEXT,
    domain VARCHAR(100) NOT NULL,
    topics TEXT[] NOT NULL,
    difficulty VARCHAR(20) DEFAULT 'medium',
    source_file TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for questions
CREATE INDEX IF NOT EXISTS idx_questions_domain ON questions(domain);
CREATE INDEX IF NOT EXISTS idx_questions_difficulty ON questions(difficulty);
CREATE INDEX IF NOT EXISTS idx_questions_topics ON questions USING GIN(topics);

-- Grant permissions
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO aws_exam_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO aws_exam_user;

-- Print success message
DO $$
BEGIN
    RAISE NOTICE 'AWS Exam database initialized successfully!';
END $$;
