[SET 3] Domain 1: Development with AWS Services

Lesson Notes

1. A video processing service needs to transcode uploaded videos into multiple formats and resolutions. The processing can take 10-30 minutes per video and must handle concurrent uploads. What is the MOST scalable architecture?

A. Use API Gateway with Lambda for synchronous video processing.

B. Use S3 event notifications to trigger Step Functions that orchestrate AWS Elemental MediaConvert jobs.

C. Use SQS queues with EC2 instances running FFmpeg for video processing.

D. Use CloudFront with Lambda@Edge for real-time video transcoding.

Answer

Correct Answer: B

✔ B is correct: Step Functions can orchestrate complex video processing workflows with MediaConvert, handle variable processing times, and manage concurrent jobs efficiently. S3 event notifications automatically trigger the workflow when videos are uploaded.

✖ A: Synchronous processing would timeout for video transcoding and doesn't scale well for concurrent uploads.

✖ C: EC2 instances with FFmpeg require significant infrastructure management and don't provide the same level of integration as managed services.

✖ D: Lambda@Edge has limitations and isn't suitable for complex video processing workflows.

___

2. A data transformation service processes CSV files and converts them to JSON format. The service must handle files up to 500 MB and provide real-time progress updates. What is the MOST efficient approach?

A. Use Lambda functions with S3 event notifications for file processing.

B. Use AWS Glue with S3 event notifications and Lambda for progress tracking.

C. Use EC2 instances with SQS queues for job distribution.

D. Use API Gateway with Lambda for direct file upload and processing.

Answer

Correct Answer: B

✔ B is correct: AWS Glue is purpose-built for data transformation and can handle large files efficiently. S3 event notifications trigger the Glue job, and Lambda can provide progress tracking through CloudWatch integration.

✖ A: Lambda has memory and timeout limitations that make it unsuitable for 500 MB files.

✖ C: EC2 instances require significant infrastructure management and don't provide the same level of integration.

✖ D: API Gateway has payload size limits and Lambda has execution time constraints.

___

3. A real-time chat application needs to support thousands of concurrent users with message delivery guarantees. The application must handle message persistence and offline message delivery. What architecture should be used?

A. Use API Gateway WebSocket API with DynamoDB for message storage and SQS for offline delivery.

B. Use SQS FIFO queues with Lambda functions for message processing.

C. Use ElastiCache for Redis with pub/sub for real-time messaging.

D. Use EventBridge with Lambda functions for message routing.

Answer

Correct Answer: A

✔ A is correct: API Gateway WebSocket API provides real-time bidirectional communication, DynamoDB handles message persistence, and SQS can manage offline message delivery. This combination provides scalability and reliability.

✖ B: SQS FIFO queues don't provide real-time bidirectional communication needed for chat applications.

✖ C: ElastiCache Redis doesn't provide message persistence and offline delivery capabilities.

✖ D: EventBridge is for event routing, not for real-time bidirectional communication.

___

4. An automated backup system needs to create daily backups of DynamoDB tables and S3 buckets. The system must handle large datasets and provide backup verification. What is the MOST reliable approach?

A. Use AWS Backup service with automated scheduling and verification.

B. Use Lambda functions with CloudWatch Events to trigger backup operations.

C. Use Step Functions to orchestrate backup workflows with manual verification.

D. Use EC2 instances with cron jobs to perform backup operations.

Answer

Correct Answer: A

✔ A is correct: AWS Backup provides centralized backup management with automated scheduling, cross-region backup, and built-in verification. It's specifically designed for AWS service backups and provides comprehensive monitoring.

✖ B: Lambda functions have timeout limitations and don't provide the same level of backup management features.

✖ C: Step Functions would require significant custom development for backup verification.

✖ D: EC2 instances require infrastructure management and don't provide the same level of integration.

___

5. A multi-channel notification system needs to send personalized messages to users through email, SMS, and push notifications.

The system must handle high throughput and provide delivery status tracking. What AWS service combination should be used?

A. Use Amazon SNS with SQS for message queuing and Lambda for personalization.

B. Use Amazon SES for email, SNS for SMS, and Pinpoint for push notifications.

C. Use EventBridge with Lambda functions for message routing and delivery tracking.

D. Use SQS queues with separate Lambda functions for each notification channel.

Answer

Correct Answer: A

✔ A is correct: SNS provides multi-channel messaging capabilities, SQS handles message queuing for high throughput, and Lambda can handle message personalization and delivery status tracking.

✖ B: Using separate services for each channel adds complexity and doesn't provide unified delivery tracking.

✖ C: EventBridge is for event routing, not for multi-channel notification delivery.

✖ D: Separate Lambda functions for each channel increase complexity and don't provide unified management.

___

6. A developer is implementing a log analysis service that processes application logs from multiple sources.

The service needs to extract structured data, detect anomalies, and generate reports. What is the MOST efficient architecture?

A. Use CloudWatch Logs with Lambda functions for log processing and DynamoDB for storage.

B. Use Kinesis Data Streams with Kinesis Data Analytics for real-time log processing.

C. Use S3 with Athena for log storage and analysis with Lambda for data extraction.

D. Use ElastiCache for Redis with Lambda functions for real-time log processing.

Answer

Correct Answer: C

✔ C is correct: S3 provides cost-effective log storage, Athena enables SQL-based log analysis, and Lambda can handle data extraction and transformation. This combination provides scalability and cost-effectiveness for log analysis.

✖ A: CloudWatch Logs with Lambda has limitations for complex log analysis and anomaly detection.

✖ B: Kinesis Data Analytics is more suitable for real-time streaming, not batch log analysis.

✖ D: ElastiCache Redis is not suitable for large-scale log storage and analysis.

___

7. An application needs to support multiple API versions (v1, v2, v3) simultaneously. The API must maintain backward compatibility and allow gradual migration of clients.

What is the MOST maintainable approach?

A. Create separate API Gateway APIs for each version.

B. Use API Gateway with Lambda authorizers to route requests based on version headers.

C. Use Application Load Balancer with different target groups for each version.

D. Use CloudFront with Lambda@Edge for version-based routing.

Answer

Correct Answer: B

✔ B is correct: API Gateway with Lambda authorizers can inspect version headers and route requests to appropriate Lambda functions or backend services. This approach maintains a single API endpoint while supporting multiple versions.

✖ A: Separate APIs increase management overhead and don't provide unified versioning strategy.

✖ C: ALB doesn't provide the same level of API management features as API Gateway.

✖ D: Lambda@Edge adds complexity and latency for simple version routing.

___

8. DataWarehouse Corp is implementing a data warehouse solution that needs to ingest data from multiple sources and provide fast query performance.

The system must handle structured and semi-structured data with automatic scaling. What AWS service combination should be used?

A. Use Amazon Redshift with Kinesis Data Firehose for data ingestion and S3 for storage.

B. Use DynamoDB with Global Secondary Indexes for all data storage and querying.

C. Use RDS with read replicas and SQS for data ingestion.

D. Use ElastiCache for Redis with Lambda functions for data processing.

Answer

Correct Answer: A

✔ A is correct: Redshift is purpose-built for data warehousing with fast query performance, Firehose provides automated data ingestion, and S3 provides cost-effective storage. This combination provides scalability and performance for data warehouse workloads.

✖ B: DynamoDB is not designed for complex analytical queries typical of data warehouses.

✖ C: RDS is not optimized for data warehouse workloads and complex analytical queries.

✖ D: ElastiCache Redis is not suitable for data warehouse storage and analysis.

___

9. A business process automation system needs to handle complex workflows with conditional logic, parallel processing, and error handling. The system must provide workflow monitoring and audit trails.

What AWS service should be used?

A. Use AWS Step Functions with state machine definitions for workflow orchestration.

B. Use SQS queues with Lambda functions for workflow processing.

C. Use EventBridge with Lambda functions for workflow routing.

D. Use DynamoDB with Lambda functions for workflow state management.

Answer

Correct Answer: A

✔ A is correct: Step Functions provides visual workflow design, built-in error handling, parallel processing, and comprehensive monitoring. It's specifically designed for complex business process automation with audit trails.

✖ B: SQS with Lambda requires significant custom development for complex workflow logic and monitoring.

✖ C: EventBridge is for event routing, not for complex workflow orchestration.

✖ D: DynamoDB with Lambda requires custom workflow engine development and doesn't provide built-in monitoring.

___

10. A content delivery system needs to serve static assets (images, videos, documents) with global distribution and caching.

The system must handle high traffic and provide analytics. What is the MOST efficient architecture?

A. Use Amazon CloudFront with S3 as origin and Lambda@Edge for custom logic.

B. Use Application Load Balancer with EC2 instances for content serving.

C. Use API Gateway with Lambda functions for content delivery.

D. Use ElastiCache for Redis with CloudFront for caching.

Answer

Correct Answer: A

✔ A is correct: CloudFront provides global content delivery with edge caching, S3 serves as the origin for static content, and Lambda@Edge enables custom logic at the edge. This combination provides optimal performance and cost-effectiveness.

✖ B: ALB with EC2 instances doesn't provide global distribution and requires infrastructure management.

✖ C: API Gateway with Lambda is not suitable for static content delivery and doesn't provide global caching.

✖ D: ElastiCache Redis doesn't provide global content distribution capabilities.

