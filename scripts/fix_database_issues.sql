-- Fix Database Issues: Remove duplicates and update incomplete questions
-- Generated: 2026-01-14

BEGIN;

-- Step 1: Update incomplete questions with better content
UPDATE questions
SET
    text = 'What is AWS Lambda and what are its primary use cases?',
    explanation = 'AWS Lambda is a serverless compute service that lets you run code without provisioning or managing servers. You pay only for the compute time you consume. Primary use cases include real-time file processing, stream processing, web applications, IoT backends, and mobile backends. Lambda automatically scales your application by running code in response to triggers from over 200 AWS services and SaaS applications.',
    options = '{"A": "A container orchestration service", "B": "A serverless compute service that runs code in response to events", "C": "A relational database service", "D": "An object storage service"}'::jsonb
WHERE id = '1';

UPDATE questions
SET
    text = 'What is Amazon DynamoDB and what are its key features?',
    explanation = 'Amazon DynamoDB is a fully managed NoSQL database service that provides fast and predictable performance with seamless scalability. Key features include: single-digit millisecond latency, automatic scaling, built-in security with encryption at rest, point-in-time recovery, and global tables for multi-region replication. It supports both key-value and document data models, making it ideal for mobile, web, gaming, ad tech, IoT applications.',
    options = '{"A": "A fully managed NoSQL database service with single-digit millisecond latency", "B": "A relational SQL database with ACID transactions", "C": "An in-memory caching service", "D": "A message queuing service"}'::jsonb
WHERE id = '2';

UPDATE questions
SET
    text = 'What is AWS IAM (Identity and Access Management) and why is it important?',
    explanation = 'AWS Identity and Access Management (IAM) enables you to securely control access to AWS services and resources for your users. IAM allows you to create and manage AWS users and groups, and use permissions to allow and deny their access to AWS resources. Key features include: fine-grained access control, multi-factor authentication (MFA), identity federation, and temporary security credentials. IAM is essential for implementing the principle of least privilege and maintaining security in AWS environments.',
    options = '{"A": "A database management service", "B": "An identity and access management service for secure resource control", "C": "A storage service", "D": "A compute service"}'::jsonb
WHERE id = '3';

-- Step 2: Delete duplicate questions, keeping only the first occurrence of each
WITH duplicates AS (
    SELECT id,
           text,
           ROW_NUMBER() OVER (PARTITION BY text ORDER BY created_at ASC, id ASC) as row_num
    FROM questions
),
to_delete AS (
    SELECT id
    FROM duplicates
    WHERE row_num > 1
)
DELETE FROM questions
WHERE id IN (SELECT id FROM to_delete);

-- Step 3: Verify the cleanup
SELECT
    'Total questions after cleanup' as description,
    COUNT(*) as count
FROM questions;

SELECT
    'Remaining duplicates (should be 0)' as description,
    COUNT(*) as count
FROM (
    SELECT text, COUNT(*) as cnt
    FROM questions
    GROUP BY text
    HAVING COUNT(*) > 1
) as dups;

COMMIT;

-- Show summary by domain
SELECT
    domain,
    COUNT(*) as count,
    AVG(LENGTH(text)) as avg_question_length,
    AVG(LENGTH(COALESCE(explanation, ''))) as avg_explanation_length
FROM questions
GROUP BY domain
ORDER BY domain;
