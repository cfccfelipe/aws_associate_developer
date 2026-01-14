-- Add new high-quality questions for AWS Developer Associate exam
-- Focus on filling gaps in coverage with practical scenarios

BEGIN;

-- Development Domain Questions
INSERT INTO questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file) VALUES
('DEV_NEW_001', 'A developer is building a serverless REST API using API Gateway and Lambda. The API needs to support API keys for client authentication and rate limiting. Which API Gateway features should be used together?',
'{"A": "Usage Plans with API keys and throttling settings", "B": "AWS WAF with rate-based rules", "C": "Lambda authorizers with custom rate limiting logic", "D": "Cognito User Pools with built-in throttling"}'::jsonb,
'A',
'Usage Plans in API Gateway allow you to configure throttle and quota limits for API keys. You can associate API keys with usage plans that define per-client throttle and quota limits. This provides built-in rate limiting without requiring custom code. While Lambda authorizers can implement custom logic, Usage Plans provide native rate limiting capabilities specifically designed for this purpose.',
'Development',
ARRAY['API Gateway', 'Rate Limiting', 'API Keys', 'Serverless'],
'medium',
'generated'),

('DEV_NEW_002', 'A development team wants to implement blue/green deployments for their Lambda function. The deployment should automatically shift traffic to the new version and rollback if errors increase. What is the BEST approach?',
'{"A": "Use Lambda aliases with weighted traffic shifting and CloudWatch Alarms", "B": "Use separate Lambda functions and manually update API Gateway integration", "C": "Deploy to different AWS accounts and use Route 53 failover", "D": "Use Lambda versions with immediate cutover"}'::jsonb,
'A',
'Lambda aliases support weighted traffic shifting (canary deployments) which allows you to gradually shift traffic from one Lambda version to another. When combined with CloudWatch Alarms, you can implement automated rollback based on error rates, duration, or other metrics. CodeDeploy can also orchestrate this process with predefined or custom deployment configurations like CodeDeployDefault.LambdaLinear10PercentEvery10Minutes.',
'Development',
ARRAY['Lambda', 'Deployment Strategies', 'Blue-Green Deployment', 'CI/CD'],
'medium',
'generated'),

('DEV_NEW_003', 'An application stores user session data in DynamoDB and uses TTL (Time To Live) for automatic deletion of expired sessions. Users report that they are occasionally logged out before their session should expire. What could be causing this?',
'{"A": "DynamoDB TTL deletion can be delayed up to 48 hours, but the application is checking TTL timestamps in queries", "B": "DynamoDB TTL deletes items immediately when they expire", "C": "The TTL attribute is using epoch time in milliseconds instead of seconds", "D": "DynamoDB requires manual trigger to process TTL deletions"}'::jsonb,
'A',
'DynamoDB TTL is a background process that typically deletes expired items within 48 hours. Your application logic should not rely on TTL for timely deletion. Instead, applications should filter out expired items in their query logic by checking the TTL timestamp. Even though items may still exist in the table after their TTL has expired, your application should treat them as expired by comparing the TTL value with the current time.',
'Development',
ARRAY['DynamoDB', 'TTL', 'Session Management', 'Data Modeling'],
'hard',
'generated'),

('DEV_NEW_004', 'A Lambda function needs to process messages from an SQS FIFO queue. The function occasionally fails, and messages need to be reprocessed. What configuration ensures that messages are processed in order while handling failures?',
'{"A": "Configure a DLQ for the FIFO queue and use MessageGroupId to maintain order within groups", "B": "Use SQS Standard queue instead as FIFO queues do not support retries", "C": "Implement custom retry logic in Lambda and delete messages immediately", "D": "Set the queue visibility timeout to zero to enable immediate reprocessing"}'::jsonb,
'A',
'SQS FIFO queues maintain strict ordering within MessageGroupIds. When a Lambda function fails to process a message, SQS will continue attempting redelivery based on the maxReceiveCount setting. Messages that exceed the maxReceiveCount are moved to a Dead Letter Queue (DLQ) if configured. To maintain ordering, messages within the same MessageGroupId are processed sequentially, and if one fails, subsequent messages in that group are blocked until the failed message is processed or moved to the DLQ.',
'Development',
ARRAY['SQS', 'FIFO Queue', 'Lambda', 'Message Processing', 'Error Handling'],
'hard',
'generated'),