___

11. A database migration service needs to migrate data from on-premises databases to AWS.

The service must handle large datasets with minimal downtime and provide progress monitoring. What is the MOST reliable approach?

A. Use AWS Database Migration Service (DMS) with replication instances and CloudWatch monitoring.

B. Use Lambda functions with custom migration scripts and SQS for job queuing.

C. Use EC2 instances with database-specific migration tools and S3 for data staging.

D. Use Step Functions to orchestrate custom migration workflows.

Answer

Correct Answer: A

✔ A is correct: AWS DMS is purpose-built for database migration with support for multiple database engines, minimal downtime through continuous replication, and comprehensive monitoring through CloudWatch.

✖ B: Lambda functions have limitations for large-scale database migrations and don't provide the same level of database engine support.

✖ C: EC2 instances require significant infrastructure management and don't provide the same level of integration.

✖ D: Step Functions would require custom development for database-specific migration logic.

___

12. A centralized authentication service needs to support multiple applications with single sign-on (SSO) capabilities. The service must handle user management, role-based access control, and audit logging.

What AWS service combination should be used?

A. Use Amazon Cognito User Pools with Identity Pools for application access and CloudTrail for audit logging.

B. Use AWS IAM with custom Lambda functions for user management and DynamoDB for audit logs.

C. Use API Gateway with Lambda authorizers and DynamoDB for user data storage.

D. Use ElastiCache for Redis with Lambda functions for session management.

Answer

Correct Answer: A

✔ A is correct: Cognito User Pools provides user management and SSO capabilities, Identity Pools grant AWS resource access, and CloudTrail provides comprehensive audit logging. This combination provides a complete authentication solution.

✖ B: IAM is for AWS resource access, not for application-level user authentication and management.

✖ C: API Gateway with Lambda requires significant custom development for authentication features.

✖ D: ElastiCache Redis is not suitable for user management and doesn't provide SSO capabilities.

___

13. An event sourcing system needs to store and replay application events. The system must handle high event throughput and provide event versioning. What is the MOST scalable architecture?

A. Use DynamoDB Streams with Lambda functions for event processing and S3 for event storage.

B. Use Kinesis Data Streams with Lambda functions for event processing and DynamoDB for storage.

C. Use SQS FIFO queues with Lambda functions for event processing and RDS for storage.

D. Use EventBridge with Lambda functions for event routing and S3 for storage.

Answer

Correct Answer: B

✔ B is correct: Kinesis Data Streams provides high-throughput event streaming with ordering capabilities, Lambda handles event processing, and DynamoDB provides scalable event storage with versioning support.

✖ A: DynamoDB Streams are limited to DynamoDB table changes and don't provide the same level of event sourcing capabilities.

✖ C: SQS FIFO queues don't provide the same level of throughput and replay capabilities as Kinesis.

✖ D: EventBridge is for event routing, not for event sourcing and replay functionality.

___

14. A configuration management system needs to store and distribute application configurations across multiple environments. The system must support configuration versioning and secure access.

What AWS service should be used?

A. Use AWS Systems Manager Parameter Store with hierarchical organization and IAM access control.

B. Use DynamoDB with encryption enabled for configuration storage and Lambda for distribution.

C. Use S3 with versioning enabled for configuration files and CloudFront for distribution.

D. Use ElastiCache for Redis with encryption for configuration caching.

Answer

Correct Answer: A

✔ A is correct: Parameter Store provides hierarchical parameter management, encryption, versioning, and IAM-based access control. It's specifically designed for configuration management with secure access.

✖ B: DynamoDB is not designed for configuration management and doesn't provide the same level of integration.

✖ C: S3 with versioning doesn't provide the same level of configuration management features and secure access.

✖ D: ElastiCache Redis is not suitable for persistent configuration storage and doesn't provide versioning.

___

15. A data validation service needs to validate incoming data against business rules and schemas. The service must handle high throughput and provide validation error reporting.

What is the MOST efficient approach?

A. Use API Gateway with Lambda functions for validation and SQS for error handling.

B. Use Kinesis Data Streams with Lambda functions for validation and CloudWatch for error reporting.

C. Use SQS queues with Lambda functions for validation and DynamoDB for error storage.

D. Use EventBridge with Lambda functions for validation and SNS for error notifications.

Answer

Correct Answer: C

✔ C is correct: SQS provides reliable message queuing for high throughput, Lambda handles data validation, and DynamoDB stores validation errors for analysis and reporting.

✖ A: API Gateway with Lambda doesn't provide the same level of throughput as SQS-based processing.

✖ B: Kinesis Data Streams is more suitable for real-time streaming, not batch data validation.

✖ D: EventBridge is for event routing, not for high-throughput data validation.

___

16. A cache invalidation system needs to invalidate cached content across multiple regions when data changes.

The system must handle high-frequency updates and provide invalidation tracking. What is the MOST efficient approach?

A. Use CloudFront invalidation with SNS notifications for tracking and Lambda for automation.

B. Use ElastiCache for Redis with pub/sub for cache invalidation and DynamoDB for tracking.

C. Use API Gateway with Lambda functions for invalidation requests and SQS for queuing.

D. Use EventBridge with Lambda functions for invalidation routing and CloudWatch for monitoring.

Answer

Correct Answer: A

✔ A is correct: CloudFront provides global cache invalidation, SNS notifications track invalidation status, and Lambda can automate invalidation based on data changes. This combination provides efficient global cache management.

✖ B: ElastiCache Redis doesn't provide global cache invalidation capabilities across multiple regions.

✖ C: API Gateway with Lambda doesn't provide the same level of cache invalidation features as CloudFront.

✖ D: EventBridge is for event routing, not for cache invalidation management.

___

17. A rate limiting service needs to enforce different rate limits for different user tiers and API endpoints. The service must handle high traffic and provide rate limit analytics. What is the MOST scalable approach?

A. Use API Gateway usage plans with API keys and CloudWatch for analytics.

B. Use ElastiCache for Redis with Lambda functions for rate limiting and DynamoDB for analytics.

C. Use DynamoDB with TTL for rate limit tracking and Lambda for enforcement.

D. Use SQS with Lambda functions for rate limit checking and CloudWatch for monitoring.

Answer

Correct Answer: A

✔ A is correct: API Gateway usage plans provide built-in rate limiting with API keys, different tiers, and CloudWatch integration for analytics. This is the most scalable and maintainable approach.

✖ B: ElastiCache with Lambda requires custom development and doesn't provide the same level of integration.

✖ C: DynamoDB with TTL requires custom rate limiting logic and doesn't provide the same level of features.

✖ D: SQS with Lambda doesn't provide real-time rate limiting capabilities needed for API protection.

___

18. A data encryption service needs to encrypt sensitive data before storage and provide key rotation capabilities. The service must handle multiple data types and provide audit trails. What AWS service combination should be used?

A. Use AWS KMS for key management, Lambda for encryption/decryption, and CloudTrail for audit logging.

B. Use DynamoDB with encryption at rest and Lambda functions for custom encryption logic.

C. Use S3 with server-side encryption and Lambda@Edge for client-side encryption.

D. Use ElastiCache for Redis with encryption and Lambda for key management.

Answer

Correct Answer: A

✔ A is correct: KMS provides centralized key management with automatic rotation, Lambda handles encryption/decryption operations, and CloudTrail provides comprehensive audit trails for all KMS operations.

✖ B: DynamoDB encryption at rest doesn't provide the same level of key management and rotation capabilities.

✖ C: S3 server-side encryption doesn't provide custom encryption logic for different data types.

✖ D: ElastiCache Redis is not suitable for persistent encrypted data storage.

___

19. A data synchronization service needs to keep data consistent across multiple databases and regions.

The service must handle conflicts and provide synchronization status monitoring. What is the MOST reliable approach?

A. Use DynamoDB Global Tables with conflict resolution and CloudWatch for monitoring.

B. Use RDS with read replicas and Lambda functions for synchronization logic.

C. Use SQS queues with Lambda functions for data synchronization and DynamoDB for status tracking.

D. Use EventBridge with Lambda functions for synchronization events and CloudWatch for monitoring.

Answer

___

20. An API documentation system needs to automatically generate and maintain API documentation from code.

The system must support multiple API versions and provide interactive testing capabilities. What AWS service combination should be used?

A. Use API Gateway with OpenAPI/Swagger integration and Lambda for documentation generation.

B. Use S3 for documentation storage, CloudFront for delivery, and Lambda for generation.

C. Use DynamoDB for documentation storage and API Gateway for documentation serving.

D. Use ElastiCache for Redis with Lambda functions for documentation caching.

Answer

Correct Answer: A

✔ A is correct: API Gateway supports OpenAPI/Swagger specifications for automatic documentation generation, and Lambda can handle custom documentation logic and interactive testing capabilities.

✖ B: S3 with CloudFront doesn't provide the same level of API documentation integration and interactive testing.

✖ C: DynamoDB is not designed for API documentation storage and serving.

✖ D: ElastiCache Redis is not suitable for API documentation storage and doesn't provide interactive testing.

___

21. A data archiving system needs to automatically move old data to cost-effective storage and provide data retrieval capabilities.

The system must handle large datasets and provide archive lifecycle management. What is the MOST cost-effective approach?

