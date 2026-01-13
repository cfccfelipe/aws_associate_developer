# Generated migration for question_attempts table

from django.db import migrations


class Migration(migrations.Migration):
    dependencies = [
        # Add your last migration here, or leave empty if this is the first
    ]

    operations = [
        migrations.RunSQL(
            # Create question_attempts table
            sql="""
            CREATE TABLE IF NOT EXISTS question_attempts (
                attempt_id VARCHAR(36) PRIMARY KEY,
                question_id VARCHAR(255) NOT NULL,
                user_id INTEGER NOT NULL,
                answer_given VARCHAR(1) NOT NULL,
                is_correct BOOLEAN NOT NULL,
                domain VARCHAR(100) NOT NULL,
                topic VARCHAR(255),
                time_spent_seconds REAL,
                timestamp TIMESTAMP NOT NULL DEFAULT NOW()
            );

            -- Indexes for performance
            CREATE INDEX IF NOT EXISTS idx_attempts_user_id ON question_attempts(user_id);
            CREATE INDEX IF NOT EXISTS idx_attempts_question_id ON question_attempts(question_id);
            CREATE INDEX IF NOT EXISTS idx_attempts_domain ON question_attempts(domain);
            CREATE INDEX IF NOT EXISTS idx_attempts_timestamp ON question_attempts(timestamp DESC);
            CREATE INDEX IF NOT EXISTS idx_attempts_user_domain ON question_attempts(user_id, domain);
            CREATE INDEX IF NOT EXISTS idx_attempts_analytics ON question_attempts(user_id, domain, topic, is_correct, timestamp DESC);
            """,
            # Rollback SQL
            reverse_sql="""
            DROP INDEX IF EXISTS idx_attempts_analytics;
            DROP INDEX IF EXISTS idx_attempts_user_domain;
            DROP INDEX IF EXISTS idx_attempts_timestamp;
            DROP INDEX IF EXISTS idx_attempts_domain;
            DROP INDEX IF EXISTS idx_attempts_question_id;
            DROP INDEX IF EXISTS idx_attempts_user_id;
            DROP TABLE IF EXISTS question_attempts;
            """,
        ),
    ]