('DEV_NEW_005', 'A microservices application uses AWS X-Ray for distributed tracing. Some traces show subsegments for DynamoDB calls, but RDS database queries are not appearing. What needs to be configured?',
'{"A": "Install the X-Ray SDK and instrument the SQL database client in the application code", "B": "Enable X-Ray tracing in the RDS instance settings", "C": "Add X-Ray daemon to the database subnet", "D": "X-Ray does not support RDS tracing"}'::jsonb,
'A',
'AWS X-Ray automatically instruments AWS SDK calls (like DynamoDB) but requires manual instrumentation for SQL databases. You need to use the X-Ray SDK to wrap your SQL client (e.g., using the X-Ray SDK for Node.js, Python, Java, etc.) to capture subsegments for database queries. The SDK provides wrappers for popular database clients that automatically create subsegments with query information, allowing you to see database performance in your traces.',
'Development',
ARRAY['X-Ray', 'Distributed Tracing', 'RDS', 'Monitoring', 'Observability'],
'medium',
'generated'),

-- Security Domain Questions
('SEC_NEW_001', 'A Lambda function needs to access multiple AWS services. The development team created an IAM policy with full admin access for simplicity. What is the BEST practice to improve security?',
'{"A": "Apply the principle of least privilege by granting only specific permissions required", "B": "Use IAM PowerUserAccess managed policy instead of AdministratorAccess", "C": "Create separate Lambda functions for each AWS service", "D": "Use AWS Organizations SCP to restrict the Lambda execution role"}'::jsonb,
'A',
'The principle of least privilege dictates that you should grant only the minimum permissions necessary for a function to operate. Instead of administrator access, identify the specific AWS actions the Lambda function performs (e.g., dynamodb:PutItem, s3:GetObject) and grant only those permissions. This reduces the blast radius if the function is compromised and follows AWS security best practices.',
'Security',
ARRAY['IAM', 'Security Best Practices', 'Lambda', 'Least Privilege'],
'easy',
'generated'),

('SEC_NEW_002', 'An application stores sensitive configuration data in AWS Systems Manager Parameter Store using SecureString parameters. The Lambda function retrieving these parameters is experiencing throttling. What is the MOST cost-effective solution?',
'{"A": "Cache the parameters in the Lambda execution environment and refresh periodically", "B": "Increase Parameter Store throughput tier to handle more requests", "C": "Store parameters in S3 with KMS encryption instead", "D": "Use environment variables in Lambda to store all parameters"}'::jsonb,
'A',
'Parameter Store has service quotas that can lead to throttling under high request rates. The best practice is to cache parameters in the Lambda execution environment (outside the handler function) so they are reused across invocations in the same execution environment. Implement a caching strategy with TTL (Time To Live) to refresh parameters periodically. This dramatically reduces API calls to Parameter Store while maintaining security. Note: Never store sensitive data in Lambda environment variables as they are not encrypted at rest.',
'Security',
ARRAY['Parameter Store', 'Lambda', 'Caching', 'Performance', 'Best Practices'],
'medium',
'generated'),

('SEC_NEW_003', 'A company needs to rotate database credentials stored in AWS Secrets Manager automatically every 30 days. The application uses Lambda functions to connect to the database. What is the BEST approach?',
'{"A": "Enable automatic rotation in Secrets Manager and use the AWS provided rotation Lambda function", "B": "Create a CloudWatch Events rule that triggers a Lambda function monthly to update credentials", "C": "Manually rotate credentials and update Secrets Manager using AWS CLI", "D": "Store credentials in Parameter Store with TTL set to 30 days"}'::jsonb,
'A',
'AWS Secrets Manager provides built-in automatic rotation capabilities with AWS-managed Lambda functions for supported databases (RDS, DocumentDB, Redshift). You simply enable rotation and specify the rotation schedule. Secrets Manager handles the entire rotation process including creating new credentials, updating the database, and updating the secret. Applications using the GetSecretValue API automatically receive the new credentials without code changes.',
'Security',
ARRAY['Secrets Manager', 'Credential Rotation', 'RDS', 'Security Best Practices'],
'medium',
'generated'),