A. Use S3 lifecycle policies with S3 Glacier for archiving and Lambda for retrieval automation.

B. Use DynamoDB with TTL and S3 for archive storage with custom retrieval logic.

C. Use RDS with automated backups and S3 for archive storage.

D. Use ElastiCache for Redis with Lambda functions for archive management.

Answer

Correct Answer: A

✔ A is correct: S3 lifecycle policies provide automated data movement to cost-effective Glacier storage, and Lambda can handle archive retrieval automation. This combination provides the most cost-effective archiving solution.

✖ B: DynamoDB TTL doesn't provide the same level of cost-effective archiving as S3 Glacier.

✖ C: RDS automated backups don't provide the same level of archive lifecycle management.

✖ D: ElastiCache Redis is not suitable for data archiving and doesn't provide cost-effective storage.[SET 2] Domain 1: Development with AWS Services

Lesson Notes

1. CloudMetrics Inc is building a monitoring application that needs to collect custom metrics from multiple EC2 instances and store them for historical analysis.

The application must handle high-frequency data collection (up to 1000 metrics per second) and provide real-time dashboards. What is the MOST scalable architecture?

A. Use CloudWatch PutMetricData API directly from each EC2 instance.

B. Use CloudWatch Agent on EC2 instances with CloudWatch Logs for metric collection.

C. Use Kinesis Data Streams to buffer metrics, then Lambda to process and send to CloudWatch.

D. Use SQS queues to buffer metrics, then EC2 workers to process and send to CloudWatch.

Answer

Correct Answer: A

✔ A is correct: CloudWatch PutMetricData API is designed for high-frequency metric collection and can handle up to 150 transactions per second per metric. It provides built-in aggregation and is the most direct and scalable approach for custom metrics.

✖ B: CloudWatch Agent is for system metrics, not custom application metrics, and Logs are not designed for high-frequency metric collection.

✖ C: Kinesis adds unnecessary complexity and cost for simple metric collection when CloudWatch API can handle the load directly.

✖ D: SQS with EC2 workers adds infrastructure complexity and cost when CloudWatch API is sufficient.

___

2. DataSync Corp is implementing a data synchronization service that needs to copy large datasets between S3 buckets in different regions. The service must handle datasets up to 10 TB and provide progress tracking.

What is the MOST efficient approach?

A. Use AWS DataSync service with S3 as source and destination.

B. Use Lambda functions with S3 SDK to copy objects between buckets.

C. Use EC2 instances with AWS CLI to perform S3-to-S3 transfers.

D. Use AWS Transfer for SFTP to handle the data transfers.

Answer

Correct Answer: A

✔ A is correct: AWS DataSync is purpose-built for large-scale data transfers between S3 buckets. It provides automatic parallelization, built-in progress tracking, and optimized network utilization for cross-region transfers.

✖ B: Lambda has memory and timeout limitations that make it unsuitable for 10 TB datasets.

✖ C: EC2 instances would require manual orchestration and don't provide the same level of optimization as DataSync.

✖ D: Transfer for SFTP is for file transfer protocols, not for S3-to-S3 transfers.

___

3. EventProcessor is building a real-time event processing system that needs to handle events from multiple sources (IoT devices, web applications, mobile apps).

The system must ensure exactly-once processing and provide event ordering within each source. What architecture should be used?

A. Use SQS Standard queues with Lambda functions for processing.

B. Use SQS FIFO queues with Lambda functions and message group IDs.

C. Use Kinesis Data Streams with Lambda functions for processing.

D. Use EventBridge with Lambda functions for event routing and processing.

Answer

Correct Answer: B

✔ B is correct: SQS FIFO queues provide exactly-once processing and message ordering within message groups. Using the source ID as the message group ID ensures events from each source are processed in order.

✖ A: Standard queues don't guarantee exactly-once processing or message ordering.

✖ C: Kinesis provides ordering within partitions but doesn't guarantee exactly-once processing.

✖ D: EventBridge doesn't provide exactly-once processing guarantees.

___

4. CacheManager is implementing a distributed caching solution for their web application. The cache needs to support complex data structures (lists, sets, sorted sets) and provide automatic failover.

Which AWS service is MOST appropriate?

A. Use Amazon ElastiCache for Redis with Multi-AZ deployment.

B. Use Amazon ElastiCache for Memcached with Auto Discovery.

C. Use DynamoDB with DAX for caching frequently accessed data.

D. Use CloudFront with custom cache behaviors for application data.

Answer

Correct Answer: A

✔ A is correct: ElastiCache for Redis supports complex data structures (lists, sets, sorted sets) and provides Multi-AZ deployment for automatic failover. It's specifically designed for distributed caching scenarios.

✖ B: Memcached doesn't support complex data structures like sorted sets and lists.

✖ C: DAX is for DynamoDB acceleration, not for general-purpose caching with complex data structures.

✖ D: CloudFront is for content delivery, not for application-level caching with complex data structures.

___

5. FileProcessor needs to implement a system that processes uploaded files and generates multiple output formats. The processing time varies significantly based on file size and complexity.

Users need to be notified when processing is complete. What is the MOST user-friendly architecture?

A. Use API Gateway with Lambda for synchronous processing and SNS for notifications.

B. Use S3 event notifications to trigger Step Functions, with SNS for completion notifications.

C. Use API Gateway with Lambda for file upload, SQS for processing queue, and WebSocket for real-time updates.

D. Use CloudFront with Lambda@Edge for processing and SNS for notifications.

Answer

Correct Answer: B

✔ B is correct: Step Functions can orchestrate complex file processing workflows with multiple steps, handle variable processing times, and integrate with SNS for notifications. S3 event notifications automatically trigger the workflow.

✖ A: Synchronous processing would timeout for large files and provide poor user experience.

✖ C: WebSocket adds complexity for a simple notification requirement.

✖ D: Lambda@Edge has limitations and isn't suitable for complex file processing workflows.

___

6. APIGateway Corp is building a REST API that needs to support multiple authentication methods (API keys, JWT tokens, OAuth) and provide different rate limits for different user tiers. What is the MOST maintainable approach?

A. Implement authentication logic in each Lambda function backing the API endpoints.

B. Use API Gateway Lambda authorizers with usage plans and API keys.

C. Use AWS WAF with custom rules for authentication and rate limiting.

D. Use Application Load Balancer with Lambda functions for authentication.

Answer

Correct Answer: B

✔ B is correct: API Gateway Lambda authorizers can handle multiple authentication methods and return different IAM policies. Usage plans with API keys provide built-in rate limiting capabilities for different user tiers.

✖ A: Implementing authentication in each function violates DRY principle and increases maintenance overhead.

✖ C: WAF is for web application firewall rules, not for API authentication and rate limiting.

✖ D: ALB doesn't provide the same level of API management features as API Gateway.

___

7. DatabaseOptimizer is working with a DynamoDB table that stores user profiles. The application frequently queries users by email address and by registration date range. What is the MOST efficient table design?

A. Use email as the partition key and registration date as the sort key.

B. Use user ID as the partition key and create a Global Secondary Index on email.

C. Use email as the partition key and create a Global Secondary Index on registration date.

D. Use user ID as the partition key and create two Global Secondary Indexes - one on email and one on registration date.

Answer

Correct Answer: D

✔ D is correct: Using user ID as the partition key provides even distribution, while separate GSIs on email and registration date allow efficient queries for both access patterns without affecting the main table's performance.

✖ A: Using email as partition key could lead to hot partitions if many users have similar email domains.

✖ B: A single GSI on email doesn't support efficient date range queries.

✖ C: A single GSI on registration date doesn't support efficient email lookups.

___

8. MessageBroker is implementing a publish-subscribe system that needs to support message filtering, dead letter queues, and message retention policies.

The system must handle high throughput and provide message ordering within topics. What AWS service should be used?

A. Use Amazon SNS with SQS subscriptions for message filtering and DLQ support.

B. Use Amazon MQ with ActiveMQ for full message broker capabilities.

C. Use SQS FIFO queues with message group IDs for ordering and DLQ support.

D. Use EventBridge with SQS targets for event routing and processing.

Answer

Correct Answer: A

✔ A is correct: SNS with SQS subscriptions provides pub/sub messaging with message filtering, dead letter queues, and retention policies. SQS FIFO subscriptions can provide message ordering within topics.

✖ B: Amazon MQ adds unnecessary complexity and cost for a simple pub/sub requirement.

✖ C: SQS FIFO alone doesn't provide pub/sub capabilities or message filtering.

✖ D: EventBridge is for event routing, not for general-purpose pub/sub messaging.

___

9. ImageResizer is building a service that processes user-uploaded images and creates multiple thumbnail sizes. The service must handle concurrent uploads and provide progress updates. What is the MOST scalable architecture?

A. Use API Gateway with Lambda for synchronous image processing.

B. Use S3 event notifications to trigger Lambda functions for each thumbnail size.

C. Use S3 event notifications to trigger Step Functions that orchestrate multiple Lambda functions.

D. Use CloudFront with Lambda@Edge for real-time image processing.

Answer

Correct Answer: C

✔ C is correct: Step Functions can orchestrate multiple Lambda functions to create different thumbnail sizes in parallel. This approach handles concurrent uploads efficiently and can provide progress tracking through the workflow.

✖ A: Synchronous processing would timeout for large images and doesn't scale well for concurrent uploads.

✖ B: Multiple S3 event notifications for the same object can cause race conditions and don't provide progress tracking.

✖ D: Lambda@Edge has limitations and isn't suitable for complex image processing workflows.

___

10. DataAnalytics Corp is building a real-time analytics platform that needs to process streaming data from multiple sources and provide interactive dashboards.

The system must support complex aggregations and time-series analysis. What architecture provides the BEST performance?

A. Use Kinesis Data Streams with Lambda functions for processing and CloudWatch for dashboards.

B. Use Kinesis Data Streams with Kinesis Data Analytics for processing and QuickSight for dashboards.

C. Use SQS queues with Lambda functions for processing and DynamoDB for storage.

D. Use EventBridge with Lambda functions for processing and RDS for storage.

Answer

Correct Answer: B

✔ B is correct: Kinesis Data Analytics is purpose-built for real-time stream processing with SQL-like queries for complex aggregations. QuickSight provides interactive dashboards with real-time data connectivity.

✖ A: Lambda functions are not optimized for complex stream processing and aggregations.

✖ C: SQS with Lambda doesn't provide the same level of stream processing capabilities as Kinesis Data Analytics.

✖ D: EventBridge is for event routing, not for complex stream processing and analytics.

___

11. SecurityScanner is implementing a code scanning service that analyzes uploaded source code for security vulnerabilities. The scanning process can take several minutes and must be secure.

What is the MOST secure and scalable approach?

A. Use API Gateway with Lambda for synchronous code scanning.

B. Use S3 for code storage, SQS for job queuing, and EC2 instances for scanning.

C. Use S3 for code storage, Step Functions for orchestration, and Lambda for scanning.

D. Use CloudFront with Lambda@Edge for real-time code analysis.

Answer

Correct Answer: B

✔ B is correct: EC2 instances provide the compute power needed for code scanning, while SQS handles job queuing and S3 provides secure storage. This approach can handle variable processing times and provides isolation for security scanning.

✖ A: Lambda has timeout limitations and memory constraints that make it unsuitable for complex code scanning.

✖ C: Lambda functions are not suitable for resource-intensive code scanning tasks.

✖ D: Lambda@Edge has limitations and isn't designed for complex code analysis.

___

12. NotificationService is building a multi-channel notification system that supports email, SMS, and push notifications. The system must handle delivery failures and provide delivery status tracking.

What AWS service combination should be used?

A. Use SNS for message routing and SES for email delivery with SQS for failure handling.

B. Use SQS queues for each notification type with Lambda functions for delivery.

C. Use EventBridge for event routing with Lambda functions for multi-channel delivery.

D. Use API Gateway with Lambda for notification processing and SNS for delivery.

Answer

Correct Answer: A

✔ A is correct: SNS provides pub/sub messaging with native support for multiple protocols. SES handles email delivery with built-in failure handling, while SQS can be used for dead letter queues to handle delivery failures.

✖ B: SQS doesn't natively support multiple notification protocols like SMS and push notifications.

✖ C: EventBridge is for application integration, not for multi-channel notification delivery.

✖ D: API Gateway adds unnecessary complexity for a simple notification requirement.

___

13. DataWarehouse Corp is building a data warehouse that needs to store and analyze large volumes of structured and semi-structured data.

The system must support complex SQL queries and provide fast query performance. What AWS service is MOST appropriate?

A. Use Amazon Redshift for data warehousing with S3 for data storage.

B. Use Amazon RDS with read replicas for scaling and performance.

C. Use DynamoDB with Global Secondary Indexes for flexible querying.

D. Use Amazon Aurora with serverless scaling for cost optimization.

Answer

Correct Answer: A

✔ A is correct: Amazon Redshift is purpose-built for data warehousing with columnar storage, parallel processing, and optimized query performance. It supports complex SQL queries and integrates well with S3 for data storage.

✖ B: RDS is for transactional databases, not for data warehousing workloads.

✖ C: DynamoDB is a NoSQL database and doesn't support complex SQL queries.

✖ D: Aurora is for transactional workloads, not for data warehousing with complex analytics.

___

14. WorkflowEngine is implementing a business process automation system that needs to handle complex workflows with conditional branching, error handling, and human approval steps. What AWS service is MOST suitable?

A. Use AWS Step Functions with Lambda functions for workflow orchestration.

B. Use SQS queues with Lambda functions for workflow processing.

C. Use EventBridge with Lambda functions for event-driven workflows.

D. Use API Gateway with Lambda for workflow management.

Answer

Correct Answer: A

✔ A is correct: Step Functions is purpose-built for workflow orchestration with built-in support for conditional branching, error handling, retry logic, and human approval steps through task tokens.

✖ B: SQS with Lambda requires custom implementation for workflow logic and doesn't provide built-in error handling or human approval capabilities.

✖ C: EventBridge is for event routing, not for complex workflow orchestration.

✖ D: API Gateway is for API management, not for workflow orchestration.

___

15. ContentDelivery is building a global content delivery system that needs to serve static assets (images, videos, documents) with low latency worldwide.

The system must support custom domain names and SSL certificates. What AWS service should be used?

A. Use CloudFront with S3 origin for global content delivery.

B. Use Application Load Balancer with S3 backend for content serving.

C. Use API Gateway with Lambda for content delivery and caching.

D. Use Route 53 with S3 for global content distribution.

Answer

Correct Answer: A

✔ A is correct: CloudFront is a global CDN that provides low-latency content delivery worldwide. It supports custom domain names, SSL certificates, and integrates seamlessly with S3 as an origin.

✖ B: ALB doesn't provide global content delivery capabilities like CloudFront.

✖ C: API Gateway with Lambda is not suitable for serving static content efficiently.

✖ D: Route 53 is for DNS routing, not for content delivery and caching.

___

16. BackupService is implementing an automated backup system for EC2 instances and RDS databases. The system must support different retention policies and provide backup verification. What is the MOST reliable approach?

A. Use AWS Backup service for centralized backup management.

B. Use Lambda functions with AWS SDK to create and manage backups.

C. Use CloudWatch Events to trigger backup scripts on EC2 instances.

D. Use S3 lifecycle policies with custom backup scripts.

Answer

Correct Answer: A

✔ A is correct: AWS Backup provides centralized backup management for multiple AWS services including EC2 and RDS. It supports different retention policies, backup verification, and automated scheduling.

✖ B: Custom Lambda functions require significant development effort and don't provide the same level of integration as AWS Backup.

✖ C: CloudWatch Events with custom scripts is error-prone and doesn't provide centralized management.

✖ D: S3 lifecycle policies are for object lifecycle management, not for EC2 and RDS backups.

___

17. LogAggregator is building a centralized logging system that needs to collect logs from multiple AWS services and on-premises systems. The system must support log search, analysis, and alerting.

What architecture provides the BEST functionality?

A. Use CloudWatch Logs with CloudWatch Insights for log analysis.

B. Use Amazon OpenSearch Service with Logstash for log collection and analysis.

C. Use S3 with Athena for log storage and querying.

D. Use Kinesis Data Firehose with Lambda for log processing and storage.

Answer

Correct Answer: B

✔ B is correct: OpenSearch Service provides powerful log search and analysis capabilities with Kibana dashboards. Logstash can collect logs from multiple sources and send them to OpenSearch for centralized analysis.

✖ A: CloudWatch Logs is limited to AWS services and doesn't support on-premises log collection.

✖ C: S3 with Athena is for data lake analytics, not for real-time log search and analysis.

✖ D: Kinesis Data Firehose is for data delivery, not for log search and analysis.

___

18. ConfigurationManager is implementing a configuration management system that needs to store application configurations, secrets, and feature flags.

The system must support versioning, encryption, and access control. What AWS service combination should be used?

A. Use AWS Systems Manager Parameter Store for configurations and AWS Secrets Manager for secrets.

B. Use DynamoDB for configuration storage with encryption enabled.

C. Use S3 for configuration files with versioning and encryption.

D. Use RDS for configuration storage with encryption at rest.

Answer

Correct Answer: A

✔ A is correct: Parameter Store is designed for configuration management with versioning and access control. Secrets Manager is purpose-built for secret storage with automatic rotation and encryption.

✖ B: DynamoDB is not designed for configuration management and doesn't provide the same level of features as Parameter Store.

✖ C: S3 requires custom implementation for configuration management and doesn't provide built-in access control features.

✖ D: RDS is for transactional data, not for configuration management.

___

19. DataPipeline is building an ETL pipeline that needs to process data from multiple sources, transform it, and load it into a data warehouse.

The pipeline must support scheduling, error handling, and data quality checks. What AWS service is MOST appropriate?

A. Use AWS Glue for ETL processing with scheduling and data quality features.

B. Use Lambda functions with EventBridge for scheduling and SQS for error handling.

C. Use Step Functions with Lambda for workflow orchestration and error handling.

D. Use Kinesis Data Analytics for real-time ETL processing.

Answer

Correct Answer: A

✔ A is correct: AWS Glue is purpose-built for ETL processing with built-in scheduling, data quality checks, and error handling. It provides serverless ETL capabilities with automatic scaling.

✖ B: Lambda functions require custom implementation for ETL logic and don't provide built-in data quality features.

✖ C: Step Functions is for workflow orchestration, not for ETL processing with data quality checks.