('SEC_NEW_004', 'A web application using Cognito User Pools needs to implement role-based access control (RBAC) where users have different permissions based on their role (admin, editor, viewer). What is the BEST way to implement this?',
'{"A": "Use Cognito Groups to assign users to roles, then map groups to IAM roles for AWS resource access", "B": "Store roles in user attributes and implement authorization logic in the application", "C": "Create separate User Pools for each role", "D": "Use Lambda authorizers to check user roles from an external database"}'::jsonb,
'A',
'Cognito Groups provide built-in RBAC functionality. You can create groups (e.g., Admins, Editors, Viewers) and assign users to them. Each group can be mapped to an IAM role, which determines what AWS resources users in that group can access. When users authenticate, they receive temporary AWS credentials with permissions from their group''s IAM role. The cognito:groups claim in the JWT token can also be used by your application to implement fine-grained authorization logic.',
'Security',
ARRAY['Cognito', 'Authentication', 'Authorization', 'RBAC', 'IAM'],
'medium',
'generated'),

-- Deployment Domain Questions
('DEP_NEW_001', 'A CodePipeline has stages for Source, Build, Test, and Deploy. The Test stage occasionally fails due to transient issues. What is the BEST way to handle these intermittent failures?',
'{"A": "Configure retry attempts with a backoff strategy for the Test stage action", "B": "Use a Lambda function to monitor and manually restart the pipeline", "C": "Remove the Test stage to prevent pipeline failures", "D": "Configure CloudWatch Alarms to automatically approve failed stages"}'::jsonb,
'A',
'CodePipeline actions support retry configuration where you can specify the number of retry attempts. For transient failures (like network issues or temporary service unavailability), configuring retries with exponential backoff is a best practice. This allows the pipeline to automatically recover from temporary failures without manual intervention while still failing fast for persistent issues.',
'Deployment',
ARRAY['CodePipeline', 'CI/CD', 'Error Handling', 'Best Practices'],
'medium',
'generated'),

('DEP_NEW_002', 'An Elastic Beanstalk application needs zero-downtime deployments with the ability to quickly rollback if issues occur. The application serves traffic through an Application Load Balancer. Which deployment policy should be used?',
'{"A": "Immutable deployment - creates new instances with the new version before terminating old ones", "B": "All at once - deploys to all instances simultaneously", "C": "Rolling - updates instances in batches", "D": "Rolling with additional batch - launches extra instances before updating"}'::jsonb,
'A',
'Immutable deployments provide the safest deployment method with zero downtime. Elastic Beanstalk launches a full set of new instances with the new version in a separate Auto Scaling group. Health checks verify the new version, and only after passing does Elastic Beanstalk move the instances to the original ASG and terminate old instances. If issues occur, rollback is instant by terminating the new instances. This maintains full capacity during deployment and provides the fastest rollback.',
'Deployment',
ARRAY['Elastic Beanstalk', 'Deployment Strategies', 'Zero Downtime', 'High Availability'],
'medium',
'generated'),

('DEP_NEW_003', 'A development team uses AWS SAM to deploy serverless applications. They need to test Lambda functions locally before deployment. What is the correct approach?',
'{"A": "Use sam local invoke to test functions locally with Docker", "B": "Deploy to a separate test AWS account for each test", "C": "Use Lambda test events in the AWS Console", "D": "Mock all AWS service calls in unit tests without using SAM"}'::jsonb,
'A',
'AWS SAM CLI provides sam local invoke and sam local start-api commands that run Lambda functions locally using Docker containers that simulate the Lambda execution environment. This allows you to test functions with event data before deploying to AWS. You can also use sam local start-lambda to spin up a local endpoint that emulates the Lambda service for integration testing.',
'Deployment',
ARRAY['AWS SAM', 'Lambda', 'Local Testing', 'Development Tools'],
'easy',
'generated'),