✖ D: Kinesis Data Analytics is for real-time stream processing, not for batch ETL workflows.

___

20. APIVersioning is implementing versioning for their REST API that supports multiple client versions. The API must maintain backward compatibility while allowing new features. What is the MOST maintainable approach?

A. Use API Gateway with multiple APIs for different versions.

B. Use API Gateway with Lambda authorizers to handle version routing.

C. Use Application Load Balancer with different target groups for each version.

D. Use CloudFront with Lambda@Edge for version-based routing.

Answer

Correct Answer: A

✔ A is correct: Using separate APIs for different versions provides clear separation, allows independent deployment and scaling, and maintains backward compatibility without code complexity.

✖ B: Lambda authorizers add complexity and don't provide the same level of API management as separate APIs.

✖ C: ALB doesn't provide the same level of API management features as API Gateway.

✖ D: Lambda@Edge is for edge computing, not for API versioning management.

___

21. MonitoringDashboard is building a real-time monitoring dashboard that displays metrics from multiple AWS services and custom applications.

The dashboard must support custom widgets and provide alerting capabilities. What AWS service should be used?

A. Use CloudWatch Dashboards with custom widgets and CloudWatch Alarms.

B. Use Amazon QuickSight for interactive dashboards with real-time data.

C. Use Grafana with CloudWatch data sources for custom dashboards.

D. Use API Gateway with Lambda for custom dashboard APIs.

Answer

Correct Answer: A

✔ A is correct: CloudWatch Dashboards provide real-time monitoring with custom widgets and integrate seamlessly with CloudWatch Alarms for alerting. It supports metrics from multiple AWS services and custom applications.

✖ B: QuickSight is for business intelligence and analytics, not for real-time operational monitoring.

✖ C: Grafana requires additional infrastructure and doesn't provide the same level of AWS service integration.

✖ D: API Gateway with Lambda would require significant development effort for dashboard functionality.
[SET 1] Domain 1: Development with AWS Service

Lesson Notes

1. GameTech Studios is building a mobile gaming platform that processes user-uploaded profile pictures. Their Lambda function occasionally fails when processing large images that exceed the 15-minute timeout limit.

What is the BEST approach to handle this scenario?

A. Increase the Lambda function timeout to the maximum of 15 minutes and add more memory.

B. Use S3 Event Notifications to trigger an SQS queue, then have the Lambda function poll the queue with a longer visibility timeout.

C. Implement AWS Step Functions to orchestrate multiple Lambda functions, breaking the processing into smaller tasks.

D. Use EC2 instances with Auto Scaling instead of Lambda for image processing.

Answer

___

2. FinFlow Bank is creating a REST API using Amazon API Gateway that needs to handle both authenticated customers and unauthenticated visitors.

Authenticated customers should have access to account details and higher rate limits. What is the MOST efficient way to implement this requirement?

A. Create two separate API Gateway APIs, one for authenticated and one for unauthenticated users.

B. Use API Gateway usage plans with API keys for rate limiting and Lambda authorizers for authentication.

C. Implement all authentication logic within each Lambda function backing the API endpoints.

D. Use AWS WAF to control access based on IP addresses.

Answer

___

3. SportScore Inc. needs to implement a real-time leaderboard for their mobile sports betting application.

The leaderboard should update instantly when users place bets and must handle millions of concurrent users during major sporting events. Which AWS service combination would be MOST suitable?

A. Amazon RDS with read replicas and Amazon CloudFront for caching.

B. Amazon DynamoDB with Global Secondary Indexes and DynamoDB Streams.

C. Amazon ElastiCache for Redis with sorted sets and Amazon API Gateway.

D. Amazon Aurora Serverless with AWS AppSync subscriptions.

Answer

___

4. CloudCart, an e-commerce platform, is implementing a microservices architecture where their Order Service needs to call their Inventory Service.

The Inventory Service occasionally experiences high latency during peak shopping periods. What pattern should the developer implement to ensure the Order Service remains resilient?

A. Implement exponential backoff with jitter and circuit breaker pattern.

B. Use synchronous calls with increased timeout values.

C. Deploy multiple instances of the Inventory Service behind a load balancer.

D. Cache all responses from the Inventory Service indefinitely.

Answer

___

5. EduTech Solutions is building a learning management system that needs to store user session data. The application runs on multiple EC2 instances behind an Application Load Balancer.

Sessions must persist even if an instance fails during a student's online exam. What is the BEST solution for session management?

A. Enable sticky sessions on the Application Load Balancer.

B. Store session data in Amazon ElastiCache.

C. Use local instance storage with EBS snapshots.

D. Store session data in Amazon S3.

Answer

Correct Answer: B

✔ B is correct: ElastiCache provides a fast, managed in-memory data store perfect for session management. It's accessible from all EC2 instances and provides the performance needed for session operations.

✖ A: Sticky sessions don't provide failover capability; if an instance fails, the session data is lost.

✖ C: Local storage isn't shared across instances and EBS snapshots aren't suitable for real-time session management.

✖ D: S3 has higher latency and isn't optimized for the frequent read/write operations typical of session management.

___

6. HealthCare Connect needs to process medical records from an SQS queue using Lambda functions. The messages contain patient data updates that must be processed in the exact chronological order they were received.

How should the developer configure this setup?

A. Use a standard SQS queue with Lambda reserved concurrency set to 1.

B. Use a FIFO SQS queue with Lambda reserved concurrency set to 1.

C. Use a standard SQS queue with message group IDs.

D. Use multiple SQS queues, one for each type of medical record.

Answer

Correct Answer: B

✔ B is correct: FIFO queues guarantee message ordering, and setting Lambda reserved concurrency to 1 ensures only one function executes at a time, maintaining the processing order.

✖ A: Standard queues don't guarantee message ordering, even with concurrency set to 1.

✖ C: Message group IDs are a feature of FIFO queues, not standard queues.

✖ D: Multiple queues would complicate the architecture and wouldn't guarantee cross-queue ordering.

___

7. MediaStream Corp is implementing a feature that allows content creators to upload large video files (up to 5 GB) to S3. The application needs to provide progress updates to the user interface during upload. What is the MOST efficient approach?

A. Use S3 Transfer Acceleration with single PUT operations.

B. Implement multipart upload with presigned URLs and client-side progress tracking.

C. Upload to EC2 first, then copy to S3 using AWS CLI.

D. Use API Gateway with Lambda to stream the upload to S3.

Answer

Correct Answer: B

✔ B is correct: Multipart upload is designed for large files, allows parallel uploads, provides better error recovery, and enables progress tracking. Presigned URLs allow direct client-to-S3 uploads without proxying through your application.

✖ A: Single PUT operations are limited to 5 GB but don't provide progress tracking capabilities and are less reliable for large files.

✖ C: This adds unnecessary complexity, latency, and potential failure points.

✖ D: API Gateway has payload size limits (10 MB) and Lambda has execution time limits, making this approach unsuitable.

___

8. AlertSystem Inc is building a notification system that needs to send messages to multiple subscribers through different channels (SMS, email, mobile push).

Some messages are critical security alerts and must be delivered immediately, while others can be batched. What AWS service architecture should be used?

A. Amazon SNS with multiple topics and subscription filters.

B. Amazon SQS with multiple queues for different priority levels.

C. Amazon EventBridge with rules routing to different targets.

D. AWS Step Functions orchestrating multiple Lambda functions.

Answer

Correct Answer: A

✔ A is correct: SNS is designed for pub/sub messaging and natively supports multiple protocols (SMS, email, push notifications). Topics can be used to separate critical and batch messages, while subscription filters enable fine-grained routing.

✖ B: SQS is for point-to-point messaging and doesn't natively support multiple protocols like SMS and email.

✖ C: EventBridge is better suited for application integration and event-driven architectures, not for multi-channel notifications.

✖ D: Step Functions would add unnecessary complexity for a straightforward pub/sub scenario.

___

9. RetailSearch needs to implement a search feature for their product catalog containing millions of items. The search must support full-text search, faceted search by category/brand/price, and autocomplete functionality.

Which AWS service is MOST appropriate?

A. Amazon DynamoDB with Global Secondary Indexes.

B. Amazon RDS with full-text search indexes.

C. Amazon OpenSearch Service (formerly Elasticsearch).

D. Amazon CloudSearch.

Answer

___

10. WeatherApp Corp is creating a Lambda function that needs to access a third-party weather API requiring an API key. What is the MOST secure way to store and retrieve this API key?

A. Hard-code the API key in the Lambda function code.

B. Store the API key as a Lambda environment variable.

C. Store the API key in AWS Systems Manager Parameter Store as a SecureString.

D. Store the API key in a DynamoDB table with encryption enabled.

Answer

Correct Answer: C

✔ C is correct: Parameter Store with SecureString provides encryption at rest using AWS KMS, access control through IAM, and audit trails through CloudTrail. It's designed specifically for storing configuration data and secrets.

✖ A: Hard-coding secrets is a security anti-pattern and makes rotation difficult.

✖ B: While environment variables can be encrypted, they're visible in the Lambda console and don't provide the same level of security and audit capabilities.

✖ D: DynamoDB isn't designed for secret storage and adds unnecessary complexity.

___

11. IoT Analytics is building a data processing pipeline that reads from a Kinesis Data Stream. The application needs to process sensor records in order within each device ID and must handle failures gracefully.

What is the correct approach?

A. Use Kinesis Client Library (KCL) with checkpoint management.

B. Use Lambda with Kinesis triggers and DLQ configuration.

C. Poll Kinesis directly using the AWS SDK with manual offset management.

D. Use Kinesis Data Firehose to ensure ordered processing.

Answer

Correct Answer: A

✔ A is correct: KCL handles complex tasks like load balancing across multiple instances, checkpointing for fault tolerance, and ensures ordered processing within partition keys. It's the recommended approach for complex stream processing.

✖ B: Lambda with Kinesis triggers doesn't guarantee ordered processing across failures and retries.

✖ C: Manual polling and offset management is error-prone and doesn't provide the built-in features of KCL.

✖ D: Firehose is for data delivery, not for ordered stream processing with custom logic.

___

12. LegalDocs Inc needs to implement a feature where clients can download their legal documents as a ZIP file containing multiple S3 objects. The ZIP file should be generated on-demand. What is the MOST cost-effective solution?

A. Pre-generate ZIP files for all clients and store them in S3.

B. Use Lambda to read S3 objects, create ZIP in memory, and return via API Gateway.

C. Use EC2 with Auto Scaling to generate ZIP files on demand.

D. Use Lambda to generate presigned URLs for S3 objects and let the client create the ZIP.

Answer

Correct Answer: B

✔ B is correct: Lambda can efficiently generate ZIP files on-demand, reading from S3 and streaming the response through API Gateway. This serverless approach minimizes costs as you only pay for actual usage.

✖ A: Pre-generating files wastes storage and may create outdated archives.

✖ C: EC2 instances would be overkill and more expensive for sporadic ZIP generation.

✖ D: While efficient, this pushes complexity to the client and may not be feasible for all client types.

___

13. PaymentGateway is implementing a webhook endpoint that receives notifications from an external payment processor.

The webhook must respond within 3 seconds, but the payment processing takes up to 30 seconds. How should this be architected?

A. Increase the API Gateway timeout to 30 seconds.

B. Use Lambda with asynchronous invocation.

C. Receive the webhook with Lambda, send to SQS, and return immediately.

D. Use EC2 with a load balancer instead of Lambda.

Answer

Correct Answer: C

✔ C is correct: This pattern (webhook -> Lambda -> SQS -> processing Lambda) allows immediate response to the webhook while ensuring reliable asynchronous processing. SQS provides durability and retry capabilities.

✖ A: API Gateway has a maximum timeout of 29 seconds, but keeping connections open this long is inefficient and may cause client timeouts.

✖ B: Asynchronous Lambda invocation doesn't allow you to return a custom response to the webhook caller.

✖ D: EC2 would be overengineered and more expensive for this use case.

___

14. SocialMedia App needs to implement rate limiting for their REST API to prevent abuse. The API should allow 1000 requests per hour per user, with the ability to burst up to 50 requests.

Which implementation is MOST appropriate?

A. Use AWS WAF with rate-based rules.

B. Implement a token bucket algorithm in Lambda with ElastiCache.

C. Use API Gateway usage plans with API keys.

D. Implement rate limiting in the application code with DynamoDB counters.

Answer

___

15. TravelCompanion is building a mobile application backend that needs to support offline data synchronization. Users should be able to work offline and sync their travel itineraries when connectivity is restored.

Which AWS service provides this capability?

A. Amazon DynamoDB with DynamoDB Streams.

B. AWS AppSync with conflict resolution.

C. Amazon RDS with read replicas.

D. Amazon S3 with versioning enabled.

Answer

Correct Answer: B

✔ B is correct: AWS AppSync is specifically designed for offline scenarios with built-in conflict resolution strategies. It provides SDKs that handle offline queuing and automatic synchronization.

✖ A: DynamoDB Streams don't provide offline synchronization capabilities for mobile clients.

✖ C: RDS read replicas are for scaling reads, not for offline synchronization.

✖ D: S3 versioning is for object versioning, not for structured data synchronization with conflict resolution.

___

16. DataCorp needs to implement a solution that processes CSV files uploaded to S3, validates the data, transforms it, and loads it into a DynamoDB table. Some files are large (up to 1 GB). What is the BEST approach?

A. Use S3 event notifications to trigger a Lambda function that processes the entire file.

B. Use AWS Glue for ETL processing.

C. Use S3 event to trigger Step Functions that orchestrate multiple Lambda functions for chunked processing.

D. Use Kinesis Data Firehose with data transformation.

Answer

Correct Answer: B

✔ B is correct: AWS Glue is purpose-built for ETL operations, can handle large files efficiently, provides built-in transformations, and can write directly to DynamoDB. It's the most appropriate service for this use case.

✖ A: Lambda has memory and time limits that make processing 1 GB files challenging.

✖ C: While this could work, it adds complexity compared to using a purpose-built ETL service.

✖ D: Firehose is for streaming data, not for processing uploaded CSV files.

___

17. OrderFlow Inc is implementing a feature that requires generating unique, sequential order numbers for their e-commerce application. The system must handle high concurrency during Black Friday sales and ensure no duplicates. What is the BEST approach?

A. Use DynamoDB atomic counters.

B. Use UUID generation in the application code.

C. Use RDS with auto-increment columns.

D. Use timestamp-based IDs with random suffixes.

Answer

Correct Answer: A

✔ A is correct: DynamoDB atomic counters provide consistent, sequential number generation even under high concurrency. The UpdateItem operation with ADD ensures atomicity without race conditions.

✖ B: UUIDs are not sequential and don't meet the requirement for order numbers.

✖ C: RDS auto-increment can work but may become a bottleneck under high concurrency and doesn't scale as well as DynamoDB.

✖ D: Timestamp-based IDs might have collisions under high concurrency and aren't truly sequential.

___

18. EmailService Pro needs to implement a solution that sends email notifications to users. The system must handle bounces and complaints appropriately to maintain sender reputation.

Which AWS service combination should be used?

A. Amazon SES with SNS notifications for bounce and complaint handling.

B. Amazon SNS with email subscriptions.

C. Lambda function using SMTP to send emails.

D. Amazon WorkMail for automated email sending.

Answer

___

19. StockTracker is building a real-time analytics dashboard that displays stock market metrics from multiple data sources. The dashboard needs to update every 5 seconds with minimal latency.

What architecture provides the BEST user experience?

A. Use API Gateway with Lambda to poll data sources every 5 seconds.

B. Implement WebSocket connections with API Gateway and push updates from Lambda.

C. Use CloudWatch dashboards with custom metrics.

D. Cache data in ElastiCache and poll from the client.

Answer

Correct Answer: B

✔ B is correct: WebSocket connections provide real-time, bidirectional communication. This allows the server to push updates immediately when available, providing the best user experience with minimal latency.

✖ A: Polling every 5 seconds creates unnecessary load and has inherent latency.

✖ C: CloudWatch dashboards have update delays and aren't suitable for real-time requirements.

✖ D: Client-side polling still has latency issues and creates unnecessary requests.

___

20. DocumentConverter needs to implement a file processing system where users upload documents that need to be converted to different formats.

The processing time varies from seconds to several minutes depending on file size. What is the MOST user-friendly architecture?

A. Synchronous processing with Lambda and API Gateway.

B. Asynchronous processing with S3, SQS, and Lambda, returning a job ID for status checking.

C. Batch processing with AWS Batch running every hour.

D. Stream processing with Kinesis Data Streams.

Answer

Correct Answer: B

✔ B is correct: Asynchronous processing with job IDs allows immediate response to users while handling variable processing times. Users can check status or be notified when processing completes.

✖ A: Synchronous processing would timeout for large files and provide poor user experience.

✖ C: Batch processing with hourly runs creates unacceptable delays for users.

✖ D: Kinesis is for streaming data, not for file processing workflows.

___

21. GraphQL Hub is implementing a GraphQL API that needs to aggregate data from multiple microservices and databases. The API must support real-time subscriptions for live updates. Which AWS service is MOST suitable?

A. API Gateway with REST APIs and Lambda integration.

B. AWS AppSync with resolvers for different data sources.

C. Application Load Balancer with target groups for each microservice.

D. Amazon MQ for message-based integration.

Answer

Correct Answer: B

✔ B is correct: AWS AppSync is a managed GraphQL service that supports multiple data sources (DynamoDB, Lambda, HTTP endpoints) and provides built-in real-time subscription capabilities.

✖ A: API Gateway REST APIs don't provide GraphQL or built-in subscription support.

✖ C: ALB is for load balancing, not for GraphQL API implementation.

✖ D: Amazon MQ is for message queuing, not for GraphQL APIs.

___
[SET 1] Domain 1: Development with AWS Service

Lesson Notes

1. GameTech Studios is building a mobile gaming platform that processes user-uploaded profile pictures. Their Lambda function occasionally fails when processing large images that exceed the 15-minute timeout limit.

What is the BEST approach to handle this scenario?

A. Increase the Lambda function timeout to the maximum of 15 minutes and add more memory.

B. Use S3 Event Notifications to trigger an SQS queue, then have the Lambda function poll the queue with a longer visibility timeout.

C. Implement AWS Step Functions to orchestrate multiple Lambda functions, breaking the processing into smaller tasks.