-- Optimization Domain Questions
('OPT_NEW_001', 'A Lambda function processes S3 events and writes data to DynamoDB. The function is timing out during peak hours when processing large files. What is the MOST effective optimization?',
'{"A": "Increase Lambda timeout and memory allocation to improve processing speed", "B": "Enable S3 Transfer Acceleration for faster uploads", "C": "Use S3 Select to filter data before Lambda processes it, reducing the amount of data transferred", "D": "Switch to Fargate for longer-running processes"}'::jsonb,
'C',
'S3 Select allows you to retrieve only a subset of data from an object using SQL expressions. This is performed on the S3 side before data is transferred to Lambda, dramatically reducing the amount of data Lambda needs to process, network transfer times, and processing time. This is more cost-effective than simply increasing Lambda resources, though you may need to increase timeout as well. For very large files that require >15 minutes to process, Step Functions coordinating multiple Lambda invocations or Fargate would be appropriate.',
'Optimization',
ARRAY['Lambda', 'S3', 'S3 Select', 'Performance', 'Cost Optimization'],
'medium',
'generated'),

('OPT_NEW_002', 'An API Gateway REST API experiences high latency during peak hours. CloudWatch metrics show Lambda functions execute quickly, but overall request duration is high. What should be investigated first?',
'{"A": "Enable API Gateway caching to reduce backend calls for repeated requests", "B": "Increase Lambda concurrency limits", "C": "Switch from REST API to HTTP API for lower latency", "D": "Add CloudFront in front of API Gateway"}'::jsonb,
'A',
'If Lambda execution time is fast but overall API Gateway request duration is high, the issue is likely repeated calls to backend services. Enabling API Gateway caching stores responses at the API Gateway level for a specified TTL. This eliminates backend calls for cache hits, dramatically reducing latency and cost for frequently accessed data. Cache can be configured per stage and per method. Monitor cache hit/miss rates to optimize cache TTL and size.',
'Optimization',
ARRAY['API Gateway', 'Caching', 'Performance', 'Latency'],
'medium',
'generated'),

('OPT_NEW_003', 'A Lambda function makes multiple sequential AWS SDK calls to different services (S3, DynamoDB, SNS). The function duration is longer than expected. What optimization technique would provide the MOST improvement?',
'{"A": "Implement parallel/concurrent execution of independent AWS SDK calls using async/await or Promise.all()", "B": "Increase Lambda memory allocation to get more CPU", "C": "Use Step Functions to orchestrate the service calls", "D": "Combine all operations into a single AWS service call"}'::jsonb,
'A',
'If AWS SDK calls are independent (not dependent on each other''s results), executing them in parallel rather than sequentially can significantly reduce total execution time. In Node.js, use Promise.all() to execute multiple SDK calls concurrently. In Python, use asyncio with aioboto3 or concurrent.futures. This is typically the quickest win for improving Lambda performance when multiple independent I/O operations are involved. Increasing memory also helps by providing more CPU, but parallelization addresses the root cause of sequential waiting.',
'Optimization',
ARRAY['Lambda', 'Performance', 'Async Programming', 'AWS SDK', 'Best Practices'],
'hard',
'generated'),

('OPT_NEW_004', 'A company wants to reduce costs for their Lambda functions that run scheduled jobs every hour but only take 2 minutes to execute. What is the BEST cost optimization strategy?',
'{"A": "Use EventBridge Scheduler with Lambda, and optimize Lambda memory allocation to match actual needs", "B": "Migrate to EC2 Spot Instances running continuously", "C": "Use Step Functions to orchestrate Lambda executions", "D": "Switch to Fargate with scheduled ECS tasks"}'::jsonb,
'A',
'Lambda pricing is based on execution time and memory allocation. For scheduled jobs: 1) EventBridge Scheduler is free and provides cron-like scheduling, 2) Optimize Lambda memory allocation using AWS Lambda Power Tuning or testing to find the sweet spot between execution time and cost (higher memory = more CPU = faster execution but higher per-ms cost), and 3) Ensure functions are properly optimized to minimize execution time. For 2-minute jobs running hourly, Lambda is more cost-effective than always-running compute options.',
'Optimization',
ARRAY['Lambda', 'Cost Optimization', 'EventBridge', 'Scheduling'],
'medium',
'generated');

COMMIT;

-- Show summary
SELECT
    'Total questions after additions' as description,
    COUNT(*) as count
FROM questions;

SELECT
    domain,
    COUNT(*) as count
FROM questions
GROUP BY domain
ORDER BY domain;