D. Use EC2 instances with Auto Scaling instead of Lambda for image processing.

Answer

Correct Answer: C

✔ C is correct: AWS Step Functions allows you to break down complex workflows into smaller, manageable tasks. This approach enables you to handle large images by splitting the processing across multiple Lambda invocations, each handling a specific part of the workflow (e.g., download, resize, metadata extraction, storage).

✖ A: While increasing timeout and memory might help with some images, it doesn't solve the fundamental issue of processing very large files that might still exceed the 15-minute limit.

✖ B: SQS with Lambda doesn't extend the processing time limit; the Lambda function still has the same timeout constraints.

✖ D: Moving to EC2 defeats the purpose of a serverless architecture and adds unnecessary complexity and cost.

___

2. FinFlow Bank is creating a REST API using Amazon API Gateway that needs to handle both authenticated customers and unauthenticated visitors.

Authenticated customers should have access to account details and higher rate limits. What is the MOST efficient way to implement this requirement?

A. Create two separate API Gateway APIs, one for authenticated and one for unauthenticated users.

B. Use API Gateway usage plans with API keys for rate limiting and Lambda authorizers for authentication.

C. Implement all authentication logic within each Lambda function backing the API endpoints.

D. Use AWS WAF to control access based on IP addresses.

Answer

Correct Answer: B

✔ B is correct: API Gateway usage plans with API keys provide built-in rate limiting capabilities, while Lambda authorizers can handle authentication and return policies that grant access to specific resources. This combination efficiently addresses both requirements.

✖ A: Creating separate APIs adds unnecessary complexity and maintenance overhead.

✖ C: Implementing authentication in each Lambda function violates the DRY principle and increases code complexity.

✖ D: WAF with IP-based rules doesn't provide user-level authentication and isn't suitable for distinguishing between authenticated and unauthenticated users.

___

3. SportScore Inc. needs to implement a real-time leaderboard for their mobile sports betting application.

The leaderboard should update instantly when users place bets and must handle millions of concurrent users during major sporting events. Which AWS service combination would be MOST suitable?

A. Amazon RDS with read replicas and Amazon CloudFront for caching.

B. Amazon DynamoDB with Global Secondary Indexes and DynamoDB Streams.

C. Amazon ElastiCache for Redis with sorted sets and Amazon API Gateway.

D. Amazon Aurora Serverless with AWS AppSync subscriptions.

Answer

Correct Answer: C

✔ C is correct: Redis sorted sets are specifically designed for leaderboard implementations, providing O(log n) complexity for score updates and range queries. ElastiCache for Redis offers in-memory performance ideal for real-time updates, while API Gateway provides the REST API interface.

✖ A: RDS with CloudFront would have higher latency and wouldn't provide real-time updates efficiently.

✖ B: While DynamoDB can work, it's not optimized for leaderboard queries that require sorting and ranking operations.

✖ D: Aurora Serverless would be more expensive and less performant than an in-memory solution for this use case.

___

4. CloudCart, an e-commerce platform, is implementing a microservices architecture where their Order Service needs to call their Inventory Service.

The Inventory Service occasionally experiences high latency during peak shopping periods. What pattern should the developer implement to ensure the Order Service remains resilient?

A. Implement exponential backoff with jitter and circuit breaker pattern.

B. Use synchronous calls with increased timeout values.

C. Deploy multiple instances of the Inventory Service behind a load balancer.

D. Cache all responses from the Inventory Service indefinitely.

Answer

___

5. EduTech Solutions is building a learning management system that needs to store user session data. The application runs on multiple EC2 instances behind an Application Load Balancer.

Sessions must persist even if an instance fails during a student's online exam. What is the BEST solution for session management?

A. Enable sticky sessions on the Application Load Balancer.

B. Store session data in Amazon ElastiCache.

C. Use local instance storage with EBS snapshots.

D. Store session data in Amazon S3.

Answer

Correct Answer: B

✔ B is correct: ElastiCache provides a fast, managed in-memory data store perfect for session management. It's accessible from all EC2 instances and provides the performance needed for session operations.

✖ A: Sticky sessions don't provide failover capability; if an instance fails, the session data is lost.

✖ C: Local storage isn't shared across instances and EBS snapshots aren't suitable for real-time session management.

✖ D: S3 has higher latency and isn't optimized for the frequent read/write operations typical of session management.

___

6. HealthCare Connect needs to process medical records from an SQS queue using Lambda functions. The messages contain patient data updates that must be processed in the exact chronological order they were received.

How should the developer configure this setup?

A. Use a standard SQS queue with Lambda reserved concurrency set to 1.

B. Use a FIFO SQS queue with Lambda reserved concurrency set to 1.

C. Use a standard SQS queue with message group IDs.

D. Use multiple SQS queues, one for each type of medical record.

Answer

Correct Answer: B

✔ B is correct: FIFO queues guarantee message ordering, and setting Lambda reserved concurrency to 1 ensures only one function executes at a time, maintaining the processing order.

✖ A: Standard queues don't guarantee message ordering, even with concurrency set to 1.

✖ C: Message group IDs are a feature of FIFO queues, not standard queues.

✖ D: Multiple queues would complicate the architecture and wouldn't guarantee cross-queue ordering.

___

7. MediaStream Corp is implementing a feature that allows content creators to upload large video files (up to 5 GB) to S3. The application needs to provide progress updates to the user interface during upload. What is the MOST efficient approach?

A. Use S3 Transfer Acceleration with single PUT operations.

B. Implement multipart upload with presigned URLs and client-side progress tracking.

C. Upload to EC2 first, then copy to S3 using AWS CLI.

D. Use API Gateway with Lambda to stream the upload to S3.

Answer

Correct Answer: B

✔ B is correct: Multipart upload is designed for large files, allows parallel uploads, provides better error recovery, and enables progress tracking. Presigned URLs allow direct client-to-S3 uploads without proxying through your application.

✖ A: Single PUT operations are limited to 5 GB but don't provide progress tracking capabilities and are less reliable for large files.

✖ C: This adds unnecessary complexity, latency, and potential failure points.

✖ D: API Gateway has payload size limits (10 MB) and Lambda has execution time limits, making this approach unsuitable.

___

8. AlertSystem Inc is building a notification system that needs to send messages to multiple subscribers through different channels (SMS, email, mobile push).

Some messages are critical security alerts and must be delivered immediately, while others can be batched. What AWS service architecture should be used?

A. Amazon SNS with multiple topics and subscription filters.

B. Amazon SQS with multiple queues for different priority levels.

C. Amazon EventBridge with rules routing to different targets.

D. AWS Step Functions orchestrating multiple Lambda functions.

Answer

Correct Answer: A

✔ A is correct: SNS is designed for pub/sub messaging and natively supports multiple protocols (SMS, email, push notifications). Topics can be used to separate critical and batch messages, while subscription filters enable fine-grained routing.

✖ B: SQS is for point-to-point messaging and doesn't natively support multiple protocols like SMS and email.

✖ C: EventBridge is better suited for application integration and event-driven architectures, not for multi-channel notifications.

✖ D: Step Functions would add unnecessary complexity for a straightforward pub/sub scenario.

___

9. RetailSearch needs to implement a search feature for their product catalog containing millions of items. The search must support full-text search, faceted search by category/brand/price, and autocomplete functionality.

Which AWS service is MOST appropriate?

A. Amazon DynamoDB with Global Secondary Indexes.

B. Amazon RDS with full-text search indexes.

C. Amazon OpenSearch Service (formerly Elasticsearch).

D. Amazon CloudSearch.

Answer

Correct Answer: C

✔ C is correct: OpenSearch Service provides powerful full-text search capabilities, faceted search, and autocomplete features out of the box. It's designed for complex search requirements and can handle large datasets efficiently.

✖ A: DynamoDB is not designed for full-text search and doesn't support the required search features natively.

✖ B: RDS full-text search is limited compared to dedicated search services and doesn't provide faceted search or autocomplete.

✖ D: CloudSearch is a simpler service that, while capable, doesn't offer the same level of features and flexibility as OpenSearch.

___

10. WeatherApp Corp is creating a Lambda function that needs to access a third-party weather API requiring an API key. What is the MOST secure way to store and retrieve this API key?

A. Hard-code the API key in the Lambda function code.

B. Store the API key as a Lambda environment variable.

C. Store the API key in AWS Systems Manager Parameter Store as a SecureString.

D. Store the API key in a DynamoDB table with encryption enabled.

Answer

Correct Answer: C

✔ C is correct: Parameter Store with SecureString provides encryption at rest using AWS KMS, access control through IAM, and audit trails through CloudTrail. It's designed specifically for storing configuration data and secrets.

✖ A: Hard-coding secrets is a security anti-pattern and makes rotation difficult.

✖ B: While environment variables can be encrypted, they're visible in the Lambda console and don't provide the same level of security and audit capabilities.

✖ D: DynamoDB isn't designed for secret storage and adds unnecessary complexity.

___

11. IoT Analytics is building a data processing pipeline that reads from a Kinesis Data Stream. The application needs to process sensor records in order within each device ID and must handle failures gracefully.

What is the correct approach?

A. Use Kinesis Client Library (KCL) with checkpoint management.

B. Use Lambda with Kinesis triggers and DLQ configuration.

C. Poll Kinesis directly using the AWS SDK with manual offset management.

D. Use Kinesis Data Firehose to ensure ordered processing.

Answer

Correct Answer: A

✔ A is correct: KCL handles complex tasks like load balancing across multiple instances, checkpointing for fault tolerance, and ensures ordered processing within partition keys. It's the recommended approach for complex stream processing.

✖ B: Lambda with Kinesis triggers doesn't guarantee ordered processing across failures and retries.

✖ C: Manual polling and offset management is error-prone and doesn't provide the built-in features of KCL.

✖ D: Firehose is for data delivery, not for ordered stream processing with custom logic.

___

12. LegalDocs Inc needs to implement a feature where clients can download their legal documents as a ZIP file containing multiple S3 objects. The ZIP file should be generated on-demand. What is the MOST cost-effective solution?

A. Pre-generate ZIP files for all clients and store them in S3.

B. Use Lambda to read S3 objects, create ZIP in memory, and return via API Gateway.

C. Use EC2 with Auto Scaling to generate ZIP files on demand.

D. Use Lambda to generate presigned URLs for S3 objects and let the client create the ZIP.

Answer

Correct Answer: B

✔ B is correct: Lambda can efficiently generate ZIP files on-demand, reading from S3 and streaming the response through API Gateway. This serverless approach minimizes costs as you only pay for actual usage.

✖ A: Pre-generating files wastes storage and may create outdated archives.

✖ C: EC2 instances would be overkill and more expensive for sporadic ZIP generation.

✖ D: While efficient, this pushes complexity to the client and may not be feasible for all client types.

___

13. PaymentGateway is implementing a webhook endpoint that receives notifications from an external payment processor.

The webhook must respond within 3 seconds, but the payment processing takes up to 30 seconds. How should this be architected?

A. Increase the API Gateway timeout to 30 seconds.

B. Use Lambda with asynchronous invocation.

C. Receive the webhook with Lambda, send to SQS, and return immediately.

D. Use EC2 with a load balancer instead of Lambda.

Answer

Correct Answer: C

✔ C is correct: This pattern (webhook -> Lambda -> SQS -> processing Lambda) allows immediate response to the webhook while ensuring reliable asynchronous processing. SQS provides durability and retry capabilities.

✖ A: API Gateway has a maximum timeout of 29 seconds, but keeping connections open this long is inefficient and may cause client timeouts.

✖ B: Asynchronous Lambda invocation doesn't allow you to return a custom response to the webhook caller.

✖ D: EC2 would be overengineered and more expensive for this use case.

___

14. SocialMedia App needs to implement rate limiting for their REST API to prevent abuse. The API should allow 1000 requests per hour per user, with the ability to burst up to 50 requests.

Which implementation is MOST appropriate?

A. Use AWS WAF with rate-based rules.

B. Implement a token bucket algorithm in Lambda with ElastiCache.

C. Use API Gateway usage plans with API keys.

D. Implement rate limiting in the application code with DynamoDB counters.

Answer

Correct Answer: C

✔ C is correct: API Gateway usage plans provide built-in rate limiting with configurable rates and burst limits. This is a managed solution that doesn't require custom implementation.

✖ A: WAF rate-based rules are IP-based, not user-based, and don't provide the fine-grained control needed.

✖ B: While this would work, it requires custom implementation when a built-in solution exists.

✖ D: DynamoDB counters would work but add latency and complexity compared to the built-in solution.

___

15. TravelCompanion is building a mobile application backend that needs to support offline data synchronization. Users should be able to work offline and sync their travel itineraries when connectivity is restored.

Which AWS service provides this capability?

A. Amazon DynamoDB with DynamoDB Streams.

B. AWS AppSync with conflict resolution.

C. Amazon RDS with read replicas.

D. Amazon S3 with versioning enabled.

Answer

Correct Answer: B

✔ B is correct: AWS AppSync is specifically designed for offline scenarios with built-in conflict resolution strategies. It provides SDKs that handle offline queuing and automatic synchronization.

✖ A: DynamoDB Streams don't provide offline synchronization capabilities for mobile clients.

✖ C: RDS read replicas are for scaling reads, not for offline synchronization.

✖ D: S3 versioning is for object versioning, not for structured data synchronization with conflict resolution.

___

16. DataCorp needs to implement a solution that processes CSV files uploaded to S3, validates the data, transforms it, and loads it into a DynamoDB table. Some files are large (up to 1 GB). What is the BEST approach?

A. Use S3 event notifications to trigger a Lambda function that processes the entire file.

B. Use AWS Glue for ETL processing.

C. Use S3 event to trigger Step Functions that orchestrate multiple Lambda functions for chunked processing.

D. Use Kinesis Data Firehose with data transformation.

Answer

Correct Answer: B

✔ B is correct: AWS Glue is purpose-built for ETL operations, can handle large files efficiently, provides built-in transformations, and can write directly to DynamoDB. It's the most appropriate service for this use case.

✖ A: Lambda has memory and time limits that make processing 1 GB files challenging.

✖ C: While this could work, it adds complexity compared to using a purpose-built ETL service.

✖ D: Firehose is for streaming data, not for processing uploaded CSV files.

___

17. OrderFlow Inc is implementing a feature that requires generating unique, sequential order numbers for their e-commerce application. The system must handle high concurrency during Black Friday sales and ensure no duplicates. What is the BEST approach?

A. Use DynamoDB atomic counters.

B. Use UUID generation in the application code.

C. Use RDS with auto-increment columns.

D. Use timestamp-based IDs with random suffixes.

Answer

Correct Answer: A

✔ A is correct: DynamoDB atomic counters provide consistent, sequential number generation even under high concurrency. The UpdateItem operation with ADD ensures atomicity without race conditions.

✖ B: UUIDs are not sequential and don't meet the requirement for order numbers.

✖ C: RDS auto-increment can work but may become a bottleneck under high concurrency and doesn't scale as well as DynamoDB.

✖ D: Timestamp-based IDs might have collisions under high concurrency and aren't truly sequential.

___

18. EmailService Pro needs to implement a solution that sends email notifications to users. The system must handle bounces and complaints appropriately to maintain sender reputation.

Which AWS service combination should be used?

A. Amazon SES with SNS notifications for bounce and complaint handling.

B. Amazon SNS with email subscriptions.

C. Lambda function using SMTP to send emails.

D. Amazon WorkMail for automated email sending.

Answer

Correct Answer: A

✔ A is correct: Amazon SES is designed for application email sending with built-in bounce and complaint handling. SNS notifications allow you to process these events and maintain your sender reputation.

✖ B: SNS email subscriptions are for simple notifications, not for application email with bounce handling.

✖ C: Using SMTP directly doesn't provide built-in bounce and complaint handling.

✖ D: WorkMail is for business email, not for application email sending.

___

19. StockTracker is building a real-time analytics dashboard that displays stock market metrics from multiple data sources. The dashboard needs to update every 5 seconds with minimal latency.

What architecture provides the BEST user experience?

A. Use API Gateway with Lambda to poll data sources every 5 seconds.

B. Implement WebSocket connections with API Gateway and push updates from Lambda.

C. Use CloudWatch dashboards with custom metrics.

D. Cache data in ElastiCache and poll from the client.

Answer

Correct Answer: B

✔ B is correct: WebSocket connections provide real-time, bidirectional communication. This allows the server to push updates immediately when available, providing the best user experience with minimal latency.

✖ A: Polling every 5 seconds creates unnecessary load and has inherent latency.

✖ C: CloudWatch dashboards have update delays and aren't suitable for real-time requirements.

✖ D: Client-side polling still has latency issues and creates unnecessary requests.

___

20. DocumentConverter needs to implement a file processing system where users upload documents that need to be converted to different formats.

The processing time varies from seconds to several minutes depending on file size. What is the MOST user-friendly architecture?

A. Synchronous processing with Lambda and API Gateway.

B. Asynchronous processing with S3, SQS, and Lambda, returning a job ID for status checking.

C. Batch processing with AWS Batch running every hour.

D. Stream processing with Kinesis Data Streams.

Answer

Correct Answer: B

✔ B is correct: Asynchronous processing with job IDs allows immediate response to users while handling variable processing times. Users can check status or be notified when processing completes.

✖ A: Synchronous processing would timeout for large files and provide poor user experience.

✖ C: Batch processing with hourly runs creates unacceptable delays for users.

✖ D: Kinesis is for streaming data, not for file processing workflows.

___

21. GraphQL Hub is implementing a GraphQL API that needs to aggregate data from multiple microservices and databases. The API must support real-time subscriptions for live updates. Which AWS service is MOST suitable?

A. API Gateway with REST APIs and Lambda integration.

B. AWS AppSync with resolvers for different data sources.

C. Application Load Balancer with target groups for each microservice.

D. Amazon MQ for message-based integration.

Answer

Correct Answer: B

✔ B is correct: AWS AppSync is a managed GraphQL service that supports multiple data sources (DynamoDB, Lambda, HTTP endpoints) and provides built-in real-time subscription capabilities.

✖ A: API Gateway REST APIs don't provide GraphQL or built-in subscription support.

✖ C: ALB is for load balancing, not for GraphQL API implementation.

✖ D: Amazon MQ is for message queuing, not for GraphQL APIs.

___