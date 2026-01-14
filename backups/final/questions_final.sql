--
-- PostgreSQL database dump
--

\restrict zcUzGi11y2f7RwWY5WyZXyhfgvUcCGgRmEjBCyY9g1C6HRRCNmshx3zRKiEGeyt

-- Dumped from database version 16.11
-- Dumped by pg_dump version 16.11

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: questions; Type: TABLE DATA; Schema: public; Owner: aws_exam_user
--

INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_001', 'A serverless application using Lambda functions that connect to an RDS instance in a VPC is experiencing intermittent connection failures. What is the FIRST step in troubleshooting this connectivity issue?', '{"A": "Check the Lambda function''s VPC configuration and security group settings.", "B": "Increase the Lambda function timeout to handle connection delays.", "C": "Add more RDS read replicas to distribute the connection load.", "D": "Implement connection pooling in the Lambda functions."}', 'A', '✔ A is correct: VPC configuration and security group settings are the most common causes of connectivity issues between Lambda and RDS. Checking these configurations should be the first step in troubleshooting connection failures.

✖ B: Increasing timeout doesn''t address the root cause of connection failures.

✖ C: Adding read replicas doesn''t solve connectivity issues between Lambda and the primary RDS instance.

✖ D: Connection pooling should be implemented after identifying and resolving the underlying connectivity issue.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.628744');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_002', 'Lambda functions are experiencing frequent cold start issues with high latency during the first invocation after periods of inactivity. What is the MOST effective optimization strategy?', '{"A": "Use Lambda provisioned concurrency to keep functions warm.", "B": "Increase Lambda function memory allocation to improve initialization speed.", "C": "Implement Lambda function consolidation to reduce the number of cold starts.", "D": "Use Lambda SnapStart for Java functions to reduce cold start latency."}', 'A', '✔ A is correct: Lambda provisioned concurrency keeps a specified number of function instances initialized and ready to respond immediately, eliminating cold start latency for those instances.

✖ B: Increasing memory may improve CPU performance but doesn''t address cold start initialization time.

✖ C: Function consolidation may reduce the number of functions but doesn''t eliminate cold starts.

✖ D: SnapStart is specific to Java functions and doesn''t apply to all Lambda functions.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.649874');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_003', 'A containerized application running on EKS has predictable traffic patterns with known peak and off-peak periods. What is the MOST cost-effective optimization strategy?', '{"A": "Use EKS with Spot instances for all worker nodes to reduce costs.", "B": "Implement EKS with mixed instance types and auto-scaling based on traffic patterns.", "C": "Use EKS with reserved instances for predictable workloads and Spot instances for variable workloads.", "D": "Migrate to ECS Fargate to eliminate infrastructure management costs."}', 'C', '✔ C is correct: Using reserved instances for predictable workloads provides cost savings, while Spot instances handle variable workloads. This hybrid approach optimizes costs for applications with predictable traffic patterns.

✖ A: Using only Spot instances may cause availability issues during peak periods.

✖ B: Mixed instance types with auto-scaling doesn''t provide the same cost savings as reserved instances for predictable workloads.

✖ D: Fargate may not provide cost savings for predictable workloads compared to reserved instances.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.653893');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_004', 'An Aurora PostgreSQL database is experiencing slow query performance with queries taking longer than expected and high CPU utilization. What is the FIRST step in troubleshooting this issue?', '{"A": "Add Aurora read replicas to distribute read load.", "B": "Check CloudWatch metrics for Aurora performance indicators and enable Performance Insights.", "C": "Increase the Aurora instance size to improve performance.", "D": "Implement Aurora Serverless v2 for automatic scaling."}', 'B', '✔ B is correct: CloudWatch metrics show Aurora performance indicators, and Performance Insights provides detailed query analysis to identify slow queries and performance bottlenecks. This should be the first step before making any changes.

✖ A: Adding read replicas should be based on query patterns identified through analysis.

✖ C: Increasing instance size should be based on actual performance metrics and analysis.

✖ D: Aurora Serverless v2 should be implemented after identifying the root cause of performance issues.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.657863');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_005', 'A containerized application running on EKS is experiencing memory leaks with gradual memory growth and eventual OOM (Out of Memory) kills. What is the BEST approach to diagnose this issue?', '{"A": "Increase the container memory limits to handle memory growth.", "B": "Use CloudWatch Container Insights to monitor memory usage patterns and identify leaks.", "C": "Implement X-Ray tracing to identify memory-intensive operations.", "D": "Use Kubernetes native monitoring tools to track memory consumption."}', 'B', '✔ B is correct: CloudWatch Container Insights provides detailed memory metrics, including memory usage patterns over time, which helps identify memory leaks and optimization opportunities in containerized applications.

✖ A: Increasing memory limits doesn''t address the root cause of memory leaks.

✖ C: X-Ray is for tracing request flow, not for memory leak analysis.

✖ D: Kubernetes native tools provide basic metrics but don''t offer the same level of analysis as Container Insights.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.661899');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_006', 'An event-driven application using EventBridge, Lambda functions, and SQS queues is experiencing high latency. What is the MOST effective way to identify the latency bottleneck?', '{"A": "Check EventBridge CloudWatch metrics for event processing times.", "B": "Use X-Ray tracing to identify which component in the event flow is causing the latency.", "C": "Monitor SQS CloudWatch metrics for message processing latency.", "D": "Implement CloudWatch custom metrics to track end-to-end event processing time."}', 'B', '✔ B is correct: X-Ray tracing provides detailed timing information for each component in the event flow, making it easy to identify which service (EventBridge, Lambda, or SQS) is causing the latency.

✖ A: EventBridge metrics only show event processing times, not the complete event flow.

✖ C: SQS metrics only show queue processing latency, not the complete event flow.

✖ D: Custom metrics provide high-level data but not detailed component-level analysis.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.668392');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_162', 'TravelCompanion is building a mobile application backend that needs to support offline data synchronization. Users should be able to work offline and sync their travel itineraries when connectivity is restored.', '{"A": "Amazon DynamoDB with DynamoDB Streams.", "B": "AWS AppSync with conflict resolution.", "C": "Amazon RDS with read replicas.", "D": "Amazon S3 with versioning enabled."}', 'B', '✔ B is correct: AWS AppSync is specifically designed for offline scenarios with built-in conflict resolution strategies. It provides SDKs that handle offline queuing and automatic synchronization.

✖ A: DynamoDB Streams don''t provide offline synchronization capabilities for mobile clients.

✖ C: RDS read replicas are for scaling reads, not for offline synchronization.

✖ D: S3 versioning is for object versioning, not for structured data synchronization with conflict resolution.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.490748');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_007', 'A microservices application using multiple Lambda functions and external APIs has distributed tracing issues with errors difficult to correlate across services.', '{"A": "Use CloudWatch Logs with structured logging and correlation IDs across all services.", "B": "Implement custom error reporting in each Lambda function.", "C": "Use X-Ray tracing with error annotation and CloudWatch Logs integration.", "D": "Set up CloudWatch alarms for error thresholds across all services."}', 'C', '✔ C is correct: X-Ray tracing with error annotation provides distributed error tracking across services, while CloudWatch Logs integration ensures comprehensive error collection and correlation. This combination provides the most effective error tracking for microservices.

✖ A: CloudWatch Logs with correlation IDs provides good error tracking but doesn''t offer the same level of distributed tracing as X-Ray.

✖ B: Custom error reporting adds complexity and may not provide the same level of integration.

✖ D: CloudWatch alarms are for monitoring, not for detailed error tracking and correlation.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.672658');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_008', 'An application using Lambda functions triggered by DynamoDB Streams needs optimization for high scalability. What is the MOST effective optimization strategy?', '{"A": "Increase the Lambda function timeout to handle more stream records per invocation.", "B": "Use Lambda batch processing to process multiple DynamoDB Stream records in a single invocation.", "C": "Implement Lambda reserved concurrency to control scaling.", "D": "Use DynamoDB Streams enhanced fan-out to reduce Lambda invocations."}', 'B', '✔ B is correct: Lambda batch processing allows processing multiple DynamoDB Stream records in a single invocation, reducing overhead and improving throughput. This is the most effective way to optimize DynamoDB Streams-Lambda integration.

✖ A: Increasing timeout doesn''t improve scalability; it just allows longer processing time.

✖ C: Reserved concurrency limits scaling, which is counterproductive for high scalability.

✖ D: Enhanced fan-out improves consumer performance but doesn''t optimize Lambda processing efficiency.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.68459');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_009', 'An application frequently reads the same data from multiple DynamoDB tables and needs performance improvement through caching. What is the MOST cost-effective caching strategy?', '{"A": "Use ElastiCache for Redis to cache data from all DynamoDB tables.", "B": "Implement DynamoDB Accelerator (DAX) for each table with separate clusters.", "C": "Use CloudFront to cache API responses that include DynamoDB data.", "D": "Implement application-level caching in Lambda functions with DynamoDB integration."}', 'A', '✔ A is correct: ElastiCache for Redis provides the most cost-effective caching solution for multiple DynamoDB tables. It offers high performance, supports complex data structures, and can cache data from multiple sources efficiently.

✖ B: Multiple DAX clusters would be expensive and complex to manage for multiple tables.

✖ C: CloudFront is for content delivery, not for database query caching.

✖ D: Lambda function caching is limited by function lifecycle and doesn''t persist across invocations.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.688574');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_010', 'An event-driven serverless application needs comprehensive monitoring to track event processing performance, errors, and business metrics across multiple event sources. What is the MOST effective monitoring strategy?', '{"A": "Use CloudWatch Logs for all event processing logging and metrics.", "B": "Implement custom CloudWatch metrics for business-specific event monitoring.", "C": "Use X-Ray for event flow tracing and CloudWatch for centralized logging and error tracking.", "D": "Use third-party monitoring tools with AWS integration."}', 'C', '✔ C is correct: X-Ray provides detailed event flow tracing across multiple event sources and Lambda functions, while CloudWatch provides comprehensive logging and error tracking. This combination offers the most effective monitoring for event-driven applications.

✖ A: CloudWatch Logs alone doesn''t provide the same level of event flow tracing as X-Ray.

✖ B: Custom metrics are useful but don''t replace the need for comprehensive logging and tracing.

✖ D: Third-party tools add complexity and may not provide better integration than native AWS services.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.692693');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_011', 'An application is experiencing DynamoDB throttling during unpredictable peak usage periods and needs to handle variable read/write throughput with automatic scaling. What is the MOST effective optimization strategy?', '{"A": "Increase provisioned capacity units for the DynamoDB table.", "B": "Implement exponential backoff and retry logic in the application.", "C": "Use DynamoDB on-demand capacity for automatic scaling during unpredictable peaks.", "D": "Implement DynamoDB Accelerator (DAX) for read caching and reduce read load."}', 'C', '✔ C is correct: DynamoDB on-demand capacity automatically scales based on actual usage, eliminating throttling issues during unpredictable peak periods. It''s the most effective solution for variable workloads.

✖ A: Provisioned capacity requires capacity planning and may still result in throttling during unexpected peaks.

✖ B: Retry logic helps handle throttling but doesn''t prevent it.

✖ D: DAX helps with read performance but doesn''t address write throttling issues.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.697965');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_012', 'A Lambda function for a data processing application processes large datasets and makes multiple calls to AWS services. What is the MOST effective cost optimization strategy?', '{"A": "Increase Lambda function memory to reduce execution time.", "B": "Implement connection reuse and batching for AWS service calls.", "C": "Use Lambda provisioned concurrency to reduce cold starts.", "D": "Optimize the function code to reduce AWS service calls and implement efficient data processing algorithms."}', 'D', '✔ D is correct: Optimizing function code to reduce AWS service calls and implementing efficient data processing algorithms directly reduces both Lambda execution time and AWS service costs. This is the most effective optimization strategy for data processing functions.

✖ A: Increasing memory may reduce execution time but also increases cost per 100ms.

✖ B: Connection reuse and batching are important but don''t address the core optimization of reducing service calls and improving algorithms.

✖ C: Provisioned concurrency increases costs and is primarily for reducing latency, not optimizing costs.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.702216');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_013', 'A development team is experiencing slow response times in their serverless application. The application uses API Gateway, Lambda, and RDS. What is the FIRST step in troubleshooting this performance issue?', '{"A": "Increase the Lambda function memory allocation to improve CPU performance.", "B": "Enable X-Ray tracing to identify bottlenecks across all components in the request flow.", "C": "Add more RDS read replicas to reduce database load.", "D": "Implement caching with ElastiCache to reduce database calls."}', 'B', '✔ B is correct: X-Ray tracing provides detailed insights into the entire request flow, including API Gateway, Lambda execution, and RDS queries. This helps identify the specific bottleneck before making optimization changes.

✖ A: Increasing memory should be based on identified bottlenecks, not as a first troubleshooting step.

✖ C: Adding read replicas should be based on actual database performance analysis, not assumptions.

✖ D: Caching should be implemented after identifying that database calls are the bottleneck.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.706465');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_014', 'A support team is investigating frequent timeout errors in their API Gateway. The timeouts occur during peak usage and affect multiple endpoints. What is the MOST effective way to identify the root cause?', '{"A": "Check CloudWatch Logs for Lambda function timeout errors.", "B": "Enable detailed CloudWatch metrics for API Gateway timeout events.", "C": "Use X-Ray tracing to map the request flow and identify which component is causing timeouts.", "D": "Review CloudTrail logs for API Gateway configuration changes."}', 'C', '✔ C is correct: X-Ray tracing provides end-to-end visibility of requests, showing exactly where timeouts occur in the request flow, whether in API Gateway, Lambda functions, or downstream services like RDS.

✖ A: CloudWatch Logs only show Lambda errors, not the complete request flow and timeout analysis.

✖ B: CloudWatch metrics provide high-level statistics but not detailed timeout analysis.

✖ D: CloudTrail logs API management actions, not individual request timeouts.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.711602');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_015', 'CostOptimize Corp is looking to reduce their AWS costs for a containerized application running on ECS. The application has variable traffic patterns and experiences idle periods. What is the MOST effective optimization strategy?', '{"A": "Use ECS Fargate with auto-scaling to scale down during idle periods.", "B": "Implement ECS Spot instances for cost reduction.", "C": "Use ECS EC2 launch types with reserved instances.", "D": "Optimize container resource allocation and implement auto-scaling based on actual usage patterns."}', 'A', '✔ A is correct: ECS Fargate with auto-scaling automatically scales down to zero during idle periods, eliminating costs when the application is not in use. This is the most effective strategy for variable traffic patterns.

✖ B: Spot instances are good for cost reduction but don''t address idle period costs.

✖ C: Reserved instances lock in capacity and don''t help with idle period optimization.

✖ D: While resource optimization is important, auto-scaling to zero provides the most cost savings for variable workloads.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.716524');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_016', 'A database administrator is experiencing slow query performance in their Aurora MySQL database. Queries are taking longer than expected and sometimes timeout. What is the FIRST step in troubleshooting this issue?', '{"A": "Add Aurora read replicas to distribute read load.", "B": "Check CloudWatch metrics for Aurora performance indicators and slow query logs.", "C": "Increase the Aurora instance size to improve performance.", "D": "Implement Aurora Serverless for automatic scaling."}', 'B', '✔ B is correct: CloudWatch metrics show Aurora performance indicators like CPU utilization, connection count, and slow query logs. This helps identify whether the issue is due to resource constraints, inefficient queries, or other factors.

✖ A: Adding read replicas should be based on query patterns identified through analysis.

✖ C: Increasing instance size should be based on actual performance metrics.

✖ D: Aurora Serverless should be implemented after identifying the root cause of performance issues.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.720826');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_017', 'A system administrator is investigating memory issues in their containerized application running on ECS.', '{"A": "Increase the container memory limits to handle larger workloads.", "B": "Use CloudWatch Logs to monitor container memory usage patterns.", "C": "Implement X-Ray tracing to identify memory-intensive operations.", "D": "Use ECS CloudWatch Container Insights to get detailed memory and performance metrics."}', 'D', '✔ D is correct: ECS CloudWatch Container Insights provides detailed performance metrics including memory usage, CPU utilization, and container health. It helps identify memory leaks and optimization opportunities in containerized applications.

✖ A: Increasing memory should be based on analysis, not as a first step.

✖ B: CloudWatch Logs don''t provide detailed memory metrics for containers.

✖ C: X-Ray is for tracing request flow, not for container memory analysis.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.724764');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_018', 'PerformanceMax Inc is experiencing high latency in their microservices application. The application uses API Gateway, Lambda, and multiple DynamoDB tables.', '{"A": "Check API Gateway CloudWatch metrics for response times.", "B": "Use X-Ray tracing to identify which service or component is causing the latency.", "C": "Monitor DynamoDB CloudWatch metrics for read/write latency across all tables.", "D": "Implement CloudWatch custom metrics to track end-to-end latency."}', 'B', '✔ B is correct: X-Ray tracing provides detailed timing information for each component in the microservices architecture, making it easy to identify which service (API Gateway, Lambda, or specific DynamoDB tables) is causing the latency.

✖ A: API Gateway metrics only show gateway-level latency, not the complete microservices flow.

✖ C: DynamoDB metrics only show database latency, not the complete request flow.

✖ D: Custom metrics provide high-level data but not detailed component-level analysis.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.728816');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_026', 'A troubleshooting team is investigating frequent 5xx errors in their API Gateway. The errors occur intermittently and affect multiple endpoints. What is the MOST effective way to identify the root cause?', '{"A": "Check CloudWatch Logs for Lambda function errors.", "B": "Enable detailed CloudWatch metrics for API Gateway.", "C": "Use X-Ray tracing to map the request flow and identify failure points.", "D": "Review CloudTrail logs for API Gateway API calls."}', 'C', '✔ C is correct: X-Ray tracing provides end-to-end visibility of requests, showing exactly where failures occur in the request flow, whether in API Gateway, Lambda functions, or downstream services.

✖ A: CloudWatch Logs only show Lambda errors, not the complete request flow.

✖ B: CloudWatch metrics provide high-level statistics but not detailed error analysis.

✖ D: CloudTrail logs API management actions, not individual request failures.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.764239');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_019', 'A reliability engineer is investigating intermittent failures in their distributed application. The failures occur randomly and affect different services. What is the BEST approach to collect comprehensive error data?', '{"A": "Use CloudWatch Logs with structured logging and centralized error tracking across all services.", "B": "Implement custom error reporting in each microservice.", "C": "Use X-Ray tracing to identify error patterns across services.", "D": "Set up CloudWatch alarms for error thresholds across all services."}', 'A', '✔ A is correct: CloudWatch Logs with structured logging provides comprehensive error collection across all services, searchability, and analysis capabilities. It allows for detailed error tracking and pattern identification in distributed systems.

✖ B: Custom error reporting adds complexity and may not provide the same level of integration as CloudWatch.

✖ C: X-Ray is for performance tracing, not comprehensive error collection.

✖ D: CloudWatch alarms are for monitoring, not for detailed error analysis.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.732631');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_020', 'A scalability engineer is optimizing their application for high scalability. The application uses Lambda functions that are triggered by Kinesis Data Streams. What is the MOST effective optimization strategy?', '{"A": "Increase the Lambda function timeout to handle more records per invocation.", "B": "Use Lambda batch processing to process multiple Kinesis records in a single invocation.", "C": "Implement Lambda reserved concurrency to control scaling.", "D": "Use Kinesis enhanced fan-out to reduce Lambda invocations."}', 'B', '✔ B is correct: Lambda batch processing allows processing multiple Kinesis records in a single invocation, reducing overhead and improving throughput. This is the most effective way to optimize Kinesis-Lambda integration.

✖ A: Increasing timeout doesn''t improve scalability; it just allows longer processing time.

✖ C: Reserved concurrency limits scaling, which is counterproductive for high scalability.

✖ D: Enhanced fan-out improves consumer performance but doesn''t optimize Lambda processing efficiency.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.740481');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_021', 'CacheBoost Systems is looking to improve the performance of their application by implementing caching.', '{"A": "Use ElastiCache for Redis to cache frequently accessed data.", "B": "Implement RDS read replicas for read distribution.", "C": "Use CloudFront to cache API responses.", "D": "Implement application-level caching in Lambda functions."}', 'A', '✔ A is correct: ElastiCache for Redis provides the most cost-effective caching solution for RDS data. It offers high performance, automatic scaling, and is specifically designed for database caching scenarios.

✖ B: Read replicas distribute read load but don''t provide the same performance benefits as caching.

✖ C: CloudFront is for content delivery, not for database query caching.

✖ D: Lambda function caching is limited by function lifecycle and doesn''t persist across invocations.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.744466');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_022', 'An observability engineer is implementing comprehensive monitoring for their microservices application.', '{"A": "Use CloudWatch Logs for all application logging and metrics.", "B": "Implement custom CloudWatch metrics for business-specific monitoring.", "C": "Use X-Ray for distributed tracing and CloudWatch for centralized logging and error tracking.", "D": "Use third-party monitoring tools with AWS integration."}', 'C', '✔ C is correct: X-Ray provides detailed distributed tracing across microservices, while CloudWatch provides comprehensive logging and error tracking. This combination offers the most effective monitoring for microservices applications.

✖ A: CloudWatch Logs alone doesn''t provide the same level of distributed tracing as X-Ray.

✖ B: Custom metrics are useful but don''t replace the need for comprehensive logging and tracing.

✖ D: Third-party tools add complexity and may not provide better integration than native AWS services.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.748303');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_023', 'A data engineer is experiencing DynamoDB throttling during peak usage periods. The application needs to handle high read/write throughput with predictable patterns. What is the MOST effective optimization strategy?', '{"A": "Increase provisioned capacity units for the DynamoDB table.", "B": "Implement exponential backoff and retry logic in the application.", "C": "Use DynamoDB on-demand capacity for automatic scaling.", "D": "Implement DynamoDB Accelerator (DAX) for read caching."}', 'A', '✔ A is correct: For predictable workload patterns, provisioned capacity with proper capacity planning is the most cost-effective solution. It provides consistent performance without the higher costs of on-demand capacity.

✖ B: Retry logic helps handle throttling but doesn''t prevent it.

✖ C: On-demand capacity is better for unpredictable workloads, not predictable patterns.

✖ D: DAX helps with read performance but doesn''t address write throttling issues.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.752396');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_024', 'LambdaOptimize Pro is looking to optimize their Lambda function costs. The function processes data and makes multiple calls to different AWS services. What is the MOST effective cost optimization strategy?', '{"A": "Increase Lambda function memory to reduce execution time.", "B": "Implement connection reuse for AWS service calls.", "C": "Use Lambda provisioned concurrency to reduce cold starts.", "D": "Optimize the function code to reduce the number of AWS service calls and implement batching."}', 'D', '✔ D is correct: Reducing the number of AWS service calls and implementing batching directly reduces both Lambda execution time and AWS service costs. This is the most effective optimization strategy for functions with multiple AWS dependencies.

✖ A: Increasing memory may reduce execution time but also increases cost per 100ms.

✖ B: Connection reuse is more relevant for external services than AWS SDK calls.

✖ C: Provisioned concurrency increases costs and is primarily for reducing latency, not optimizing costs.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.756153');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_025', 'PerformanceMonitor is experiencing slow response times in their Lambda function. The function processes data from DynamoDB and occasionally takes longer than expected.', '{"A": "Increase the Lambda function memory allocation to improve CPU performance.", "B": "Enable X-Ray tracing to identify bottlenecks in the function execution.", "C": "Add more DynamoDB read capacity units to reduce throttling.", "D": "Implement caching with ElastiCache to reduce database calls."}', 'B', '✔ B is correct: X-Ray tracing provides detailed insights into function execution, including database calls, external API calls, and internal processing time. This helps identify the specific bottleneck before making optimization changes.

✖ A: Increasing memory should be based on identified bottlenecks, not as a first troubleshooting step.

✖ C: Adding read capacity should be based on actual throttling metrics, not assumptions.

✖ D: Caching should be implemented after identifying that database calls are the bottleneck.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.7602');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_027', 'CostOptimizer Inc is looking to reduce their AWS costs for a serverless application. The application uses Lambda functions that are triggered by S3 events and API Gateway. What is the MOST effective optimization strategy?', '{"A": "Use Lambda provisioned concurrency to reduce cold start latency.", "B": "Implement Lambda function consolidation to reduce the number of functions.", "C": "Use Lambda reserved concurrency to limit function scaling.", "D": "Optimize Lambda function code and memory allocation based on actual usage patterns."}', 'D', '✔ D is correct: Optimizing function code and right-sizing memory allocation based on actual usage patterns provides the most direct cost savings. This includes removing unnecessary code, optimizing algorithms, and setting appropriate memory limits.

✖ A: Provisioned concurrency increases costs, not reduces them.

✖ B: Function consolidation may improve maintainability but doesn''t necessarily reduce costs.

✖ C: Reserved concurrency limits scaling but doesn''t optimize the core function performance.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.768259');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_028', 'A database administrator is experiencing slow query performance in their DynamoDB table. Queries are taking longer than expected and sometimes timeout. What is the FIRST step in troubleshooting this issue?', '{"A": "Add a Global Secondary Index to improve query performance.", "B": "Check CloudWatch metrics for DynamoDB throttling and consumed capacity.", "C": "Increase the provisioned read capacity units for the table.", "D": "Implement DynamoDB Accelerator (DAX) for caching."}', 'B', '✔ B is correct: CloudWatch metrics show throttling events, consumed capacity, and other performance indicators. This helps identify whether the issue is due to insufficient capacity, inefficient queries, or other factors.

✖ A: Adding GSI should be based on query patterns identified through analysis.

✖ C: Increasing capacity should be based on actual throttling metrics.

✖ D: DAX should be implemented after identifying that read performance is the bottleneck.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.772664');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_029', 'MemoryLeak Detector is investigating memory issues in their Lambda function. The function processes large datasets and occasionally runs out of memory. What is the BEST approach to diagnose this issue?', '{"A": "Increase the Lambda function memory allocation to handle larger datasets.", "B": "Use CloudWatch Logs to monitor memory usage patterns.", "C": "Implement X-Ray tracing to identify memory-intensive operations.", "D": "Use Lambda Insights to get detailed memory and performance metrics."}', 'D', '✔ D is correct: Lambda Insights provides detailed performance metrics including memory usage, CPU utilization, and function duration. It helps identify memory leaks and optimization opportunities.

✖ A: Increasing memory should be based on analysis, not as a first step.

✖ B: CloudWatch Logs don''t provide detailed memory metrics.

✖ C: X-Ray is for tracing request flow, not for memory analysis.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.776914');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_030', 'LatencyOptimizer is experiencing high latency in their API responses. The API uses API Gateway, Lambda, and DynamoDB. What is the MOST effective way to identify the latency bottleneck?', '{"A": "Check API Gateway CloudWatch metrics for response times.", "B": "Use X-Ray tracing to identify which component is causing the latency.", "C": "Monitor DynamoDB CloudWatch metrics for read/write latency.", "D": "Implement CloudWatch custom metrics to track end-to-end latency."}', 'B', '✔ B is correct: X-Ray tracing provides detailed timing information for each component in the request flow, making it easy to identify which service (API Gateway, Lambda, or DynamoDB) is causing the latency.

✖ A: API Gateway metrics only show gateway-level latency, not the complete request flow.

✖ C: DynamoDB metrics only show database latency, not the complete request flow.

✖ D: Custom metrics provide high-level data but not detailed component-level analysis.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.781837');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_031', 'ErrorAnalyzer Corp is investigating intermittent failures in their application. The failures occur randomly and affect different users. What is the BEST approach to collect comprehensive error data?', '{"A": "Use CloudWatch Logs with structured logging and error tracking.", "B": "Implement custom error reporting in Lambda functions.", "C": "Use X-Ray tracing to identify error patterns.", "D": "Set up CloudWatch alarms for error thresholds."}', 'A', '✔ A is correct: CloudWatch Logs with structured logging provides comprehensive error collection, searchability, and analysis capabilities. It allows for detailed error tracking and pattern identification.

✖ B: Custom error reporting adds complexity and may not provide the same level of integration as CloudWatch.

✖ C: X-Ray is for performance tracing, not comprehensive error collection.

✖ D: CloudWatch alarms are for monitoring, not for detailed error analysis.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.785822');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_032', 'ScalabilityExpert is optimizing their application for high scalability. The application uses Lambda functions that are triggered by SQS queues. What is the MOST effective optimization strategy?', '{"A": "Increase the Lambda function timeout to handle more messages per invocation.", "B": "Use Lambda batch processing to process multiple SQS messages in a single invocation.", "C": "Implement Lambda reserved concurrency to control scaling.", "D": "Use SQS long polling to reduce the number of Lambda invocations."}', 'B', '✔ B is correct: Lambda batch processing allows processing multiple SQS messages in a single invocation, reducing overhead and improving throughput. This is the most effective way to optimize SQS-Lambda integration.

✖ A: Increasing timeout doesn''t improve scalability; it just allows longer processing time.

✖ C: Reserved concurrency limits scaling, which is counterproductive for high scalability.

✖ D: Long polling reduces polling frequency but doesn''t improve processing efficiency.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.790074');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_033', 'CacheOptimizer is looking to improve the performance of their application by implementing caching. The application frequently reads the same data from DynamoDB. What is the MOST cost-effective caching strategy?', '{"A": "Use ElastiCache for Redis to cache frequently accessed data.", "B": "Implement DynamoDB Accelerator (DAX) for read caching.", "C": "Use CloudFront to cache API responses.", "D": "Implement application-level caching in Lambda functions."}', 'B', '✔ B is correct: DAX is specifically designed for DynamoDB read caching and provides the most cost-effective solution for improving DynamoDB read performance without requiring additional infrastructure management.

✖ A: ElastiCache requires additional infrastructure management and may be overkill for simple caching needs.

✖ C: CloudFront is for content delivery, not for database query caching.

✖ D: Lambda function caching is limited by function lifecycle and doesn''t persist across invocations.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.794301');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_034', 'MonitoringPro is implementing comprehensive monitoring for their serverless application. They need to track application performance, errors, and business metrics. What is the MOST effective monitoring strategy?', '{"A": "Use CloudWatch Logs for all application logging and metrics.", "B": "Implement custom CloudWatch metrics for business-specific monitoring.", "C": "Use X-Ray for performance monitoring and CloudWatch for error tracking.", "D": "Use third-party monitoring tools with AWS integration."}', 'C', '✔ C is correct: X-Ray provides detailed performance insights, while CloudWatch provides comprehensive logging and error tracking. This combination offers the most effective monitoring for serverless applications.

✖ A: CloudWatch Logs alone doesn''t provide the same level of performance insights as X-Ray.

✖ B: Custom metrics are useful but don''t replace the need for comprehensive logging and tracing.

✖ D: Third-party tools add complexity and may not provide better integration than native AWS services.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.798451');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_035', 'ThrottlingAnalyzer is experiencing DynamoDB throttling during peak usage periods. The application needs to handle high read/write throughput. What is the MOST effective optimization strategy?', '{"A": "Increase provisioned capacity units for the DynamoDB table.", "B": "Implement exponential backoff and retry logic in the application.", "C": "Use DynamoDB on-demand capacity for automatic scaling.", "D": "Implement read replicas to distribute read load."}', 'C', '✔ C is correct: DynamoDB on-demand capacity automatically scales based on actual usage, eliminating throttling issues during peak periods. It''s the most effective solution for variable workloads.

✖ A: Provisioned capacity requires capacity planning and may still result in throttling during unexpected peaks.

✖ B: Retry logic helps handle throttling but doesn''t prevent it.

✖ D: DynamoDB doesn''t support read replicas like RDS; it uses Global Secondary Indexes for read distribution.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.804455');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Optimization_036', 'OptimizationExpert is looking to optimize their Lambda function costs. The function processes data and makes multiple API calls to external services. What is the MOST effective cost optimization strategy?', '{"A": "Increase Lambda function memory to reduce execution time.", "B": "Implement connection pooling for external API calls.", "C": "Use Lambda provisioned concurrency to reduce cold starts.", "D": "Optimize the function code to reduce the number of external API calls."}', 'D', '✔ D is correct: Reducing the number of external API calls directly reduces both Lambda execution time and external API costs. This is the most effective optimization strategy for functions with multiple external dependencies.

✖ A: Increasing memory may reduce execution time but also increases cost per 100ms.

✖ B: Connection pooling is more relevant for database connections than external API calls.

✖ C: Provisioned concurrency increases costs and is primarily for reducing latency, not optimizing costs.', 'Optimization', '{exam}', 'medium', 'Developer-Associate/Optimization question.md', '2026-01-14 03:51:45.808593');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_037', 'TechBank Solutions is implementing a multi-factor authentication system for their mobile banking application.', '{"A": "Use Amazon Cognito User Pools with MFA enabled and configure multiple authentication methods.", "B": "Implement custom MFA logic using Lambda functions and DynamoDB for user preferences.", "C": "Use AWS IAM with hardware security key requirements for all users.", "D": "Use Amazon SNS for SMS delivery and custom authentication flow."}', 'A', '✔ A is correct: Cognito User Pools provides built-in support for multiple MFA methods including SMS, authenticator apps, and hardware security keys. It offers a secure, managed solution with user-friendly enrollment and verification flows.

✖ B: Custom MFA implementation requires significant development effort and increases security risks compared to using managed services.

✖ C: IAM is for AWS resource access, not for application-level user authentication and MFA.

✖ D: SNS alone doesn''t provide the complete MFA solution and would require extensive custom development.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.818732');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_038', 'A healthcare startup needs to implement encryption for sensitive customer data stored in Amazon DynamoDB.', '{"A": "Enable DynamoDB encryption at rest with AWS owned KMS keys.", "B": "Enable DynamoDB encryption at rest with AWS managed KMS keys.", "C": "Enable DynamoDB encryption at rest with customer managed KMS keys.", "D": "Implement client-side encryption using the AWS SDK before storing data."}', 'A', '✔ A is correct: Lambda authorizers can efficiently validate tokens and check user permissions from DynamoDB. This approach provides fine-grained access control, good performance through caching, and comprehensive audit capabilities.

✖ B: Cognito custom attributes are limited and don''t provide the same level of flexibility as a dedicated permissions system.

✖ C: Implementing auth logic in each function violates DRY principle and increases complexity.

✖ D: IAM roles are for AWS service access, not for application-level user authorization.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.822799');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_039', 'An e-commerce platform is implementing an API that needs to authenticate users and authorize access to specific resources based on user roles and permissions.', '{"A": "Use API Gateway with Lambda authorizers and store user permissions in DynamoDB.", "B": "Use Amazon Cognito User Pools with custom attributes for role-based access control.", "C": "Implement custom authentication and authorization in each Lambda function.", "D": "Use AWS IAM roles and policies for API-level authorization."}', 'A', '✔ A is correct: Lambda authorizers can efficiently validate tokens and check user permissions from DynamoDB. This approach provides fine-grained access control, good performance through caching, and comprehensive audit capabilities.

✖ B: Cognito custom attributes are limited and don''t provide the same level of flexibility as a dedicated permissions system.

✖ C: Implementing auth logic in each function violates DRY principle and increases complexity.

✖ D: IAM roles are for AWS service access, not for application-level user authorization.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.827174');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_046', 'A telemedicine platform needs to implement secure communication between a client application and an API Gateway.', '{"A": "Use HTTPS with TLS 1.3, implement API key authentication, and enable request/response logging.", "B": "Use mutual TLS (mTLS) authentication and implement IP whitelisting.", "C": "Use AWS WAF to block malicious requests and implement rate limiting.", "D": "Use CloudFront with signed URLs and implement custom authentication."}', 'A', '✔ A is correct: HTTPS with TLS 1.3 provides strong encryption in transit, API keys provide authentication, and logging ensures audit trails for HIPAA compliance. This approach meets security and compliance requirements.

✖ B: mTLS is not natively supported by API Gateway and IP whitelisting may not be practical for healthcare applications.

✖ C: WAF and rate limiting are important but don''t provide the complete security solution for HIPAA compliance.

✖ D: CloudFront signed URLs are for content delivery, not for API authentication and security.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.860061');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_040', 'PayFlow Inc needs to securely store and manage API keys, database passwords, and other sensitive configuration data for their Lambda functions.', '{"A": "Store secrets as encrypted environment variables in Lambda functions.", "B": "Use AWS Secrets Manager with automatic rotation and IAM access control.", "C": "Store secrets in AWS Systems Manager Parameter Store as SecureString parameters.", "D": "Use DynamoDB with encryption enabled to store secret data."}', 'B', '✔ B is correct: Secrets Manager provides automatic rotation, encryption at rest, IAM-based access control, and seamless integration with Lambda functions. It''s specifically designed for secret management with comprehensive security features.

✖ A: Environment variables don''t provide automatic rotation and are less secure than dedicated secret management services.

✖ C: Parameter Store doesn''t provide automatic rotation for all secret types and has fewer features than Secrets Manager.

✖ D: DynamoDB is not designed for secret storage and doesn''t provide the same level of security features.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.832079');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_041', 'A software development team is implementing a web application that needs to prevent SQL injection attacks.', '{"A": "Configure AWS WAF rules to block SQL injection patterns in requests.", "B": "Use parameterized queries and input validation in Lambda functions.", "C": "Enable RDS encryption at rest and in transit.", "D": "Use VPC endpoints for secure database connections."}', 'B', '✔ B is correct: SQL injection prevention requires parameterized queries to prevent malicious SQL execution and input validation to sanitize user input. This must be implemented at the application level in Lambda functions.

✖ A: WAF can help with some SQL injection patterns but cannot catch all variations and should not be the primary defense.

✖ C: Encryption prevents data exposure but doesn''t prevent SQL injection attacks.

✖ D: VPC endpoints provide network security but don''t prevent application-level SQL injection.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.836428');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_042', 'GameSphere Studios needs to implement secure communication between a Lambda function and an Amazon ElastiCache Redis cluster. The Lambda function is in a VPC and the Redis cluster is in a private subnet. What is the MOST secure approach?', '{"A": "Use a NAT Gateway to allow the Lambda function to access the Redis cluster.", "B": "Place the Lambda function in the same VPC and private subnet as the Redis cluster.", "C": "Use VPC endpoints for ElastiCache and configure the Lambda function to use them.", "D": "Use an internet gateway to allow the Lambda function to connect to Redis."}', 'B', '✔ B is correct: Placing the Lambda function in the same VPC and private subnet as the Redis cluster provides the most secure communication as traffic never leaves the private network. This eliminates exposure to the internet.

✖ A: NAT Gateway routes traffic through the internet, which is less secure than VPC-internal communication.

✖ C: VPC endpoints are for AWS services like S3 and DynamoDB, not for ElastiCache.

✖ D: Using an internet gateway exposes the connection to the internet, which is a security risk.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.840064');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_043', 'A document management system is implementing a feature that allows users to upload files to S3. The application needs to prevent malware uploads and ensure files are scanned before being made available.', '{"A": "Use S3 bucket policies to restrict file types and implement virus scanning in Lambda.", "B": "Use presigned URLs for uploads and implement server-side file scanning with AWS services.", "C": "Implement client-side file validation and use IAM roles for S3 access.", "D": "Use CloudFront with signed URLs and implement file scanning at the edge."}', 'B', '✔ B is correct: Presigned URLs provide secure upload access, while server-side file scanning ensures all files are checked for malware before being made available. This approach provides comprehensive security without relying on client-side validation.

✖ A: Bucket policies can restrict file types but don''t prevent malware. Lambda has limitations for complex file scanning.

✖ C: Client-side validation can be bypassed, and IAM roles don''t provide file scanning capabilities.

✖ D: CloudFront edge locations are not suitable for file scanning operations.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.844801');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_044', 'A social media platform needs to implement secure session management for a serverless application using API Gateway and Lambda functions.', '{"A": "Use JWT tokens stored in browser localStorage with encryption.", "B": "Use secure HTTP-only cookies with JWT tokens and implement server-side session tracking.", "C": "Use DynamoDB to store session data with encryption enabled.", "D": "Use ElastiCache for session storage with encryption and access control."}', 'B', '✔ B is correct: Secure HTTP-only cookies prevent XSS attacks, JWT tokens provide stateless authentication, and server-side session tracking enables session invalidation. This approach provides security and flexibility for serverless architectures.

✖ A: localStorage is vulnerable to XSS attacks and doesn''t support server-side session invalidation.

✖ C: DynamoDB has higher latency than in-memory solutions for session operations.

✖ D: ElastiCache is not suitable for serverless architectures and adds unnecessary complexity.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.850763');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_045', 'SecureBank International needs to implement comprehensive audit logging for an application that handles sensitive financial data.', '{"A": "Use CloudWatch Logs for application logs, CloudTrail for API access, and DynamoDB Streams for data changes.", "B": "Use AWS Config for resource monitoring and CloudWatch Logs for application events.", "C": "Implement custom logging to S3 with server-side encryption and lifecycle policies.", "D": "Use CloudTrail for all audit events and CloudWatch for monitoring and alerting."}', 'A', '✔ A is correct: CloudWatch Logs provides encrypted application logging, CloudTrail logs AWS API calls, and DynamoDB Streams capture data changes. This combination provides comprehensive audit coverage with encryption and retention capabilities.

✖ B: AWS Config monitors resource configuration, not data access and modifications.

✖ C: Custom S3 logging adds complexity and doesn''t provide the same level of integration as managed services.

✖ D: CloudTrail only logs AWS API calls, not application-level data access and modifications.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.855694');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_047', 'A legal services firm is implementing a feature that allows users to download sensitive documents from S3.', '{"A": "Use S3 bucket policies to restrict access and CloudTrail for download logging.", "B": "Use presigned URLs with short expiration times, user authentication, and CloudWatch Logs for audit trails.", "C": "Use CloudFront signed URLs with custom headers for access control.", "D": "Implement client-side encryption and store encrypted files in S3."}', 'B', '✔ B is correct: Presigned URLs provide secure, time-limited access with user authentication. CloudWatch Logs captures download events for audit purposes. This approach provides security, access control, and comprehensive audit trails.

✖ A: Bucket policies don''t provide the same level of granular control as presigned URLs, and CloudTrail doesn''t log S3 object access by default.

✖ C: CloudFront signed URLs are for content delivery, not for secure document access with audit logging.

✖ D: Client-side encryption adds complexity and may not be necessary with proper access controls.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.863942');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_048', 'An online education platform is implementing a password reset system for their application. The system must be secure, user-friendly, and prevent unauthorized password resets.', '{"A": "Use Amazon Cognito User Pools with built-in password reset functionality.", "B": "Implement custom password reset logic using Lambda functions and SES for email delivery.", "C": "Use AWS IAM for password management and SNS for notifications.", "D": "Store password reset tokens in DynamoDB with encryption enabled."}', 'A', '✔ A is correct: Cognito User Pools provides secure, built-in password reset functionality with email verification, time-limited tokens, and audit logging. It''s the most secure and maintainable approach.

✖ B: Custom implementation requires significant development effort and increases security risks compared to using managed services.

✖ C: IAM is for AWS resource access, not for application-level password management.

✖ D: DynamoDB storage with custom logic is less secure than Cognito''s managed password reset features.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.872326');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_049', 'ShopSmart Retail is implementing a payment processing system that needs to handle credit card data securely. The system must comply with PCI DSS requirements and minimize the scope of compliance.', '{"A": "Use AWS Payment Card Industry (PCI) services for all payment processing.", "B": "Implement tokenization and use AWS KMS for encrypting payment tokens.", "C": "Store encrypted credit card data in DynamoDB with customer managed KMS keys.", "D": "Use AWS Shield Advanced for DDoS protection and implement custom encryption."}', 'B', '✔ B is correct: Tokenization replaces sensitive credit card data with non-sensitive tokens, reducing PCI DSS scope. AWS KMS provides encryption for tokens with automatic key management and audit trails.

✖ A: AWS doesn''t provide specific PCI services; compliance is the customer''s responsibility.

✖ C: Storing encrypted credit card data still requires full PCI DSS compliance.

✖ D: Shield Advanced protects against DDoS attacks but doesn''t address PCI DSS requirements for data handling.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.876083');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_050', 'A logistics company is implementing secure communication between microservices in a serverless architecture using Lambda functions.', '{"A": "Use API Gateway with Lambda authorizers for service-to-service authentication.", "B": "Use AWS IAM roles and policies for Lambda function authentication.", "C": "Implement custom authentication tokens and encryption in each Lambda function.", "D": "Use AWS App Mesh for service-to-service communication with encryption."}', 'B', '✔ B is correct: IAM roles and policies provide built-in authentication and authorization for Lambda functions. This approach leverages AWS''s security infrastructure and provides comprehensive audit trails.

✖ A: API Gateway is for external API access, not for internal service-to-service communication.

✖ C: Custom authentication adds complexity and potential security vulnerabilities compared to using IAM.

✖ D: App Mesh is for containerized applications, not for serverless Lambda functions.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.879933');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_051', 'A consulting firm needs to implement a secure file sharing system that allows users to share files with specific permissions and time limits.', '{"A": "Use S3 bucket policies with user-specific permissions and CloudTrail for audit logging.", "B": "Generate presigned URLs with specific permissions, expiration times, and CloudWatch Logs for audit trails.", "C": "Use CloudFront signed URLs with custom headers for access control.", "D": "Implement custom sharing logic with DynamoDB access control and S3 encryption."}', 'B', '✔ B is correct: Presigned URLs provide secure, time-limited access with specific permissions. CloudWatch Logs captures access events for audit purposes. This approach provides fine-grained control and comprehensive audit trails.

✖ A: Bucket policies don''t provide the same level of granular control and time limitations as presigned URLs.

✖ C: CloudFront signed URLs are for content delivery, not for secure file sharing with audit logging.

✖ D: Custom implementation adds complexity and potential security vulnerabilities compared to using managed services.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.883544');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_052', 'MedPharm Solutions needs to implement secure logging for Lambda functions that process sensitive healthcare data.', '{"A": "Use CloudWatch Logs with encryption enabled, IAM access control, and retention policies.", "B": "Implement custom logging to S3 with server-side encryption and lifecycle policies.", "C": "Use DynamoDB to store encrypted log entries with access control.", "D": "Disable logging for functions that process sensitive data to prevent exposure."}', 'A', '✔ A is correct: CloudWatch Logs provides encryption at rest and in transit, IAM-based access control, retention policies, and audit trails. It''s the most secure and manageable logging solution for Lambda functions.

✖ B: Custom S3 logging adds complexity and doesn''t provide the same level of integration and features as CloudWatch Logs.

✖ C: DynamoDB is not designed for logging and would be inefficient for this use case.

✖ D: Disabling logging reduces observability and makes troubleshooting difficult, which can create security risks.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.88795');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_053', 'A travel booking platform is implementing an application that needs to handle user sessions securely in a serverless environment.', '{"A": "Use secure, HTTP-only cookies with JWT tokens, implement server-side session tracking in DynamoDB, and use CloudWatch Logs for audit trails.", "B": "Store session tokens in browser localStorage with encryption and implement client-side session validation.", "C": "Use JWT tokens with long expiration times for convenience and implement IP-based validation.", "D": "Use ElastiCache for session storage with encryption and implement custom session management."}', 'A', '✔ A is correct: Secure HTTP-only cookies prevent XSS attacks, JWT tokens provide stateless authentication, DynamoDB enables server-side session tracking and invalidation, and CloudWatch Logs provides audit trails. This approach is suitable for serverless architectures.

✖ B: localStorage is vulnerable to XSS attacks and client-side validation can be bypassed.

✖ C: Long expiration times increase security risks and IP-based validation can be problematic.

✖ D: ElastiCache is not suitable for serverless architectures and adds unnecessary complexity.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.895023');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_054', 'SecureBank is implementing user authentication for their online banking application using Amazon Cognito.', '{"A": "Use Cognito User Pools with identity providers configured for Google and Facebook, and enable email/password sign-up.", "B": "Use Cognito Identity Pools with web identity providers and custom authentication.", "C": "Use Cognito User Pools with only social login providers, requiring users to authenticate through them.", "D": "Implement custom authentication using Lambda functions and store user credentials in DynamoDB."}', 'A', '✔ A is correct: Cognito User Pools provides built-in security features including MFA, password policies, and account recovery. It supports both social identity providers and native user pools, giving users flexibility while maintaining security.

✖ B: Identity Pools are for granting AWS resource access, not for user authentication. This approach would be overly complex for basic user authentication.

✖ C: Limiting to only social login providers reduces user choice and may not meet all business requirements.

✖ D: Custom authentication requires significant development effort and increases security risks compared to using managed services.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.900825');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_055', 'HealthData Corp needs to implement encryption for sensitive patient records stored in an Amazon S3 bucket.', '{"A": "Enable server-side encryption with Amazon S3-managed keys (SSE-S3).", "B": "Enable server-side encryption with AWS KMS-managed keys (SSE-KMS).", "C": "Enable server-side encryption with customer-provided keys (SSE-C).", "D": "Implement client-side encryption using the AWS SDK."}', 'B', '✔ B is correct: SSE-KMS provides encryption at rest using AWS KMS-managed keys, which offers additional security features like key rotation, audit trails, and fine-grained access control. It''s the most secure option when AWS manages the keys.

✖ A: SSE-S3 is less secure as it uses S3-managed keys with limited audit capabilities.

✖ C: SSE-C requires you to manage and provide your own keys, which doesn''t meet the requirement for AWS-managed keys.

✖ D: Client-side encryption adds complexity and doesn''t leverage AWS''s managed encryption services.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.905326');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_056', 'FinTech API is implementing an API that needs to authenticate users and authorize access to specific financial resources.', '{"A": "Use API Gateway Lambda authorizers to validate JWT tokens and check permissions in DynamoDB.", "B": "Use Amazon Cognito User Pools with API Gateway Lambda authorizers.", "C": "Implement custom JWT validation in each Lambda function backing the API.", "D": "Use AWS IAM roles and policies for API authorization."}', 'B', '✔ B is correct: Cognito User Pools generates and validates JWT tokens, while Lambda authorizers can efficiently check user permissions. This approach leverages managed services and provides good performance through caching.

✖ A: While this would work, it doesn''t leverage Cognito''s built-in JWT capabilities and requires more custom code.

✖ C: Implementing JWT validation in each function violates the DRY principle and increases complexity.

✖ D: IAM roles are for AWS service access, not for application-level user authorization.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.908973');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_057', 'CloudOps Inc needs to securely store database credentials for a Lambda function that connects to an Amazon RDS instance. The credentials should be automatically rotated every 30 days. What is the BEST solution?', '{"A": "Store credentials as encrypted environment variables in the Lambda function.", "B": "Use AWS Secrets Manager with automatic rotation for RDS credentials.", "C": "Store credentials in AWS Systems Manager Parameter Store as SecureString.", "D": "Use IAM database authentication for the RDS instance."}', 'B', '✔ B is correct: Secrets Manager provides automatic rotation for RDS credentials, encryption at rest, and seamless integration with Lambda functions. It''s specifically designed for this use case.

✖ A: Environment variables don''t provide automatic rotation and are less secure than dedicated secret management services.

✖ C: Parameter Store doesn''t provide automatic rotation for RDS credentials.

✖ D: IAM database authentication is good for security but doesn''t address credential storage and rotation.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.912549');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_058', 'WebApp Security is implementing a web application that needs to prevent cross-site scripting (XSS) attacks. The application uses API Gateway and Lambda functions. What security measures should be implemented?', '{"A": "Configure AWS WAF rules to block XSS patterns in requests.", "B": "Implement input validation and output encoding in Lambda functions.", "C": "Use HTTPS for all API Gateway endpoints.", "D": "Enable CORS configuration in API Gateway."}', 'B', '✔ B is correct: XSS prevention requires input validation to sanitize user input and output encoding to prevent malicious scripts from executing. This must be implemented at the application level in Lambda functions.

✖ A: WAF can help with some XSS patterns but cannot catch all variations and should not be the primary defense.

✖ C: HTTPS prevents man-in-the-middle attacks but doesn''t prevent XSS.

✖ D: CORS controls cross-origin requests but doesn''t prevent XSS attacks.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.916129');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_059', 'DataVault needs to implement secure communication between a Lambda function and an Amazon RDS instance in a private subnet. The Lambda function is in a different VPC. What is the MOST secure approach?', '{"A": "Use a NAT Gateway to allow the Lambda function to access the RDS instance.", "B": "Create a VPC endpoint for RDS and configure the Lambda function to use it.", "C": "Place the Lambda function in the same VPC as the RDS instance.", "D": "Use an internet gateway to allow the Lambda function to connect to RDS."}', 'C', '✔ C is correct: Placing the Lambda function in the same VPC as the RDS instance provides the most secure communication as traffic never leaves the private network. This eliminates exposure to the internet.

✖ A: NAT Gateway routes traffic through the internet, which is less secure than VPC-internal communication.

✖ B: VPC endpoints are for AWS services like S3 and DynamoDB, not for RDS.

✖ D: Using an internet gateway exposes the connection to the internet, which is a security risk.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.919728');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_060', 'FileShare Pro is implementing a feature that allows users to upload files to S3. The application needs to prevent users from uploading malicious files and ensure only authorized users can access their files.', '{"A": "Use S3 bucket policies to restrict access and implement file scanning in Lambda.", "B": "Use presigned URLs for uploads and downloads with short expiration times.", "C": "Implement client-side file validation and use IAM roles for S3 access.", "D": "Use CloudFront with signed URLs and implement server-side file validation."}', 'B', '✔ B is correct: Presigned URLs provide secure, time-limited access to S3 objects without exposing AWS credentials. They can be configured with specific permissions and expiration times, providing fine-grained access control.

✖ A: Bucket policies are useful but don''t prevent malicious file uploads. File scanning adds complexity and may not catch all threats.

✖ C: Client-side validation can be bypassed, and IAM roles don''t provide user-level access control for S3 objects.

✖ D: CloudFront signed URLs are for content delivery, not for secure file uploads.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.929122');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_061', 'SessionManager needs to implement secure session management for a web application. The application uses multiple EC2 instances behind a load balancer. What is the MOST secure approach for session storage?', '{"A": "Store session data in local instance memory with sticky sessions on the load balancer.", "B": "Store session data in Amazon ElastiCache with encryption enabled.", "C": "Store session data in DynamoDB with encryption at rest.", "D": "Use JWT tokens stored in browser cookies."}', 'B', '✔ B is correct: ElastiCache provides fast, encrypted session storage accessible from all instances. It''s designed for session management and provides better security than local storage or cookies.

✖ A: Local memory storage doesn''t survive instance failures, and sticky sessions create availability issues.

✖ C: DynamoDB has higher latency than ElastiCache for session operations.

✖ D: JWT tokens in cookies can be vulnerable to XSS attacks and don''t provide server-side session invalidation.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.93275');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_062', 'AuditTrail Corp is implementing an application that needs to handle sensitive user data. The application must comply with data protection regulations and provide audit trails for data access. What AWS services should be used for logging and monitoring?', '{"A": "Use CloudWatch Logs for application logs and CloudTrail for API access logs.", "B": "Use DynamoDB Streams to log all data access events.", "C": "Implement custom logging in Lambda functions and store logs in S3.", "D": "Use AWS Config to monitor data access patterns."}', 'A', '✔ A is correct: CloudWatch Logs provides centralized logging with encryption and retention policies, while CloudTrail logs all AWS API calls including data access. This combination provides comprehensive audit trails.

✖ B: DynamoDB Streams are for data change notifications, not for comprehensive audit logging.

✖ C: Custom logging adds complexity and doesn''t provide the same level of integration and features as managed services.

✖ D: AWS Config monitors resource configuration changes, not data access patterns.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.936835');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_063', 'SecureAPI needs to implement secure communication between a client application and an API Gateway. The API handles sensitive financial data and must prevent man-in-the-middle attacks. What security measures should be implemented?', '{"A": "Use HTTPS with TLS 1.2 or higher and implement API key authentication.", "B": "Use mutual TLS (mTLS) authentication between the client and API Gateway.", "C": "Implement IP whitelisting in API Gateway.", "D": "Use AWS WAF to block malicious requests."}', 'A', '✔ A is correct: HTTPS with TLS 1.2+ provides encryption in transit, preventing man-in-the-middle attacks. API keys provide additional authentication layer for API access control.

✖ B: mTLS is not natively supported by API Gateway and would require custom implementation.

✖ C: IP whitelisting is useful but doesn''t prevent man-in-the-middle attacks on the connection itself.

✖ D: WAF protects against web attacks but doesn''t provide transport layer security.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.940672');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_064', 'DocumentVault is implementing a feature that allows users to download files from S3. The files contain sensitive information and should only be accessible to authorized users. What is the MOST secure approach?', '{"A": "Make the S3 bucket public and use signed URLs for access control.", "B": "Use presigned URLs with short expiration times and implement user authentication.", "C": "Use S3 bucket policies to restrict access based on user roles.", "D": "Implement client-side encryption and store encrypted files in S3."}', 'B', '✔ B is correct: Presigned URLs provide secure, time-limited access without exposing AWS credentials. Combined with user authentication, this provides fine-grained access control while maintaining security.

✖ A: Public buckets are a security risk and should be avoided for sensitive data.

✖ C: Bucket policies are useful but don''t provide the same level of granular control as presigned URLs.

✖ D: Client-side encryption adds complexity and may not be necessary if proper access controls are implemented.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.945283');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_065', 'PasswordSecure needs to implement secure password storage for user accounts. The application uses Amazon Cognito User Pools for authentication. What is the MOST secure approach for password handling?', '{"A": "Implement custom password hashing in Lambda functions before storing in Cognito.", "B": "Use Cognito''s built-in password policies and let Cognito handle password storage.", "C": "Store encrypted passwords in DynamoDB with custom encryption keys.", "D": "Use AWS KMS to encrypt passwords before storing them."}', 'B', '✔ B is correct: Cognito User Pools provides built-in password policies, secure password storage with industry-standard hashing, and automatic password validation. It''s the most secure and maintainable approach.

✖ A: Custom password handling bypasses Cognito''s security features and increases attack surface.

✖ C: DynamoDB storage with custom encryption is less secure than Cognito''s managed password handling.

✖ D: KMS encryption is not necessary for password storage when using Cognito''s built-in security.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.949751');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_066', 'PaymentSecure is implementing an application that needs to handle credit card data. The application must comply with PCI DSS requirements. What security measures should be implemented?', '{"A": "Store encrypted credit card data in DynamoDB with AWS KMS encryption.", "B": "Use AWS Payment Card Industry (PCI) services for all payment processing.", "C": "Implement tokenization and never store actual credit card data.", "D": "Use AWS Shield Advanced for DDoS protection."}', 'C', '✔ C is correct: Tokenization replaces sensitive credit card data with non-sensitive tokens, reducing PCI DSS scope and compliance requirements. This is the most secure approach for handling payment data.

✖ A: Storing encrypted credit card data still requires full PCI DSS compliance.

✖ B: AWS doesn''t provide specific PCI services; compliance is the customer''s responsibility.

✖ D: Shield Advanced protects against DDoS attacks but doesn''t address PCI DSS requirements for data handling.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.953789');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_067', 'MicroService Security needs to implement secure communication between microservices in a containerized application. The services are deployed on Amazon ECS.', '{"A": "Use public endpoints for all services and implement API key authentication.", "B": "Use private subnets and security groups to restrict communication between services.", "C": "Implement mutual TLS (mTLS) between all services.", "D": "Use AWS App Mesh for service-to-service communication with encryption."}', 'D', '✔ D is correct: AWS App Mesh provides service-to-service communication with built-in encryption, authentication, and authorization. It''s specifically designed for microservices security and observability.

✖ A: Public endpoints expose services to the internet, creating security risks.

✖ B: Security groups provide network-level security but don''t provide application-level encryption and authentication.

✖ C: mTLS implementation across all services would be complex and difficult to manage.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.95781');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_068', 'SecureShare needs to implement a feature that allows users to share files with other users. The sharing should be secure and time-limited. What is the MOST secure approach using AWS services?', '{"A": "Use S3 bucket policies with user-specific permissions.", "B": "Generate presigned URLs with short expiration times and user authentication.", "C": "Use CloudFront signed URLs for file sharing.", "D": "Implement custom sharing logic with DynamoDB access control."}', 'B', '✔ B is correct: Presigned URLs provide secure, time-limited access to S3 objects. They can be configured with specific permissions and expiration times, making them ideal for secure file sharing.

✖ A: Bucket policies don''t provide the same level of granular control and time limitations as presigned URLs.

✖ C: CloudFront signed URLs are for content delivery, not for secure file sharing between users.

✖ D: Custom implementation adds complexity and potential security vulnerabilities compared to using managed services.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.961829');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_069', 'LogSecure needs to implement secure logging for a Lambda function that processes sensitive data. The logs should be encrypted and accessible only to authorized personnel. What is the MOST secure configuration?', '{"A": "Use CloudWatch Logs with encryption enabled and IAM access control.", "B": "Implement custom logging to S3 with server-side encryption.", "C": "Use DynamoDB to store encrypted log entries.", "D": "Disable logging for functions that process sensitive data."}', 'A', '✔ A is correct: CloudWatch Logs provides encryption at rest and in transit, IAM-based access control, and audit trails. It''s the most secure and manageable logging solution for Lambda functions.

✖ B: Custom S3 logging adds complexity and doesn''t provide the same level of integration and features as CloudWatch Logs.

✖ C: DynamoDB is not designed for logging and would be inefficient for this use case.

✖ D: Disabling logging reduces observability and makes troubleshooting difficult, which can create security risks.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.967515');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_070', 'SessionGuard is implementing an application that needs to handle user sessions securely. The application must prevent session hijacking and ensure sessions expire appropriately.', '{"A": "Use secure, HTTP-only cookies with the SameSite attribute and implement session timeouts.", "B": "Store session tokens in localStorage with encryption.", "C": "Use JWT tokens with long expiration times for convenience.", "D": "Implement IP-based session validation."}', 'A', '✔ A is correct: Secure, HTTP-only cookies prevent XSS attacks, SameSite prevents CSRF attacks, and session timeouts ensure sessions expire appropriately. This is the most secure approach for session management.

✖ B: localStorage is vulnerable to XSS attacks and should not be used for sensitive session data.

✖ C: Long expiration times increase the window of opportunity for session hijacking.

✖ D: IP-based validation can be bypassed and may cause issues with legitimate users behind proxies or load balancers.

SET 3] Domain 2: Security

Lesson Notes', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.971826');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_095', 'DataWarehouse Corp is implementing a data warehouse solution that needs to ingest data from multiple sources and provide fast query performance.', '{"A": "Use Amazon Redshift with Kinesis Data Firehose for data ingestion and S3 for storage.", "B": "Use DynamoDB with Global Secondary Indexes for all data storage and querying.", "C": "Use RDS with read replicas and SQS for data ingestion.", "D": "Use ElastiCache for Redis with Lambda functions for data processing."}', 'A', '✔ A is correct: Redshift is purpose-built for data warehousing with fast query performance, Firehose provides automated data ingestion, and S3 provides cost-effective storage. This combination provides scalability and performance for data warehouse workloads.

✖ B: DynamoDB is not designed for complex analytical queries typical of data warehouses.

✖ C: RDS is not optimized for data warehouse workloads and complex analytical queries.

✖ D: ElastiCache Redis is not suitable for data warehouse storage and analysis.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.118122');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_071', 'A secure key management system for a financial application needs to handle multiple encryption keys with different access levels and provide comprehensive audit trails. What is the MOST secure approach?', '{"A": "Use AWS KMS with customer managed keys and CloudTrail for audit logging.", "B": "Store encryption keys in DynamoDB with encryption enabled and custom access control.", "C": "Use AWS Secrets Manager for key storage with automatic rotation.", "D": "Implement custom key management using Lambda functions and S3 for storage."}', 'A', '✔ A is correct: AWS KMS provides centralized key management with customer managed keys, fine-grained access control through IAM policies, and comprehensive audit trails through CloudTrail. It''s specifically designed for secure key management.

✖ B: DynamoDB is not designed for key management and doesn''t provide the same level of security features as KMS.

✖ C: Secrets Manager is for secret storage, not for encryption key management with different access levels.

✖ D: Custom implementation requires significant development effort and increases security risks compared to using managed services.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.975844');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_072', 'A data loss prevention (DLP) system for a cloud storage platform must scan files for sensitive data patterns and automatically apply encryption or access restrictions. What is the MOST effective approach?', '{"A": "Use AWS Macie with S3 bucket policies and Lambda functions for automated response.", "B": "Implement custom scanning logic in Lambda functions with DynamoDB for pattern storage.", "C": "Use AWS GuardDuty with custom rules for data protection.", "D": "Use CloudWatch Logs with custom metrics for data access monitoring."}', 'A', '✔ A is correct: AWS Macie provides automated discovery of sensitive data using machine learning, while Lambda functions can implement automated responses like encryption or access restrictions based on Macie findings.

✖ B: Custom scanning logic requires significant development effort and may not provide the same level of accuracy as Macie''s ML-based detection.

✖ C: GuardDuty is for threat detection, not for data loss prevention and sensitive data discovery.

✖ D: CloudWatch Logs provides monitoring but doesn''t include data scanning and classification capabilities.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.980843');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_073', 'An enterprise application needs a single sign-on (SSO) solution that integrates with Active Directory and supports role-based access control across multiple AWS accounts. What is the MOST secure and scalable approach?', '{"A": "Use AWS SSO with AWS Organizations and Active Directory integration.", "B": "Use Amazon Cognito User Pools with custom federation logic.", "C": "Implement custom SSO using Lambda functions and DynamoDB for user management.", "D": "Use AWS IAM Identity Center with SAML providers."}', 'A', '✔ A is correct: AWS SSO provides centralized access management across multiple AWS accounts, integrates with Active Directory, and supports role-based access control. It''s specifically designed for enterprise SSO scenarios.

✖ B: Cognito User Pools is for application-level authentication, not for enterprise SSO across multiple AWS accounts.

✖ C: Custom implementation requires significant development effort and doesn''t provide the same level of integration and security.

✖ D: IAM Identity Center is the new name for AWS SSO, but the integration with Active Directory and Organizations provides the complete solution.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.985251');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_074', 'A compliance monitoring system for a healthcare application must monitor data access patterns, detect unauthorized access attempts, and generate compliance reports. What AWS service combination should be used?', '{"A": "Use AWS Config with custom rules, CloudTrail for API monitoring, and CloudWatch for alerting.", "B": "Use AWS GuardDuty with custom threat detection rules and S3 for report storage.", "C": "Use CloudWatch Logs with custom metrics and Lambda functions for compliance checking.", "D": "Use AWS Security Hub with custom security standards and automated remediation."}', 'A', '✔ A is correct: AWS Config monitors resource configuration compliance, CloudTrail logs all API access for audit purposes, and CloudWatch provides alerting and monitoring capabilities. This combination provides comprehensive compliance monitoring.

✖ B: GuardDuty is for threat detection, not for compliance monitoring and reporting.

✖ C: CloudWatch Logs with custom metrics doesn''t provide the same level of compliance monitoring as dedicated compliance services.

✖ D: Security Hub is for security posture management, not specifically for healthcare compliance monitoring.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.990635');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_075', 'A microservices application needs a secure network architecture where services communicate securely within a VPC and access external APIs through a controlled gateway. What is the MOST secure network design?', '{"A": "Use private subnets for all services, NAT Gateway for outbound internet access, and VPC endpoints for AWS services.", "B": "Use public subnets for all services with security groups for access control.", "C": "Use a mix of public and private subnets with internet gateway for all external access.", "D": "Use private subnets with VPC peering for cross-region communication."}', 'A', '✔ A is correct: Private subnets provide network isolation, NAT Gateway allows controlled outbound internet access, and VPC endpoints enable secure access to AWS services without internet exposure. This design maximizes security while maintaining functionality.

✖ B: Public subnets expose services to the internet, creating unnecessary security risks.

✖ C: Internet gateway for all external access bypasses security controls and monitoring.

✖ D: VPC peering is for connecting VPCs, not for controlling external API access.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.994847');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_076', 'A secure backup system for customer data must encrypt backups, implement access controls, and provide disaster recovery capabilities. What is the MOST secure approach?', '{"A": "Use AWS Backup with KMS encryption, IAM access control, and cross-region replication.", "B": "Use S3 with lifecycle policies, server-side encryption, and custom backup scripts.", "C": "Use DynamoDB point-in-time recovery with encryption enabled.", "D": "Use RDS automated backups with encryption and custom retention policies."}', 'A', '✔ A is correct: AWS Backup provides centralized backup management with KMS encryption, IAM-based access control, and cross-region replication for disaster recovery. It''s specifically designed for secure, compliant backup solutions.

✖ B: S3 with lifecycle policies requires custom implementation and doesn''t provide the same level of backup management features.

✖ C: DynamoDB point-in-time recovery is limited to DynamoDB and doesn''t provide comprehensive backup management.

✖ D: RDS automated backups are database-specific and don''t provide centralized backup management.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:45.998813');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_077', 'A financial services application needs a secure API gateway that prevents common web attacks, implements rate limiting, and provides detailed access logging. What security measures should be implemented?', '{"A": "Use API Gateway with AWS WAF integration, usage plans for rate limiting, and CloudWatch Logs for access logging.", "B": "Use Application Load Balancer with security groups and custom logging to S3.", "C": "Use CloudFront with Lambda@Edge for security and custom access control.", "D": "Use API Gateway with custom Lambda authorizers and DynamoDB for logging."}', 'A', '✔ A is correct: API Gateway with WAF provides protection against common web attacks, usage plans implement rate limiting, and CloudWatch Logs provides comprehensive access logging. This combination provides complete API security.

✖ B: ALB doesn''t provide the same level of API management features and security controls as API Gateway.

✖ C: CloudFront is for content delivery, not for API security and management.

✖ D: Custom Lambda authorizers add complexity and don''t provide the same level of security features as WAF.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:46.007941');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_078', 'A mobile application needs a biometric authentication system that supports fingerprint, face recognition, and fallback to traditional authentication methods. What is the MOST secure and user-friendly approach?', '{"A": "Use Amazon Cognito User Pools with custom authentication challenges and Lambda triggers.", "B": "Implement custom biometric authentication using Lambda functions and DynamoDB.", "C": "Use AWS IAM with hardware security key requirements for all users.", "D": "Use third-party biometric services with Cognito federation."}', 'A', '✔ A is correct: Cognito User Pools provides secure authentication infrastructure, custom authentication challenges enable biometric verification, and Lambda triggers allow integration with biometric services while maintaining security.

✖ B: Custom implementation requires significant development effort and increases security risks compared to using managed services.

✖ C: IAM is for AWS resource access, not for application-level biometric authentication.

✖ D: Third-party services may not provide the same level of integration and security as Cognito.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:46.012251');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_079', 'A threat detection system for cloud infrastructure must detect suspicious activities, provide real-time alerts, and enable automated response actions. What is the MOST effective approach?', '{"A": "Use AWS GuardDuty with CloudWatch Events for automated response and SNS for alerting.", "B": "Use CloudTrail with custom Lambda functions for threat analysis and DynamoDB for storage.", "C": "Use AWS Config with custom rules and CloudWatch for monitoring.", "D": "Use AWS Security Hub with custom security standards and automated remediation."}', 'A', '✔ A is correct: GuardDuty provides ML-based threat detection, CloudWatch Events enables automated response actions, and SNS provides real-time alerting. This combination provides comprehensive threat detection and response capabilities.

✖ B: CloudTrail with custom analysis requires significant development effort and may not provide the same level of threat detection as GuardDuty.

✖ C: AWS Config monitors resource configuration, not for threat detection and suspicious activity monitoring.

✖ D: Security Hub is for security posture management, not specifically for real-time threat detection.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:46.01861');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_080', 'An enterprise application needs a data governance system that classifies data, enforces access policies, and provides data lineage tracking. What AWS service combination should be used?', '{"A": "Use AWS Lake Formation with AWS Glue Data Catalog, IAM for access control, and CloudTrail for audit logging.", "B": "Use DynamoDB with custom classification logic and CloudWatch for monitoring.", "C": "Use S3 with bucket policies and custom metadata for data classification.", "D": "Use AWS Config with custom rules for data governance compliance."}', 'A', '✔ A is correct: Lake Formation provides data governance capabilities, Glue Data Catalog enables data classification and lineage tracking, IAM enforces access policies, and CloudTrail provides audit logging. This combination provides comprehensive data governance.

✖ B: DynamoDB is not designed for data governance and doesn''t provide data lineage tracking capabilities.

✖ C: S3 with bucket policies provides basic access control but doesn''t offer comprehensive data governance features.

✖ D: AWS Config monitors resource configuration, not for data governance and classification.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:46.022581');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_081', 'A secure deployment pipeline for containerized applications must scan container images for vulnerabilities, enforce security policies, and provide deployment approval workflows. What is the MOST secure approach?', '{"A": "Use AWS CodePipeline with ECR image scanning, AWS Config for policy enforcement, and manual approval stages.", "B": "Use GitHub Actions with custom security scanning and AWS deployment.", "C": "Use AWS CodeBuild with custom security scripts and S3 for artifact storage.", "D": "Use AWS CodeDeploy with custom deployment scripts and CloudWatch for monitoring."}', 'A', '✔ A is correct: CodePipeline provides deployment orchestration, ECR image scanning detects vulnerabilities, AWS Config enforces security policies, and manual approval stages ensure deployment control. This combination provides secure deployment automation.

✖ B: GitHub Actions with custom scanning requires significant development effort and doesn''t provide the same level of AWS integration.

✖ C: CodeBuild with custom scripts doesn''t provide the same level of security scanning and policy enforcement.

✖ D: CodeDeploy focuses on deployment strategies, not on security scanning and policy enforcement.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:46.026455');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_082', 'A customer data platform needs a data privacy system that supports data anonymization, consent management, and data subject rights (GDPR compliance). What is the MOST effective approach?', '{"A": "Use AWS Glue with custom data transformation jobs, DynamoDB for consent tracking, and Lambda functions for data subject requests.", "B": "Use Amazon Macie for data discovery and custom Lambda functions for privacy controls.", "C": "Use S3 with custom encryption and DynamoDB for privacy metadata.", "D": "Use AWS Config with custom privacy rules and CloudWatch for monitoring."}', 'A', '✔ A is correct: Security Hub provides centralized security findings, AWS Config monitors compliance, CloudTrail logs API activity, and CloudWatch enables automated response and dashboards. This combination provides comprehensive SOC capabilities.

✖ B: CloudWatch Logs with custom analysis requires significant development effort and doesn''t provide the same level of security integration.

✖ C: GuardDuty is for threat detection, not for comprehensive SOC operations and metrics dashboards.

✖ D: AWS Config alone doesn''t provide the same level of security monitoring and incident response capabilities.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:46.030018');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_083', 'A cloud infrastructure needs a security operations center (SOC) that provides centralized security monitoring, incident response automation, and security metrics dashboards. What is the MOST effective approach?', '{"A": "Use AWS Security Hub with AWS Config, CloudTrail, and CloudWatch for centralized monitoring and automated response.", "B": "Use CloudWatch Logs with custom Lambda functions for security analysis and S3 for data storage.", "C": "Use AWS GuardDuty with custom threat detection and DynamoDB for incident tracking.", "D": "Use AWS Config with custom rules and CloudWatch for security monitoring."}', 'A', '✔ A is correct: Security Hub provides centralized security findings, AWS Config monitors compliance, CloudTrail logs API activity, and CloudWatch enables automated response and dashboards. This combination provides comprehensive SOC capabilities.

✖ B: CloudWatch Logs with custom analysis requires significant development effort and doesn''t provide the same level of security integration.

✖ C: GuardDuty is for threat detection, not for comprehensive SOC operations and metrics dashboards.

✖ D: AWS Config alone doesn''t provide the same level of security monitoring and incident response capabilities.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:46.033633');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_084', 'A microservices architecture needs a zero-trust security model that implements least-privilege access, continuous verification, and micro-segmentation. What is the MOST secure approach?', '{"A": "Use AWS App Mesh with IAM roles for service authentication, security groups for network segmentation, and CloudTrail for access logging.", "B": "Use API Gateway with Lambda authorizers and DynamoDB for access control.", "C": "Use AWS WAF with custom rules and CloudWatch for monitoring.", "D": "Use AWS Shield Advanced with custom DDoS protection and monitoring."}', 'A', '✔ A is correct: App Mesh provides service-to-service authentication and authorization, IAM roles implement least-privilege access, security groups provide micro-segmentation, and CloudTrail provides continuous verification through audit logging.

✖ B: API Gateway with Lambda authorizers is for external API access, not for internal service-to-service zero-trust security.

✖ C: WAF protects against web attacks but doesn''t implement zero-trust principles for internal services.

✖ D: Shield Advanced protects against DDoS attacks but doesn''t implement zero-trust security model.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:46.039239');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_085', 'A financial services application needs an automated compliance auditing system that checks regulatory compliance, generates audit reports, and provides remediation recommendations.', '{"A": "Use AWS Config with custom compliance rules, CloudTrail for audit data, and Lambda functions for automated remediation.", "B": "Use AWS Security Hub with custom security standards and CloudWatch for monitoring.", "C": "Use CloudWatch Logs with custom compliance checking and S3 for report storage.", "D": "Use AWS GuardDuty with custom threat detection and DynamoDB for compliance tracking."}', 'A', '✔ A is correct: AWS Config monitors resource compliance with custom rules, CloudTrail provides audit data, and Lambda functions enable automated remediation. This combination provides comprehensive compliance auditing and reporting.

✖ B: Security Hub is for security posture management, not specifically for regulatory compliance auditing.

✖ C: CloudWatch Logs with custom checking requires significant development effort and doesn''t provide the same level of compliance integration.

✖ D: GuardDuty is for threat detection, not for regulatory compliance auditing and reporting.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:46.04348');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_086', 'A remote workforce needs a secure VPN solution that provides secure access to VPC resources, supports multiple authentication methods, and provides access logging. What is the MOST secure and scalable approach?', '{"A": "Use AWS Client VPN with Active Directory integration, CloudWatch Logs for access logging, and IAM for access control.", "B": "Use AWS Site-to-Site VPN with custom authentication and CloudTrail for monitoring.", "C": "Use AWS Direct Connect with custom security groups and CloudWatch for monitoring.", "D": "Use third-party VPN services with AWS integration and custom logging."}', 'A', '✔ A is correct: AWS Client VPN provides secure remote access to VPC resources, Active Directory integration supports enterprise authentication, CloudWatch Logs provides access logging, and IAM enables fine-grained access control.

✖ B: Site-to-Site VPN is for connecting networks, not for remote user access.

✖ C: Direct Connect is for dedicated network connections, not for remote user VPN access.

✖ D: Third-party VPN services may not provide the same level of AWS integration and security features.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:46.047317');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Security_087', 'A compliance system needs a data retention and archival system that automatically archives data based on retention policies, provides legal hold capabilities, and ensures data immutability.', '{"A": "Use S3 with lifecycle policies, S3 Object Lock for immutability, and Lambda functions for legal hold management.", "B": "Use DynamoDB with TTL and custom archival logic with S3 for storage.", "C": "Use AWS Glacier with custom retention policies and CloudWatch for monitoring.", "D": "Use RDS with automated backups and custom retention scripts."}', 'A', '✔ A is correct: S3 lifecycle policies provide automated archival, S3 Object Lock ensures data immutability for compliance, and Lambda functions enable legal hold management. This combination provides comprehensive data retention and compliance capabilities.

✖ B: DynamoDB TTL doesn''t provide the same level of retention policy management and immutability features.

✖ C: Glacier is for long-term storage but doesn''t provide the same level of retention policy management and legal hold capabilities.

✖ D: RDS automated backups are database-specific and don''t provide comprehensive data retention management.', 'Security', '{exam}', 'medium', 'Developer-Associate/Security question.md', '2026-01-14 03:51:46.05158');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_088', 'A video processing service needs to transcode uploaded videos into multiple formats and resolutions. The processing can take 10-30 minutes per video and must handle concurrent uploads. What is the MOST scalable architecture?', '{"A": "Use API Gateway with Lambda for synchronous video processing.", "B": "Use S3 event notifications to trigger Step Functions that orchestrate AWS Elemental MediaConvert jobs.", "C": "Use SQS queues with EC2 instances running FFmpeg for video processing.", "D": "Use CloudFront with Lambda@Edge for real-time video transcoding."}', 'B', '✔ B is correct: Step Functions can orchestrate complex video processing workflows with MediaConvert, handle variable processing times, and manage concurrent jobs efficiently. S3 event notifications automatically trigger the workflow when videos are uploaded.

✖ A: Synchronous processing would timeout for video transcoding and doesn''t scale well for concurrent uploads.

✖ C: EC2 instances with FFmpeg require significant infrastructure management and don''t provide the same level of integration as managed services.

✖ D: Lambda@Edge has limitations and isn''t suitable for complex video processing workflows.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.072742');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_089', 'A data transformation service processes CSV files and converts them to JSON format. The service must handle files up to 500 MB and provide real-time progress updates. What is the MOST efficient approach?', '{"A": "Use Lambda functions with S3 event notifications for file processing.", "B": "Use AWS Glue with S3 event notifications and Lambda for progress tracking.", "C": "Use EC2 instances with SQS queues for job distribution.", "D": "Use API Gateway with Lambda for direct file upload and processing."}', 'B', '✔ B is correct: AWS Glue is purpose-built for data transformation and can handle large files efficiently. S3 event notifications trigger the Glue job, and Lambda can provide progress tracking through CloudWatch integration.

✖ A: Lambda has memory and timeout limitations that make it unsuitable for 500 MB files.

✖ C: EC2 instances require significant infrastructure management and don''t provide the same level of integration.

✖ D: API Gateway has payload size limits and Lambda has execution time constraints.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.076351');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_090', 'A real-time chat application needs to support thousands of concurrent users with message delivery guarantees. The application must handle message persistence and offline message delivery. What architecture should be used?', '{"A": "Use API Gateway WebSocket API with DynamoDB for message storage and SQS for offline delivery.", "B": "Use SQS FIFO queues with Lambda functions for message processing.", "C": "Use ElastiCache for Redis with pub/sub for real-time messaging.", "D": "Use EventBridge with Lambda functions for message routing."}', 'A', '✔ A is correct: API Gateway WebSocket API provides real-time bidirectional communication, DynamoDB handles message persistence, and SQS can manage offline message delivery. This combination provides scalability and reliability.

✖ B: SQS FIFO queues don''t provide real-time bidirectional communication needed for chat applications.

✖ C: ElastiCache Redis doesn''t provide message persistence and offline delivery capabilities.

✖ D: EventBridge is for event routing, not for real-time bidirectional communication.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.081557');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_091', 'An automated backup system needs to create daily backups of DynamoDB tables and S3 buckets. The system must handle large datasets and provide backup verification. What is the MOST reliable approach?', '{"A": "Use AWS Backup service with automated scheduling and verification.", "B": "Use Lambda functions with CloudWatch Events to trigger backup operations.", "C": "Use Step Functions to orchestrate backup workflows with manual verification.", "D": "Use EC2 instances with cron jobs to perform backup operations."}', 'A', '✔ A is correct: AWS Backup provides centralized backup management with automated scheduling, cross-region backup, and built-in verification. It''s specifically designed for AWS service backups and provides comprehensive monitoring.

✖ B: Lambda functions have timeout limitations and don''t provide the same level of backup management features.

✖ C: Step Functions would require significant custom development for backup verification.

✖ D: EC2 instances require infrastructure management and don''t provide the same level of integration.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.085595');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_092', 'A multi-channel notification system needs to send personalized messages to users through email, SMS, and push notifications.', '{"A": "Use Amazon SNS with SQS for message queuing and Lambda for personalization.", "B": "Use Amazon SES for email, SNS for SMS, and Pinpoint for push notifications.", "C": "Use EventBridge with Lambda functions for message routing and delivery tracking.", "D": "Use SQS queues with separate Lambda functions for each notification channel."}', 'A', '✔ A is correct: SNS provides multi-channel messaging capabilities, SQS handles message queuing for high throughput, and Lambda can handle message personalization and delivery status tracking.

✖ B: Using separate services for each channel adds complexity and doesn''t provide unified delivery tracking.

✖ C: EventBridge is for event routing, not for multi-channel notification delivery.

✖ D: Separate Lambda functions for each channel increase complexity and don''t provide unified management.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.094212');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_093', 'A developer is implementing a log analysis service that processes application logs from multiple sources.', '{"A": "Use CloudWatch Logs with Lambda functions for log processing and DynamoDB for storage.", "B": "Use Kinesis Data Streams with Kinesis Data Analytics for real-time log processing.", "C": "Use S3 with Athena for log storage and analysis with Lambda for data extraction.", "D": "Use ElastiCache for Redis with Lambda functions for real-time log processing."}', 'C', '✔ C is correct: S3 provides cost-effective log storage, Athena enables SQL-based log analysis, and Lambda can handle data extraction and transformation. This combination provides scalability and cost-effectiveness for log analysis.

✖ A: CloudWatch Logs with Lambda has limitations for complex log analysis and anomaly detection.

✖ B: Kinesis Data Analytics is more suitable for real-time streaming, not batch log analysis.

✖ D: ElastiCache Redis is not suitable for large-scale log storage and analysis.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.109056');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_094', 'An application needs to support multiple API versions (v1, v2, v3) simultaneously. The API must maintain backward compatibility and allow gradual migration of clients.', '{"A": "Create separate API Gateway APIs for each version.", "B": "Use API Gateway with Lambda authorizers to route requests based on version headers.", "C": "Use Application Load Balancer with different target groups for each version.", "D": "Use CloudFront with Lambda@Edge for version-based routing."}', 'B', '✔ B is correct: API Gateway with Lambda authorizers can inspect version headers and route requests to appropriate Lambda functions or backend services. This approach maintains a single API endpoint while supporting multiple versions.

✖ A: Separate APIs increase management overhead and don''t provide unified versioning strategy.

✖ C: ALB doesn''t provide the same level of API management features as API Gateway.

✖ D: Lambda@Edge adds complexity and latency for simple version routing.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.113485');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_141', 'TravelCompanion is building a mobile application backend that needs to support offline data synchronization. Users should be able to work offline and sync their travel itineraries when connectivity is restored.', '{"A": "Amazon DynamoDB with DynamoDB Streams.", "B": "AWS AppSync with conflict resolution.", "C": "Amazon RDS with read replicas.", "D": "Amazon S3 with versioning enabled."}', 'B', '✔ B is correct: AWS AppSync is specifically designed for offline scenarios with built-in conflict resolution strategies. It provides SDKs that handle offline queuing and automatic synchronization.

✖ A: DynamoDB Streams don''t provide offline synchronization capabilities for mobile clients.

✖ C: RDS read replicas are for scaling reads, not for offline synchronization.

✖ D: S3 versioning is for object versioning, not for structured data synchronization with conflict resolution.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.395528');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_096', 'A business process automation system needs to handle complex workflows with conditional logic, parallel processing, and error handling. The system must provide workflow monitoring and audit trails.', '{"A": "Use AWS Step Functions with state machine definitions for workflow orchestration.", "B": "Use SQS queues with Lambda functions for workflow processing.", "C": "Use EventBridge with Lambda functions for workflow routing.", "D": "Use DynamoDB with Lambda functions for workflow state management."}', 'A', '✔ A is correct: Step Functions provides visual workflow design, built-in error handling, parallel processing, and comprehensive monitoring. It''s specifically designed for complex business process automation with audit trails.

✖ B: SQS with Lambda requires significant custom development for complex workflow logic and monitoring.

✖ C: EventBridge is for event routing, not for complex workflow orchestration.

✖ D: DynamoDB with Lambda requires custom workflow engine development and doesn''t provide built-in monitoring.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.122599');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_097', 'A content delivery system needs to serve static assets (images, videos, documents) with global distribution and caching.', '{"A": "Use Amazon CloudFront with S3 as origin and Lambda@Edge for custom logic.", "B": "Use Application Load Balancer with EC2 instances for content serving.", "C": "Use API Gateway with Lambda functions for content delivery.", "D": "Use ElastiCache for Redis with CloudFront for caching."}', 'A', '✔ A is correct: CloudFront provides global content delivery with edge caching, S3 serves as the origin for static content, and Lambda@Edge enables custom logic at the edge. This combination provides optimal performance and cost-effectiveness.

✖ B: ALB with EC2 instances doesn''t provide global distribution and requires infrastructure management.

✖ C: API Gateway with Lambda is not suitable for static content delivery and doesn''t provide global caching.

✖ D: ElastiCache Redis doesn''t provide global content distribution capabilities.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.127275');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_098', 'A database migration service needs to migrate data from on-premises databases to AWS.', '{"A": "Use AWS Database Migration Service (DMS) with replication instances and CloudWatch monitoring.", "B": "Use Lambda functions with custom migration scripts and SQS for job queuing.", "C": "Use EC2 instances with database-specific migration tools and S3 for data staging.", "D": "Use Step Functions to orchestrate custom migration workflows."}', 'A', '✔ A is correct: AWS DMS is purpose-built for database migration with support for multiple database engines, minimal downtime through continuous replication, and comprehensive monitoring through CloudWatch.

✖ B: Lambda functions have limitations for large-scale database migrations and don''t provide the same level of database engine support.

✖ C: EC2 instances require significant infrastructure management and don''t provide the same level of integration.

✖ D: Step Functions would require custom development for database-specific migration logic.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.132376');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_099', 'A centralized authentication service needs to support multiple applications with single sign-on (SSO) capabilities. The service must handle user management, role-based access control, and audit logging.', '{"A": "Use Amazon Cognito User Pools with Identity Pools for application access and CloudTrail for audit logging.", "B": "Use AWS IAM with custom Lambda functions for user management and DynamoDB for audit logs.", "C": "Use API Gateway with Lambda authorizers and DynamoDB for user data storage.", "D": "Use ElastiCache for Redis with Lambda functions for session management."}', 'A', '✔ A is correct: Cognito User Pools provides user management and SSO capabilities, Identity Pools grant AWS resource access, and CloudTrail provides comprehensive audit logging. This combination provides a complete authentication solution.

✖ B: IAM is for AWS resource access, not for application-level user authentication and management.

✖ C: API Gateway with Lambda requires significant custom development for authentication features.

✖ D: ElastiCache Redis is not suitable for user management and doesn''t provide SSO capabilities.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.136608');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_100', 'An event sourcing system needs to store and replay application events. The system must handle high event throughput and provide event versioning. What is the MOST scalable architecture?', '{"A": "Use DynamoDB Streams with Lambda functions for event processing and S3 for event storage.", "B": "Use Kinesis Data Streams with Lambda functions for event processing and DynamoDB for storage.", "C": "Use SQS FIFO queues with Lambda functions for event processing and RDS for storage.", "D": "Use EventBridge with Lambda functions for event routing and S3 for storage."}', 'B', '✔ B is correct: Kinesis Data Streams provides high-throughput event streaming with ordering capabilities, Lambda handles event processing, and DynamoDB provides scalable event storage with versioning support.

✖ A: DynamoDB Streams are limited to DynamoDB table changes and don''t provide the same level of event sourcing capabilities.

✖ C: SQS FIFO queues don''t provide the same level of throughput and replay capabilities as Kinesis.

✖ D: EventBridge is for event routing, not for event sourcing and replay functionality.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.145006');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_101', 'A configuration management system needs to store and distribute application configurations across multiple environments. The system must support configuration versioning and secure access.', '{"A": "Use AWS Systems Manager Parameter Store with hierarchical organization and IAM access control.", "B": "Use DynamoDB with encryption enabled for configuration storage and Lambda for distribution.", "C": "Use S3 with versioning enabled for configuration files and CloudFront for distribution.", "D": "Use ElastiCache for Redis with encryption for configuration caching."}', 'A', '✔ A is correct: Parameter Store provides hierarchical parameter management, encryption, versioning, and IAM-based access control. It''s specifically designed for configuration management with secure access.

✖ B: DynamoDB is not designed for configuration management and doesn''t provide the same level of integration.

✖ C: S3 with versioning doesn''t provide the same level of configuration management features and secure access.

✖ D: ElastiCache Redis is not suitable for persistent configuration storage and doesn''t provide versioning.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.155987');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_102', 'A data validation service needs to validate incoming data against business rules and schemas. The service must handle high throughput and provide validation error reporting.', '{"A": "Use API Gateway with Lambda functions for validation and SQS for error handling.", "B": "Use Kinesis Data Streams with Lambda functions for validation and CloudWatch for error reporting.", "C": "Use SQS queues with Lambda functions for validation and DynamoDB for error storage.", "D": "Use EventBridge with Lambda functions for validation and SNS for error notifications."}', 'C', '✔ C is correct: SQS provides reliable message queuing for high throughput, Lambda handles data validation, and DynamoDB stores validation errors for analysis and reporting.

✖ A: API Gateway with Lambda doesn''t provide the same level of throughput as SQS-based processing.

✖ B: Kinesis Data Streams is more suitable for real-time streaming, not batch data validation.

✖ D: EventBridge is for event routing, not for high-throughput data validation.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.162912');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_103', 'A cache invalidation system needs to invalidate cached content across multiple regions when data changes.', '{"A": "Use CloudFront invalidation with SNS notifications for tracking and Lambda for automation.", "B": "Use ElastiCache for Redis with pub/sub for cache invalidation and DynamoDB for tracking.", "C": "Use API Gateway with Lambda functions for invalidation requests and SQS for queuing.", "D": "Use EventBridge with Lambda functions for invalidation routing and CloudWatch for monitoring."}', 'A', '✔ A is correct: CloudFront provides global cache invalidation, SNS notifications track invalidation status, and Lambda can automate invalidation based on data changes. This combination provides efficient global cache management.

✖ B: ElastiCache Redis doesn''t provide global cache invalidation capabilities across multiple regions.

✖ C: API Gateway with Lambda doesn''t provide the same level of cache invalidation features as CloudFront.

✖ D: EventBridge is for event routing, not for cache invalidation management.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.168414');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_104', 'A rate limiting service needs to enforce different rate limits for different user tiers and API endpoints. The service must handle high traffic and provide rate limit analytics. What is the MOST scalable approach?', '{"A": "Use API Gateway usage plans with API keys and CloudWatch for analytics.", "B": "Use ElastiCache for Redis with Lambda functions for rate limiting and DynamoDB for analytics.", "C": "Use DynamoDB with TTL for rate limit tracking and Lambda for enforcement.", "D": "Use SQS with Lambda functions for rate limit checking and CloudWatch for monitoring."}', 'A', '✔ A is correct: API Gateway usage plans provide built-in rate limiting with API keys, different tiers, and CloudWatch integration for analytics. This is the most scalable and maintainable approach.

✖ B: ElastiCache with Lambda requires custom development and doesn''t provide the same level of integration.

✖ C: DynamoDB with TTL requires custom rate limiting logic and doesn''t provide the same level of features.

✖ D: SQS with Lambda doesn''t provide real-time rate limiting capabilities needed for API protection.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.174037');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_105', 'A data encryption service needs to encrypt sensitive data before storage and provide key rotation capabilities. The service must handle multiple data types and provide audit trails. What AWS service combination should be used?', '{"A": "Use AWS KMS for key management, Lambda for encryption/decryption, and CloudTrail for audit logging.", "B": "Use DynamoDB with encryption at rest and Lambda functions for custom encryption logic.", "C": "Use S3 with server-side encryption and Lambda@Edge for client-side encryption.", "D": "Use ElastiCache for Redis with encryption and Lambda for key management."}', 'A', '✔ A is correct: KMS provides centralized key management with automatic rotation, Lambda handles encryption/decryption operations, and CloudTrail provides comprehensive audit trails for all KMS operations.

✖ B: DynamoDB encryption at rest doesn''t provide the same level of key management and rotation capabilities.

✖ C: S3 server-side encryption doesn''t provide custom encryption logic for different data types.

✖ D: ElastiCache Redis is not suitable for persistent encrypted data storage.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.178983');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_106', 'A data synchronization service needs to keep data consistent across multiple databases and regions.', '{"A": "Use DynamoDB Global Tables with conflict resolution and CloudWatch for monitoring.", "B": "Use RDS with read replicas and Lambda functions for synchronization logic.", "C": "Use SQS queues with Lambda functions for data synchronization and DynamoDB for status tracking.", "D": "Use EventBridge with Lambda functions for synchronization events and CloudWatch for monitoring."}', 'A', '✔ A is correct: API Gateway supports OpenAPI/Swagger specifications for automatic documentation generation, and Lambda can handle custom documentation logic and interactive testing capabilities.

✖ B: S3 with CloudFront doesn''t provide the same level of API documentation integration and interactive testing.

✖ C: DynamoDB is not designed for API documentation storage and serving.

✖ D: ElastiCache Redis is not suitable for API documentation storage and doesn''t provide interactive testing.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.182974');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_107', 'An API documentation system needs to automatically generate and maintain API documentation from code.', '{"A": "Use API Gateway with OpenAPI/Swagger integration and Lambda for documentation generation.", "B": "Use S3 for documentation storage, CloudFront for delivery, and Lambda for generation.", "C": "Use DynamoDB for documentation storage and API Gateway for documentation serving.", "D": "Use ElastiCache for Redis with Lambda functions for documentation caching."}', 'A', '✔ A is correct: API Gateway supports OpenAPI/Swagger specifications for automatic documentation generation, and Lambda can handle custom documentation logic and interactive testing capabilities.

✖ B: S3 with CloudFront doesn''t provide the same level of API documentation integration and interactive testing.

✖ C: DynamoDB is not designed for API documentation storage and serving.

✖ D: ElastiCache Redis is not suitable for API documentation storage and doesn''t provide interactive testing.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.191984');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_108', 'A data archiving system needs to automatically move old data to cost-effective storage and provide data retrieval capabilities.', '{"A": "Use S3 lifecycle policies with S3 Glacier for archiving and Lambda for retrieval automation.", "B": "Use DynamoDB with TTL and S3 for archive storage with custom retrieval logic.", "C": "Use RDS with automated backups and S3 for archive storage.", "D": "Use ElastiCache for Redis with Lambda functions for archive management."}', 'A', '✔ A is correct: S3 lifecycle policies provide automated data movement to cost-effective Glacier storage, and Lambda can handle archive retrieval automation. This combination provides the most cost-effective archiving solution.

✖ B: DynamoDB TTL doesn''t provide the same level of cost-effective archiving as S3 Glacier.

✖ C: RDS automated backups don''t provide the same level of archive lifecycle management.

✖ D: ElastiCache Redis is not suitable for data archiving and doesn''t provide cost-effective storage.[SET 2] Domain 1: Development with AWS Services

Lesson Notes', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.19878');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_109', 'CloudMetrics Inc is building a monitoring application that needs to collect custom metrics from multiple EC2 instances and store them for historical analysis.', '{"A": "Use CloudWatch PutMetricData API directly from each EC2 instance.", "B": "Use CloudWatch Agent on EC2 instances with CloudWatch Logs for metric collection.", "C": "Use Kinesis Data Streams to buffer metrics, then Lambda to process and send to CloudWatch.", "D": "Use SQS queues to buffer metrics, then EC2 workers to process and send to CloudWatch."}', 'A', '✔ A is correct: CloudWatch PutMetricData API is designed for high-frequency metric collection and can handle up to 150 transactions per second per metric. It provides built-in aggregation and is the most direct and scalable approach for custom metrics.

✖ B: CloudWatch Agent is for system metrics, not custom application metrics, and Logs are not designed for high-frequency metric collection.

✖ C: Kinesis adds unnecessary complexity and cost for simple metric collection when CloudWatch API can handle the load directly.

✖ D: SQS with EC2 workers adds infrastructure complexity and cost when CloudWatch API is sufficient.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.203291');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_110', 'DataSync Corp is implementing a data synchronization service that needs to copy large datasets between S3 buckets in different regions. The service must handle datasets up to 10 TB and provide progress tracking.', '{"A": "Use AWS DataSync service with S3 as source and destination.", "B": "Use Lambda functions with S3 SDK to copy objects between buckets.", "C": "Use EC2 instances with AWS CLI to perform S3-to-S3 transfers.", "D": "Use AWS Transfer for SFTP to handle the data transfers."}', 'A', '✔ A is correct: AWS DataSync is purpose-built for large-scale data transfers between S3 buckets. It provides automatic parallelization, built-in progress tracking, and optimized network utilization for cross-region transfers.

✖ B: Lambda has memory and timeout limitations that make it unsuitable for 10 TB datasets.

✖ C: EC2 instances would require manual orchestration and don''t provide the same level of optimization as DataSync.

✖ D: Transfer for SFTP is for file transfer protocols, not for S3-to-S3 transfers.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.208584');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_111', 'EventProcessor is building a real-time event processing system that needs to handle events from multiple sources (IoT devices, web applications, mobile apps).', '{"A": "Use SQS Standard queues with Lambda functions for processing.", "B": "Use SQS FIFO queues with Lambda functions and message group IDs.", "C": "Use Kinesis Data Streams with Lambda functions for processing.", "D": "Use EventBridge with Lambda functions for event routing and processing."}', 'B', '✔ B is correct: SQS FIFO queues provide exactly-once processing and message ordering within message groups. Using the source ID as the message group ID ensures events from each source are processed in order.

✖ A: Standard queues don''t guarantee exactly-once processing or message ordering.

✖ C: Kinesis provides ordering within partitions but doesn''t guarantee exactly-once processing.

✖ D: EventBridge doesn''t provide exactly-once processing guarantees.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.212527');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_112', 'CacheManager is implementing a distributed caching solution for their web application. The cache needs to support complex data structures (lists, sets, sorted sets) and provide automatic failover.', '{"A": "Use Amazon ElastiCache for Redis with Multi-AZ deployment.", "B": "Use Amazon ElastiCache for Memcached with Auto Discovery.", "C": "Use DynamoDB with DAX for caching frequently accessed data.", "D": "Use CloudFront with custom cache behaviors for application data."}', 'A', '✔ A is correct: ElastiCache for Redis supports complex data structures (lists, sets, sorted sets) and provides Multi-AZ deployment for automatic failover. It''s specifically designed for distributed caching scenarios.

✖ B: Memcached doesn''t support complex data structures like sorted sets and lists.

✖ C: DAX is for DynamoDB acceleration, not for general-purpose caching with complex data structures.

✖ D: CloudFront is for content delivery, not for application-level caching with complex data structures.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.222969');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_113', 'FileProcessor needs to implement a system that processes uploaded files and generates multiple output formats. The processing time varies significantly based on file size and complexity.', '{"A": "Use API Gateway with Lambda for synchronous processing and SNS for notifications.", "B": "Use S3 event notifications to trigger Step Functions, with SNS for completion notifications.", "C": "Use API Gateway with Lambda for file upload, SQS for processing queue, and WebSocket for real-time updates.", "D": "Use CloudFront with Lambda@Edge for processing and SNS for notifications."}', 'B', '✔ B is correct: Step Functions can orchestrate complex file processing workflows with multiple steps, handle variable processing times, and integrate with SNS for notifications. S3 event notifications automatically trigger the workflow.

✖ A: Synchronous processing would timeout for large files and provide poor user experience.

✖ C: WebSocket adds complexity for a simple notification requirement.

✖ D: Lambda@Edge has limitations and isn''t suitable for complex file processing workflows.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.228322');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_114', 'APIGateway Corp is building a REST API that needs to support multiple authentication methods (API keys, JWT tokens, OAuth) and provide different rate limits for different user tiers. What is the MOST maintainable approach?', '{"A": "Implement authentication logic in each Lambda function backing the API endpoints.", "B": "Use API Gateway Lambda authorizers with usage plans and API keys.", "C": "Use AWS WAF with custom rules for authentication and rate limiting.", "D": "Use Application Load Balancer with Lambda functions for authentication."}', 'B', '✔ B is correct: API Gateway Lambda authorizers can handle multiple authentication methods and return different IAM policies. Usage plans with API keys provide built-in rate limiting capabilities for different user tiers.

✖ A: Implementing authentication in each function violates DRY principle and increases maintenance overhead.

✖ C: WAF is for web application firewall rules, not for API authentication and rate limiting.

✖ D: ALB doesn''t provide the same level of API management features as API Gateway.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.233317');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_115', 'DatabaseOptimizer is working with a DynamoDB table that stores user profiles. The application frequently queries users by email address and by registration date range. What is the MOST efficient table design?', '{"A": "Use email as the partition key and registration date as the sort key.", "B": "Use user ID as the partition key and create a Global Secondary Index on email.", "C": "Use email as the partition key and create a Global Secondary Index on registration date.", "D": "Use user ID as the partition key and create two Global Secondary Indexes - one on email and one on registration date."}', 'D', '✔ D is correct: Using user ID as the partition key provides even distribution, while separate GSIs on email and registration date allow efficient queries for both access patterns without affecting the main table''s performance.

✖ A: Using email as partition key could lead to hot partitions if many users have similar email domains.

✖ B: A single GSI on email doesn''t support efficient date range queries.

✖ C: A single GSI on registration date doesn''t support efficient email lookups.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.242773');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_116', 'MessageBroker is implementing a publish-subscribe system that needs to support message filtering, dead letter queues, and message retention policies.', '{"A": "Use Amazon SNS with SQS subscriptions for message filtering and DLQ support.", "B": "Use Amazon MQ with ActiveMQ for full message broker capabilities.", "C": "Use SQS FIFO queues with message group IDs for ordering and DLQ support.", "D": "Use EventBridge with SQS targets for event routing and processing."}', 'A', '✔ A is correct: SNS with SQS subscriptions provides pub/sub messaging with message filtering, dead letter queues, and retention policies. SQS FIFO subscriptions can provide message ordering within topics.

✖ B: Amazon MQ adds unnecessary complexity and cost for a simple pub/sub requirement.

✖ C: SQS FIFO alone doesn''t provide pub/sub capabilities or message filtering.

✖ D: EventBridge is for event routing, not for general-purpose pub/sub messaging.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.246866');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_117', 'ImageResizer is building a service that processes user-uploaded images and creates multiple thumbnail sizes. The service must handle concurrent uploads and provide progress updates. What is the MOST scalable architecture?', '{"A": "Use API Gateway with Lambda for synchronous image processing.", "B": "Use S3 event notifications to trigger Lambda functions for each thumbnail size.", "C": "Use S3 event notifications to trigger Step Functions that orchestrate multiple Lambda functions.", "D": "Use CloudFront with Lambda@Edge for real-time image processing."}', 'C', '✔ C is correct: Step Functions can orchestrate multiple Lambda functions to create different thumbnail sizes in parallel. This approach handles concurrent uploads efficiently and can provide progress tracking through the workflow.

✖ A: Synchronous processing would timeout for large images and doesn''t scale well for concurrent uploads.

✖ B: Multiple S3 event notifications for the same object can cause race conditions and don''t provide progress tracking.

✖ D: Lambda@Edge has limitations and isn''t suitable for complex image processing workflows.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.253483');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_118', 'DataAnalytics Corp is building a real-time analytics platform that needs to process streaming data from multiple sources and provide interactive dashboards.', '{"A": "Use Kinesis Data Streams with Lambda functions for processing and CloudWatch for dashboards.", "B": "Use Kinesis Data Streams with Kinesis Data Analytics for processing and QuickSight for dashboards.", "C": "Use SQS queues with Lambda functions for processing and DynamoDB for storage.", "D": "Use EventBridge with Lambda functions for processing and RDS for storage."}', 'B', '✔ B is correct: Kinesis Data Analytics is purpose-built for real-time stream processing with SQL-like queries for complex aggregations. QuickSight provides interactive dashboards with real-time data connectivity.

✖ A: Lambda functions are not optimized for complex stream processing and aggregations.

✖ C: SQS with Lambda doesn''t provide the same level of stream processing capabilities as Kinesis Data Analytics.

✖ D: EventBridge is for event routing, not for complex stream processing and analytics.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.26312');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_119', 'SecurityScanner is implementing a code scanning service that analyzes uploaded source code for security vulnerabilities. The scanning process can take several minutes and must be secure.', '{"A": "Use API Gateway with Lambda for synchronous code scanning.", "B": "Use S3 for code storage, SQS for job queuing, and EC2 instances for scanning.", "C": "Use S3 for code storage, Step Functions for orchestration, and Lambda for scanning.", "D": "Use CloudFront with Lambda@Edge for real-time code analysis."}', 'B', '✔ B is correct: EC2 instances provide the compute power needed for code scanning, while SQS handles job queuing and S3 provides secure storage. This approach can handle variable processing times and provides isolation for security scanning.

✖ A: Lambda has timeout limitations and memory constraints that make it unsuitable for complex code scanning.

✖ C: Lambda functions are not suitable for resource-intensive code scanning tasks.

✖ D: Lambda@Edge has limitations and isn''t designed for complex code analysis.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.277068');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_120', 'NotificationService is building a multi-channel notification system that supports email, SMS, and push notifications. The system must handle delivery failures and provide delivery status tracking.', '{"A": "Use SNS for message routing and SES for email delivery with SQS for failure handling.", "B": "Use SQS queues for each notification type with Lambda functions for delivery.", "C": "Use EventBridge for event routing with Lambda functions for multi-channel delivery.", "D": "Use API Gateway with Lambda for notification processing and SNS for delivery."}', 'A', '✔ A is correct: SNS provides pub/sub messaging with native support for multiple protocols. SES handles email delivery with built-in failure handling, while SQS can be used for dead letter queues to handle delivery failures.

✖ B: SQS doesn''t natively support multiple notification protocols like SMS and push notifications.

✖ C: EventBridge is for application integration, not for multi-channel notification delivery.

✖ D: API Gateway adds unnecessary complexity for a simple notification requirement.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.281725');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_121', 'DataWarehouse Corp is building a data warehouse that needs to store and analyze large volumes of structured and semi-structured data.', '{"A": "Use Amazon Redshift for data warehousing with S3 for data storage.", "B": "Use Amazon RDS with read replicas for scaling and performance.", "C": "Use DynamoDB with Global Secondary Indexes for flexible querying.", "D": "Use Amazon Aurora with serverless scaling for cost optimization."}', 'A', '✔ A is correct: Amazon Redshift is purpose-built for data warehousing with columnar storage, parallel processing, and optimized query performance. It supports complex SQL queries and integrates well with S3 for data storage.

✖ B: RDS is for transactional databases, not for data warehousing workloads.

✖ C: DynamoDB is a NoSQL database and doesn''t support complex SQL queries.

✖ D: Aurora is for transactional workloads, not for data warehousing with complex analytics.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.292371');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_122', 'WorkflowEngine is implementing a business process automation system that needs to handle complex workflows with conditional branching, error handling, and human approval steps. What AWS service is MOST suitable?', '{"A": "Use AWS Step Functions with Lambda functions for workflow orchestration.", "B": "Use SQS queues with Lambda functions for workflow processing.", "C": "Use EventBridge with Lambda functions for event-driven workflows.", "D": "Use API Gateway with Lambda for workflow management."}', 'A', '✔ A is correct: Step Functions is purpose-built for workflow orchestration with built-in support for conditional branching, error handling, retry logic, and human approval steps through task tokens.

✖ B: SQS with Lambda requires custom implementation for workflow logic and doesn''t provide built-in error handling or human approval capabilities.

✖ C: EventBridge is for event routing, not for complex workflow orchestration.

✖ D: API Gateway is for API management, not for workflow orchestration.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.29861');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_123', 'ContentDelivery is building a global content delivery system that needs to serve static assets (images, videos, documents) with low latency worldwide.', '{"A": "Use CloudFront with S3 origin for global content delivery.", "B": "Use Application Load Balancer with S3 backend for content serving.", "C": "Use API Gateway with Lambda for content delivery and caching.", "D": "Use Route 53 with S3 for global content distribution."}', 'A', '✔ A is correct: CloudFront is a global CDN that provides low-latency content delivery worldwide. It supports custom domain names, SSL certificates, and integrates seamlessly with S3 as an origin.

✖ B: ALB doesn''t provide global content delivery capabilities like CloudFront.

✖ C: API Gateway with Lambda is not suitable for serving static content efficiently.

✖ D: Route 53 is for DNS routing, not for content delivery and caching.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.305436');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_124', 'BackupService is implementing an automated backup system for EC2 instances and RDS databases. The system must support different retention policies and provide backup verification. What is the MOST reliable approach?', '{"A": "Use AWS Backup service for centralized backup management.", "B": "Use Lambda functions with AWS SDK to create and manage backups.", "C": "Use CloudWatch Events to trigger backup scripts on EC2 instances.", "D": "Use S3 lifecycle policies with custom backup scripts."}', 'A', '✔ A is correct: AWS Backup provides centralized backup management for multiple AWS services including EC2 and RDS. It supports different retention policies, backup verification, and automated scheduling.

✖ B: Custom Lambda functions require significant development effort and don''t provide the same level of integration as AWS Backup.

✖ C: CloudWatch Events with custom scripts is error-prone and doesn''t provide centralized management.

✖ D: S3 lifecycle policies are for object lifecycle management, not for EC2 and RDS backups.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.310467');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_125', 'LogAggregator is building a centralized logging system that needs to collect logs from multiple AWS services and on-premises systems. The system must support log search, analysis, and alerting.', '{"A": "Use CloudWatch Logs with CloudWatch Insights for log analysis.", "B": "Use Amazon OpenSearch Service with Logstash for log collection and analysis.", "C": "Use S3 with Athena for log storage and querying.", "D": "Use Kinesis Data Firehose with Lambda for log processing and storage."}', 'B', '✔ B is correct: OpenSearch Service provides powerful log search and analysis capabilities with Kibana dashboards. Logstash can collect logs from multiple sources and send them to OpenSearch for centralized analysis.

✖ A: CloudWatch Logs is limited to AWS services and doesn''t support on-premises log collection.

✖ C: S3 with Athena is for data lake analytics, not for real-time log search and analysis.

✖ D: Kinesis Data Firehose is for data delivery, not for log search and analysis.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.323513');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_126', 'ConfigurationManager is implementing a configuration management system that needs to store application configurations, secrets, and feature flags.', '{"A": "Use AWS Systems Manager Parameter Store for configurations and AWS Secrets Manager for secrets.", "B": "Use DynamoDB for configuration storage with encryption enabled.", "C": "Use S3 for configuration files with versioning and encryption.", "D": "Use RDS for configuration storage with encryption at rest."}', 'A', '✔ A is correct: Parameter Store is designed for configuration management with versioning and access control. Secrets Manager is purpose-built for secret storage with automatic rotation and encryption.

✖ B: DynamoDB is not designed for configuration management and doesn''t provide the same level of features as Parameter Store.

✖ C: S3 requires custom implementation for configuration management and doesn''t provide built-in access control features.

✖ D: RDS is for transactional data, not for configuration management.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.327904');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_127', 'DataPipeline is building an ETL pipeline that needs to process data from multiple sources, transform it, and load it into a data warehouse.', '{"A": "Use AWS Glue for ETL processing with scheduling and data quality features.", "B": "Use Lambda functions with EventBridge for scheduling and SQS for error handling.", "C": "Use Step Functions with Lambda for workflow orchestration and error handling.", "D": "Use Kinesis Data Analytics for real-time ETL processing."}', 'A', '✔ A is correct: AWS Glue is purpose-built for ETL processing with built-in scheduling, data quality checks, and error handling. It provides serverless ETL capabilities with automatic scaling.

✖ B: Lambda functions require custom implementation for ETL logic and don''t provide built-in data quality features.

✖ C: Step Functions is for workflow orchestration, not for ETL processing with data quality checks.

✖ D: Kinesis Data Analytics is for real-time stream processing, not for batch ETL workflows.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.33279');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_128', 'APIVersioning is implementing versioning for their REST API that supports multiple client versions. The API must maintain backward compatibility while allowing new features. What is the MOST maintainable approach?', '{"A": "Use API Gateway with multiple APIs for different versions.", "B": "Use API Gateway with Lambda authorizers to handle version routing.", "C": "Use Application Load Balancer with different target groups for each version.", "D": "Use CloudFront with Lambda@Edge for version-based routing."}', 'A', '✔ A is correct: Using separate APIs for different versions provides clear separation, allows independent deployment and scaling, and maintains backward compatibility without code complexity.

✖ B: Lambda authorizers add complexity and don''t provide the same level of API management as separate APIs.

✖ C: ALB doesn''t provide the same level of API management features as API Gateway.

✖ D: Lambda@Edge is for edge computing, not for API versioning management.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.338914');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_129', 'MonitoringDashboard is building a real-time monitoring dashboard that displays metrics from multiple AWS services and custom applications.', '{"A": "Use CloudWatch Dashboards with custom widgets and CloudWatch Alarms.", "B": "Use Amazon QuickSight for interactive dashboards with real-time data.", "C": "Use Grafana with CloudWatch data sources for custom dashboards.", "D": "Use API Gateway with Lambda for custom dashboard APIs."}', 'A', '✔ A is correct: CloudWatch Dashboards provide real-time monitoring with custom widgets and integrate seamlessly with CloudWatch Alarms for alerting. It supports metrics from multiple AWS services and custom applications.

✖ B: QuickSight is for business intelligence and analytics, not for real-time operational monitoring.

✖ C: Grafana requires additional infrastructure and doesn''t provide the same level of AWS service integration.

✖ D: API Gateway with Lambda would require significant development effort for dashboard functionality.
[SET 1] Domain 1: Development with AWS Service

Lesson Notes', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.34419');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_130', 'CloudCart, an e-commerce platform, is implementing a microservices architecture where their Order Service needs to call their Inventory Service.', '{"A": "Implement exponential backoff with jitter and circuit breaker pattern.", "B": "Use synchronous calls with increased timeout values.", "C": "Deploy multiple instances of the Inventory Service behind a load balancer.", "D": "Cache all responses from the Inventory Service indefinitely."}', 'B', '✔ B is correct: ElastiCache provides a fast, managed in-memory data store perfect for session management. It''s accessible from all EC2 instances and provides the performance needed for session operations.

✖ A: Sticky sessions don''t provide failover capability; if an instance fails, the session data is lost.

✖ C: Local storage isn''t shared across instances and EBS snapshots aren''t suitable for real-time session management.

✖ D: S3 has higher latency and isn''t optimized for the frequent read/write operations typical of session management.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.348567');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_131', 'EduTech Solutions is building a learning management system that needs to store user session data. The application runs on multiple EC2 instances behind an Application Load Balancer.', '{"A": "Enable sticky sessions on the Application Load Balancer.", "B": "Store session data in Amazon ElastiCache.", "C": "Use local instance storage with EBS snapshots.", "D": "Store session data in Amazon S3."}', 'B', '✔ B is correct: ElastiCache provides a fast, managed in-memory data store perfect for session management. It''s accessible from all EC2 instances and provides the performance needed for session operations.

✖ A: Sticky sessions don''t provide failover capability; if an instance fails, the session data is lost.

✖ C: Local storage isn''t shared across instances and EBS snapshots aren''t suitable for real-time session management.

✖ D: S3 has higher latency and isn''t optimized for the frequent read/write operations typical of session management.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.352745');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_132', 'HealthCare Connect needs to process medical records from an SQS queue using Lambda functions. The messages contain patient data updates that must be processed in the exact chronological order they were received.', '{"A": "Use a standard SQS queue with Lambda reserved concurrency set to 1.", "B": "Use a FIFO SQS queue with Lambda reserved concurrency set to 1.", "C": "Use a standard SQS queue with message group IDs.", "D": "Use multiple SQS queues, one for each type of medical record."}', 'B', '✔ B is correct: FIFO queues guarantee message ordering, and setting Lambda reserved concurrency to 1 ensures only one function executes at a time, maintaining the processing order.

✖ A: Standard queues don''t guarantee message ordering, even with concurrency set to 1.

✖ C: Message group IDs are a feature of FIFO queues, not standard queues.

✖ D: Multiple queues would complicate the architecture and wouldn''t guarantee cross-queue ordering.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.357455');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_133', 'MediaStream Corp is implementing a feature that allows content creators to upload large video files (up to 5 GB) to S3. The application needs to provide progress updates to the user interface during upload. What is the MOST efficient approach?', '{"A": "Use S3 Transfer Acceleration with single PUT operations.", "B": "Implement multipart upload with presigned URLs and client-side progress tracking.", "C": "Upload to EC2 first, then copy to S3 using AWS CLI.", "D": "Use API Gateway with Lambda to stream the upload to S3."}', 'B', '✔ B is correct: Multipart upload is designed for large files, allows parallel uploads, provides better error recovery, and enables progress tracking. Presigned URLs allow direct client-to-S3 uploads without proxying through your application.

✖ A: Single PUT operations are limited to 5 GB but don''t provide progress tracking capabilities and are less reliable for large files.

✖ C: This adds unnecessary complexity, latency, and potential failure points.

✖ D: API Gateway has payload size limits (10 MB) and Lambda has execution time limits, making this approach unsuitable.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.361417');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_134', 'AlertSystem Inc is building a notification system that needs to send messages to multiple subscribers through different channels (SMS, email, mobile push).', '{"A": "Amazon SNS with multiple topics and subscription filters.", "B": "Amazon SQS with multiple queues for different priority levels.", "C": "Amazon EventBridge with rules routing to different targets.", "D": "AWS Step Functions orchestrating multiple Lambda functions."}', 'A', '✔ A is correct: SNS is designed for pub/sub messaging and natively supports multiple protocols (SMS, email, push notifications). Topics can be used to separate critical and batch messages, while subscription filters enable fine-grained routing.

✖ B: SQS is for point-to-point messaging and doesn''t natively support multiple protocols like SMS and email.

✖ C: EventBridge is better suited for application integration and event-driven architectures, not for multi-channel notifications.

✖ D: Step Functions would add unnecessary complexity for a straightforward pub/sub scenario.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.365381');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_135', 'RetailSearch needs to implement a search feature for their product catalog containing millions of items. The search must support full-text search, faceted search by category/brand/price, and autocomplete functionality.', '{"A": "Amazon DynamoDB with Global Secondary Indexes.", "B": "Amazon RDS with full-text search indexes.", "C": "Amazon OpenSearch Service (formerly Elasticsearch).", "D": "Amazon CloudSearch."}', 'C', '✔ C is correct: Parameter Store with SecureString provides encryption at rest using AWS KMS, access control through IAM, and audit trails through CloudTrail. It''s designed specifically for storing configuration data and secrets.

✖ A: Hard-coding secrets is a security anti-pattern and makes rotation difficult.

✖ B: While environment variables can be encrypted, they''re visible in the Lambda console and don''t provide the same level of security and audit capabilities.

✖ D: DynamoDB isn''t designed for secret storage and adds unnecessary complexity.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.370089');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_136', 'WeatherApp Corp is creating a Lambda function that needs to access a third-party weather API requiring an API key. What is the MOST secure way to store and retrieve this API key?', '{"A": "Hard-code the API key in the Lambda function code.", "B": "Store the API key as a Lambda environment variable.", "C": "Store the API key in AWS Systems Manager Parameter Store as a SecureString.", "D": "Store the API key in a DynamoDB table with encryption enabled."}', 'C', '✔ C is correct: Parameter Store with SecureString provides encryption at rest using AWS KMS, access control through IAM, and audit trails through CloudTrail. It''s designed specifically for storing configuration data and secrets.

✖ A: Hard-coding secrets is a security anti-pattern and makes rotation difficult.

✖ B: While environment variables can be encrypted, they''re visible in the Lambda console and don''t provide the same level of security and audit capabilities.

✖ D: DynamoDB isn''t designed for secret storage and adds unnecessary complexity.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.374312');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_137', 'IoT Analytics is building a data processing pipeline that reads from a Kinesis Data Stream. The application needs to process sensor records in order within each device ID and must handle failures gracefully.', '{"A": "Use Kinesis Client Library (KCL) with checkpoint management.", "B": "Use Lambda with Kinesis triggers and DLQ configuration.", "C": "Poll Kinesis directly using the AWS SDK with manual offset management.", "D": "Use Kinesis Data Firehose to ensure ordered processing."}', 'A', '✔ A is correct: KCL handles complex tasks like load balancing across multiple instances, checkpointing for fault tolerance, and ensures ordered processing within partition keys. It''s the recommended approach for complex stream processing.

✖ B: Lambda with Kinesis triggers doesn''t guarantee ordered processing across failures and retries.

✖ C: Manual polling and offset management is error-prone and doesn''t provide the built-in features of KCL.

✖ D: Firehose is for data delivery, not for ordered stream processing with custom logic.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.37923');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_138', 'LegalDocs Inc needs to implement a feature where clients can download their legal documents as a ZIP file containing multiple S3 objects. The ZIP file should be generated on-demand. What is the MOST cost-effective solution?', '{"A": "Pre-generate ZIP files for all clients and store them in S3.", "B": "Use Lambda to read S3 objects, create ZIP in memory, and return via API Gateway.", "C": "Use EC2 with Auto Scaling to generate ZIP files on demand.", "D": "Use Lambda to generate presigned URLs for S3 objects and let the client create the ZIP."}', 'B', '✔ B is correct: Lambda can efficiently generate ZIP files on-demand, reading from S3 and streaming the response through API Gateway. This serverless approach minimizes costs as you only pay for actual usage.

✖ A: Pre-generating files wastes storage and may create outdated archives.

✖ C: EC2 instances would be overkill and more expensive for sporadic ZIP generation.

✖ D: While efficient, this pushes complexity to the client and may not be feasible for all client types.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.383365');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_139', 'PaymentGateway is implementing a webhook endpoint that receives notifications from an external payment processor.', '{"A": "Increase the API Gateway timeout to 30 seconds.", "B": "Use Lambda with asynchronous invocation.", "C": "Receive the webhook with Lambda, send to SQS, and return immediately.", "D": "Use EC2 with a load balancer instead of Lambda."}', 'C', '✔ C is correct: This pattern (webhook -> Lambda -> SQS -> processing Lambda) allows immediate response to the webhook while ensuring reliable asynchronous processing. SQS provides durability and retry capabilities.

✖ A: API Gateway has a maximum timeout of 29 seconds, but keeping connections open this long is inefficient and may cause client timeouts.

✖ B: Asynchronous Lambda invocation doesn''t allow you to return a custom response to the webhook caller.

✖ D: EC2 would be overengineered and more expensive for this use case.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.387453');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_140', 'SocialMedia App needs to implement rate limiting for their REST API to prevent abuse. The API should allow 1000 requests per hour per user, with the ability to burst up to 50 requests.', '{"A": "Use AWS WAF with rate-based rules.", "B": "Implement a token bucket algorithm in Lambda with ElastiCache.", "C": "Use API Gateway usage plans with API keys.", "D": "Implement rate limiting in the application code with DynamoDB counters."}', 'B', '✔ B is correct: AWS AppSync is specifically designed for offline scenarios with built-in conflict resolution strategies. It provides SDKs that handle offline queuing and automatic synchronization.

✖ A: DynamoDB Streams don''t provide offline synchronization capabilities for mobile clients.

✖ C: RDS read replicas are for scaling reads, not for offline synchronization.

✖ D: S3 versioning is for object versioning, not for structured data synchronization with conflict resolution.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.39159');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_142', 'DataCorp needs to implement a solution that processes CSV files uploaded to S3, validates the data, transforms it, and loads it into a DynamoDB table. Some files are large (up to 1 GB). What is the BEST approach?', '{"A": "Use S3 event notifications to trigger a Lambda function that processes the entire file.", "B": "Use AWS Glue for ETL processing.", "C": "Use S3 event to trigger Step Functions that orchestrate multiple Lambda functions for chunked processing.", "D": "Use Kinesis Data Firehose with data transformation."}', 'B', '✔ B is correct: AWS Glue is purpose-built for ETL operations, can handle large files efficiently, provides built-in transformations, and can write directly to DynamoDB. It''s the most appropriate service for this use case.

✖ A: Lambda has memory and time limits that make processing 1 GB files challenging.

✖ C: While this could work, it adds complexity compared to using a purpose-built ETL service.

✖ D: Firehose is for streaming data, not for processing uploaded CSV files.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.400473');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_143', 'OrderFlow Inc is implementing a feature that requires generating unique, sequential order numbers for their e-commerce application. The system must handle high concurrency during Black Friday sales and ensure no duplicates. What is the BEST approach?', '{"A": "Use DynamoDB atomic counters.", "B": "Use UUID generation in the application code.", "C": "Use RDS with auto-increment columns.", "D": "Use timestamp-based IDs with random suffixes."}', 'A', '✔ A is correct: DynamoDB atomic counters provide consistent, sequential number generation even under high concurrency. The UpdateItem operation with ADD ensures atomicity without race conditions.

✖ B: UUIDs are not sequential and don''t meet the requirement for order numbers.

✖ C: RDS auto-increment can work but may become a bottleneck under high concurrency and doesn''t scale as well as DynamoDB.

✖ D: Timestamp-based IDs might have collisions under high concurrency and aren''t truly sequential.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.404886');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_144', 'EmailService Pro needs to implement a solution that sends email notifications to users. The system must handle bounces and complaints appropriately to maintain sender reputation.', '{"A": "Amazon SES with SNS notifications for bounce and complaint handling.", "B": "Amazon SNS with email subscriptions.", "C": "Lambda function using SMTP to send emails.", "D": "Amazon WorkMail for automated email sending."}', 'B', '✔ B is correct: WebSocket connections provide real-time, bidirectional communication. This allows the server to push updates immediately when available, providing the best user experience with minimal latency.

✖ A: Polling every 5 seconds creates unnecessary load and has inherent latency.

✖ C: CloudWatch dashboards have update delays and aren''t suitable for real-time requirements.

✖ D: Client-side polling still has latency issues and creates unnecessary requests.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.409058');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_145', 'StockTracker is building a real-time analytics dashboard that displays stock market metrics from multiple data sources. The dashboard needs to update every 5 seconds with minimal latency.', '{"A": "Use API Gateway with Lambda to poll data sources every 5 seconds.", "B": "Implement WebSocket connections with API Gateway and push updates from Lambda.", "C": "Use CloudWatch dashboards with custom metrics.", "D": "Cache data in ElastiCache and poll from the client."}', 'B', '✔ B is correct: WebSocket connections provide real-time, bidirectional communication. This allows the server to push updates immediately when available, providing the best user experience with minimal latency.

✖ A: Polling every 5 seconds creates unnecessary load and has inherent latency.

✖ C: CloudWatch dashboards have update delays and aren''t suitable for real-time requirements.

✖ D: Client-side polling still has latency issues and creates unnecessary requests.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.413226');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_146', 'DocumentConverter needs to implement a file processing system where users upload documents that need to be converted to different formats.', '{"A": "Synchronous processing with Lambda and API Gateway.", "B": "Asynchronous processing with S3, SQS, and Lambda, returning a job ID for status checking.", "C": "Batch processing with AWS Batch running every hour.", "D": "Stream processing with Kinesis Data Streams."}', 'B', '✔ B is correct: Asynchronous processing with job IDs allows immediate response to users while handling variable processing times. Users can check status or be notified when processing completes.

✖ A: Synchronous processing would timeout for large files and provide poor user experience.

✖ C: Batch processing with hourly runs creates unacceptable delays for users.

✖ D: Kinesis is for streaming data, not for file processing workflows.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.417445');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_147', 'GraphQL Hub is implementing a GraphQL API that needs to aggregate data from multiple microservices and databases. The API must support real-time subscriptions for live updates. Which AWS service is MOST suitable?', '{"A": "API Gateway with REST APIs and Lambda integration.", "B": "AWS AppSync with resolvers for different data sources.", "C": "Application Load Balancer with target groups for each microservice.", "D": "Amazon MQ for message-based integration."}', 'B', '✔ B is correct: AWS AppSync is a managed GraphQL service that supports multiple data sources (DynamoDB, Lambda, HTTP endpoints) and provides built-in real-time subscription capabilities.

✖ A: API Gateway REST APIs don''t provide GraphQL or built-in subscription support.

✖ C: ALB is for load balancing, not for GraphQL API implementation.

✖ D: Amazon MQ is for message queuing, not for GraphQL APIs.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.421994');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_148', 'GameTech Studios is building a mobile gaming platform that processes user-uploaded profile pictures. Their Lambda function occasionally fails when processing large images that exceed the 15-minute timeout limit.', '{"A": "Increase the Lambda function timeout to the maximum of 15 minutes and add more memory.", "B": "Use S3 Event Notifications to trigger an SQS queue, then have the Lambda function poll the queue with a longer visibility timeout.", "C": "Implement AWS Step Functions to orchestrate multiple Lambda functions, breaking the processing into smaller tasks.", "D": "Use EC2 instances with Auto Scaling instead of Lambda for image processing."}', 'C', '✔ C is correct: AWS Step Functions allows you to break down complex workflows into smaller, manageable tasks. This approach enables you to handle large images by splitting the processing across multiple Lambda invocations, each handling a specific part of the workflow (e.g., download, resize, metadata extraction, storage).

✖ A: While increasing timeout and memory might help with some images, it doesn''t solve the fundamental issue of processing very large files that might still exceed the 15-minute limit.

✖ B: SQS with Lambda doesn''t extend the processing time limit; the Lambda function still has the same timeout constraints.

✖ D: Moving to EC2 defeats the purpose of a serverless architecture and adds unnecessary complexity and cost.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.426511');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_149', 'FinFlow Bank is creating a REST API using Amazon API Gateway that needs to handle both authenticated customers and unauthenticated visitors.', '{"A": "Create two separate API Gateway APIs, one for authenticated and one for unauthenticated users.", "B": "Use API Gateway usage plans with API keys for rate limiting and Lambda authorizers for authentication.", "C": "Implement all authentication logic within each Lambda function backing the API endpoints.", "D": "Use AWS WAF to control access based on IP addresses."}', 'B', '✔ B is correct: API Gateway usage plans with API keys provide built-in rate limiting capabilities, while Lambda authorizers can handle authentication and return policies that grant access to specific resources. This combination efficiently addresses both requirements.

✖ A: Creating separate APIs adds unnecessary complexity and maintenance overhead.

✖ C: Implementing authentication in each Lambda function violates the DRY principle and increases code complexity.

✖ D: WAF with IP-based rules doesn''t provide user-level authentication and isn''t suitable for distinguishing between authenticated and unauthenticated users.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.430771');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_150', 'SportScore Inc. needs to implement a real-time leaderboard for their mobile sports betting application.', '{"A": "Amazon RDS with read replicas and Amazon CloudFront for caching.", "B": "Amazon DynamoDB with Global Secondary Indexes and DynamoDB Streams.", "C": "Amazon ElastiCache for Redis with sorted sets and Amazon API Gateway.", "D": "Amazon Aurora Serverless with AWS AppSync subscriptions."}', 'C', '✔ C is correct: Redis sorted sets are specifically designed for leaderboard implementations, providing O(log n) complexity for score updates and range queries. ElastiCache for Redis offers in-memory performance ideal for real-time updates, while API Gateway provides the REST API interface.

✖ A: RDS with CloudFront would have higher latency and wouldn''t provide real-time updates efficiently.

✖ B: While DynamoDB can work, it''s not optimized for leaderboard queries that require sorting and ranking operations.

✖ D: Aurora Serverless would be more expensive and less performant than an in-memory solution for this use case.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.435203');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_151', 'CloudCart, an e-commerce platform, is implementing a microservices architecture where their Order Service needs to call their Inventory Service.', '{"A": "Implement exponential backoff with jitter and circuit breaker pattern.", "B": "Use synchronous calls with increased timeout values.", "C": "Deploy multiple instances of the Inventory Service behind a load balancer.", "D": "Cache all responses from the Inventory Service indefinitely."}', 'B', '✔ B is correct: ElastiCache provides a fast, managed in-memory data store perfect for session management. It''s accessible from all EC2 instances and provides the performance needed for session operations.

✖ A: Sticky sessions don''t provide failover capability; if an instance fails, the session data is lost.

✖ C: Local storage isn''t shared across instances and EBS snapshots aren''t suitable for real-time session management.

✖ D: S3 has higher latency and isn''t optimized for the frequent read/write operations typical of session management.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.439341');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_152', 'EduTech Solutions is building a learning management system that needs to store user session data. The application runs on multiple EC2 instances behind an Application Load Balancer.', '{"A": "Enable sticky sessions on the Application Load Balancer.", "B": "Store session data in Amazon ElastiCache.", "C": "Use local instance storage with EBS snapshots.", "D": "Store session data in Amazon S3."}', 'B', '✔ B is correct: ElastiCache provides a fast, managed in-memory data store perfect for session management. It''s accessible from all EC2 instances and provides the performance needed for session operations.

✖ A: Sticky sessions don''t provide failover capability; if an instance fails, the session data is lost.

✖ C: Local storage isn''t shared across instances and EBS snapshots aren''t suitable for real-time session management.

✖ D: S3 has higher latency and isn''t optimized for the frequent read/write operations typical of session management.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.443595');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_153', 'HealthCare Connect needs to process medical records from an SQS queue using Lambda functions. The messages contain patient data updates that must be processed in the exact chronological order they were received.', '{"A": "Use a standard SQS queue with Lambda reserved concurrency set to 1.", "B": "Use a FIFO SQS queue with Lambda reserved concurrency set to 1.", "C": "Use a standard SQS queue with message group IDs.", "D": "Use multiple SQS queues, one for each type of medical record."}', 'B', '✔ B is correct: FIFO queues guarantee message ordering, and setting Lambda reserved concurrency to 1 ensures only one function executes at a time, maintaining the processing order.

✖ A: Standard queues don''t guarantee message ordering, even with concurrency set to 1.

✖ C: Message group IDs are a feature of FIFO queues, not standard queues.

✖ D: Multiple queues would complicate the architecture and wouldn''t guarantee cross-queue ordering.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.447643');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_154', 'MediaStream Corp is implementing a feature that allows content creators to upload large video files (up to 5 GB) to S3. The application needs to provide progress updates to the user interface during upload. What is the MOST efficient approach?', '{"A": "Use S3 Transfer Acceleration with single PUT operations.", "B": "Implement multipart upload with presigned URLs and client-side progress tracking.", "C": "Upload to EC2 first, then copy to S3 using AWS CLI.", "D": "Use API Gateway with Lambda to stream the upload to S3."}', 'B', '✔ B is correct: Multipart upload is designed for large files, allows parallel uploads, provides better error recovery, and enables progress tracking. Presigned URLs allow direct client-to-S3 uploads without proxying through your application.

✖ A: Single PUT operations are limited to 5 GB but don''t provide progress tracking capabilities and are less reliable for large files.

✖ C: This adds unnecessary complexity, latency, and potential failure points.

✖ D: API Gateway has payload size limits (10 MB) and Lambda has execution time limits, making this approach unsuitable.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.452082');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_155', 'AlertSystem Inc is building a notification system that needs to send messages to multiple subscribers through different channels (SMS, email, mobile push).', '{"A": "Amazon SNS with multiple topics and subscription filters.", "B": "Amazon SQS with multiple queues for different priority levels.", "C": "Amazon EventBridge with rules routing to different targets.", "D": "AWS Step Functions orchestrating multiple Lambda functions."}', 'A', '✔ A is correct: SNS is designed for pub/sub messaging and natively supports multiple protocols (SMS, email, push notifications). Topics can be used to separate critical and batch messages, while subscription filters enable fine-grained routing.

✖ B: SQS is for point-to-point messaging and doesn''t natively support multiple protocols like SMS and email.

✖ C: EventBridge is better suited for application integration and event-driven architectures, not for multi-channel notifications.

✖ D: Step Functions would add unnecessary complexity for a straightforward pub/sub scenario.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.456151');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_156', 'RetailSearch needs to implement a search feature for their product catalog containing millions of items. The search must support full-text search, faceted search by category/brand/price, and autocomplete functionality.', '{"A": "Amazon DynamoDB with Global Secondary Indexes.", "B": "Amazon RDS with full-text search indexes.", "C": "Amazon OpenSearch Service (formerly Elasticsearch).", "D": "Amazon CloudSearch."}', 'C', '✔ C is correct: OpenSearch Service provides powerful full-text search capabilities, faceted search, and autocomplete features out of the box. It''s designed for complex search requirements and can handle large datasets efficiently.

✖ A: DynamoDB is not designed for full-text search and doesn''t support the required search features natively.

✖ B: RDS full-text search is limited compared to dedicated search services and doesn''t provide faceted search or autocomplete.

✖ D: CloudSearch is a simpler service that, while capable, doesn''t offer the same level of features and flexibility as OpenSearch.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.462383');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_157', 'WeatherApp Corp is creating a Lambda function that needs to access a third-party weather API requiring an API key. What is the MOST secure way to store and retrieve this API key?', '{"A": "Hard-code the API key in the Lambda function code.", "B": "Store the API key as a Lambda environment variable.", "C": "Store the API key in AWS Systems Manager Parameter Store as a SecureString.", "D": "Store the API key in a DynamoDB table with encryption enabled."}', 'C', '✔ C is correct: Parameter Store with SecureString provides encryption at rest using AWS KMS, access control through IAM, and audit trails through CloudTrail. It''s designed specifically for storing configuration data and secrets.

✖ A: Hard-coding secrets is a security anti-pattern and makes rotation difficult.

✖ B: While environment variables can be encrypted, they''re visible in the Lambda console and don''t provide the same level of security and audit capabilities.

✖ D: DynamoDB isn''t designed for secret storage and adds unnecessary complexity.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.46782');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_158', 'IoT Analytics is building a data processing pipeline that reads from a Kinesis Data Stream. The application needs to process sensor records in order within each device ID and must handle failures gracefully.', '{"A": "Use Kinesis Client Library (KCL) with checkpoint management.", "B": "Use Lambda with Kinesis triggers and DLQ configuration.", "C": "Poll Kinesis directly using the AWS SDK with manual offset management.", "D": "Use Kinesis Data Firehose to ensure ordered processing."}', 'A', '✔ A is correct: KCL handles complex tasks like load balancing across multiple instances, checkpointing for fault tolerance, and ensures ordered processing within partition keys. It''s the recommended approach for complex stream processing.

✖ B: Lambda with Kinesis triggers doesn''t guarantee ordered processing across failures and retries.

✖ C: Manual polling and offset management is error-prone and doesn''t provide the built-in features of KCL.

✖ D: Firehose is for data delivery, not for ordered stream processing with custom logic.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.472408');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_159', 'LegalDocs Inc needs to implement a feature where clients can download their legal documents as a ZIP file containing multiple S3 objects. The ZIP file should be generated on-demand. What is the MOST cost-effective solution?', '{"A": "Pre-generate ZIP files for all clients and store them in S3.", "B": "Use Lambda to read S3 objects, create ZIP in memory, and return via API Gateway.", "C": "Use EC2 with Auto Scaling to generate ZIP files on demand.", "D": "Use Lambda to generate presigned URLs for S3 objects and let the client create the ZIP."}', 'B', '✔ B is correct: Lambda can efficiently generate ZIP files on-demand, reading from S3 and streaming the response through API Gateway. This serverless approach minimizes costs as you only pay for actual usage.

✖ A: Pre-generating files wastes storage and may create outdated archives.

✖ C: EC2 instances would be overkill and more expensive for sporadic ZIP generation.

✖ D: While efficient, this pushes complexity to the client and may not be feasible for all client types.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.476696');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_160', 'PaymentGateway is implementing a webhook endpoint that receives notifications from an external payment processor.', '{"A": "Increase the API Gateway timeout to 30 seconds.", "B": "Use Lambda with asynchronous invocation.", "C": "Receive the webhook with Lambda, send to SQS, and return immediately.", "D": "Use EC2 with a load balancer instead of Lambda."}', 'C', '✔ C is correct: This pattern (webhook -> Lambda -> SQS -> processing Lambda) allows immediate response to the webhook while ensuring reliable asynchronous processing. SQS provides durability and retry capabilities.

✖ A: API Gateway has a maximum timeout of 29 seconds, but keeping connections open this long is inefficient and may cause client timeouts.

✖ B: Asynchronous Lambda invocation doesn''t allow you to return a custom response to the webhook caller.

✖ D: EC2 would be overengineered and more expensive for this use case.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.480819');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_161', 'SocialMedia App needs to implement rate limiting for their REST API to prevent abuse. The API should allow 1000 requests per hour per user, with the ability to burst up to 50 requests.', '{"A": "Use AWS WAF with rate-based rules.", "B": "Implement a token bucket algorithm in Lambda with ElastiCache.", "C": "Use API Gateway usage plans with API keys.", "D": "Implement rate limiting in the application code with DynamoDB counters."}', 'C', '✔ C is correct: API Gateway usage plans provide built-in rate limiting with configurable rates and burst limits. This is a managed solution that doesn''t require custom implementation.

✖ A: WAF rate-based rules are IP-based, not user-based, and don''t provide the fine-grained control needed.

✖ B: While this would work, it requires custom implementation when a built-in solution exists.

✖ D: DynamoDB counters would work but add latency and complexity compared to the built-in solution.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.484825');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_163', 'DataCorp needs to implement a solution that processes CSV files uploaded to S3, validates the data, transforms it, and loads it into a DynamoDB table. Some files are large (up to 1 GB). What is the BEST approach?', '{"A": "Use S3 event notifications to trigger a Lambda function that processes the entire file.", "B": "Use AWS Glue for ETL processing.", "C": "Use S3 event to trigger Step Functions that orchestrate multiple Lambda functions for chunked processing.", "D": "Use Kinesis Data Firehose with data transformation."}', 'B', '✔ B is correct: AWS Glue is purpose-built for ETL operations, can handle large files efficiently, provides built-in transformations, and can write directly to DynamoDB. It''s the most appropriate service for this use case.

✖ A: Lambda has memory and time limits that make processing 1 GB files challenging.

✖ C: While this could work, it adds complexity compared to using a purpose-built ETL service.

✖ D: Firehose is for streaming data, not for processing uploaded CSV files.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.494555');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_164', 'OrderFlow Inc is implementing a feature that requires generating unique, sequential order numbers for their e-commerce application. The system must handle high concurrency during Black Friday sales and ensure no duplicates. What is the BEST approach?', '{"A": "Use DynamoDB atomic counters.", "B": "Use UUID generation in the application code.", "C": "Use RDS with auto-increment columns.", "D": "Use timestamp-based IDs with random suffixes."}', 'A', '✔ A is correct: DynamoDB atomic counters provide consistent, sequential number generation even under high concurrency. The UpdateItem operation with ADD ensures atomicity without race conditions.

✖ B: UUIDs are not sequential and don''t meet the requirement for order numbers.

✖ C: RDS auto-increment can work but may become a bottleneck under high concurrency and doesn''t scale as well as DynamoDB.

✖ D: Timestamp-based IDs might have collisions under high concurrency and aren''t truly sequential.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.499673');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_165', 'EmailService Pro needs to implement a solution that sends email notifications to users. The system must handle bounces and complaints appropriately to maintain sender reputation.', '{"A": "Amazon SES with SNS notifications for bounce and complaint handling.", "B": "Amazon SNS with email subscriptions.", "C": "Lambda function using SMTP to send emails.", "D": "Amazon WorkMail for automated email sending."}', 'A', '✔ A is correct: Amazon SES is designed for application email sending with built-in bounce and complaint handling. SNS notifications allow you to process these events and maintain your sender reputation.

✖ B: SNS email subscriptions are for simple notifications, not for application email with bounce handling.

✖ C: Using SMTP directly doesn''t provide built-in bounce and complaint handling.

✖ D: WorkMail is for business email, not for application email sending.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.504362');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_166', 'StockTracker is building a real-time analytics dashboard that displays stock market metrics from multiple data sources. The dashboard needs to update every 5 seconds with minimal latency.', '{"A": "Use API Gateway with Lambda to poll data sources every 5 seconds.", "B": "Implement WebSocket connections with API Gateway and push updates from Lambda.", "C": "Use CloudWatch dashboards with custom metrics.", "D": "Cache data in ElastiCache and poll from the client."}', 'B', '✔ B is correct: WebSocket connections provide real-time, bidirectional communication. This allows the server to push updates immediately when available, providing the best user experience with minimal latency.

✖ A: Polling every 5 seconds creates unnecessary load and has inherent latency.

✖ C: CloudWatch dashboards have update delays and aren''t suitable for real-time requirements.

✖ D: Client-side polling still has latency issues and creates unnecessary requests.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.508371');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_167', 'DocumentConverter needs to implement a file processing system where users upload documents that need to be converted to different formats.', '{"A": "Synchronous processing with Lambda and API Gateway.", "B": "Asynchronous processing with S3, SQS, and Lambda, returning a job ID for status checking.", "C": "Batch processing with AWS Batch running every hour.", "D": "Stream processing with Kinesis Data Streams."}', 'B', '✔ B is correct: Asynchronous processing with job IDs allows immediate response to users while handling variable processing times. Users can check status or be notified when processing completes.

✖ A: Synchronous processing would timeout for large files and provide poor user experience.

✖ C: Batch processing with hourly runs creates unacceptable delays for users.

✖ D: Kinesis is for streaming data, not for file processing workflows.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.512968');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Development_168', 'GraphQL Hub is implementing a GraphQL API that needs to aggregate data from multiple microservices and databases. The API must support real-time subscriptions for live updates. Which AWS service is MOST suitable?', '{"A": "API Gateway with REST APIs and Lambda integration.", "B": "AWS AppSync with resolvers for different data sources.", "C": "Application Load Balancer with target groups for each microservice.", "D": "Amazon MQ for message-based integration."}', 'B', '✔ B is correct: AWS AppSync is a managed GraphQL service that supports multiple data sources (DynamoDB, Lambda, HTTP endpoints) and provides built-in real-time subscription capabilities.

✖ A: API Gateway REST APIs don''t provide GraphQL or built-in subscription support.

✖ C: ALB is for load balancing, not for GraphQL API implementation.

✖ D: Amazon MQ is for message queuing, not for GraphQL APIs.', 'Development', '{exam}', 'medium', 'Developer-Associate/Development question.md', '2026-01-14 03:51:46.517407');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_169', 'A security team is implementing security scanning in their deployment pipeline. They need to scan Docker images for vulnerabilities before deployment. What is the MOST appropriate approach?', '{"A": "Use AWS CodeBuild with security scanning plugins.", "B": "Use Amazon ECR with built-in vulnerability scanning.", "C": "Use AWS Security Hub for container security monitoring.", "D": "Use AWS GuardDuty for threat detection during deployment."}', 'A', '✔ A is correct: CodePipeline with CodeBuild provides managed CI/CD that integrates seamlessly with SAM. CloudFormation handles the deployment with built-in rollback capabilities and environment-specific configurations.

✖ B: While GitHub Actions can work, it requires more custom configuration and doesn''t provide the same level of AWS service integration as CodePipeline.

✖ C: Jenkins requires self-management and doesn''t provide the same level of AWS service integration.

✖ D: Amplify is more suitable for web and mobile applications, not for general serverless applications.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.541047');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_170', 'A compliance team needs to implement approval gates in their deployment pipeline. Certain deployments should require manual approval before proceeding to production. What is the MOST appropriate approach?', '{"A": "Use CodePipeline with approval actions.", "B": "Use Lambda functions to send approval notifications via SNS.", "C": "Use AWS Step Functions with manual approval states.", "D": "Use CloudWatch Events to trigger approval workflows."}', 'A', '✔ A is correct: CodePipeline with CodeBuild provides managed CI/CD that integrates seamlessly with SAM. CloudFormation handles the deployment with built-in rollback capabilities and environment-specific configurations.

✖ B: While GitHub Actions can work, it requires more custom configuration and doesn''t provide the same level of AWS service integration as CodePipeline.

✖ C: Jenkins requires self-management and doesn''t provide the same level of AWS service integration.

✖ D: Amplify is more suitable for web and mobile applications, not for general serverless applications.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.548564');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_171', 'A software development team is implementing a CI/CD pipeline for their serverless application using AWS SAM.', '{"A": "Use AWS CodePipeline with CodeBuild for SAM builds and CloudFormation for deployment.", "B": "Use GitHub Actions with AWS SAM CLI for deployment across environments.", "C": "Use Jenkins with AWS plugins for building and deploying SAM applications.", "D": "Use AWS Amplify for serverless application deployment and management."}', 'A', '✔ A is correct: CodePipeline with CodeBuild provides managed CI/CD that integrates seamlessly with SAM. CloudFormation handles the deployment with built-in rollback capabilities and environment-specific configurations.

✖ B: While GitHub Actions can work, it requires more custom configuration and doesn''t provide the same level of AWS service integration as CodePipeline.

✖ C: Jenkins requires self-management and doesn''t provide the same level of AWS service integration.

✖ D: Amplify is more suitable for web and mobile applications, not for general serverless applications.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.565529');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_172', 'CloudScale Startup is deploying a multi-container application using Amazon EKS. They need to implement canary deployment to gradually shift traffic to new versions while monitoring for issues. What is the BEST approach?', '{"A": "Use Kubernetes native rolling updates with health checks.", "B": "Use AWS CodeDeploy with EKS canary deployment configuration.", "C": "Use Application Load Balancer with weighted target groups.", "D": "Use Istio service mesh for traffic management and canary deployments."}', 'D', '✔ D is correct: Istio service mesh provides advanced traffic management capabilities including canary deployments, automatic health monitoring, and fine-grained traffic control. It''s specifically designed for Kubernetes environments.

✖ A: Native rolling updates don''t provide the same level of traffic control and monitoring as canary deployments.

✖ B: CodeDeploy with EKS is more suitable for blue-green deployments, not canary deployments.

✖ C: ALB weighted target groups require manual traffic shifting and don''t provide automatic monitoring-based decisions.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.580088');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_173', 'A DevOps team is implementing automated testing for their containerized application. They need to run unit tests, integration tests, and security scans in their CI/CD pipeline. What is the MOST appropriate testing strategy?', '{"A": "Use AWS CodeBuild with multiple build phases for different test types and security scanning.", "B": "Run all tests in a single container during the build process.", "C": "Use separate ECS tasks for each test type and orchestrate with Step Functions.", "D": "Use EC2 instances with Docker for running all tests in parallel."}', 'A', '✔ A is correct: CodeBuild supports multiple build phases that can run different test types sequentially or in parallel. It provides the flexibility to run unit tests, integration tests, and security scans with appropriate timeouts and reporting.

✖ B: Running all tests in a single container would hit timeout limits and doesn''t provide proper isolation between test types.

✖ C: Using separate ECS tasks adds unnecessary complexity for testing orchestration.

✖ D: EC2 instances would be overkill and more expensive for testing compared to CodeBuild.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.584847');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_174', 'A cloud architect needs to manage environment-specific configurations for their Lambda functions across multiple deployment stages.', '{"A": "Use Lambda environment variables with different values for each stage.", "B": "Use AWS Systems Manager Parameter Store with stage-specific parameters and hierarchical organization.", "C": "Use DynamoDB to store configuration data for each environment.", "D": "Use S3 to store configuration files for each deployment stage."}', 'B', '✔ B is correct: Parameter Store provides hierarchical parameter management, encryption, and environment-specific configurations. It integrates well with Lambda and provides secure access to configuration data with proper organization.

✖ A: Environment variables are limited in size and don''t provide the same level of management as Parameter Store.

✖ C: DynamoDB adds unnecessary complexity and cost for configuration management.

✖ D: S3 configuration files require additional parsing and don''t provide the same level of integration.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.590031');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_175', 'A development team is deploying a multi-container application using Docker Compose. They need to deploy this to AWS with minimal changes to their existing Docker configuration and support auto-scaling.', '{"A": "Use AWS ECS with task definitions converted from Docker Compose and Application Auto Scaling.", "B": "Use AWS EKS with Kubernetes manifests converted from Docker Compose.", "C": "Use AWS App Runner for containerized applications with auto-scaling.", "D": "Use EC2 instances with Docker installed and Docker Compose files."}', 'A', '✔ A is correct: ECS supports Docker Compose files and can convert them to task definitions. Application Auto Scaling provides automatic scaling based on CPU, memory, or custom metrics. This provides the easiest migration path with minimal changes.

✖ B: Converting to Kubernetes manifests requires significant changes and adds complexity.

✖ C: App Runner is more suitable for single-container applications, not multi-container setups.

✖ D: Using EC2 with Docker requires managing the infrastructure and doesn''t provide the same level of orchestration.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.595256');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_176', 'EnterpriseCorp is implementing a deployment strategy for their web application. They need to ensure zero downtime during deployments and have the ability to quickly rollback if issues are detected.', '{"A": "Use Elastic Beanstalk with rolling deployment.", "B": "Use Elastic Beanstalk with immutable deployment.", "C": "Use Elastic Beanstalk with blue-green deployment.", "D": "Use Elastic Beanstalk with all-at-once deployment."}', 'C', '✔ C is correct: Blue-green deployment creates a new environment alongside the existing one, allows testing before switching traffic, and provides quick rollback capability. This ensures zero downtime and safe deployments.

✖ A: Rolling deployment can cause partial downtime during the deployment process.

✖ B: Immutable deployment is good but doesn''t provide the same level of testing before traffic switch.

✖ D: All-at-once deployment causes downtime and doesn''t provide rollback capability.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.599413');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_177', 'A platform engineering team needs to store application artifacts (JAR files, Docker images, configuration files) for their CI/CD pipeline.', '{"A": "Use Amazon S3 with versioning enabled for all artifacts.", "B": "Use Amazon ECR for Docker images and S3 for other artifacts with lifecycle policies.", "C": "Use AWS CodeArtifact for all application artifacts.", "D": "Use DynamoDB to store artifact metadata and S3 for the actual files."}', 'B', '✔ B is correct: ECR is purpose-built for Docker images with built-in security scanning and lifecycle policies. S3 is ideal for other artifacts like JAR files and configuration files, providing cost-effective storage with versioning and lifecycle management.

✖ A: S3 is not optimized for Docker images and doesn''t provide the same level of container-specific features as ECR.

✖ C: CodeArtifact is primarily for package management, not for general artifact storage.

✖ D: DynamoDB is not suitable for storing large binary artifacts.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.604878');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_178', 'A microservices team is implementing a deployment strategy for their API. They want to gradually shift traffic to the new version while monitoring for issues and automatically rollback if error rates exceed thresholds.', '{"A": "Use API Gateway with canary deployment configuration and CloudWatch alarms for automatic rollback.", "B": "Use Application Load Balancer with weighted target groups and manual monitoring.", "C": "Use Route 53 with weighted routing policies and health checks.", "D": "Use CloudFront with origin failover configuration."}', 'A', '✔ A is correct: API Gateway supports canary deployments with automatic traffic shifting based on monitoring metrics. CloudWatch alarms can trigger automatic rollback when error rates exceed thresholds, providing comprehensive deployment control.

✖ B: ALB weighted target groups require manual traffic shifting and don''t provide automatic monitoring-based decisions.

✖ C: Route 53 weighted routing doesn''t provide the same level of monitoring and automatic rollback.

✖ D: CloudFront origin failover is for disaster recovery, not for gradual deployment.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.609047');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_179', 'TestPro QA needs to create isolated testing environments for their application. Each environment should have its own database, cache, and resources. What is the MOST cost-effective approach?', '{"A": "Use separate AWS accounts for each environment.", "B": "Use AWS Organizations with separate accounts for each environment.", "C": "Use different VPCs within the same account for each environment with shared resources where appropriate.", "D": "Use different regions for each environment."}', 'C', '✔ C is correct: Using different VPCs within the same account provides isolation while being cost-effective. It allows sharing of some resources (like NAT Gateways) while maintaining environment separation.

✖ A: Separate accounts provide maximum isolation but increase management overhead and cost.

✖ B: Organizations with separate accounts is overkill for testing environments and increases complexity.

✖ D: Different regions add latency and cost without providing significant benefits for testing.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.613523');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_180', 'A site reliability engineering team is implementing monitoring for their deployment pipeline. They need to track deployment success rates, rollback frequency, deployment duration, and application performance metrics.', '{"A": "Use CloudWatch for deployment metrics and application monitoring, CloudTrail for deployment logs, and X-Ray for performance tracing.", "B": "Use AWS X-Ray for deployment tracing and monitoring.", "C": "Use AWS Config for deployment configuration tracking.", "D": "Use AWS Systems Manager for deployment automation and monitoring."}', 'A', '✔ A is correct: CloudWatch provides deployment metrics and dashboards, CloudTrail logs all deployment API calls, and X-Ray provides application performance monitoring. This combination provides comprehensive deployment monitoring and application observability.

✖ B: X-Ray is for application performance monitoring, not for deployment monitoring.

✖ C: AWS Config tracks resource configuration changes, not deployment metrics.

✖ D: Systems Manager is for automation, not for comprehensive deployment monitoring.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.617792');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_181', 'An infrastructure team is managing their AWS infrastructure using CloudFormation templates. They need to deploy the same infrastructure to multiple environments with different configurations and ensure consistency.', '{"A": "Create separate CloudFormation templates for each environment.", "B": "Use CloudFormation parameters and conditions to handle environment-specific configurations with nested stacks.", "C": "Use AWS CDK with different stacks for each environment.", "D": "Use Terraform with different variable files for each environment."}', 'B', '✔ B is correct: CloudFormation parameters and conditions allow you to use a single template with environment-specific values. Nested stacks provide modularity and reusability while ensuring consistency across environments.

✖ A: Separate templates increase maintenance overhead and can lead to drift between environments.

✖ C: CDK is a good alternative but requires learning a new framework.

✖ D: Terraform is not an AWS-native solution and adds complexity.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.62198');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_182', 'A release management team needs to implement automatic rollback for their deployment pipeline. The system should rollback if health checks fail, if error rates exceed thresholds, or if performance metrics degrade.', '{"A": "Use CloudWatch alarms to trigger Lambda functions for rollback.", "B": "Use CodeDeploy with automatic rollback configuration and CloudWatch integration.", "C": "Use Application Load Balancer with health check-based rollback.", "D": "Use Route 53 with health check-based routing changes."}', 'B', '✔ B is correct: CodeDeploy provides built-in automatic rollback capabilities based on health checks and monitoring. It integrates with CloudWatch for comprehensive monitoring and provides reliable rollback mechanisms.

✖ A: Custom Lambda-based rollback requires significant development and may not be as reliable as built-in solutions.

✖ C: ALB health checks don''t provide automatic rollback capabilities.

✖ D: Route 53 health checks are for DNS-level failover, not for deployment rollback.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.626632');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_183', 'GlobalTech Solutions is deploying their application to multiple AWS regions for global availability and disaster recovery. They need to ensure consistent deployment across regions and centralized management.', '{"A": "Use CloudFormation StackSets for multi-region deployment with centralized management.", "B": "Use separate deployment pipelines for each region.", "C": "Use AWS Global Accelerator for traffic distribution.", "D": "Use Route 53 with latency-based routing."}', 'A', '✔ A is correct: CloudFormation StackSets allows you to deploy the same stack to multiple regions from a central location. It provides consistent deployment, centralized management, and ensures infrastructure consistency across regions.

✖ B: Separate pipelines increase complexity and can lead to inconsistencies between regions.

✖ C: Global Accelerator is for traffic distribution, not for deployment management.

✖ D: Route 53 routing doesn''t address deployment consistency across regions.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.630945');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_184', 'A cybersecurity team is implementing security scanning in their deployment pipeline. They need to scan Docker images for vulnerabilities, check for secrets in code, and validate infrastructure security.', '{"A": "Use AWS CodeBuild with security scanning plugins and AWS Security Hub integration.", "B": "Use Amazon ECR with built-in vulnerability scanning and AWS Config for infrastructure validation.", "C": "Use AWS Security Hub for comprehensive security monitoring.", "D": "Use AWS GuardDuty for threat detection during deployment."}', 'B', '✔ B is correct: ECR provides built-in vulnerability scanning for Docker images. AWS Config validates infrastructure security compliance. This combination provides comprehensive security scanning for both containers and infrastructure.

✖ A: CodeBuild plugins require additional configuration and may not provide the same level of scanning as ECR.

✖ C: Security Hub is for overall security posture, not specifically for deployment security scanning.

✖ D: GuardDuty is for threat detection, not for vulnerability scanning of container images.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.63716');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_185', 'A compliance team needs to implement approval gates in their deployment pipeline. Certain deployments should require manual approval before proceeding to production, and the approval process should be auditable.', '{"A": "Use CodePipeline with approval actions and CloudTrail for audit logging.", "B": "Use Lambda functions to send approval notifications via SNS and store approvals in DynamoDB.", "C": "Use AWS Step Functions with manual approval states and CloudWatch for monitoring.", "D": "Use CloudWatch Events to trigger approval workflows."}', 'A', '✔ A is correct: CodePipeline provides built-in approval actions that can require manual approval before proceeding to the next stage. It integrates with IAM for approval permissions and CloudTrail provides comprehensive audit trails.

✖ B: Custom Lambda-based approval requires significant development and doesn''t provide the same level of integration.

✖ C: Step Functions is more complex and not specifically designed for CI/CD approval gates.

✖ D: CloudWatch Events can trigger workflows but doesn''t provide built-in approval mechanisms.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.641304');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_186', 'A Kubernetes application on Amazon EKS needs a GitOps deployment strategy that automatically deploys changes when code is pushed to specific branches and maintains deployment history.', '{"A": "Use AWS CodePipeline with EKS deployment actions and CloudFormation for infrastructure.", "B": "Use ArgoCD with Git repository integration and AWS EKS for Kubernetes deployment.", "C": "Use GitHub Actions with AWS EKS deployment and custom Kubernetes manifests.", "D": "Use AWS CodeDeploy with EKS blue-green deployment and Git integration."}', 'B', '✔ B is correct: ArgoCD is a GitOps continuous delivery tool that automatically syncs Kubernetes applications with Git repositories. It provides deployment history, rollback capabilities, and declarative deployment management for EKS clusters.

✖ A: CodePipeline with EKS deployment actions doesn''t provide the same level of GitOps capabilities and deployment history as ArgoCD.

✖ C: GitHub Actions with EKS deployment requires custom implementation and doesn''t provide built-in GitOps features.

✖ D: CodeDeploy with EKS is more suitable for blue-green deployments, not for GitOps continuous delivery.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.645218');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_187', 'A stateful application using Amazon EKS with persistent storage needs rolling updates that preserve data and ensure zero downtime during deployments. What is the MOST appropriate approach?', '{"A": "Use Kubernetes StatefulSets with rolling update strategy and persistent volume claims.", "B": "Use ECS with Fargate and EFS for persistent storage and rolling deployments.", "C": "Use AWS CodeDeploy with EKS blue-green deployment and EBS volumes.", "D": "Use Application Load Balancer with weighted target groups and persistent storage."}', 'A', '✔ A is correct: Kubernetes StatefulSets provide ordered deployment and scaling for stateful applications. They maintain persistent storage across pod restarts and support rolling updates with zero downtime while preserving data.

✖ B: ECS with Fargate doesn''t provide the same level of stateful application management as Kubernetes StatefulSets.

✖ C: CodeDeploy blue-green deployment is more suitable for stateless applications, not for stateful applications with persistent data.

✖ D: ALB with weighted target groups doesn''t provide the same level of stateful application management and data preservation.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.649341');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_188', 'A microservices application needs a comprehensive testing strategy that runs unit tests, integration tests, performance tests, and chaos engineering tests in the CI/CD pipeline. What is the MOST scalable approach?', '{"A": "Use AWS CodeBuild with parallel build phases and Step Functions for test orchestration.", "B": "Use separate Lambda functions for each test type and orchestrate with EventBridge.", "C": "Use ECS tasks for different test types and coordinate with SQS queues.", "D": "Use EC2 instances with custom test runners and CloudWatch for monitoring."}', 'A', '✔ A is correct: CodeBuild supports parallel build phases for different test types, while Step Functions can orchestrate complex testing workflows including chaos engineering tests. This approach provides scalability and comprehensive test coverage.

✖ B: Lambda functions have timeout limitations and may not be suitable for long-running performance and chaos engineering tests.

✖ C: ECS tasks with SQS adds complexity and doesn''t provide the same level of orchestration as Step Functions.

✖ D: EC2 instances require infrastructure management and are more expensive than managed services.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.653993');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_189', 'A multi-environment deployment needs a centralized configuration management system that supports feature flags, environment-specific settings, and configuration validation. What is the MOST effective approach?', '{"A": "Use AWS AppConfig with feature flags, validation rules, and environment-specific configurations.", "B": "Use AWS Systems Manager Parameter Store with hierarchical organization and validation.", "C": "Use DynamoDB with custom validation logic and CloudWatch for monitoring.", "D": "Use S3 with configuration files and Lambda functions for validation."}', 'A', '✔ A is correct: AWS AppConfig provides feature flags, configuration validation, and environment-specific settings. It supports gradual deployment of configuration changes and integrates well with Lambda and other AWS services.

✖ B: Parameter Store provides configuration management but doesn''t include feature flags and advanced validation capabilities.

✖ C: DynamoDB with custom validation requires significant development effort and doesn''t provide the same level of integration.

✖ D: S3 with Lambda validation adds complexity and doesn''t provide the same level of configuration management features.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.658489');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_190', 'A serverless application using AWS SAM with multiple Lambda functions and API Gateway needs progressive deployment with automatic rollback capabilities. What is the MOST appropriate approach?', '{"A": "Use AWS CodePipeline with SAM builds, CloudFormation for deployment, and CloudWatch alarms for rollback.", "B": "Use GitHub Actions with SAM CLI and custom rollback scripts.", "C": "Use AWS CodeDeploy with Lambda deployment and automatic rollback configuration.", "D": "Use AWS Amplify with custom build settings and deployment hooks."}', 'A', '✔ A is correct: CodePipeline with SAM provides managed CI/CD, CloudFormation handles progressive deployment with built-in rollback capabilities, and CloudWatch alarms can trigger automatic rollback based on metrics and errors.

✖ B: GitHub Actions with custom scripts requires significant development effort and doesn''t provide the same level of AWS integration.

✖ C: CodeDeploy with Lambda is more suitable for blue-green deployments, not for progressive serverless deployments.

✖ D: Amplify is more suitable for web and mobile applications, not for general serverless applications.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.66243');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_191', 'A global application needs a multi-region deployment strategy that ensures consistent deployment across regions, centralized management, and disaster recovery capabilities. What is the MOST effective approach?', '{"A": "Use AWS CodePipeline with multi-region deployment actions and CloudFormation StackSets.", "B": "Use separate deployment pipelines for each region with shared artifacts.", "C": "Use AWS Global Accelerator with regional deployment and health checks.", "D": "Use Route 53 with latency-based routing and regional deployment."}', 'A', '✔ A is correct: CodePipeline with multi-region deployment actions provides centralized management, while CloudFormation StackSets ensures consistent infrastructure across regions. This combination provides comprehensive multi-region deployment capabilities.

✖ B: Separate pipelines increase complexity and can lead to inconsistencies between regions.

✖ C: Global Accelerator is for traffic distribution, not for deployment management across regions.

✖ D: Route 53 routing doesn''t address deployment consistency and management across regions.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.667842');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_192', 'A CI/CD pipeline needs a secure artifact management system that stores Docker images, application binaries, and configuration files with versioning, security scanning, and access control. What is the MOST secure approach?', '{"A": "Use Amazon ECR for Docker images with vulnerability scanning, S3 for binaries with versioning, and AWS CodeArtifact for packages.", "B": "Use S3 with versioning and encryption for all artifacts with custom security scanning.", "C": "Use DynamoDB for artifact metadata and S3 for storage with custom access control.", "D": "Use AWS CodeArtifact for all artifacts with built-in security features."}', 'A', '✔ A is correct: ECR provides Docker image storage with built-in vulnerability scanning, S3 provides secure binary storage with versioning and encryption, and CodeArtifact manages packages with access control. This combination provides comprehensive artifact management.

✖ B: S3 alone doesn''t provide the same level of container-specific features and security scanning as ECR.

✖ C: DynamoDB is not suitable for storing large binary artifacts and doesn''t provide built-in security scanning.

✖ D: CodeArtifact is primarily for package management, not for Docker images and general binaries.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.672117');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_193', 'A microservices application needs an advanced canary deployment strategy that gradually shifts traffic based on performance metrics, error rates, and business metrics. What is the MOST sophisticated approach?', '{"A": "Use AWS CodeDeploy with custom Lambda functions for traffic shifting and CloudWatch for metric analysis.", "B": "Use Application Load Balancer with weighted target groups and custom monitoring.", "C": "Use AWS App Mesh with traffic splitting and CloudWatch integration for advanced metrics.", "D": "Use API Gateway with canary deployment and custom metric evaluation."}', 'C', '✔ C is correct: AWS App Mesh provides advanced traffic management with fine-grained traffic splitting based on custom metrics. It integrates with CloudWatch for comprehensive monitoring and can make deployment decisions based on performance and business metrics.

✖ A: CodeDeploy with custom Lambda functions requires significant development effort and doesn''t provide the same level of traffic management as App Mesh.

✖ B: ALB with weighted target groups requires manual traffic shifting and doesn''t provide automatic metric-based decisions.

✖ D: API Gateway canary deployment is more suitable for API-level deployments, not for microservices traffic management.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.676161');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_194', 'Development teams need an automated environment provisioning system that creates isolated environments on-demand, manages resource quotas, and automatically cleans up unused environments.', '{"A": "Use AWS Service Catalog with CloudFormation templates, resource tagging, and automated cleanup with Lambda.", "B": "Use separate AWS accounts for each environment with Organizations and automated management.", "C": "Use different VPCs with custom provisioning scripts and manual cleanup processes.", "D": "Use AWS Control Tower with custom blueprints and automated governance."}', 'A', '✔ A is correct: Service Catalog provides self-service environment provisioning with CloudFormation templates, resource tagging enables cost tracking and cleanup automation, and Lambda functions can handle automated environment lifecycle management.

✖ B: Separate accounts provide isolation but increase management overhead and cost.

✖ C: Custom provisioning scripts require significant development effort and don''t provide the same level of governance.

✖ D: Control Tower is for multi-account governance, not for on-demand environment provisioning.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.680487');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_195', 'A CI/CD pipeline needs comprehensive deployment analytics that tracks deployment metrics, performance impact, user experience changes, and business metrics.', '{"A": "Use CloudWatch for deployment metrics, X-Ray for performance tracing, and custom Lambda functions for business metric collection.", "B": "Use AWS X-Ray for deployment tracing and application performance monitoring.", "C": "Use CloudTrail for deployment logs and CloudWatch for basic metrics.", "D": "Use AWS Config for deployment configuration tracking and CloudWatch for monitoring."}', 'A', '✔ A is correct: CloudWatch provides deployment metrics and dashboards, X-Ray provides performance tracing and impact analysis, and custom Lambda functions can collect and analyze business metrics. This combination provides comprehensive deployment analytics.

✖ B: X-Ray is for application performance monitoring, not for comprehensive deployment analytics.

✖ C: CloudTrail and CloudWatch provide basic monitoring but don''t include performance impact and business metric analysis.

✖ D: AWS Config tracks resource configuration, not deployment performance and business impact.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.685421');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_196', 'An AWS infrastructure using AWS CDK needs to deploy complex infrastructure patterns, implement custom constructs, and ensure type safety across multiple environments. What is the MOST effective approach?', '{"A": "Use AWS CDK with TypeScript, custom constructs, and CloudFormation for deployment with environment-specific stacks.", "B": "Use CloudFormation templates with parameters and conditions for environment-specific configurations.", "C": "Use Terraform with custom modules and variable files for each environment.", "D": "Use AWS SAM with custom resources and environment-specific parameters."}', 'A', '✔ A is correct: AWS CDK with TypeScript provides type safety, custom constructs enable reusable infrastructure patterns, and CloudFormation handles deployment with environment-specific stacks. This approach provides the most flexibility and maintainability.

✖ B: CloudFormation templates don''t provide type safety and require more manual configuration management.

✖ C: Terraform is not an AWS-native solution and doesn''t provide the same level of AWS service integration.

✖ D: SAM is more suitable for serverless applications, not for general infrastructure management.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.690743');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_197', 'A deployment pipeline needs an intelligent rollback system that automatically rollbacks based on multiple criteria including error rates, performance degradation, and business metrics.', '{"A": "Use AWS CodeDeploy with CloudWatch alarms, custom Lambda functions for business metric evaluation, and automated rollback triggers.", "B": "Use CloudWatch alarms to trigger Lambda functions for rollback with custom business logic.", "C": "Use Application Load Balancer with health check-based rollback and CloudWatch monitoring.", "D": "Use Route 53 with health check-based routing changes and custom rollback logic."}', 'A', '✔ A is correct: CodeDeploy provides built-in rollback capabilities, CloudWatch alarms monitor technical metrics, and custom Lambda functions can evaluate business metrics and trigger intelligent rollback decisions based on multiple criteria.

✖ B: Custom Lambda-based rollback requires significant development effort and may not be as reliable as built-in solutions.

✖ C: ALB health checks don''t provide the same level of sophisticated rollback logic and business metric evaluation.

✖ D: Route 53 health checks are for DNS-level failover, not for deployment rollback with business metric evaluation.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.69524');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_198', 'A deployment pipeline needs comprehensive security scanning that scans code for vulnerabilities, checks for secrets, validates infrastructure security, and enforces security policies. What is the MOST comprehensive approach?', '{"A": "Use AWS CodeBuild with security scanning plugins, AWS Security Hub integration, and custom security validation rules.", "B": "Use Amazon ECR with built-in vulnerability scanning and AWS Config for infrastructure validation.", "C": "Use AWS Security Hub for comprehensive security monitoring and policy enforcement.", "D": "Use AWS GuardDuty for threat detection during deployment and custom security checks."}', 'A', '✔ A is correct: CodeBuild with security scanning plugins provides code-level security checks, Security Hub integration provides comprehensive security monitoring, and custom validation rules ensure security policy enforcement throughout the deployment pipeline.

✖ B: ECR and Config provide container and infrastructure security but don''t cover code-level security scanning.

✖ C: Security Hub is for overall security posture, not specifically for deployment pipeline security scanning.

✖ D: GuardDuty is for threat detection, not for comprehensive security scanning in deployment pipelines.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.699637');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_199', 'A regulated application needs a compliance-aware deployment pipeline that enforces compliance checks, requires approvals for certain changes, and maintains audit trails for all deployments.', '{"A": "Use AWS CodePipeline with approval actions, AWS Config for compliance validation, and CloudTrail for audit logging.", "B": "Use Lambda functions to send approval notifications via SNS and store compliance data in DynamoDB.", "C": "Use AWS Step Functions with manual approval states and custom compliance checking.", "D": "Use CloudWatch Events to trigger compliance workflows and approval processes."}', 'A', '✔ A is correct: CodePipeline provides built-in approval actions for compliance gates, AWS Config validates infrastructure compliance, and CloudTrail provides comprehensive audit trails. This combination ensures compliance throughout the deployment process.

✖ B: Custom Lambda-based approval requires significant development effort and doesn''t provide the same level of compliance integration.

✖ C: Step Functions is more complex and not specifically designed for CI/CD compliance gates.

✖ D: CloudWatch Events can trigger workflows but doesn''t provide built-in compliance validation and approval mechanisms.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.704578');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('Deployment_200', 'A high-traffic application needs a performance-aware deployment strategy that monitors performance impact during deployments, implements gradual traffic shifting, and automatically rollbacks if performance degrades.', '{"A": "Use AWS CodeDeploy with CloudWatch performance monitoring, custom Lambda functions for performance analysis, and automatic rollback based on performance thresholds.", "B": "Use Application Load Balancer with weighted target groups and CloudWatch performance metrics.", "C": "Use API Gateway with canary deployment and CloudWatch performance monitoring.", "D": "Use Route 53 with health checks and performance-based routing decisions."}', 'A', '✔ A is correct: CodeDeploy provides deployment control, CloudWatch monitors performance metrics, custom Lambda functions can analyze performance impact and trigger rollback based on performance thresholds. This approach provides comprehensive performance-aware deployment.

✖ B: ALB with weighted target groups requires manual traffic shifting and doesn''t provide automatic performance-based rollback.

✖ C: API Gateway canary deployment is more suitable for API-level deployments, not for comprehensive application performance monitoring.

✖ D: Route 53 health checks are for DNS-level decisions, not for deployment performance monitoring and rollback.', 'Deployment', '{exam}', 'medium', 'Developer-Associate/Deployment question.md', '2026-01-14 03:51:46.709462');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_1', 'GameTech Studios is building a mobile gaming platform that processes user-uploaded profile pictures. Their Lambda function occasionally fails when processing large images that exceed the 15-minute timeout limit.

What is the BEST approach to handle this scenario?', '{"A": "Increase the Lambda function timeout to the maximum of 15 minutes and add more memory.", "B": "Use S3 Event Notifications to trigger an SQS queue, then have the Lambda function poll the queue with a longer visibility timeout.", "C": "Implement AWS Step Functions to orchestrate multiple Lambda functions, breaking the processing into smaller tasks.", "D": "Use EC2 instances with Auto Scaling instead of Lambda for image processing."}', 'C', '✔ C is correct: AWS Step Functions allows you to break down complex workflows into smaller, manageable tasks. This approach enables you to handle large images by splitting the processing across multiple Lambda invocations, each handling a specific part of the workflow (e.g., download, resize, metadata extraction, storage).

✖ A: While increasing timeout and memory might help with some images, it doesn''t solve the fundamental issue of processing very large files that might still exceed the 15-minute limit.

✖ B: SQS with Lambda doesn''t extend the processing time limit; the Lambda function still has the same timeout constraints.

✖ D: Moving to EC2 defeats the purpose of a serverless architecture and adds unnecessary complexity and cost.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.205717');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_2', 'FinFlow Bank is creating a REST API using Amazon API Gateway that needs to handle both authenticated customers and unauthenticated visitors.

Authenticated customers should have access to account details and higher rate limits. What is the MOST efficient way to implement this requirement?', '{"A": "Create two separate API Gateway APIs, one for authenticated and one for unauthenticated users.", "B": "Use API Gateway usage plans with API keys for rate limiting and Lambda authorizers for authentication.", "C": "Implement all authentication logic within each Lambda function backing the API endpoints.", "D": "Use AWS WAF to control access based on IP addresses."}', 'B', '✔ B is correct: API Gateway usage plans with API keys provide built-in rate limiting capabilities, while Lambda authorizers can handle authentication and return policies that grant access to specific resources. This combination efficiently addresses both requirements.

✖ A: Creating separate APIs adds unnecessary complexity and maintenance overhead.

✖ C: Implementing authentication in each Lambda function violates the DRY principle and increases code complexity.

✖ D: WAF with IP-based rules doesn''t provide user-level authentication and isn''t suitable for distinguishing between authenticated and unauthenticated users.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.212712');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_3', 'SportScore Inc. needs to implement a real-time leaderboard for their mobile sports betting application.

The leaderboard should update instantly when users place bets and must handle millions of concurrent users during major sporting events. Which AWS service combination would be MOST suitable?', '{"A": "Amazon RDS with read replicas and Amazon CloudFront for caching.", "B": "Amazon DynamoDB with Global Secondary Indexes and DynamoDB Streams.", "C": "Amazon ElastiCache for Redis with sorted sets and Amazon API Gateway.", "D": "Amazon Aurora Serverless with AWS AppSync subscriptions."}', 'C', '✔ C is correct: Redis sorted sets are specifically designed for leaderboard implementations, providing O(log n) complexity for score updates and range queries. ElastiCache for Redis offers in-memory performance ideal for real-time updates, while API Gateway provides the REST API interface.

✖ A: RDS with CloudFront would have higher latency and wouldn''t provide real-time updates efficiently.

✖ B: While DynamoDB can work, it''s not optimized for leaderboard queries that require sorting and ranking operations.

✖ D: Aurora Serverless would be more expensive and less performant than an in-memory solution for this use case.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.216144');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_4', 'CloudCart, an e-commerce platform, is implementing a microservices architecture where their Order Service needs to call their Inventory Service.

The Inventory Service occasionally experiences high latency during peak shopping periods. What pattern should the developer implement to ensure the Order Service remains resilient?', '{"A": "Implement exponential backoff with jitter and circuit breaker pattern.", "B": "Use synchronous calls with increased timeout values.", "C": "Deploy multiple instances of the Inventory Service behind a load balancer.", "D": "Cache all responses from the Inventory Service indefinitely."}', 'A', '✔ A is correct: Exponential backoff with jitter prevents thundering herd problems during retries, while the circuit breaker pattern prevents the Order Service from repeatedly calling a failing Inventory Service, allowing it to fail fast and recover gracefully.

✖ B: Simply increasing timeouts doesn''t address the root cause and can lead to resource exhaustion in the Order Service.

✖ C: While load balancing helps with distribution, it doesn''t address the resilience pattern needed when the Inventory Service is unavailable.

✖ D: Indefinite caching isn''t practical and doesn''t handle scenarios where fresh inventory data is required.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.220323');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_5', 'EduTech Solutions is building a learning management system that needs to store user session data. The application runs on multiple EC2 instances behind an Application Load Balancer.

Sessions must persist even if an instance fails during a student''s online exam. What is the BEST solution for session management?', '{"A": "Enable sticky sessions on the Application Load Balancer.", "B": "Store session data in Amazon ElastiCache.", "C": "Use local instance storage with EBS snapshots.", "D": "Store session data in Amazon S3."}', 'B', '✔ B is correct: ElastiCache provides a fast, managed in-memory data store perfect for session management. It''s accessible from all EC2 instances and provides the performance needed for session operations.

✖ A: Sticky sessions don''t provide failover capability; if an instance fails, the session data is lost.

✖ C: Local storage isn''t shared across instances and EBS snapshots aren''t suitable for real-time session management.

✖ D: S3 has higher latency and isn''t optimized for the frequent read/write operations typical of session management.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.223872');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_6', 'HealthCare Connect needs to process medical records from an SQS queue using Lambda functions. The messages contain patient data updates that must be processed in the exact chronological order they were received.

How should the developer configure this setup?', '{"A": "Use a standard SQS queue with Lambda reserved concurrency set to 1.", "B": "Use a FIFO SQS queue with Lambda reserved concurrency set to 1.", "C": "Use a standard SQS queue with message group IDs.", "D": "Use multiple SQS queues, one for each type of medical record."}', 'B', '✔ B is correct: FIFO queues guarantee message ordering, and setting Lambda reserved concurrency to 1 ensures only one function executes at a time, maintaining the processing order.

✖ A: Standard queues don''t guarantee message ordering, even with concurrency set to 1.

✖ C: Message group IDs are a feature of FIFO queues, not standard queues.

✖ D: Multiple queues would complicate the architecture and wouldn''t guarantee cross-queue ordering.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.227905');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_7', 'MediaStream Corp is implementing a feature that allows content creators to upload large video files (up to 5 GB) to S3. The application needs to provide progress updates to the user interface during upload. What is the MOST efficient approach?', '{"A": "Use S3 Transfer Acceleration with single PUT operations.", "B": "Implement multipart upload with presigned URLs and client-side progress tracking.", "C": "Upload to EC2 first, then copy to S3 using AWS CLI.", "D": "Use API Gateway with Lambda to stream the upload to S3."}', 'B', '✔ B is correct: Multipart upload is designed for large files, allows parallel uploads, provides better error recovery, and enables progress tracking. Presigned URLs allow direct client-to-S3 uploads without proxying through your application.

✖ A: Single PUT operations are limited to 5 GB but don''t provide progress tracking capabilities and are less reliable for large files.

✖ C: This adds unnecessary complexity, latency, and potential failure points.

✖ D: API Gateway has payload size limits (10 MB) and Lambda has execution time limits, making this approach unsuitable.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.230986');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_8', 'AlertSystem Inc is building a notification system that needs to send messages to multiple subscribers through different channels (SMS, email, mobile push).

Some messages are critical security alerts and must be delivered immediately, while others can be batched. What AWS service architecture should be used?', '{"A": "Amazon SNS with multiple topics and subscription filters.", "B": "Amazon SQS with multiple queues for different priority levels.", "C": "Amazon EventBridge with rules routing to different targets.", "D": "AWS Step Functions orchestrating multiple Lambda functions."}', 'A', '✔ A is correct: SNS is designed for pub/sub messaging and natively supports multiple protocols (SMS, email, push notifications). Topics can be used to separate critical and batch messages, while subscription filters enable fine-grained routing.

✖ B: SQS is for point-to-point messaging and doesn''t natively support multiple protocols like SMS and email.

✖ C: EventBridge is better suited for application integration and event-driven architectures, not for multi-channel notifications.

✖ D: Step Functions would add unnecessary complexity for a straightforward pub/sub scenario.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.23424');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_9', 'RetailSearch needs to implement a search feature for their product catalog containing millions of items. The search must support full-text search, faceted search by category/brand/price, and autocomplete functionality.

Which AWS service is MOST appropriate?', '{"A": "Amazon DynamoDB with Global Secondary Indexes.", "B": "Amazon RDS with full-text search indexes.", "C": "Amazon OpenSearch Service (formerly Elasticsearch).", "D": "Amazon CloudSearch."}', 'C', '✔ C is correct: OpenSearch Service provides powerful full-text search capabilities, faceted search, and autocomplete features out of the box. It''s designed for complex search requirements and can handle large datasets efficiently.

✖ A: DynamoDB is not designed for full-text search and doesn''t support the required search features natively.

✖ B: RDS full-text search is limited compared to dedicated search services and doesn''t provide faceted search or autocomplete.

✖ D: CloudSearch is a simpler service that, while capable, doesn''t offer the same level of features and flexibility as OpenSearch.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.238195');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_10', 'WeatherApp Corp is creating a Lambda function that needs to access a third-party weather API requiring an API key. What is the MOST secure way to store and retrieve this API key?', '{"A": "Hard-code the API key in the Lambda function code.", "B": "Store the API key as a Lambda environment variable.", "C": "Store the API key in AWS Systems Manager Parameter Store as a SecureString.", "D": "Store the API key in a DynamoDB table with encryption enabled."}', 'C', '✔ C is correct: Parameter Store with SecureString provides encryption at rest using AWS KMS, access control through IAM, and audit trails through CloudTrail. It''s designed specifically for storing configuration data and secrets.

✖ A: Hard-coding secrets is a security anti-pattern and makes rotation difficult.

✖ B: While environment variables can be encrypted, they''re visible in the Lambda console and don''t provide the same level of security and audit capabilities.

✖ D: DynamoDB isn''t designed for secret storage and adds unnecessary complexity.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.242324');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_11', 'IoT Analytics is building a data processing pipeline that reads from a Kinesis Data Stream. The application needs to process sensor records in order within each device ID and must handle failures gracefully.

What is the correct approach?', '{"A": "Use Kinesis Client Library (KCL) with checkpoint management.", "B": "Use Lambda with Kinesis triggers and DLQ configuration.", "C": "Poll Kinesis directly using the AWS SDK with manual offset management.", "D": "Use Kinesis Data Firehose to ensure ordered processing."}', 'A', '✔ A is correct: KCL handles complex tasks like load balancing across multiple instances, checkpointing for fault tolerance, and ensures ordered processing within partition keys. It''s the recommended approach for complex stream processing.

✖ B: Lambda with Kinesis triggers doesn''t guarantee ordered processing across failures and retries.

✖ C: Manual polling and offset management is error-prone and doesn''t provide the built-in features of KCL.

✖ D: Firehose is for data delivery, not for ordered stream processing with custom logic.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.246391');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_12', 'LegalDocs Inc needs to implement a feature where clients can download their legal documents as a ZIP file containing multiple S3 objects. The ZIP file should be generated on-demand. What is the MOST cost-effective solution?', '{"A": "Pre-generate ZIP files for all clients and store them in S3.", "B": "Use Lambda to read S3 objects, create ZIP in memory, and return via API Gateway.", "C": "Use EC2 with Auto Scaling to generate ZIP files on demand.", "D": "Use Lambda to generate presigned URLs for S3 objects and let the client create the ZIP."}', 'C', '✔ C is correct: This pattern (webhook -> Lambda -> SQS -> processing Lambda) allows immediate response to the webhook while ensuring reliable asynchronous processing. SQS provides durability and retry capabilities.

✖ A: API Gateway has a maximum timeout of 29 seconds, but keeping connections open this long is inefficient and may cause client timeouts.

✖ B: Asynchronous Lambda invocation doesn''t allow you to return a custom response to the webhook caller.

✖ D: EC2 would be overengineered and more expensive for this use case.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.250162');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_13', 'PaymentGateway is implementing a webhook endpoint that receives notifications from an external payment processor.

The webhook must respond within 3 seconds, but the payment processing takes up to 30 seconds. How should this be architected?', '{"A": "Increase the API Gateway timeout to 30 seconds.", "B": "Use Lambda with asynchronous invocation.", "C": "Receive the webhook with Lambda, send to SQS, and return immediately.", "D": "Use EC2 with a load balancer instead of Lambda."}', 'C', '✔ C is correct: This pattern (webhook -> Lambda -> SQS -> processing Lambda) allows immediate response to the webhook while ensuring reliable asynchronous processing. SQS provides durability and retry capabilities.

✖ A: API Gateway has a maximum timeout of 29 seconds, but keeping connections open this long is inefficient and may cause client timeouts.

✖ B: Asynchronous Lambda invocation doesn''t allow you to return a custom response to the webhook caller.

✖ D: EC2 would be overengineered and more expensive for this use case.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.254475');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_14', 'SocialMedia App needs to implement rate limiting for their REST API to prevent abuse. The API should allow 1000 requests per hour per user, with the ability to burst up to 50 requests.

Which implementation is MOST appropriate?', '{"A": "Use AWS WAF with rate-based rules.", "B": "Implement a token bucket algorithm in Lambda with ElastiCache.", "C": "Use API Gateway usage plans with API keys.", "D": "Implement rate limiting in the application code with DynamoDB counters."}', 'C', '✔ C is correct: API Gateway usage plans provide built-in rate limiting with configurable rates and burst limits. This is a managed solution that doesn''t require custom implementation.

✖ A: WAF rate-based rules are IP-based, not user-based, and don''t provide the fine-grained control needed.

✖ B: While this would work, it requires custom implementation when a built-in solution exists.

✖ D: DynamoDB counters would work but add latency and complexity compared to the built-in solution.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.258195');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_15', 'TravelCompanion is building a mobile application backend that needs to support offline data synchronization. Users should be able to work offline and sync their travel itineraries when connectivity is restored.

Which AWS service provides this capability?', '{"A": "Amazon DynamoDB with DynamoDB Streams.", "B": "AWS AppSync with conflict resolution.", "C": "Amazon RDS with read replicas.", "D": "Amazon S3 with versioning enabled."}', 'B', '✔ B is correct: AWS AppSync is specifically designed for offline scenarios with built-in conflict resolution strategies. It provides SDKs that handle offline queuing and automatic synchronization.

✖ A: DynamoDB Streams don''t provide offline synchronization capabilities for mobile clients.

✖ C: RDS read replicas are for scaling reads, not for offline synchronization.

✖ D: S3 versioning is for object versioning, not for structured data synchronization with conflict resolution.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.262311');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_16', 'DataCorp needs to implement a solution that processes CSV files uploaded to S3, validates the data, transforms it, and loads it into a DynamoDB table. Some files are large (up to 1 GB). What is the BEST approach?', '{"A": "Use S3 event notifications to trigger a Lambda function that processes the entire file.", "B": "Use AWS Glue for ETL processing.", "C": "Use S3 event to trigger Step Functions that orchestrate multiple Lambda functions for chunked processing.", "D": "Use Kinesis Data Firehose with data transformation."}', 'B', '✔ B is correct: AWS Glue is purpose-built for ETL operations, can handle large files efficiently, provides built-in transformations, and can write directly to DynamoDB. It''s the most appropriate service for this use case.

✖ A: Lambda has memory and time limits that make processing 1 GB files challenging.

✖ C: While this could work, it adds complexity compared to using a purpose-built ETL service.

✖ D: Firehose is for streaming data, not for processing uploaded CSV files.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.266343');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_17', 'OrderFlow Inc is implementing a feature that requires generating unique, sequential order numbers for their e-commerce application. The system must handle high concurrency during Black Friday sales and ensure no duplicates. What is the BEST approach?', '{"A": "Use DynamoDB atomic counters.", "B": "Use UUID generation in the application code.", "C": "Use RDS with auto-increment columns.", "D": "Use timestamp-based IDs with random suffixes."}', 'A', '✔ A is correct: DynamoDB atomic counters provide consistent, sequential number generation even under high concurrency. The UpdateItem operation with ADD ensures atomicity without race conditions.

✖ B: UUIDs are not sequential and don''t meet the requirement for order numbers.

✖ C: RDS auto-increment can work but may become a bottleneck under high concurrency and doesn''t scale as well as DynamoDB.

✖ D: Timestamp-based IDs might have collisions under high concurrency and aren''t truly sequential.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.269988');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_18', 'EmailService Pro needs to implement a solution that sends email notifications to users. The system must handle bounces and complaints appropriately to maintain sender reputation.

Which AWS service combination should be used?', '{"A": "Amazon SES with SNS notifications for bounce and complaint handling.", "B": "Amazon SNS with email subscriptions.", "C": "Lambda function using SMTP to send emails.", "D": "Amazon WorkMail for automated email sending."}', 'A', '✔ A is correct: Amazon SES is designed for application email sending with built-in bounce and complaint handling. SNS notifications allow you to process these events and maintain your sender reputation.

✖ B: SNS email subscriptions are for simple notifications, not for application email with bounce handling.

✖ C: Using SMTP directly doesn''t provide built-in bounce and complaint handling.

✖ D: WorkMail is for business email, not for application email sending.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.27487');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_19', 'StockTracker is building a real-time analytics dashboard that displays stock market metrics from multiple data sources. The dashboard needs to update every 5 seconds with minimal latency.

What architecture provides the BEST user experience?', '{"A": "Use API Gateway with Lambda to poll data sources every 5 seconds.", "B": "Implement WebSocket connections with API Gateway and push updates from Lambda.", "C": "Use CloudWatch dashboards with custom metrics.", "D": "Cache data in ElastiCache and poll from the client."}', 'B', '✔ B is correct: WebSocket connections provide real-time, bidirectional communication. This allows the server to push updates immediately when available, providing the best user experience with minimal latency.

✖ A: Polling every 5 seconds creates unnecessary load and has inherent latency.

✖ C: CloudWatch dashboards have update delays and aren''t suitable for real-time requirements.

✖ D: Client-side polling still has latency issues and creates unnecessary requests.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.27918');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_20', 'DocumentConverter needs to implement a file processing system where users upload documents that need to be converted to different formats.

The processing time varies from seconds to several minutes depending on file size. What is the MOST user-friendly architecture?', '{"A": "Synchronous processing with Lambda and API Gateway.", "B": "Asynchronous processing with S3, SQS, and Lambda, returning a job ID for status checking.", "C": "Batch processing with AWS Batch running every hour.", "D": "Stream processing with Kinesis Data Streams."}', 'B', '✔ B is correct: Asynchronous processing with job IDs allows immediate response to users while handling variable processing times. Users can check status or be notified when processing completes.

✖ A: Synchronous processing would timeout for large files and provide poor user experience.

✖ C: Batch processing with hourly runs creates unacceptable delays for users.

✖ D: Kinesis is for streaming data, not for file processing workflows.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.283381');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_21', 'GraphQL Hub is implementing a GraphQL API that needs to aggregate data from multiple microservices and databases. The API must support real-time subscriptions for live updates. Which AWS service is MOST suitable?', '{"A": "API Gateway with REST APIs and Lambda integration.", "B": "AWS AppSync with resolvers for different data sources.", "C": "Application Load Balancer with target groups for each microservice.", "D": "Amazon MQ for message-based integration."}', 'B', '✔ B is correct: AWS AppSync is a managed GraphQL service that supports multiple data sources (DynamoDB, Lambda, HTTP endpoints) and provides built-in real-time subscription capabilities.

✖ A: API Gateway REST APIs don''t provide GraphQL or built-in subscription support.

✖ C: ALB is for load balancing, not for GraphQL API implementation.

✖ D: Amazon MQ is for message queuing, not for GraphQL APIs.


[SET 1] Domain 2: Security
Lesson Notes', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.289368');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_22', 'SecureBank is implementing user authentication for their online banking application using Amazon Cognito.

The application needs to support social login providers (Google, Facebook) and also allow customers to sign up with email and password. What is the MOST secure configuration for this setup?', '{"A": "Use Cognito User Pools with identity providers configured for Google and Facebook, and enable email/password sign-up.", "B": "Use Cognito Identity Pools with web identity providers and custom authentication.", "C": "Use Cognito User Pools with only social login providers, requiring users to authenticate through them.", "D": "Implement custom authentication using Lambda functions and store user credentials in DynamoDB."}', 'A', '✔ A is correct: Cognito User Pools provides built-in security features including MFA, password policies, and account recovery. It supports both social identity providers and native user pools, giving users flexibility while maintaining security.

✖ B: Identity Pools are for granting AWS resource access, not for user authentication. This approach would be overly complex for basic user authentication.

✖ C: Limiting to only social login providers reduces user choice and may not meet all business requirements.

✖ D: Custom authentication requires significant development effort and increases security risks compared to using managed services.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.293582');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_23', 'HealthData Corp needs to implement encryption for sensitive patient records stored in an Amazon S3 bucket.

The data must be encrypted at rest and in transit, and the encryption keys must be managed by AWS. What is the MOST appropriate encryption configuration?', '{"A": "Enable server-side encryption with Amazon S3-managed keys (SSE-S3).", "B": "Enable server-side encryption with AWS KMS-managed keys (SSE-KMS).", "C": "Enable server-side encryption with customer-provided keys (SSE-C).", "D": "Implement client-side encryption using the AWS SDK."}', 'B', '✔ B is correct: SSE-KMS provides encryption at rest using AWS KMS-managed keys, which offers additional security features like key rotation, audit trails, and fine-grained access control. It''s the most secure option when AWS manages the keys.

✖ A: SSE-S3 is less secure as it uses S3-managed keys with limited audit capabilities.

✖ C: SSE-C requires you to manage and provide your own keys, which doesn''t meet the requirement for AWS-managed keys.

✖ D: Client-side encryption adds complexity and doesn''t leverage AWS''s managed encryption services.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.29813');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_24', 'FinTech API is implementing an API that needs to authenticate users and authorize access to specific financial resources.

The API should validate JWT tokens and check user permissions. What is the MOST efficient approach using AWS services?', '{"A": "Use API Gateway Lambda authorizers to validate JWT tokens and check permissions in DynamoDB.", "B": "Use Amazon Cognito User Pools with API Gateway Lambda authorizers.", "C": "Implement custom JWT validation in each Lambda function backing the API.", "D": "Use AWS IAM roles and policies for API authorization."}', 'B', '✔ B is correct: Cognito User Pools generates and validates JWT tokens, while Lambda authorizers can efficiently check user permissions. This approach leverages managed services and provides good performance through caching.

✖ A: While this would work, it doesn''t leverage Cognito''s built-in JWT capabilities and requires more custom code.

✖ C: Implementing JWT validation in each function violates the DRY principle and increases complexity.

✖ D: IAM roles are for AWS service access, not for application-level user authorization.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.302267');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_25', 'CloudOps Inc needs to securely store database credentials for a Lambda function that connects to an Amazon RDS instance. The credentials should be automatically rotated every 30 days. What is the BEST solution?', '{"A": "Store credentials as encrypted environment variables in the Lambda function.", "B": "Use AWS Secrets Manager with automatic rotation for RDS credentials.", "C": "Store credentials in AWS Systems Manager Parameter Store as SecureString.", "D": "Use IAM database authentication for the RDS instance."}', 'B', '✔ B is correct: Secrets Manager provides automatic rotation for RDS credentials, encryption at rest, and seamless integration with Lambda functions. It''s specifically designed for this use case.

✖ A: Environment variables don''t provide automatic rotation and are less secure than dedicated secret management services.

✖ C: Parameter Store doesn''t provide automatic rotation for RDS credentials.

✖ D: IAM database authentication is good for security but doesn''t address credential storage and rotation.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.30745');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_26', 'WebApp Security is implementing a web application that needs to prevent cross-site scripting (XSS) attacks. The application uses API Gateway and Lambda functions. What security measures should be implemented?', '{"A": "Configure AWS WAF rules to block XSS patterns in requests.", "B": "Implement input validation and output encoding in Lambda functions.", "C": "Use HTTPS for all API Gateway endpoints.", "D": "Enable CORS configuration in API Gateway."}', 'B', '✔ B is correct: XSS prevention requires input validation to sanitize user input and output encoding to prevent malicious scripts from executing. This must be implemented at the application level in Lambda functions.

✖ A: WAF can help with some XSS patterns but cannot catch all variations and should not be the primary defense.

✖ C: HTTPS prevents man-in-the-middle attacks but doesn''t prevent XSS.

✖ D: CORS controls cross-origin requests but doesn''t prevent XSS attacks.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.311605');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_27', 'DataVault needs to implement secure communication between a Lambda function and an Amazon RDS instance in a private subnet. The Lambda function is in a different VPC. What is the MOST secure approach?', '{"A": "Use a NAT Gateway to allow the Lambda function to access the RDS instance.", "B": "Create a VPC endpoint for RDS and configure the Lambda function to use it.", "C": "Place the Lambda function in the same VPC as the RDS instance.", "D": "Use an internet gateway to allow the Lambda function to connect to RDS."}', 'C', '✔ C is correct: Placing the Lambda function in the same VPC as the RDS instance provides the most secure communication as traffic never leaves the private network. This eliminates exposure to the internet.

✖ A: NAT Gateway routes traffic through the internet, which is less secure than VPC-internal communication.

✖ B: VPC endpoints are for AWS services like S3 and DynamoDB, not for RDS.

✖ D: Using an internet gateway exposes the connection to the internet, which is a security risk.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.315747');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_28', 'FileShare Pro is implementing a feature that allows users to upload files to S3. The application needs to prevent users from uploading malicious files and ensure only authorized users can access their files.

What security measures should be implemented?', '{"A": "Use S3 bucket policies to restrict access and implement file scanning in Lambda.", "B": "Use presigned URLs for uploads and downloads with short expiration times.", "C": "Implement client-side file validation and use IAM roles for S3 access.", "D": "Use CloudFront with signed URLs and implement server-side file validation."}', 'B', '✔ B is correct: Presigned URLs provide secure, time-limited access to S3 objects without exposing AWS credentials. They can be configured with specific permissions and expiration times, providing fine-grained access control.

✖ A: Bucket policies are useful but don''t prevent malicious file uploads. File scanning adds complexity and may not catch all threats.

✖ C: Client-side validation can be bypassed, and IAM roles don''t provide user-level access control for S3 objects.

✖ D: CloudFront signed URLs are for content delivery, not for secure file uploads.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.320859');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_29', 'SessionManager needs to implement secure session management for a web application. The application uses multiple EC2 instances behind a load balancer. What is the MOST secure approach for session storage?', '{"A": "Store session data in local instance memory with sticky sessions on the load balancer.", "B": "Store session data in Amazon ElastiCache with encryption enabled.", "C": "Store session data in DynamoDB with encryption at rest.", "D": "Use JWT tokens stored in browser cookies."}', 'B', '✔ B is correct: ElastiCache provides fast, encrypted session storage accessible from all instances. It''s designed for session management and provides better security than local storage or cookies.

✖ A: Local memory storage doesn''t survive instance failures, and sticky sessions create availability issues.

✖ C: DynamoDB has higher latency than ElastiCache for session operations.

✖ D: JWT tokens in cookies can be vulnerable to XSS attacks and don''t provide server-side session invalidation.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.32629');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_30', 'AuditTrail Corp is implementing an application that needs to handle sensitive user data. The application must comply with data protection regulations and provide audit trails for data access. What AWS services should be used for logging and monitoring?', '{"A": "Use CloudWatch Logs for application logs and CloudTrail for API access logs.", "B": "Use DynamoDB Streams to log all data access events.", "C": "Implement custom logging in Lambda functions and store logs in S3.", "D": "Use AWS Config to monitor data access patterns."}', 'A', '✔ A is correct: CloudWatch Logs provides centralized logging with encryption and retention policies, while CloudTrail logs all AWS API calls including data access. This combination provides comprehensive audit trails.

✖ B: DynamoDB Streams are for data change notifications, not for comprehensive audit logging.

✖ C: Custom logging adds complexity and doesn''t provide the same level of integration and features as managed services.

✖ D: AWS Config monitors resource configuration changes, not data access patterns.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.335505');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_31', 'SecureAPI needs to implement secure communication between a client application and an API Gateway. The API handles sensitive financial data and must prevent man-in-the-middle attacks. What security measures should be implemented?', '{"A": "Use HTTPS with TLS 1.2 or higher and implement API key authentication.", "B": "Use mutual TLS (mTLS) authentication between the client and API Gateway.", "C": "Implement IP whitelisting in API Gateway.", "D": "Use AWS WAF to block malicious requests."}', 'A', '✔ A is correct: HTTPS with TLS 1.2+ provides encryption in transit, preventing man-in-the-middle attacks. API keys provide additional authentication layer for API access control.

✖ B: mTLS is not natively supported by API Gateway and would require custom implementation.

✖ C: IP whitelisting is useful but doesn''t prevent man-in-the-middle attacks on the connection itself.

✖ D: WAF protects against web attacks but doesn''t provide transport layer security.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.339828');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_32', 'DocumentVault is implementing a feature that allows users to download files from S3. The files contain sensitive information and should only be accessible to authorized users. What is the MOST secure approach?', '{"A": "Make the S3 bucket public and use signed URLs for access control.", "B": "Use presigned URLs with short expiration times and implement user authentication.", "C": "Use S3 bucket policies to restrict access based on user roles.", "D": "Implement client-side encryption and store encrypted files in S3."}', 'B', '✔ B is correct: Presigned URLs provide secure, time-limited access without exposing AWS credentials. Combined with user authentication, this provides fine-grained access control while maintaining security.

✖ A: Public buckets are a security risk and should be avoided for sensitive data.

✖ C: Bucket policies are useful but don''t provide the same level of granular control as presigned URLs.

✖ D: Client-side encryption adds complexity and may not be necessary if proper access controls are implemented.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.346021');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_33', 'PasswordSecure needs to implement secure password storage for user accounts. The application uses Amazon Cognito User Pools for authentication. What is the MOST secure approach for password handling?', '{"A": "Implement custom password hashing in Lambda functions before storing in Cognito.", "B": "Use Cognito''s built-in password policies and let Cognito handle password storage.", "C": "Store encrypted passwords in DynamoDB with custom encryption keys.", "D": "Use AWS KMS to encrypt passwords before storing them."}', 'B', '✔ B is correct: Cognito User Pools provides built-in password policies, secure password storage with industry-standard hashing, and automatic password validation. It''s the most secure and maintainable approach.

✖ A: Custom password handling bypasses Cognito''s security features and increases attack surface.

✖ C: DynamoDB storage with custom encryption is less secure than Cognito''s managed password handling.

✖ D: KMS encryption is not necessary for password storage when using Cognito''s built-in security.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.350383');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_34', 'PaymentSecure is implementing an application that needs to handle credit card data. The application must comply with PCI DSS requirements. What security measures should be implemented?', '{"A": "Store encrypted credit card data in DynamoDB with AWS KMS encryption.", "B": "Use AWS Payment Card Industry (PCI) services for all payment processing.", "C": "Implement tokenization and never store actual credit card data.", "D": "Use AWS Shield Advanced for DDoS protection."}', 'C', '✔ C is correct: Tokenization replaces sensitive credit card data with non-sensitive tokens, reducing PCI DSS scope and compliance requirements. This is the most secure approach for handling payment data.

✖ A: Storing encrypted credit card data still requires full PCI DSS compliance.

✖ B: AWS doesn''t provide specific PCI services; compliance is the customer''s responsibility.

✖ D: Shield Advanced protects against DDoS attacks but doesn''t address PCI DSS requirements for data handling.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.355273');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_35', 'MicroService Security needs to implement secure communication between microservices in a containerized application. The services are deployed on Amazon ECS.

What is the MOST secure approach for service-to-service communication?', '{"A": "Use public endpoints for all services and implement API key authentication.", "B": "Use private subnets and security groups to restrict communication between services.", "C": "Implement mutual TLS (mTLS) between all services.", "D": "Use AWS App Mesh for service-to-service communication with encryption."}', 'D', '✔ D is correct: AWS App Mesh provides service-to-service communication with built-in encryption, authentication, and authorization. It''s specifically designed for microservices security and observability.

✖ A: Public endpoints expose services to the internet, creating security risks.

✖ B: Security groups provide network-level security but don''t provide application-level encryption and authentication.

✖ C: mTLS implementation across all services would be complex and difficult to manage.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.360419');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_36', 'SecureShare needs to implement a feature that allows users to share files with other users. The sharing should be secure and time-limited. What is the MOST secure approach using AWS services?', '{"A": "Use S3 bucket policies with user-specific permissions.", "B": "Generate presigned URLs with short expiration times and user authentication.", "C": "Use CloudFront signed URLs for file sharing.", "D": "Implement custom sharing logic with DynamoDB access control."}', 'B', '✔ B is correct: Presigned URLs provide secure, time-limited access to S3 objects. They can be configured with specific permissions and expiration times, making them ideal for secure file sharing.

✖ A: Bucket policies don''t provide the same level of granular control and time limitations as presigned URLs.

✖ C: CloudFront signed URLs are for content delivery, not for secure file sharing between users.

✖ D: Custom implementation adds complexity and potential security vulnerabilities compared to using managed services.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.365844');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_37', 'LogSecure needs to implement secure logging for a Lambda function that processes sensitive data. The logs should be encrypted and accessible only to authorized personnel. What is the MOST secure configuration?', '{"A": "Use CloudWatch Logs with encryption enabled and IAM access control.", "B": "Implement custom logging to S3 with server-side encryption.", "C": "Use DynamoDB to store encrypted log entries.", "D": "Disable logging for functions that process sensitive data."}', 'A', '✔ A is correct: CloudWatch Logs provides encryption at rest and in transit, IAM-based access control, and audit trails. It''s the most secure and manageable logging solution for Lambda functions.

✖ B: Custom S3 logging adds complexity and doesn''t provide the same level of integration and features as CloudWatch Logs.

✖ C: DynamoDB is not designed for logging and would be inefficient for this use case.

✖ D: Disabling logging reduces observability and makes troubleshooting difficult, which can create security risks.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.370038');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_38', 'SessionGuard is implementing an application that needs to handle user sessions securely. The application must prevent session hijacking and ensure sessions expire appropriately.

What security measures should be implemented?', '{"A": "Use secure, HTTP-only cookies with the SameSite attribute and implement session timeouts.", "B": "Store session tokens in localStorage with encryption.", "C": "Use JWT tokens with long expiration times for convenience.", "D": "Implement IP-based session validation."}', 'A', '✔ A is correct: Secure, HTTP-only cookies prevent XSS attacks, SameSite prevents CSRF attacks, and session timeouts ensure sessions expire appropriately. This is the most secure approach for session management.

✖ B: localStorage is vulnerable to XSS attacks and should not be used for sensitive session data.

✖ C: Long expiration times increase the window of opportunity for session hijacking.

✖ D: IP-based validation can be bypassed and may cause issues with legitimate users behind proxies or load balancers.
SET 1] Domain 3: Deployment
Lesson Notes', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.374583');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_39', 'DeployFlow Inc is implementing a CI/CD pipeline for their microservices application. They need to deploy to multiple environments (dev, staging, production) with different configurations.

What is the MOST efficient approach using AWS services?', '{"A": "Use AWS CodePipeline with CodeBuild for building and CodeDeploy for deployment across environments.", "B": "Use GitHub Actions with AWS CLI commands for deployment.", "C": "Use Jenkins with AWS plugins for building and deployment.", "D": "Use AWS Amplify for end-to-end project management and deployment."}', 'A', '✔ A is correct: CodePipeline provides a managed CI/CD service that integrates with CodeBuild for building applications and CodeDeploy for deployment. It supports multiple environments with different configurations and provides built-in approval gates.

✖ B: While GitHub Actions can work, it requires more custom configuration and doesn''t provide the same level of AWS service integration.

✖ C: Jenkins requires self-management and doesn''t provide the same level of AWS service integration.

✖ D: Amplify is more suitable for web and mobile applications, not for general microservices deployment.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.378395');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_40', 'A containerization team is deploying a containerized application using Amazon ECS. They need to implement blue-green deployment to minimize downtime during updates. What is the BEST approach?', '{"A": "Use ECS service updates with rolling deployment strategy.", "B": "Use AWS CodeDeploy with ECS blue-green deployment configuration.", "C": "Use Application Load Balancer with target group switching.", "D": "Use Route 53 with weighted routing for traffic shifting."}', 'B', '✔ B is correct: CodeDeploy with ECS blue-green deployment provides automated traffic shifting, health checks, and rollback capabilities. It''s specifically designed for containerized applications and minimizes downtime.

✖ A: Rolling deployment doesn''t provide the same level of safety as blue-green deployment.

✖ C: Manual target group switching is error-prone and doesn''t provide automated health checks.

✖ D: Route 53 weighted routing doesn''t provide the same level of deployment control and health monitoring.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.382881');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_41', 'TestAutomation Corp is implementing automated testing for their serverless application. They need to run unit tests, integration tests, and end-to-end tests in their CI/CD pipeline. What is the MOST appropriate testing strategy?', '{"A": "Run all tests in a single Lambda function during the build process.", "B": "Use AWS CodeBuild with multiple build phases for different test types.", "C": "Use separate Lambda functions for each test type and orchestrate with Step Functions.", "D": "Use EC2 instances for running all tests in parallel."}', 'B', '✔ B is correct: CodeBuild supports multiple build phases that can run different test types sequentially or in parallel. It provides the flexibility to run unit tests, integration tests, and end-to-end tests with appropriate timeouts and reporting.

✖ A: Running all tests in a single Lambda function would hit timeout limits and memory constraints.

✖ C: Using separate Lambda functions adds unnecessary complexity for testing orchestration.

✖ D: EC2 instances would be overkill and more expensive for testing compared to CodeBuild.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.389766');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_42', 'A serverless developer is deploying a Lambda function that needs to access resources in a VPC. The function requires environment-specific configurations for different deployment stages.

What is the BEST approach for managing these configurations?', '{"A": "Use Lambda environment variables with different values for each stage.", "B": "Use AWS Systems Manager Parameter Store with stage-specific parameters.", "C": "Use DynamoDB to store configuration data for each environment.", "D": "Use S3 to store configuration files for each deployment stage."}', 'B', '✔ B is correct: Parameter Store provides hierarchical parameter management, encryption, and environment-specific configurations. It integrates well with Lambda and provides secure access to configuration data.

✖ A: Environment variables are limited in size and don''t provide the same level of management as Parameter Store.

✖ C: DynamoDB adds unnecessary complexity and cost for configuration management.

✖ D: S3 configuration files require additional parsing and don''t provide the same level of integration.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.394465');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_43', 'ContainerOps is deploying a multi-container application using Docker Compose. They need to deploy this to AWS with minimal changes to their existing Docker configuration.

What is the MOST suitable deployment approach?', '{"A": "Use AWS ECS with task definitions converted from Docker Compose.", "B": "Use AWS EKS with Kubernetes manifests converted from Docker Compose.", "C": "Use AWS App Runner for containerized applications.", "D": "Use EC2 instances with Docker installed and Docker Compose files."}', 'A', '✔ A is correct: ECS supports Docker Compose files and can convert them to task definitions. This provides the easiest migration path with minimal changes to existing container configurations.

✖ B: Converting to Kubernetes manifests requires significant changes and adds complexity.

✖ C: App Runner is more suitable for single-container applications, not multi-container setups.

✖ D: Using EC2 with Docker requires managing the infrastructure and doesn''t provide the same level of orchestration.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.398698');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_44', 'BlueGreenDeploy is implementing a deployment strategy for their web application. They need to ensure zero downtime during deployments and have the ability to quickly rollback if issues are detected.

What deployment method should they use?', '{"A": "Use Elastic Beanstalk with rolling deployment.", "B": "Use Elastic Beanstalk with immutable deployment.", "C": "Use Elastic Beanstalk with blue-green deployment.", "D": "Use Elastic Beanstalk with all-at-once deployment."}', 'C', '✔ C is correct: Blue-green deployment creates a new environment alongside the existing one, allows testing before switching traffic, and provides quick rollback capability. This ensures zero downtime and safe deployments.

✖ A: Rolling deployment can cause partial downtime during the deployment process.

✖ B: Immutable deployment is good but doesn''t provide the same level of testing before traffic switch.

✖ D: All-at-once deployment causes downtime and doesn''t provide rollback capability.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.40613');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_45', 'ArtifactManager needs to store application artifacts (JAR files, Docker images) for their CI/CD pipeline. They need version control, security, and easy access for deployment. What AWS service should they use?', '{"A": "Use Amazon S3 with versioning enabled for all artifacts.", "B": "Use Amazon ECR for Docker images and S3 for other artifacts.", "C": "Use AWS CodeArtifact for all application artifacts.", "D": "Use DynamoDB to store artifact metadata and S3 for the actual files."}', 'B', '✔ B is correct: ECR is purpose-built for Docker images with built-in security scanning and lifecycle policies. S3 is ideal for other artifacts like JAR files, providing cost-effective storage with versioning.

✖ A: S3 is not optimized for Docker images and doesn''t provide the same level of container-specific features as ECR.

✖ C: CodeArtifact is primarily for package management, not for general artifact storage.

✖ D: DynamoDB is not suitable for storing large binary artifacts.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.410362');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_46', 'CanaryDeploy is implementing a deployment strategy for their API. They want to gradually shift traffic to the new version while monitoring for issues. What is the MOST appropriate approach?', '{"A": "Use API Gateway with canary deployment configuration.", "B": "Use Application Load Balancer with weighted target groups.", "C": "Use Route 53 with weighted routing policies.", "D": "Use CloudFront with origin failover configuration."}', 'A', '✔ A is correct: API Gateway supports canary deployments with automatic traffic shifting based on monitoring metrics. It provides built-in monitoring and automatic rollback capabilities.

✖ B: ALB weighted target groups require manual traffic shifting and don''t provide automatic monitoring-based decisions.

✖ C: Route 53 weighted routing doesn''t provide the same level of monitoring and automatic rollback.

✖ D: CloudFront origin failover is for disaster recovery, not for gradual deployment.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.414342');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_47', 'TestEnvironment needs to create isolated testing environments for their application. Each environment should have its own database and resources. What is the MOST cost-effective approach?', '{"A": "Use separate AWS accounts for each environment.", "B": "Use AWS Organizations with separate accounts for each environment.", "C": "Use different VPCs within the same account for each environment.", "D": "Use different regions for each environment."}', 'C', '✔ C is correct: Using different VPCs within the same account provides isolation while being cost-effective. It allows sharing of some resources while maintaining environment separation.

✖ A: Separate accounts provide maximum isolation but increase management overhead and cost.

✖ B: Organizations with separate accounts is overkill for testing environments and increases complexity.

✖ D: Different regions add latency and cost without providing significant benefits for testing.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.419043');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_48', 'DeploymentMonitor is implementing monitoring for their deployment pipeline. They need to track deployment success rates, rollback frequency, and deployment duration. What AWS services should they use?', '{"A": "Use CloudWatch for deployment metrics and CloudTrail for deployment logs.", "B": "Use AWS X-Ray for deployment tracing and monitoring.", "C": "Use AWS Config for deployment configuration tracking.", "D": "Use AWS Systems Manager for deployment automation and monitoring."}', 'A', '✔ A is correct: CloudWatch provides deployment metrics and dashboards, while CloudTrail logs all deployment API calls. This combination provides comprehensive deployment monitoring and audit trails.

✖ B: X-Ray is for application performance monitoring, not for deployment monitoring.

✖ C: AWS Config tracks resource configuration changes, not deployment metrics.

✖ D: Systems Manager is for automation, not for comprehensive deployment monitoring.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.423607');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_49', 'InfrastructureAsCode is managing their AWS infrastructure using CloudFormation templates. They need to deploy the same infrastructure to multiple environments with different configurations.

What is the BEST approach?', '{"A": "Create separate CloudFormation templates for each environment.", "B": "Use CloudFormation parameters and conditions to handle environment-specific configurations.", "C": "Use AWS CDK with different stacks for each environment.", "D": "Use Terraform with different variable files for each environment."}', 'B', '✔ B is correct: CloudFormation parameters and conditions allow you to use a single template with environment-specific values. This approach reduces maintenance overhead and ensures consistency across environments.

✖ A: Separate templates increase maintenance overhead and can lead to drift between environments.

✖ C: CDK is a good alternative but requires learning a new framework.

✖ D: Terraform is not an AWS-native solution and adds complexity.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.427808');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_50', 'A release management team needs to implement automatic rollback for their deployment pipeline. The system should rollback if health checks fail or if error rates exceed thresholds. What is the MOST reliable approach?', '{"A": "Use CloudWatch alarms to trigger Lambda functions for rollback.", "B": "Use CodeDeploy with automatic rollback configuration.", "C": "Use Application Load Balancer with health check-based rollback.", "D": "Use Route 53 with health check-based routing changes."}', 'B', '✔ B is correct: CodeDeploy provides built-in automatic rollback capabilities based on health checks and monitoring. It''s specifically designed for deployment management and provides reliable rollback mechanisms.

✖ A: Custom Lambda-based rollback requires significant development and may not be as reliable as built-in solutions.

✖ C: ALB health checks don''t provide automatic rollback capabilities.

✖ D: Route 53 health checks are for DNS-level failover, not for deployment rollback.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.43217');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_51', 'GlobalDeploy Solutions is deploying their application to multiple AWS regions for global availability. They need to ensure consistent deployment across regions and centralized management. What is the BEST approach?', '{"A": "Use CloudFormation StackSets for multi-region deployment.", "B": "Use separate deployment pipelines for each region.", "C": "Use AWS Global Accelerator for traffic distribution.", "D": "Use Route 53 with latency-based routing."}', 'A', '✔ A is correct: CloudFormation StackSets allows you to deploy the same stack to multiple regions from a central location. It provides consistent deployment and centralized management.

✖ B: Separate pipelines increase complexity and can lead to inconsistencies between regions.

✖ C: Global Accelerator is for traffic distribution, not for deployment management.

✖ D: Route 53 routing doesn''t address deployment consistency across regions.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.435946');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_52', 'A security team is implementing security scanning in their deployment pipeline. They need to scan Docker images for vulnerabilities before deployment. What is the MOST appropriate approach?', '{"A": "Use AWS CodeBuild with security scanning plugins.", "B": "Use Amazon ECR with built-in vulnerability scanning.", "C": "Use AWS Security Hub for container security monitoring.", "D": "Use AWS GuardDuty for threat detection during deployment."}', 'B', '✔ B is correct: ECR provides built-in vulnerability scanning for Docker images. It automatically scans images when they are pushed and provides detailed security reports.

✖ A: CodeBuild plugins require additional configuration and may not provide the same level of scanning as ECR.

✖ C: Security Hub is for overall security posture, not specifically for container scanning.

✖ D: GuardDuty is for threat detection, not for vulnerability scanning of container images.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.440349');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_53', 'A compliance team needs to implement approval gates in their deployment pipeline. Certain deployments should require manual approval before proceeding to production. What is the MOST appropriate approach?', '{"A": "Use CodePipeline with approval actions.", "B": "Use Lambda functions to send approval notifications via SNS.", "C": "Use AWS Step Functions with manual approval states.", "D": "Use CloudWatch Events to trigger approval workflows."}', 'A', '✔ A is correct: CodePipeline provides built-in approval actions that can require manual approval before proceeding to the next stage. It integrates with IAM for approval permissions and provides audit trails.

✖ B: Custom Lambda-based approval requires significant development and doesn''t provide the same level of integration.

✖ C: Step Functions is more complex and not specifically designed for CI/CD approval gates.

✖ D: CloudWatch Events can trigger workflows but doesn''t provide built-in approval mechanisms.
[SET 1] Domain 4: Troubleshooting and Optimization
Lesson Notes', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.444643');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_54', 'PerformanceMonitor is experiencing slow response times in their Lambda function. The function processes data from DynamoDB and occasionally takes longer than expected.

What is the FIRST step in troubleshooting this performance issue?', '{"A": "Increase the Lambda function memory allocation to improve CPU performance.", "B": "Enable X-Ray tracing to identify bottlenecks in the function execution.", "C": "Add more DynamoDB read capacity units to reduce throttling.", "D": "Implement caching with ElastiCache to reduce database calls."}', 'B', '✔ B is correct: X-Ray tracing provides detailed insights into function execution, including database calls, external API calls, and internal processing time. This helps identify the specific bottleneck before making optimization changes.

✖ A: Increasing memory should be based on identified bottlenecks, not as a first troubleshooting step.

✖ C: Adding read capacity should be based on actual throttling metrics, not assumptions.

✖ D: Caching should be implemented after identifying that database calls are the bottleneck.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.448759');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_55', 'A troubleshooting team is investigating frequent 5xx errors in their API Gateway. The errors occur intermittently and affect multiple endpoints. What is the MOST effective way to identify the root cause?', '{"A": "Check CloudWatch Logs for Lambda function errors.", "B": "Enable detailed CloudWatch metrics for API Gateway.", "C": "Use X-Ray tracing to map the request flow and identify failure points.", "D": "Review CloudTrail logs for API Gateway API calls."}', 'C', '✔ C is correct: X-Ray tracing provides end-to-end visibility of requests, showing exactly where failures occur in the request flow, whether in API Gateway, Lambda functions, or downstream services.

✖ A: CloudWatch Logs only show Lambda errors, not the complete request flow.

✖ B: CloudWatch metrics provide high-level statistics but not detailed error analysis.

✖ D: CloudTrail logs API management actions, not individual request failures.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.452882');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_56', 'CostOptimizer Inc is looking to reduce their AWS costs for a serverless application. The application uses Lambda functions that are triggered by S3 events and API Gateway. What is the MOST effective optimization strategy?', '{"A": "Use Lambda provisioned concurrency to reduce cold start latency.", "B": "Implement Lambda function consolidation to reduce the number of functions.", "C": "Use Lambda reserved concurrency to limit function scaling.", "D": "Optimize Lambda function code and memory allocation based on actual usage patterns."}', 'D', '✔ D is correct: Optimizing function code and right-sizing memory allocation based on actual usage patterns provides the most direct cost savings. This includes removing unnecessary code, optimizing algorithms, and setting appropriate memory limits.

✖ A: Provisioned concurrency increases costs, not reduces them.

✖ B: Function consolidation may improve maintainability but doesn''t necessarily reduce costs.

✖ C: Reserved concurrency limits scaling but doesn''t optimize the core function performance.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.457097');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_57', 'A database administrator is experiencing slow query performance in their DynamoDB table. Queries are taking longer than expected and sometimes timeout. What is the FIRST step in troubleshooting this issue?', '{"A": "Add a Global Secondary Index to improve query performance.", "B": "Check CloudWatch metrics for DynamoDB throttling and consumed capacity.", "C": "Increase the provisioned read capacity units for the table.", "D": "Implement DynamoDB Accelerator (DAX) for caching."}', 'B', '✔ B is correct: CloudWatch metrics show throttling events, consumed capacity, and other performance indicators. This helps identify whether the issue is due to insufficient capacity, inefficient queries, or other factors.

✖ A: Adding GSI should be based on query patterns identified through analysis.

✖ C: Increasing capacity should be based on actual throttling metrics.

✖ D: DAX should be implemented after identifying that read performance is the bottleneck.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.461329');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_58', 'MemoryLeak Detector is investigating memory issues in their Lambda function. The function processes large datasets and occasionally runs out of memory. What is the BEST approach to diagnose this issue?', '{"A": "Increase the Lambda function memory allocation to handle larger datasets.", "B": "Use CloudWatch Logs to monitor memory usage patterns.", "C": "Implement X-Ray tracing to identify memory-intensive operations.", "D": "Use Lambda Insights to get detailed memory and performance metrics."}', 'D', '✔ D is correct: Lambda Insights provides detailed performance metrics including memory usage, CPU utilization, and function duration. It helps identify memory leaks and optimization opportunities.

✖ A: Increasing memory should be based on analysis, not as a first step.

✖ B: CloudWatch Logs don''t provide detailed memory metrics.

✖ C: X-Ray is for tracing request flow, not for memory analysis.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.464919');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_59', 'LatencyOptimizer is experiencing high latency in their API responses. The API uses API Gateway, Lambda, and DynamoDB. What is the MOST effective way to identify the latency bottleneck?', '{"A": "Check API Gateway CloudWatch metrics for response times.", "B": "Use X-Ray tracing to identify which component is causing the latency.", "C": "Monitor DynamoDB CloudWatch metrics for read/write latency.", "D": "Implement CloudWatch custom metrics to track end-to-end latency."}', 'B', '✔ B is correct: X-Ray tracing provides detailed timing information for each component in the request flow, making it easy to identify which service (API Gateway, Lambda, or DynamoDB) is causing the latency.

✖ A: API Gateway metrics only show gateway-level latency, not the complete request flow.

✖ C: DynamoDB metrics only show database latency, not the complete request flow.

✖ D: Custom metrics provide high-level data but not detailed component-level analysis.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.468436');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_60', 'ErrorAnalyzer Corp is investigating intermittent failures in their application. The failures occur randomly and affect different users. What is the BEST approach to collect comprehensive error data?', '{"A": "Use CloudWatch Logs with structured logging and error tracking.", "B": "Implement custom error reporting in Lambda functions.", "C": "Use X-Ray tracing to identify error patterns.", "D": "Set up CloudWatch alarms for error thresholds."}', 'A', '✔ A is correct: CloudWatch Logs with structured logging provides comprehensive error collection, searchability, and analysis capabilities. It allows for detailed error tracking and pattern identification.

✖ B: Custom error reporting adds complexity and may not provide the same level of integration as CloudWatch.

✖ C: X-Ray is for performance tracing, not comprehensive error collection.

✖ D: CloudWatch alarms are for monitoring, not for detailed error analysis.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.471724');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_61', 'ScalabilityExpert is optimizing their application for high scalability. The application uses Lambda functions that are triggered by SQS queues. What is the MOST effective optimization strategy?', '{"A": "Increase the Lambda function timeout to handle more messages per invocation.", "B": "Use Lambda batch processing to process multiple SQS messages in a single invocation.", "C": "Implement Lambda reserved concurrency to control scaling.", "D": "Use SQS long polling to reduce the number of Lambda invocations."}', 'B', '✔ B is correct: Lambda batch processing allows processing multiple SQS messages in a single invocation, reducing overhead and improving throughput. This is the most effective way to optimize SQS-Lambda integration.

✖ A: Increasing timeout doesn''t improve scalability; it just allows longer processing time.

✖ C: Reserved concurrency limits scaling, which is counterproductive for high scalability.

✖ D: Long polling reduces polling frequency but doesn''t improve processing efficiency.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.475145');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_62', 'CacheOptimizer is looking to improve the performance of their application by implementing caching. The application frequently reads the same data from DynamoDB. What is the MOST cost-effective caching strategy?', '{"A": "Use ElastiCache for Redis to cache frequently accessed data.", "B": "Implement DynamoDB Accelerator (DAX) for read caching.", "C": "Use CloudFront to cache API responses.", "D": "Implement application-level caching in Lambda functions."}', 'B', '✔ B is correct: DAX is specifically designed for DynamoDB read caching and provides the most cost-effective solution for improving DynamoDB read performance without requiring additional infrastructure management.

✖ A: ElastiCache requires additional infrastructure management and may be overkill for simple caching needs.

✖ C: CloudFront is for content delivery, not for database query caching.

✖ D: Lambda function caching is limited by function lifecycle and doesn''t persist across invocations.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.478946');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_63', 'MonitoringPro is implementing comprehensive monitoring for their serverless application. They need to track application performance, errors, and business metrics. What is the MOST effective monitoring strategy?', '{"A": "Use CloudWatch Logs for all application logging and metrics.", "B": "Implement custom CloudWatch metrics for business-specific monitoring.", "C": "Use X-Ray for performance monitoring and CloudWatch for error tracking.", "D": "Use third-party monitoring tools with AWS integration."}', 'C', '✔ C is correct: X-Ray provides detailed performance insights, while CloudWatch provides comprehensive logging and error tracking. This combination offers the most effective monitoring for serverless applications.

✖ A: CloudWatch Logs alone doesn''t provide the same level of performance insights as X-Ray.

✖ B: Custom metrics are useful but don''t replace the need for comprehensive logging and tracing.

✖ D: Third-party tools add complexity and may not provide better integration than native AWS services.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.482318');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_64', 'ThrottlingAnalyzer is experiencing DynamoDB throttling during peak usage periods. The application needs to handle high read/write throughput. What is the MOST effective optimization strategy?', '{"A": "Increase provisioned capacity units for the DynamoDB table.", "B": "Implement exponential backoff and retry logic in the application.", "C": "Use DynamoDB on-demand capacity for automatic scaling.", "D": "Implement read replicas to distribute read load."}', 'C', '✔ C is correct: DynamoDB on-demand capacity automatically scales based on actual usage, eliminating throttling issues during peak periods. It''s the most effective solution for variable workloads.

✖ A: Provisioned capacity requires capacity planning and may still result in throttling during unexpected peaks.

✖ B: Retry logic helps handle throttling but doesn''t prevent it.

✖ D: DynamoDB doesn''t support read replicas like RDS; it uses Global Secondary Indexes for read distribution.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.485613');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_65', 'OptimizationExpert is looking to optimize their Lambda function costs. The function processes data and makes multiple API calls to external services. What is the MOST effective cost optimization strategy?', '{"A": "Increase Lambda function memory to reduce execution time.", "B": "Implement connection pooling for external API calls.", "C": "Use Lambda provisioned concurrency to reduce cold starts.", "D": "Optimize the function code to reduce the number of external API calls."}', 'D', '✔ D is correct: Reducing the number of external API calls directly reduces both Lambda execution time and external API costs. This is the most effective optimization strategy for functions with multiple external dependencies.

✖ A: Increasing memory may reduce execution time but also increases cost per 100ms.

✖ B: Connection pooling is more relevant for database connections than external API calls.

✖ C: Provisioned concurrency increases costs and is primarily for reducing latency, not optimizing costs.

[SET 2] Domain 1: Development with AWS Services
Lesson Notes', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.488834');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_66', 'CloudMetrics Inc is building a monitoring application that needs to collect custom metrics from multiple EC2 instances and store them for historical analysis.

The application must handle high-frequency data collection (up to 1000 metrics per second) and provide real-time dashboards. What is the MOST scalable architecture?', '{"A": "Use CloudWatch PutMetricData API directly from each EC2 instance.", "B": "Use CloudWatch Agent on EC2 instances with CloudWatch Logs for metric collection.", "C": "Use Kinesis Data Streams to buffer metrics, then Lambda to process and send to CloudWatch.", "D": "Use SQS queues to buffer metrics, then EC2 workers to process and send to CloudWatch."}', 'A', '✔ A is correct: CloudWatch PutMetricData API is designed for high-frequency metric collection and can handle up to 150 transactions per second per metric. It provides built-in aggregation and is the most direct and scalable approach for custom metrics.

✖ B: CloudWatch Agent is for system metrics, not custom application metrics, and Logs are not designed for high-frequency metric collection.

✖ C: Kinesis adds unnecessary complexity and cost for simple metric collection when CloudWatch API can handle the load directly.

✖ D: SQS with EC2 workers adds infrastructure complexity and cost when CloudWatch API is sufficient.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.492531');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_67', 'DataSync Corp is implementing a data synchronization service that needs to copy large datasets between S3 buckets in different regions. The service must handle datasets up to 10 TB and provide progress tracking.

What is the MOST efficient approach?', '{"A": "Use AWS DataSync service with S3 as source and destination.", "B": "Use Lambda functions with S3 SDK to copy objects between buckets.", "C": "Use EC2 instances with AWS CLI to perform S3-to-S3 transfers.", "D": "Use AWS Transfer for SFTP to handle the data transfers."}', 'A', '✔ A is correct: AWS DataSync is purpose-built for large-scale data transfers between S3 buckets. It provides automatic parallelization, built-in progress tracking, and optimized network utilization for cross-region transfers.

✖ B: Lambda has memory and timeout limitations that make it unsuitable for 10 TB datasets.

✖ C: EC2 instances would require manual orchestration and don''t provide the same level of optimization as DataSync.

✖ D: Transfer for SFTP is for file transfer protocols, not for S3-to-S3 transfers.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.496339');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_68', 'EventProcessor is building a real-time event processing system that needs to handle events from multiple sources (IoT devices, web applications, mobile apps).

The system must ensure exactly-once processing and provide event ordering within each source. What architecture should be used?', '{"A": "Use SQS Standard queues with Lambda functions for processing.", "B": "Use SQS FIFO queues with Lambda functions and message group IDs.", "C": "Use Kinesis Data Streams with Lambda functions for processing.", "D": "Use EventBridge with Lambda functions for event routing and processing."}', 'B', '✔ B is correct: SQS FIFO queues provide exactly-once processing and message ordering within message groups. Using the source ID as the message group ID ensures events from each source are processed in order.

✖ A: Standard queues don''t guarantee exactly-once processing or message ordering.

✖ C: Kinesis provides ordering within partitions but doesn''t guarantee exactly-once processing.

✖ D: EventBridge doesn''t provide exactly-once processing guarantees.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.500053');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_69', 'CacheManager is implementing a distributed caching solution for their web application. The cache needs to support complex data structures (lists, sets, sorted sets) and provide automatic failover.

Which AWS service is MOST appropriate?', '{"A": "Use Amazon ElastiCache for Redis with Multi-AZ deployment.", "B": "Use Amazon ElastiCache for Memcached with Auto Discovery.", "C": "Use DynamoDB with DAX for caching frequently accessed data.", "D": "Use CloudFront with custom cache behaviors for application data."}', 'A', '✔ A is correct: ElastiCache for Redis supports complex data structures (lists, sets, sorted sets) and provides Multi-AZ deployment for automatic failover. It''s specifically designed for distributed caching scenarios.

✖ B: Memcached doesn''t support complex data structures like sorted sets and lists.

✖ C: DAX is for DynamoDB acceleration, not for general-purpose caching with complex data structures.

✖ D: CloudFront is for content delivery, not for application-level caching with complex data structures.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.503896');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_70', 'FileProcessor needs to implement a system that processes uploaded files and generates multiple output formats. The processing time varies significantly based on file size and complexity.

Users need to be notified when processing is complete. What is the MOST user-friendly architecture?', '{"A": "Use API Gateway with Lambda for synchronous processing and SNS for notifications.", "B": "Use S3 event notifications to trigger Step Functions, with SNS for completion notifications.", "C": "Use API Gateway with Lambda for file upload, SQS for processing queue, and WebSocket for real-time updates.", "D": "Use CloudFront with Lambda@Edge for processing and SNS for notifications."}', 'B', '✔ B is correct: Step Functions can orchestrate complex file processing workflows with multiple steps, handle variable processing times, and integrate with SNS for notifications. S3 event notifications automatically trigger the workflow.

✖ A: Synchronous processing would timeout for large files and provide poor user experience.

✖ C: WebSocket adds complexity for a simple notification requirement.

✖ D: Lambda@Edge has limitations and isn''t suitable for complex file processing workflows.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.507937');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_71', 'APIGateway Corp is building a REST API that needs to support multiple authentication methods (API keys, JWT tokens, OAuth) and provide different rate limits for different user tiers. What is the MOST maintainable approach?', '{"A": "Implement authentication logic in each Lambda function backing the API endpoints.", "B": "Use API Gateway Lambda authorizers with usage plans and API keys.", "C": "Use AWS WAF with custom rules for authentication and rate limiting.", "D": "Use Application Load Balancer with Lambda functions for authentication."}', 'B', '✔ B is correct: API Gateway Lambda authorizers can handle multiple authentication methods and return different IAM policies. Usage plans with API keys provide built-in rate limiting capabilities for different user tiers.

✖ A: Implementing authentication in each function violates DRY principle and increases maintenance overhead.

✖ C: WAF is for web application firewall rules, not for API authentication and rate limiting.

✖ D: ALB doesn''t provide the same level of API management features as API Gateway.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.51187');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_72', 'DatabaseOptimizer is working with a DynamoDB table that stores user profiles. The application frequently queries users by email address and by registration date range. What is the MOST efficient table design?', '{"A": "Use email as the partition key and registration date as the sort key.", "B": "Use user ID as the partition key and create a Global Secondary Index on email.", "C": "Use email as the partition key and create a Global Secondary Index on registration date.", "D": "Use user ID as the partition key and create two Global Secondary Indexes - one on email and one on registration date."}', 'D', '✔ D is correct: Using user ID as the partition key provides even distribution, while separate GSIs on email and registration date allow efficient queries for both access patterns without affecting the main table''s performance.

✖ A: Using email as partition key could lead to hot partitions if many users have similar email domains.

✖ B: A single GSI on email doesn''t support efficient date range queries.

✖ C: A single GSI on registration date doesn''t support efficient email lookups.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.51579');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_73', 'MessageBroker is implementing a publish-subscribe system that needs to support message filtering, dead letter queues, and message retention policies.

The system must handle high throughput and provide message ordering within topics. What AWS service should be used?', '{"A": "Use Amazon SNS with SQS subscriptions for message filtering and DLQ support.", "B": "Use Amazon MQ with ActiveMQ for full message broker capabilities.", "C": "Use SQS FIFO queues with message group IDs for ordering and DLQ support.", "D": "Use EventBridge with SQS targets for event routing and processing."}', 'A', '✔ A is correct: SNS with SQS subscriptions provides pub/sub messaging with message filtering, dead letter queues, and retention policies. SQS FIFO subscriptions can provide message ordering within topics.

✖ B: Amazon MQ adds unnecessary complexity and cost for a simple pub/sub requirement.

✖ C: SQS FIFO alone doesn''t provide pub/sub capabilities or message filtering.

✖ D: EventBridge is for event routing, not for general-purpose pub/sub messaging.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.519222');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_74', 'ImageResizer is building a service that processes user-uploaded images and creates multiple thumbnail sizes. The service must handle concurrent uploads and provide progress updates. What is the MOST scalable architecture?', '{"A": "Use API Gateway with Lambda for synchronous image processing.", "B": "Use S3 event notifications to trigger Lambda functions for each thumbnail size.", "C": "Use S3 event notifications to trigger Step Functions that orchestrate multiple Lambda functions.", "D": "Use CloudFront with Lambda@Edge for real-time image processing."}', 'C', '✔ C is correct: Step Functions can orchestrate multiple Lambda functions to create different thumbnail sizes in parallel. This approach handles concurrent uploads efficiently and can provide progress tracking through the workflow.

✖ A: Synchronous processing would timeout for large images and doesn''t scale well for concurrent uploads.

✖ B: Multiple S3 event notifications for the same object can cause race conditions and don''t provide progress tracking.

✖ D: Lambda@Edge has limitations and isn''t suitable for complex image processing workflows.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.52274');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_75', 'DataAnalytics Corp is building a real-time analytics platform that needs to process streaming data from multiple sources and provide interactive dashboards.

The system must support complex aggregations and time-series analysis. What architecture provides the BEST performance?', '{"A": "Use Kinesis Data Streams with Lambda functions for processing and CloudWatch for dashboards.", "B": "Use Kinesis Data Streams with Kinesis Data Analytics for processing and QuickSight for dashboards.", "C": "Use SQS queues with Lambda functions for processing and DynamoDB for storage.", "D": "Use EventBridge with Lambda functions for processing and RDS for storage."}', 'B', '✔ B is correct: Kinesis Data Analytics is purpose-built for real-time stream processing with SQL-like queries for complex aggregations. QuickSight provides interactive dashboards with real-time data connectivity.

✖ A: Lambda functions are not optimized for complex stream processing and aggregations.

✖ C: SQS with Lambda doesn''t provide the same level of stream processing capabilities as Kinesis Data Analytics.

✖ D: EventBridge is for event routing, not for complex stream processing and analytics.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.526277');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_76', 'SecurityScanner is implementing a code scanning service that analyzes uploaded source code for security vulnerabilities. The scanning process can take several minutes and must be secure.

What is the MOST secure and scalable approach?', '{"A": "Use API Gateway with Lambda for synchronous code scanning.", "B": "Use S3 for code storage, SQS for job queuing, and EC2 instances for scanning.", "C": "Use S3 for code storage, Step Functions for orchestration, and Lambda for scanning.", "D": "Use CloudFront with Lambda@Edge for real-time code analysis."}', 'B', '✔ B is correct: EC2 instances provide the compute power needed for code scanning, while SQS handles job queuing and S3 provides secure storage. This approach can handle variable processing times and provides isolation for security scanning.

✖ A: Lambda has timeout limitations and memory constraints that make it unsuitable for complex code scanning.

✖ C: Lambda functions are not suitable for resource-intensive code scanning tasks.

✖ D: Lambda@Edge has limitations and isn''t designed for complex code analysis.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.529801');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_77', 'NotificationService is building a multi-channel notification system that supports email, SMS, and push notifications. The system must handle delivery failures and provide delivery status tracking.

What AWS service combination should be used?', '{"A": "Use SNS for message routing and SES for email delivery with SQS for failure handling.", "B": "Use SQS queues for each notification type with Lambda functions for delivery.", "C": "Use EventBridge for event routing with Lambda functions for multi-channel delivery.", "D": "Use API Gateway with Lambda for notification processing and SNS for delivery."}', 'A', '✔ A is correct: SNS provides pub/sub messaging with native support for multiple protocols. SES handles email delivery with built-in failure handling, while SQS can be used for dead letter queues to handle delivery failures.

✖ B: SQS doesn''t natively support multiple notification protocols like SMS and push notifications.

✖ C: EventBridge is for application integration, not for multi-channel notification delivery.

✖ D: API Gateway adds unnecessary complexity for a simple notification requirement.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.533871');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_78', 'DataWarehouse Corp is building a data warehouse that needs to store and analyze large volumes of structured and semi-structured data.

The system must support complex SQL queries and provide fast query performance. What AWS service is MOST appropriate?', '{"A": "Use Amazon Redshift for data warehousing with S3 for data storage.", "B": "Use Amazon RDS with read replicas for scaling and performance.", "C": "Use DynamoDB with Global Secondary Indexes for flexible querying.", "D": "Use Amazon Aurora with serverless scaling for cost optimization."}', 'A', '✔ A is correct: Amazon Redshift is purpose-built for data warehousing with columnar storage, parallel processing, and optimized query performance. It supports complex SQL queries and integrates well with S3 for data storage.

✖ B: RDS is for transactional databases, not for data warehousing workloads.

✖ C: DynamoDB is a NoSQL database and doesn''t support complex SQL queries.

✖ D: Aurora is for transactional workloads, not for data warehousing with complex analytics.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.537462');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_79', 'WorkflowEngine is implementing a business process automation system that needs to handle complex workflows with conditional branching, error handling, and human approval steps. What AWS service is MOST suitable?', '{"A": "Use AWS Step Functions with Lambda functions for workflow orchestration.", "B": "Use SQS queues with Lambda functions for workflow processing.", "C": "Use EventBridge with Lambda functions for event-driven workflows.", "D": "Use API Gateway with Lambda for workflow management."}', 'A', '✔ A is correct: Step Functions is purpose-built for workflow orchestration with built-in support for conditional branching, error handling, retry logic, and human approval steps through task tokens.

✖ B: SQS with Lambda requires custom implementation for workflow logic and doesn''t provide built-in error handling or human approval capabilities.

✖ C: EventBridge is for event routing, not for complex workflow orchestration.

✖ D: API Gateway is for API management, not for workflow orchestration.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.541982');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_80', 'ContentDelivery is building a global content delivery system that needs to serve static assets (images, videos, documents) with low latency worldwide.

The system must support custom domain names and SSL certificates. What AWS service should be used?', '{"A": "Use CloudFront with S3 origin for global content delivery.", "B": "Use Application Load Balancer with S3 backend for content serving.", "C": "Use API Gateway with Lambda for content delivery and caching.", "D": "Use Route 53 with S3 for global content distribution."}', 'A', '✔ A is correct: CloudFront is a global CDN that provides low-latency content delivery worldwide. It supports custom domain names, SSL certificates, and integrates seamlessly with S3 as an origin.

✖ B: ALB doesn''t provide global content delivery capabilities like CloudFront.

✖ C: API Gateway with Lambda is not suitable for serving static content efficiently.

✖ D: Route 53 is for DNS routing, not for content delivery and caching.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.546142');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_81', 'BackupService is implementing an automated backup system for EC2 instances and RDS databases. The system must support different retention policies and provide backup verification. What is the MOST reliable approach?', '{"A": "Use AWS Backup service for centralized backup management.", "B": "Use Lambda functions with AWS SDK to create and manage backups.", "C": "Use CloudWatch Events to trigger backup scripts on EC2 instances.", "D": "Use S3 lifecycle policies with custom backup scripts."}', 'A', '✔ A is correct: AWS Backup provides centralized backup management for multiple AWS services including EC2 and RDS. It supports different retention policies, backup verification, and automated scheduling.

✖ B: Custom Lambda functions require significant development effort and don''t provide the same level of integration as AWS Backup.

✖ C: CloudWatch Events with custom scripts is error-prone and doesn''t provide centralized management.

✖ D: S3 lifecycle policies are for object lifecycle management, not for EC2 and RDS backups.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.550681');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_82', 'LogAggregator is building a centralized logging system that needs to collect logs from multiple AWS services and on-premises systems. The system must support log search, analysis, and alerting.

What architecture provides the BEST functionality?', '{"A": "Use CloudWatch Logs with CloudWatch Insights for log analysis.", "B": "Use Amazon OpenSearch Service with Logstash for log collection and analysis.", "C": "Use S3 with Athena for log storage and querying.", "D": "Use Kinesis Data Firehose with Lambda for log processing and storage."}', 'B', '✔ B is correct: OpenSearch Service provides powerful log search and analysis capabilities with Kibana dashboards. Logstash can collect logs from multiple sources and send them to OpenSearch for centralized analysis.

✖ A: CloudWatch Logs is limited to AWS services and doesn''t support on-premises log collection.

✖ C: S3 with Athena is for data lake analytics, not for real-time log search and analysis.

✖ D: Kinesis Data Firehose is for data delivery, not for log search and analysis.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.554924');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_83', 'ConfigurationManager is implementing a configuration management system that needs to store application configurations, secrets, and feature flags.

The system must support versioning, encryption, and access control. What AWS service combination should be used?', '{"A": "Use AWS Systems Manager Parameter Store for configurations and AWS Secrets Manager for secrets.", "B": "Use DynamoDB for configuration storage with encryption enabled.", "C": "Use S3 for configuration files with versioning and encryption.", "D": "Use RDS for configuration storage with encryption at rest."}', 'A', '✔ A is correct: Parameter Store is designed for configuration management with versioning and access control. Secrets Manager is purpose-built for secret storage with automatic rotation and encryption.

✖ B: DynamoDB is not designed for configuration management and doesn''t provide the same level of features as Parameter Store.

✖ C: S3 requires custom implementation for configuration management and doesn''t provide built-in access control features.

✖ D: RDS is for transactional data, not for configuration management.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.560167');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_84', 'DataPipeline is building an ETL pipeline that needs to process data from multiple sources, transform it, and load it into a data warehouse.

The pipeline must support scheduling, error handling, and data quality checks. What AWS service is MOST appropriate?', '{"A": "Use AWS Glue for ETL processing with scheduling and data quality features.", "B": "Use Lambda functions with EventBridge for scheduling and SQS for error handling.", "C": "Use Step Functions with Lambda for workflow orchestration and error handling.", "D": "Use Kinesis Data Analytics for real-time ETL processing."}', 'A', '✔ A is correct: AWS Glue is purpose-built for ETL processing with built-in scheduling, data quality checks, and error handling. It provides serverless ETL capabilities with automatic scaling.

✖ B: Lambda functions require custom implementation for ETL logic and don''t provide built-in data quality features.

✖ C: Step Functions is for workflow orchestration, not for ETL processing with data quality checks.

✖ D: Kinesis Data Analytics is for real-time stream processing, not for batch ETL workflows.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.56418');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_85', 'APIVersioning is implementing versioning for their REST API that supports multiple client versions. The API must maintain backward compatibility while allowing new features. What is the MOST maintainable approach?', '{"A": "Use API Gateway with multiple APIs for different versions.", "B": "Use API Gateway with Lambda authorizers to handle version routing.", "C": "Use Application Load Balancer with different target groups for each version.", "D": "Use CloudFront with Lambda@Edge for version-based routing."}', 'A', '✔ A is correct: Using separate APIs for different versions provides clear separation, allows independent deployment and scaling, and maintains backward compatibility without code complexity.

✖ B: Lambda authorizers add complexity and don''t provide the same level of API management as separate APIs.

✖ C: ALB doesn''t provide the same level of API management features as API Gateway.

✖ D: Lambda@Edge is for edge computing, not for API versioning management.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.568283');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_86', 'MonitoringDashboard is building a real-time monitoring dashboard that displays metrics from multiple AWS services and custom applications.

The dashboard must support custom widgets and provide alerting capabilities. What AWS service should be used?', '{"A": "Use CloudWatch Dashboards with custom widgets and CloudWatch Alarms.", "B": "Use Amazon QuickSight for interactive dashboards with real-time data.", "C": "Use Grafana with CloudWatch data sources for custom dashboards.", "D": "Use API Gateway with Lambda for custom dashboard APIs."}', 'A', '✔ A is correct: CloudWatch Dashboards provide real-time monitoring with custom widgets and integrate seamlessly with CloudWatch Alarms for alerting. It supports metrics from multiple AWS services and custom applications.

✖ B: QuickSight is for business intelligence and analytics, not for real-time operational monitoring.

✖ C: Grafana requires additional infrastructure and doesn''t provide the same level of AWS service integration.

✖ D: API Gateway with Lambda would require significant development effort for dashboard functionality.

[SET 2] Domain 2: Security
Lesson Notes', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.572949');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_87', 'TechBank Solutions is implementing a multi-factor authentication system for their mobile banking application.

The system must support SMS, authenticator apps, and hardware security keys. What is the MOST secure and user-friendly approach?', '{"A": "Use Amazon Cognito User Pools with MFA enabled and configure multiple authentication methods.", "B": "Implement custom MFA logic using Lambda functions and DynamoDB for user preferences.", "C": "Use AWS IAM with hardware security key requirements for all users.", "D": "Use Amazon SNS for SMS delivery and custom authentication flow."}', 'A', '✔ A is correct: Cognito User Pools provides built-in support for multiple MFA methods including SMS, authenticator apps, and hardware security keys. It offers a secure, managed solution with user-friendly enrollment and verification flows.

✖ B: Custom MFA implementation requires significant development effort and increases security risks compared to using managed services.

✖ C: IAM is for AWS resource access, not for application-level user authentication and MFA.

✖ D: SNS alone doesn''t provide the complete MFA solution and would require extensive custom development.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.576857');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_88', 'A healthcare startup needs to implement encryption for sensitive customer data stored in Amazon DynamoDB.

The data must be encrypted at rest and the encryption keys must be managed by AWS with automatic rotation. What is the MOST appropriate configuration?', '{"A": "Enable DynamoDB encryption at rest with AWS owned KMS keys.", "B": "Enable DynamoDB encryption at rest with AWS managed KMS keys.", "C": "Enable DynamoDB encryption at rest with customer managed KMS keys.", "D": "Implement client-side encryption using the AWS SDK before storing data."}', 'B', '✔ B is correct: AWS managed KMS keys provide automatic key rotation, encryption at rest, and are managed by AWS. This offers the best balance of security and ease of management for most use cases.

✖ A: AWS owned KMS keys provide less control and audit capabilities compared to AWS managed keys.

✖ C: Customer managed keys require manual key management and rotation, adding operational overhead.

✖ D: Client-side encryption adds complexity and doesn''t leverage DynamoDB''s built-in encryption capabilities.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.581017');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_89', 'An e-commerce platform is implementing an API that needs to authenticate users and authorize access to specific resources based on user roles and permissions.

The API should support fine-grained access control and audit logging. What is the MOST efficient approach?', '{"A": "Use API Gateway with Lambda authorizers and store user permissions in DynamoDB.", "B": "Use Amazon Cognito User Pools with custom attributes for role-based access control.", "C": "Implement custom authentication and authorization in each Lambda function.", "D": "Use AWS IAM roles and policies for API-level authorization."}', 'A', '✔ A is correct: Lambda authorizers can efficiently validate tokens and check user permissions from DynamoDB. This approach provides fine-grained access control, good performance through caching, and comprehensive audit capabilities.

✖ B: Cognito custom attributes are limited and don''t provide the same level of flexibility as a dedicated permissions system.

✖ C: Implementing auth logic in each function violates DRY principle and increases complexity.

✖ D: IAM roles are for AWS service access, not for application-level user authorization.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.585324');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_90', 'PayFlow Inc needs to securely store and manage API keys, database passwords, and other sensitive configuration data for their Lambda functions.

The secrets should be automatically rotated and accessible only to authorized functions. What is the BEST solution?', '{"A": "Store secrets as encrypted environment variables in Lambda functions.", "B": "Use AWS Secrets Manager with automatic rotation and IAM access control.", "C": "Store secrets in AWS Systems Manager Parameter Store as SecureString parameters.", "D": "Use DynamoDB with encryption enabled to store secret data."}', 'B', '✔ B is correct: Secrets Manager provides automatic rotation, encryption at rest, IAM-based access control, and seamless integration with Lambda functions. It''s specifically designed for secret management with comprehensive security features.

✖ A: Environment variables don''t provide automatic rotation and are less secure than dedicated secret management services.

✖ C: Parameter Store doesn''t provide automatic rotation for all secret types and has fewer features than Secrets Manager.

✖ D: DynamoDB is not designed for secret storage and doesn''t provide the same level of security features.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.589026');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_91', 'A software development team is implementing a web application that needs to prevent SQL injection attacks.

The application uses API Gateway and Lambda functions that connect to an Amazon RDS database. What security measures should be implemented?', '{"A": "Configure AWS WAF rules to block SQL injection patterns in requests.", "B": "Use parameterized queries and input validation in Lambda functions.", "C": "Enable RDS encryption at rest and in transit.", "D": "Use VPC endpoints for secure database connections."}', 'B', '✔ B is correct: SQL injection prevention requires parameterized queries to prevent malicious SQL execution and input validation to sanitize user input. This must be implemented at the application level in Lambda functions.

✖ A: WAF can help with some SQL injection patterns but cannot catch all variations and should not be the primary defense.

✖ C: Encryption prevents data exposure but doesn''t prevent SQL injection attacks.

✖ D: VPC endpoints provide network security but don''t prevent application-level SQL injection.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.59266');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_92', 'GameSphere Studios needs to implement secure communication between a Lambda function and an Amazon ElastiCache Redis cluster. The Lambda function is in a VPC and the Redis cluster is in a private subnet. What is the MOST secure approach?', '{"A": "Use a NAT Gateway to allow the Lambda function to access the Redis cluster.", "B": "Place the Lambda function in the same VPC and private subnet as the Redis cluster.", "C": "Use VPC endpoints for ElastiCache and configure the Lambda function to use them.", "D": "Use an internet gateway to allow the Lambda function to connect to Redis."}', 'B', '✔ B is correct: Placing the Lambda function in the same VPC and private subnet as the Redis cluster provides the most secure communication as traffic never leaves the private network. This eliminates exposure to the internet.

✖ A: NAT Gateway routes traffic through the internet, which is less secure than VPC-internal communication.

✖ C: VPC endpoints are for AWS services like S3 and DynamoDB, not for ElastiCache.

✖ D: Using an internet gateway exposes the connection to the internet, which is a security risk.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.596606');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_93', 'A document management system is implementing a feature that allows users to upload files to S3. The application needs to prevent malware uploads and ensure files are scanned before being made available.

What security measures should be implemented?', '{"A": "Use S3 bucket policies to restrict file types and implement virus scanning in Lambda.", "B": "Use presigned URLs for uploads and implement server-side file scanning with AWS services.", "C": "Implement client-side file validation and use IAM roles for S3 access.", "D": "Use CloudFront with signed URLs and implement file scanning at the edge."}', 'B', '✔ B is correct: Presigned URLs provide secure upload access, while server-side file scanning ensures all files are checked for malware before being made available. This approach provides comprehensive security without relying on client-side validation.

✖ A: Bucket policies can restrict file types but don''t prevent malware. Lambda has limitations for complex file scanning.

✖ C: Client-side validation can be bypassed, and IAM roles don''t provide file scanning capabilities.

✖ D: CloudFront edge locations are not suitable for file scanning operations.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.601697');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_94', 'A social media platform needs to implement secure session management for a serverless application using API Gateway and Lambda functions.

The application must prevent session hijacking and support session invalidation. What is the MOST secure approach?', '{"A": "Use JWT tokens stored in browser localStorage with encryption.", "B": "Use secure HTTP-only cookies with JWT tokens and implement server-side session tracking.", "C": "Use DynamoDB to store session data with encryption enabled.", "D": "Use ElastiCache for session storage with encryption and access control."}', 'B', '✔ B is correct: Secure HTTP-only cookies prevent XSS attacks, JWT tokens provide stateless authentication, and server-side session tracking enables session invalidation. This approach provides security and flexibility for serverless architectures.

✖ A: localStorage is vulnerable to XSS attacks and doesn''t support server-side session invalidation.

✖ C: DynamoDB has higher latency than in-memory solutions for session operations.

✖ D: ElastiCache is not suitable for serverless architectures and adds unnecessary complexity.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.60543');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_95', 'SecureBank International needs to implement comprehensive audit logging for an application that handles sensitive financial data.

The system must log all data access, modifications, and user actions with encryption and retention policies. What AWS services should be used?', '{"A": "Use CloudWatch Logs for application logs, CloudTrail for API access, and DynamoDB Streams for data changes.", "B": "Use AWS Config for resource monitoring and CloudWatch Logs for application events.", "C": "Implement custom logging to S3 with server-side encryption and lifecycle policies.", "D": "Use CloudTrail for all audit events and CloudWatch for monitoring and alerting."}', 'A', '✔ A is correct: CloudWatch Logs provides encrypted application logging, CloudTrail logs AWS API calls, and DynamoDB Streams capture data changes. This combination provides comprehensive audit coverage with encryption and retention capabilities.

✖ B: AWS Config monitors resource configuration, not data access and modifications.

✖ C: Custom S3 logging adds complexity and doesn''t provide the same level of integration as managed services.

✖ D: CloudTrail only logs AWS API calls, not application-level data access and modifications.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.609037');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_96', 'A telemedicine platform needs to implement secure communication between a client application and an API Gateway.

The API handles sensitive healthcare data and must comply with HIPAA requirements. What security measures should be implemented?', '{"A": "Use HTTPS with TLS 1.3, implement API key authentication, and enable request/response logging.", "B": "Use mutual TLS (mTLS) authentication and implement IP whitelisting.", "C": "Use AWS WAF to block malicious requests and implement rate limiting.", "D": "Use CloudFront with signed URLs and implement custom authentication."}', 'A', '✔ A is correct: HTTPS with TLS 1.3 provides strong encryption in transit, API keys provide authentication, and logging ensures audit trails for HIPAA compliance. This approach meets security and compliance requirements.

✖ B: mTLS is not natively supported by API Gateway and IP whitelisting may not be practical for healthcare applications.

✖ C: WAF and rate limiting are important but don''t provide the complete security solution for HIPAA compliance.

✖ D: CloudFront signed URLs are for content delivery, not for API authentication and security.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.61279');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_97', 'A legal services firm is implementing a feature that allows users to download sensitive documents from S3.

The files should only be accessible to authorized users and downloads should be logged for audit purposes. What is the MOST secure approach?', '{"A": "Use S3 bucket policies to restrict access and CloudTrail for download logging.", "B": "Use presigned URLs with short expiration times, user authentication, and CloudWatch Logs for audit trails.", "C": "Use CloudFront signed URLs with custom headers for access control.", "D": "Implement client-side encryption and store encrypted files in S3."}', 'B', '✔ B is correct: Presigned URLs provide secure, time-limited access with user authentication. CloudWatch Logs captures download events for audit purposes. This approach provides security, access control, and comprehensive audit trails.

✖ A: Bucket policies don''t provide the same level of granular control as presigned URLs, and CloudTrail doesn''t log S3 object access by default.

✖ C: CloudFront signed URLs are for content delivery, not for secure document access with audit logging.

✖ D: Client-side encryption adds complexity and may not be necessary with proper access controls.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.616825');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_98', 'An online education platform is implementing a password reset system for their application. The system must be secure, user-friendly, and prevent unauthorized password resets.

What is the MOST secure approach using AWS services?', '{"A": "Use Amazon Cognito User Pools with built-in password reset functionality.", "B": "Implement custom password reset logic using Lambda functions and SES for email delivery.", "C": "Use AWS IAM for password management and SNS for notifications.", "D": "Store password reset tokens in DynamoDB with encryption enabled."}', 'A', '✔ A is correct: Cognito User Pools provides secure, built-in password reset functionality with email verification, time-limited tokens, and audit logging. It''s the most secure and maintainable approach.

✖ B: Custom implementation requires significant development effort and increases security risks compared to using managed services.

✖ C: IAM is for AWS resource access, not for application-level password management.

✖ D: DynamoDB storage with custom logic is less secure than Cognito''s managed password reset features.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.620907');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_99', 'ShopSmart Retail is implementing a payment processing system that needs to handle credit card data securely. The system must comply with PCI DSS requirements and minimize the scope of compliance.

What security measures should be implemented?', '{"A": "Use AWS Payment Card Industry (PCI) services for all payment processing.", "B": "Implement tokenization and use AWS KMS for encrypting payment tokens.", "C": "Store encrypted credit card data in DynamoDB with customer managed KMS keys.", "D": "Use AWS Shield Advanced for DDoS protection and implement custom encryption."}', 'B', '✔ B is correct: Tokenization replaces sensitive credit card data with non-sensitive tokens, reducing PCI DSS scope. AWS KMS provides encryption for tokens with automatic key management and audit trails.

✖ A: AWS doesn''t provide specific PCI services; compliance is the customer''s responsibility.

✖ C: Storing encrypted credit card data still requires full PCI DSS compliance.

✖ D: Shield Advanced protects against DDoS attacks but doesn''t address PCI DSS requirements for data handling.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.625145');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_100', 'A logistics company is implementing secure communication between microservices in a serverless architecture using Lambda functions.

The services need to authenticate each other and encrypt all communications. What is the MOST secure approach?', '{"A": "Use API Gateway with Lambda authorizers for service-to-service authentication.", "B": "Use AWS IAM roles and policies for Lambda function authentication.", "C": "Implement custom authentication tokens and encryption in each Lambda function.", "D": "Use AWS App Mesh for service-to-service communication with encryption."}', 'B', '✔ B is correct: IAM roles and policies provide built-in authentication and authorization for Lambda functions. This approach leverages AWS''s security infrastructure and provides comprehensive audit trails.

✖ A: API Gateway is for external API access, not for internal service-to-service communication.

✖ C: Custom authentication adds complexity and potential security vulnerabilities compared to using IAM.

✖ D: App Mesh is for containerized applications, not for serverless Lambda functions.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.629652');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_101', 'A consulting firm needs to implement a secure file sharing system that allows users to share files with specific permissions and time limits.

The system must prevent unauthorized access and provide audit trails. What is the MOST secure approach?', '{"A": "Use S3 bucket policies with user-specific permissions and CloudTrail for audit logging.", "B": "Generate presigned URLs with specific permissions, expiration times, and CloudWatch Logs for audit trails.", "C": "Use CloudFront signed URLs with custom headers for access control.", "D": "Implement custom sharing logic with DynamoDB access control and S3 encryption."}', 'B', '✔ B is correct: Presigned URLs provide secure, time-limited access with specific permissions. CloudWatch Logs captures access events for audit purposes. This approach provides fine-grained control and comprehensive audit trails.

✖ A: Bucket policies don''t provide the same level of granular control and time limitations as presigned URLs.

✖ C: CloudFront signed URLs are for content delivery, not for secure file sharing with audit logging.

✖ D: Custom implementation adds complexity and potential security vulnerabilities compared to using managed services.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.633196');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_102', 'MedPharm Solutions needs to implement secure logging for Lambda functions that process sensitive healthcare data.

The logs must be encrypted, accessible only to authorized personnel, and retained for compliance purposes. What is the MOST secure configuration?', '{"A": "Use CloudWatch Logs with encryption enabled, IAM access control, and retention policies.", "B": "Implement custom logging to S3 with server-side encryption and lifecycle policies.", "C": "Use DynamoDB to store encrypted log entries with access control.", "D": "Disable logging for functions that process sensitive data to prevent exposure."}', 'A', '✔ A is correct: CloudWatch Logs provides encryption at rest and in transit, IAM-based access control, retention policies, and audit trails. It''s the most secure and manageable logging solution for Lambda functions.

✖ B: Custom S3 logging adds complexity and doesn''t provide the same level of integration and features as CloudWatch Logs.

✖ C: DynamoDB is not designed for logging and would be inefficient for this use case.

✖ D: Disabling logging reduces observability and makes troubleshooting difficult, which can create security risks.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.637878');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_103', 'A travel booking platform is implementing an application that needs to handle user sessions securely in a serverless environment.

The application must prevent session hijacking, support session invalidation, and provide audit trails. What security measures should be implemented?', '{"A": "Use secure, HTTP-only cookies with JWT tokens, implement server-side session tracking in DynamoDB, and use CloudWatch Logs for audit trails.", "B": "Store session tokens in browser localStorage with encryption and implement client-side session validation.", "C": "Use JWT tokens with long expiration times for convenience and implement IP-based validation.", "D": "Use ElastiCache for session storage with encryption and implement custom session management."}', 'A', '✔ A is correct: Secure HTTP-only cookies prevent XSS attacks, JWT tokens provide stateless authentication, DynamoDB enables server-side session tracking and invalidation, and CloudWatch Logs provides audit trails. This approach is suitable for serverless architectures.

✖ B: localStorage is vulnerable to XSS attacks and client-side validation can be bypassed.

✖ C: Long expiration times increase security risks and IP-based validation can be problematic.

✖ D: ElastiCache is not suitable for serverless architectures and adds unnecessary complexity.
[SET 2] Domain 3: Deployment
Lesson Notes', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.641672');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_104', 'A software development team is implementing a CI/CD pipeline for their serverless application using AWS SAM.

They need to deploy to multiple environments with different configurations and ensure zero-downtime deployments. What is the MOST efficient approach?', '{"A": "Use AWS CodePipeline with CodeBuild for SAM builds and CloudFormation for deployment.", "B": "Use GitHub Actions with AWS SAM CLI for deployment across environments.", "C": "Use Jenkins with AWS plugins for building and deploying SAM applications.", "D": "Use AWS Amplify for serverless application deployment and management."}', 'A', '✔ A is correct: CodePipeline with CodeBuild provides managed CI/CD that integrates seamlessly with SAM. CloudFormation handles the deployment with built-in rollback capabilities and environment-specific configurations.

✖ B: While GitHub Actions can work, it requires more custom configuration and doesn''t provide the same level of AWS service integration as CodePipeline.

✖ C: Jenkins requires self-management and doesn''t provide the same level of AWS service integration.

✖ D: Amplify is more suitable for web and mobile applications, not for general serverless applications.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.645081');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_105', 'CloudScale Startup is deploying a multi-container application using Amazon EKS. They need to implement canary deployment to gradually shift traffic to new versions while monitoring for issues. What is the BEST approach?', '{"A": "Use Kubernetes native rolling updates with health checks.", "B": "Use AWS CodeDeploy with EKS canary deployment configuration.", "C": "Use Application Load Balancer with weighted target groups.", "D": "Use Istio service mesh for traffic management and canary deployments."}', 'D', '✔ D is correct: Istio service mesh provides advanced traffic management capabilities including canary deployments, automatic health monitoring, and fine-grained traffic control. It''s specifically designed for Kubernetes environments.

✖ A: Native rolling updates don''t provide the same level of traffic control and monitoring as canary deployments.

✖ B: CodeDeploy with EKS is more suitable for blue-green deployments, not canary deployments.

✖ C: ALB weighted target groups require manual traffic shifting and don''t provide automatic monitoring-based decisions.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.64878');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_106', 'A DevOps team is implementing automated testing for their containerized application. They need to run unit tests, integration tests, and security scans in their CI/CD pipeline. What is the MOST appropriate testing strategy?', '{"A": "Use AWS CodeBuild with multiple build phases for different test types and security scanning.", "B": "Run all tests in a single container during the build process.", "C": "Use separate ECS tasks for each test type and orchestrate with Step Functions.", "D": "Use EC2 instances with Docker for running all tests in parallel."}', 'A', '✔ A is correct: CodeBuild supports multiple build phases that can run different test types sequentially or in parallel. It provides the flexibility to run unit tests, integration tests, and security scans with appropriate timeouts and reporting.

✖ B: Running all tests in a single container would hit timeout limits and doesn''t provide proper isolation between test types.

✖ C: Using separate ECS tasks adds unnecessary complexity for testing orchestration.

✖ D: EC2 instances would be overkill and more expensive for testing compared to CodeBuild.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.652928');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_107', 'A cloud architect needs to manage environment-specific configurations for their Lambda functions across multiple deployment stages.

The configurations include database connection strings, API endpoints, and feature flags. What is the BEST approach?', '{"A": "Use Lambda environment variables with different values for each stage.", "B": "Use AWS Systems Manager Parameter Store with stage-specific parameters and hierarchical organization.", "C": "Use DynamoDB to store configuration data for each environment.", "D": "Use S3 to store configuration files for each deployment stage."}', 'B', '✔ B is correct: Parameter Store provides hierarchical parameter management, encryption, and environment-specific configurations. It integrates well with Lambda and provides secure access to configuration data with proper organization.

✖ A: Environment variables are limited in size and don''t provide the same level of management as Parameter Store.

✖ C: DynamoDB adds unnecessary complexity and cost for configuration management.

✖ D: S3 configuration files require additional parsing and don''t provide the same level of integration.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.656516');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_108', 'A development team is deploying a multi-container application using Docker Compose. They need to deploy this to AWS with minimal changes to their existing Docker configuration and support auto-scaling.

What is the MOST suitable deployment approach?', '{"A": "Use AWS ECS with task definitions converted from Docker Compose and Application Auto Scaling.", "B": "Use AWS EKS with Kubernetes manifests converted from Docker Compose.", "C": "Use AWS App Runner for containerized applications with auto-scaling.", "D": "Use EC2 instances with Docker installed and Docker Compose files."}', 'A', '✔ A is correct: ECS supports Docker Compose files and can convert them to task definitions. Application Auto Scaling provides automatic scaling based on CPU, memory, or custom metrics. This provides the easiest migration path with minimal changes.

✖ B: Converting to Kubernetes manifests requires significant changes and adds complexity.

✖ C: App Runner is more suitable for single-container applications, not multi-container setups.

✖ D: Using EC2 with Docker requires managing the infrastructure and doesn''t provide the same level of orchestration.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.660088');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_109', 'EnterpriseCorp is implementing a deployment strategy for their web application. They need to ensure zero downtime during deployments and have the ability to quickly rollback if issues are detected.

What deployment method should they use?', '{"A": "Use Elastic Beanstalk with rolling deployment.", "B": "Use Elastic Beanstalk with immutable deployment.", "C": "Use Elastic Beanstalk with blue-green deployment.", "D": "Use Elastic Beanstalk with all-at-once deployment."}', 'C', '✔ C is correct: Blue-green deployment creates a new environment alongside the existing one, allows testing before switching traffic, and provides quick rollback capability. This ensures zero downtime and safe deployments.

✖ A: Rolling deployment can cause partial downtime during the deployment process.

✖ B: Immutable deployment is good but doesn''t provide the same level of testing before traffic switch.

✖ D: All-at-once deployment causes downtime and doesn''t provide rollback capability.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.663467');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_110', 'A platform engineering team needs to store application artifacts (JAR files, Docker images, configuration files) for their CI/CD pipeline.

They need version control, security, and easy access for deployment. What AWS service should they use?', '{"A": "Use Amazon S3 with versioning enabled for all artifacts.", "B": "Use Amazon ECR for Docker images and S3 for other artifacts with lifecycle policies.", "C": "Use AWS CodeArtifact for all application artifacts.", "D": "Use DynamoDB to store artifact metadata and S3 for the actual files."}', 'B', '✔ B is correct: ECR is purpose-built for Docker images with built-in security scanning and lifecycle policies. S3 is ideal for other artifacts like JAR files and configuration files, providing cost-effective storage with versioning and lifecycle management.

✖ A: S3 is not optimized for Docker images and doesn''t provide the same level of container-specific features as ECR.

✖ C: CodeArtifact is primarily for package management, not for general artifact storage.

✖ D: DynamoDB is not suitable for storing large binary artifacts.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.66655');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_111', 'A microservices team is implementing a deployment strategy for their API. They want to gradually shift traffic to the new version while monitoring for issues and automatically rollback if error rates exceed thresholds.

What is the MOST appropriate approach?', '{"A": "Use API Gateway with canary deployment configuration and CloudWatch alarms for automatic rollback.", "B": "Use Application Load Balancer with weighted target groups and manual monitoring.", "C": "Use Route 53 with weighted routing policies and health checks.", "D": "Use CloudFront with origin failover configuration."}', 'A', '✔ A is correct: API Gateway supports canary deployments with automatic traffic shifting based on monitoring metrics. CloudWatch alarms can trigger automatic rollback when error rates exceed thresholds, providing comprehensive deployment control.

✖ B: ALB weighted target groups require manual traffic shifting and don''t provide automatic monitoring-based decisions.

✖ C: Route 53 weighted routing doesn''t provide the same level of monitoring and automatic rollback.

✖ D: CloudFront origin failover is for disaster recovery, not for gradual deployment.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.67011');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_112', 'TestPro QA needs to create isolated testing environments for their application. Each environment should have its own database, cache, and resources. What is the MOST cost-effective approach?', '{"A": "Use separate AWS accounts for each environment.", "B": "Use AWS Organizations with separate accounts for each environment.", "C": "Use different VPCs within the same account for each environment with shared resources where appropriate.", "D": "Use different regions for each environment."}', 'C', '✔ C is correct: Using different VPCs within the same account provides isolation while being cost-effective. It allows sharing of some resources (like NAT Gateways) while maintaining environment separation.

✖ A: Separate accounts provide maximum isolation but increase management overhead and cost.

✖ B: Organizations with separate accounts is overkill for testing environments and increases complexity.

✖ D: Different regions add latency and cost without providing significant benefits for testing.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.67346');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_113', 'A site reliability engineering team is implementing monitoring for their deployment pipeline. They need to track deployment success rates, rollback frequency, deployment duration, and application performance metrics.

What AWS services should they use?', '{"A": "Use CloudWatch for deployment metrics and application monitoring, CloudTrail for deployment logs, and X-Ray for performance tracing.", "B": "Use AWS X-Ray for deployment tracing and monitoring.", "C": "Use AWS Config for deployment configuration tracking.", "D": "Use AWS Systems Manager for deployment automation and monitoring."}', 'A', '✔ A is correct: CloudWatch provides deployment metrics and dashboards, CloudTrail logs all deployment API calls, and X-Ray provides application performance monitoring. This combination provides comprehensive deployment monitoring and application observability.

✖ B: X-Ray is for application performance monitoring, not for deployment monitoring.

✖ C: AWS Config tracks resource configuration changes, not deployment metrics.

✖ D: Systems Manager is for automation, not for comprehensive deployment monitoring.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.677273');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_114', 'An infrastructure team is managing their AWS infrastructure using CloudFormation templates. They need to deploy the same infrastructure to multiple environments with different configurations and ensure consistency.

What is the BEST approach?', '{"A": "Create separate CloudFormation templates for each environment.", "B": "Use CloudFormation parameters and conditions to handle environment-specific configurations with nested stacks.", "C": "Use AWS CDK with different stacks for each environment.", "D": "Use Terraform with different variable files for each environment."}', 'B', '✔ B is correct: CloudFormation parameters and conditions allow you to use a single template with environment-specific values. Nested stacks provide modularity and reusability while ensuring consistency across environments.

✖ A: Separate templates increase maintenance overhead and can lead to drift between environments.

✖ C: CDK is a good alternative but requires learning a new framework.

✖ D: Terraform is not an AWS-native solution and adds complexity.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.680792');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_115', 'A release management team needs to implement automatic rollback for their deployment pipeline. The system should rollback if health checks fail, if error rates exceed thresholds, or if performance metrics degrade.

What is the MOST reliable approach?', '{"A": "Use CloudWatch alarms to trigger Lambda functions for rollback.", "B": "Use CodeDeploy with automatic rollback configuration and CloudWatch integration.", "C": "Use Application Load Balancer with health check-based rollback.", "D": "Use Route 53 with health check-based routing changes."}', 'B', '✔ B is correct: CodeDeploy provides built-in automatic rollback capabilities based on health checks and monitoring. It integrates with CloudWatch for comprehensive monitoring and provides reliable rollback mechanisms.

✖ A: Custom Lambda-based rollback requires significant development and may not be as reliable as built-in solutions.

✖ C: ALB health checks don''t provide automatic rollback capabilities.

✖ D: Route 53 health checks are for DNS-level failover, not for deployment rollback.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.684244');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_116', 'GlobalTech Solutions is deploying their application to multiple AWS regions for global availability and disaster recovery. They need to ensure consistent deployment across regions and centralized management.

What is the BEST approach?', '{"A": "Use CloudFormation StackSets for multi-region deployment with centralized management.", "B": "Use separate deployment pipelines for each region.", "C": "Use AWS Global Accelerator for traffic distribution.", "D": "Use Route 53 with latency-based routing."}', 'A', '✔ A is correct: CloudFormation StackSets allows you to deploy the same stack to multiple regions from a central location. It provides consistent deployment, centralized management, and ensures infrastructure consistency across regions.

✖ B: Separate pipelines increase complexity and can lead to inconsistencies between regions.

✖ C: Global Accelerator is for traffic distribution, not for deployment management.

✖ D: Route 53 routing doesn''t address deployment consistency across regions.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.687825');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_117', 'A cybersecurity team is implementing security scanning in their deployment pipeline. They need to scan Docker images for vulnerabilities, check for secrets in code, and validate infrastructure security.

What is the MOST appropriate approach?', '{"A": "Use AWS CodeBuild with security scanning plugins and AWS Security Hub integration.", "B": "Use Amazon ECR with built-in vulnerability scanning and AWS Config for infrastructure validation.", "C": "Use AWS Security Hub for comprehensive security monitoring.", "D": "Use AWS GuardDuty for threat detection during deployment."}', 'B', '✔ B is correct: ECR provides built-in vulnerability scanning for Docker images. AWS Config validates infrastructure security compliance. This combination provides comprehensive security scanning for both containers and infrastructure.

✖ A: CodeBuild plugins require additional configuration and may not provide the same level of scanning as ECR.

✖ C: Security Hub is for overall security posture, not specifically for deployment security scanning.

✖ D: GuardDuty is for threat detection, not for vulnerability scanning of container images.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.692112');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_118', 'A compliance team needs to implement approval gates in their deployment pipeline. Certain deployments should require manual approval before proceeding to production, and the approval process should be auditable.

What is the MOST appropriate approach?', '{"A": "Use CodePipeline with approval actions and CloudTrail for audit logging.", "B": "Use Lambda functions to send approval notifications via SNS and store approvals in DynamoDB.", "C": "Use AWS Step Functions with manual approval states and CloudWatch for monitoring.", "D": "Use CloudWatch Events to trigger approval workflows."}', 'A', '✔ A is correct: CodePipeline provides built-in approval actions that can require manual approval before proceeding to the next stage. It integrates with IAM for approval permissions and CloudTrail provides comprehensive audit trails.

✖ B: Custom Lambda-based approval requires significant development and doesn''t provide the same level of integration.

✖ C: Step Functions is more complex and not specifically designed for CI/CD approval gates.

✖ D: CloudWatch Events can trigger workflows but doesn''t provide built-in approval mechanisms.

[SET 2] Domain 3: Deployment
Lesson Notes', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.695836');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_119', 'A software development team is implementing a CI/CD pipeline for their serverless application using AWS SAM.

They need to deploy to multiple environments with different configurations and ensure zero-downtime deployments. What is the MOST efficient approach?', '{"A": "Use AWS CodePipeline with CodeBuild for SAM builds and CloudFormation for deployment.", "B": "Use GitHub Actions with AWS SAM CLI for deployment across environments.", "C": "Use Jenkins with AWS plugins for building and deploying SAM applications.", "D": "Use AWS Amplify for serverless application deployment and management."}', 'A', '✔ A is correct: CodePipeline with CodeBuild provides managed CI/CD that integrates seamlessly with SAM. CloudFormation handles the deployment with built-in rollback capabilities and environment-specific configurations.

✖ B: While GitHub Actions can work, it requires more custom configuration and doesn''t provide the same level of AWS service integration as CodePipeline.

✖ C: Jenkins requires self-management and doesn''t provide the same level of AWS service integration.

✖ D: Amplify is more suitable for web and mobile applications, not for general serverless applications.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.699418');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_120', 'CloudScale Startup is deploying a multi-container application using Amazon EKS. They need to implement canary deployment to gradually shift traffic to new versions while monitoring for issues. What is the BEST approach?', '{"A": "Use Kubernetes native rolling updates with health checks.", "B": "Use AWS CodeDeploy with EKS canary deployment configuration.", "C": "Use Application Load Balancer with weighted target groups.", "D": "Use Istio service mesh for traffic management and canary deployments."}', 'D', '✔ D is correct: Istio service mesh provides advanced traffic management capabilities including canary deployments, automatic health monitoring, and fine-grained traffic control. It''s specifically designed for Kubernetes environments.

✖ A: Native rolling updates don''t provide the same level of traffic control and monitoring as canary deployments.

✖ B: CodeDeploy with EKS is more suitable for blue-green deployments, not canary deployments.

✖ C: ALB weighted target groups require manual traffic shifting and don''t provide automatic monitoring-based decisions.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.703954');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_121', 'A DevOps team is implementing automated testing for their containerized application. They need to run unit tests, integration tests, and security scans in their CI/CD pipeline. What is the MOST appropriate testing strategy?', '{"A": "Use AWS CodeBuild with multiple build phases for different test types and security scanning.", "B": "Run all tests in a single container during the build process.", "C": "Use separate ECS tasks for each test type and orchestrate with Step Functions.", "D": "Use EC2 instances with Docker for running all tests in parallel."}', 'A', '✔ A is correct: CodeBuild supports multiple build phases that can run different test types sequentially or in parallel. It provides the flexibility to run unit tests, integration tests, and security scans with appropriate timeouts and reporting.

✖ B: Running all tests in a single container would hit timeout limits and doesn''t provide proper isolation between test types.

✖ C: Using separate ECS tasks adds unnecessary complexity for testing orchestration.

✖ D: EC2 instances would be overkill and more expensive for testing compared to CodeBuild.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.707856');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_122', 'A cloud architect needs to manage environment-specific configurations for their Lambda functions across multiple deployment stages.

The configurations include database connection strings, API endpoints, and feature flags. What is the BEST approach?', '{"A": "Use Lambda environment variables with different values for each stage.", "B": "Use AWS Systems Manager Parameter Store with stage-specific parameters and hierarchical organization.", "C": "Use DynamoDB to store configuration data for each environment.", "D": "Use S3 to store configuration files for each deployment stage."}', 'B', '✔ B is correct: Parameter Store provides hierarchical parameter management, encryption, and environment-specific configurations. It integrates well with Lambda and provides secure access to configuration data with proper organization.

✖ A: Environment variables are limited in size and don''t provide the same level of management as Parameter Store.

✖ C: DynamoDB adds unnecessary complexity and cost for configuration management.

✖ D: S3 configuration files require additional parsing and don''t provide the same level of integration.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.711221');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_123', 'A development team is deploying a multi-container application using Docker Compose. They need to deploy this to AWS with minimal changes to their existing Docker configuration and support auto-scaling.

What is the MOST suitable deployment approach?', '{"A": "Use AWS ECS with task definitions converted from Docker Compose and Application Auto Scaling.", "B": "Use AWS EKS with Kubernetes manifests converted from Docker Compose.", "C": "Use AWS App Runner for containerized applications with auto-scaling.", "D": "Use EC2 instances with Docker installed and Docker Compose files."}', 'A', '✔ A is correct: ECS supports Docker Compose files and can convert them to task definitions. Application Auto Scaling provides automatic scaling based on CPU, memory, or custom metrics. This provides the easiest migration path with minimal changes.

✖ B: Converting to Kubernetes manifests requires significant changes and adds complexity.

✖ C: App Runner is more suitable for single-container applications, not multi-container setups.

✖ D: Using EC2 with Docker requires managing the infrastructure and doesn''t provide the same level of orchestration.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.714588');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_124', 'EnterpriseCorp is implementing a deployment strategy for their web application. They need to ensure zero downtime during deployments and have the ability to quickly rollback if issues are detected.

What deployment method should they use?', '{"A": "Use Elastic Beanstalk with rolling deployment.", "B": "Use Elastic Beanstalk with immutable deployment.", "C": "Use Elastic Beanstalk with blue-green deployment.", "D": "Use Elastic Beanstalk with all-at-once deployment."}', 'C', '✔ C is correct: Blue-green deployment creates a new environment alongside the existing one, allows testing before switching traffic, and provides quick rollback capability. This ensures zero downtime and safe deployments.

✖ A: Rolling deployment can cause partial downtime during the deployment process.

✖ B: Immutable deployment is good but doesn''t provide the same level of testing before traffic switch.

✖ D: All-at-once deployment causes downtime and doesn''t provide rollback capability.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.717981');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_125', 'A platform engineering team needs to store application artifacts (JAR files, Docker images, configuration files) for their CI/CD pipeline.

They need version control, security, and easy access for deployment. What AWS service should they use?', '{"A": "Use Amazon S3 with versioning enabled for all artifacts.", "B": "Use Amazon ECR for Docker images and S3 for other artifacts with lifecycle policies.", "C": "Use AWS CodeArtifact for all application artifacts.", "D": "Use DynamoDB to store artifact metadata and S3 for the actual files."}', 'B', '✔ B is correct: ECR is purpose-built for Docker images with built-in security scanning and lifecycle policies. S3 is ideal for other artifacts like JAR files and configuration files, providing cost-effective storage with versioning and lifecycle management.

✖ A: S3 is not optimized for Docker images and doesn''t provide the same level of container-specific features as ECR.

✖ C: CodeArtifact is primarily for package management, not for general artifact storage.

✖ D: DynamoDB is not suitable for storing large binary artifacts.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.721921');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_126', 'A microservices team is implementing a deployment strategy for their API. They want to gradually shift traffic to the new version while monitoring for issues and automatically rollback if error rates exceed thresholds.

What is the MOST appropriate approach?', '{"A": "Use API Gateway with canary deployment configuration and CloudWatch alarms for automatic rollback.", "B": "Use Application Load Balancer with weighted target groups and manual monitoring.", "C": "Use Route 53 with weighted routing policies and health checks.", "D": "Use CloudFront with origin failover configuration."}', 'A', '✔ A is correct: API Gateway supports canary deployments with automatic traffic shifting based on monitoring metrics. CloudWatch alarms can trigger automatic rollback when error rates exceed thresholds, providing comprehensive deployment control.

✖ B: ALB weighted target groups require manual traffic shifting and don''t provide automatic monitoring-based decisions.

✖ C: Route 53 weighted routing doesn''t provide the same level of monitoring and automatic rollback.

✖ D: CloudFront origin failover is for disaster recovery, not for gradual deployment.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.725767');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_127', 'TestPro QA needs to create isolated testing environments for their application. Each environment should have its own database, cache, and resources. What is the MOST cost-effective approach?', '{"A": "Use separate AWS accounts for each environment.", "B": "Use AWS Organizations with separate accounts for each environment.", "C": "Use different VPCs within the same account for each environment with shared resources where appropriate.", "D": "Use different regions for each environment."}', 'C', '✔ C is correct: Using different VPCs within the same account provides isolation while being cost-effective. It allows sharing of some resources (like NAT Gateways) while maintaining environment separation.

✖ A: Separate accounts provide maximum isolation but increase management overhead and cost.

✖ B: Organizations with separate accounts is overkill for testing environments and increases complexity.

✖ D: Different regions add latency and cost without providing significant benefits for testing.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.729372');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_128', 'A site reliability engineering team is implementing monitoring for their deployment pipeline. They need to track deployment success rates, rollback frequency, deployment duration, and application performance metrics.

What AWS services should they use?', '{"A": "Use CloudWatch for deployment metrics and application monitoring, CloudTrail for deployment logs, and X-Ray for performance tracing.", "B": "Use AWS X-Ray for deployment tracing and monitoring.", "C": "Use AWS Config for deployment configuration tracking.", "D": "Use AWS Systems Manager for deployment automation and monitoring."}', 'A', '✔ A is correct: CloudWatch provides deployment metrics and dashboards, CloudTrail logs all deployment API calls, and X-Ray provides application performance monitoring. This combination provides comprehensive deployment monitoring and application observability.

✖ B: X-Ray is for application performance monitoring, not for deployment monitoring.

✖ C: AWS Config tracks resource configuration changes, not deployment metrics.

✖ D: Systems Manager is for automation, not for comprehensive deployment monitoring.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.732996');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_129', 'An infrastructure team is managing their AWS infrastructure using CloudFormation templates. They need to deploy the same infrastructure to multiple environments with different configurations and ensure consistency.

What is the BEST approach?', '{"A": "Create separate CloudFormation templates for each environment.", "B": "Use CloudFormation parameters and conditions to handle environment-specific configurations with nested stacks.", "C": "Use AWS CDK with different stacks for each environment.", "D": "Use Terraform with different variable files for each environment."}', 'B', '✔ B is correct: CloudFormation parameters and conditions allow you to use a single template with environment-specific values. Nested stacks provide modularity and reusability while ensuring consistency across environments.

✖ A: Separate templates increase maintenance overhead and can lead to drift between environments.

✖ C: CDK is a good alternative but requires learning a new framework.

✖ D: Terraform is not an AWS-native solution and adds complexity.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.736885');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_130', 'A release management team needs to implement automatic rollback for their deployment pipeline. The system should rollback if health checks fail, if error rates exceed thresholds, or if performance metrics degrade.

What is the MOST reliable approach?', '{"A": "Use CloudWatch alarms to trigger Lambda functions for rollback.", "B": "Use CodeDeploy with automatic rollback configuration and CloudWatch integration.", "C": "Use Application Load Balancer with health check-based rollback.", "D": "Use Route 53 with health check-based routing changes."}', 'B', '✔ B is correct: CodeDeploy provides built-in automatic rollback capabilities based on health checks and monitoring. It integrates with CloudWatch for comprehensive monitoring and provides reliable rollback mechanisms.

✖ A: Custom Lambda-based rollback requires significant development and may not be as reliable as built-in solutions.

✖ C: ALB health checks don''t provide automatic rollback capabilities.

✖ D: Route 53 health checks are for DNS-level failover, not for deployment rollback.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.741572');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_131', 'GlobalTech Solutions is deploying their application to multiple AWS regions for global availability and disaster recovery. They need to ensure consistent deployment across regions and centralized management.

What is the BEST approach?', '{"A": "Use CloudFormation StackSets for multi-region deployment with centralized management.", "B": "Use separate deployment pipelines for each region.", "C": "Use AWS Global Accelerator for traffic distribution.", "D": "Use Route 53 with latency-based routing."}', 'A', '✔ A is correct: CloudFormation StackSets allows you to deploy the same stack to multiple regions from a central location. It provides consistent deployment, centralized management, and ensures infrastructure consistency across regions.

✖ B: Separate pipelines increase complexity and can lead to inconsistencies between regions.

✖ C: Global Accelerator is for traffic distribution, not for deployment management.

✖ D: Route 53 routing doesn''t address deployment consistency across regions.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.745595');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_132', 'A cybersecurity team is implementing security scanning in their deployment pipeline. They need to scan Docker images for vulnerabilities, check for secrets in code, and validate infrastructure security.

What is the MOST appropriate approach?', '{"A": "Use AWS CodeBuild with security scanning plugins and AWS Security Hub integration.", "B": "Use Amazon ECR with built-in vulnerability scanning and AWS Config for infrastructure validation.", "C": "Use AWS Security Hub for comprehensive security monitoring.", "D": "Use AWS GuardDuty for threat detection during deployment."}', 'B', '✔ B is correct: ECR provides built-in vulnerability scanning for Docker images. AWS Config validates infrastructure security compliance. This combination provides comprehensive security scanning for both containers and infrastructure.

✖ A: CodeBuild plugins require additional configuration and may not provide the same level of scanning as ECR.

✖ C: Security Hub is for overall security posture, not specifically for deployment security scanning.

✖ D: GuardDuty is for threat detection, not for vulnerability scanning of container images.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.74977');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_133', 'A compliance team needs to implement approval gates in their deployment pipeline. Certain deployments should require manual approval before proceeding to production, and the approval process should be auditable.

What is the MOST appropriate approach?', '{"A": "Use CodePipeline with approval actions and CloudTrail for audit logging.", "B": "Use Lambda functions to send approval notifications via SNS and store approvals in DynamoDB.", "C": "Use AWS Step Functions with manual approval states and CloudWatch for monitoring.", "D": "Use CloudWatch Events to trigger approval workflows."}', 'A', '✔ A is correct: CodePipeline provides built-in approval actions that can require manual approval before proceeding to the next stage. It integrates with IAM for approval permissions and CloudTrail provides comprehensive audit trails.

✖ B: Custom Lambda-based approval requires significant development and doesn''t provide the same level of integration.

✖ C: Step Functions is more complex and not specifically designed for CI/CD approval gates.

✖ D: CloudWatch Events can trigger workflows but doesn''t provide built-in approval mechanisms.

[SET 3] Domain 1: Development with AWS Services
Lesson Notes', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.753598');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_134', 'A video processing service needs to transcode uploaded videos into multiple formats and resolutions. The processing can take 10-30 minutes per video and must handle concurrent uploads. What is the MOST scalable architecture?', '{"A": "Use API Gateway with Lambda for synchronous video processing.", "B": "Use S3 event notifications to trigger Step Functions that orchestrate AWS Elemental MediaConvert jobs.", "C": "Use SQS queues with EC2 instances running FFmpeg for video processing.", "D": "Use CloudFront with Lambda@Edge for real-time video transcoding."}', 'B', '✔ B is correct: Step Functions can orchestrate complex video processing workflows with MediaConvert, handle variable processing times, and manage concurrent jobs efficiently. S3 event notifications automatically trigger the workflow when videos are uploaded.

✖ A: Synchronous processing would timeout for video transcoding and doesn''t scale well for concurrent uploads.

✖ C: EC2 instances with FFmpeg require significant infrastructure management and don''t provide the same level of integration as managed services.

✖ D: Lambda@Edge has limitations and isn''t suitable for complex video processing workflows.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.759963');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_135', 'A data transformation service processes CSV files and converts them to JSON format. The service must handle files up to 500 MB and provide real-time progress updates. What is the MOST efficient approach?', '{"A": "Use Lambda functions with S3 event notifications for file processing.", "B": "Use AWS Glue with S3 event notifications and Lambda for progress tracking.", "C": "Use EC2 instances with SQS queues for job distribution.", "D": "Use API Gateway with Lambda for direct file upload and processing."}', 'B', '✔ B is correct: AWS Glue is purpose-built for data transformation and can handle large files efficiently. S3 event notifications trigger the Glue job, and Lambda can provide progress tracking through CloudWatch integration.

✖ A: Lambda has memory and timeout limitations that make it unsuitable for 500 MB files.

✖ C: EC2 instances require significant infrastructure management and don''t provide the same level of integration.

✖ D: API Gateway has payload size limits and Lambda has execution time constraints.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.763399');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_136', 'A real-time chat application needs to support thousands of concurrent users with message delivery guarantees. The application must handle message persistence and offline message delivery. What architecture should be used?', '{"A": "Use API Gateway WebSocket API with DynamoDB for message storage and SQS for offline delivery.", "B": "Use SQS FIFO queues with Lambda functions for message processing.", "C": "Use ElastiCache for Redis with pub/sub for real-time messaging.", "D": "Use EventBridge with Lambda functions for message routing."}', 'A', '✔ A is correct: API Gateway WebSocket API provides real-time bidirectional communication, DynamoDB handles message persistence, and SQS can manage offline message delivery. This combination provides scalability and reliability.

✖ B: SQS FIFO queues don''t provide real-time bidirectional communication needed for chat applications.

✖ C: ElastiCache Redis doesn''t provide message persistence and offline delivery capabilities.

✖ D: EventBridge is for event routing, not for real-time bidirectional communication.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.766855');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_137', 'An automated backup system needs to create daily backups of DynamoDB tables and S3 buckets. The system must handle large datasets and provide backup verification. What is the MOST reliable approach?', '{"A": "Use AWS Backup service with automated scheduling and verification.", "B": "Use Lambda functions with CloudWatch Events to trigger backup operations.", "C": "Use Step Functions to orchestrate backup workflows with manual verification.", "D": "Use EC2 instances with cron jobs to perform backup operations."}', 'A', '✔ A is correct: AWS Backup provides centralized backup management with automated scheduling, cross-region backup, and built-in verification. It''s specifically designed for AWS service backups and provides comprehensive monitoring.

✖ B: Lambda functions have timeout limitations and don''t provide the same level of backup management features.

✖ C: Step Functions would require significant custom development for backup verification.

✖ D: EC2 instances require infrastructure management and don''t provide the same level of integration.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.770105');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_138', 'A multi-channel notification system needs to send personalized messages to users through email, SMS, and push notifications.

The system must handle high throughput and provide delivery status tracking. What AWS service combination should be used?', '{"A": "Use Amazon SNS with SQS for message queuing and Lambda for personalization.", "B": "Use Amazon SES for email, SNS for SMS, and Pinpoint for push notifications.", "C": "Use EventBridge with Lambda functions for message routing and delivery tracking.", "D": "Use SQS queues with separate Lambda functions for each notification channel."}', 'A', '✔ A is correct: SNS provides multi-channel messaging capabilities, SQS handles message queuing for high throughput, and Lambda can handle message personalization and delivery status tracking.

✖ B: Using separate services for each channel adds complexity and doesn''t provide unified delivery tracking.

✖ C: EventBridge is for event routing, not for multi-channel notification delivery.

✖ D: Separate Lambda functions for each channel increase complexity and don''t provide unified management.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.773941');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_139', 'A developer is implementing a log analysis service that processes application logs from multiple sources.

The service needs to extract structured data, detect anomalies, and generate reports. What is the MOST efficient architecture?', '{"A": "Use CloudWatch Logs with Lambda functions for log processing and DynamoDB for storage.", "B": "Use Kinesis Data Streams with Kinesis Data Analytics for real-time log processing.", "C": "Use S3 with Athena for log storage and analysis with Lambda for data extraction.", "D": "Use ElastiCache for Redis with Lambda functions for real-time log processing."}', 'C', '✔ C is correct: S3 provides cost-effective log storage, Athena enables SQL-based log analysis, and Lambda can handle data extraction and transformation. This combination provides scalability and cost-effectiveness for log analysis.

✖ A: CloudWatch Logs with Lambda has limitations for complex log analysis and anomaly detection.

✖ B: Kinesis Data Analytics is more suitable for real-time streaming, not batch log analysis.

✖ D: ElastiCache Redis is not suitable for large-scale log storage and analysis.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.778252');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_140', 'An application needs to support multiple API versions (v1, v2, v3) simultaneously. The API must maintain backward compatibility and allow gradual migration of clients.

What is the MOST maintainable approach?', '{"A": "Create separate API Gateway APIs for each version.", "B": "Use API Gateway with Lambda authorizers to route requests based on version headers.", "C": "Use Application Load Balancer with different target groups for each version.", "D": "Use CloudFront with Lambda@Edge for version-based routing."}', 'B', '✔ B is correct: API Gateway with Lambda authorizers can inspect version headers and route requests to appropriate Lambda functions or backend services. This approach maintains a single API endpoint while supporting multiple versions.

✖ A: Separate APIs increase management overhead and don''t provide unified versioning strategy.

✖ C: ALB doesn''t provide the same level of API management features as API Gateway.

✖ D: Lambda@Edge adds complexity and latency for simple version routing.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.781843');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_141', 'DataWarehouse Corp is implementing a data warehouse solution that needs to ingest data from multiple sources and provide fast query performance.

The system must handle structured and semi-structured data with automatic scaling. What AWS service combination should be used?', '{"A": "Use Amazon Redshift with Kinesis Data Firehose for data ingestion and S3 for storage.", "B": "Use DynamoDB with Global Secondary Indexes for all data storage and querying.", "C": "Use RDS with read replicas and SQS for data ingestion.", "D": "Use ElastiCache for Redis with Lambda functions for data processing."}', 'A', '✔ A is correct: Redshift is purpose-built for data warehousing with fast query performance, Firehose provides automated data ingestion, and S3 provides cost-effective storage. This combination provides scalability and performance for data warehouse workloads.

✖ B: DynamoDB is not designed for complex analytical queries typical of data warehouses.

✖ C: RDS is not optimized for data warehouse workloads and complex analytical queries.

✖ D: ElastiCache Redis is not suitable for data warehouse storage and analysis.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.785716');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_142', 'A business process automation system needs to handle complex workflows with conditional logic, parallel processing, and error handling. The system must provide workflow monitoring and audit trails.

What AWS service should be used?', '{"A": "Use AWS Step Functions with state machine definitions for workflow orchestration.", "B": "Use SQS queues with Lambda functions for workflow processing.", "C": "Use EventBridge with Lambda functions for workflow routing.", "D": "Use DynamoDB with Lambda functions for workflow state management."}', 'A', '✔ A is correct: Step Functions provides visual workflow design, built-in error handling, parallel processing, and comprehensive monitoring. It''s specifically designed for complex business process automation with audit trails.

✖ B: SQS with Lambda requires significant custom development for complex workflow logic and monitoring.

✖ C: EventBridge is for event routing, not for complex workflow orchestration.

✖ D: DynamoDB with Lambda requires custom workflow engine development and doesn''t provide built-in monitoring.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.789779');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_143', 'A content delivery system needs to serve static assets (images, videos, documents) with global distribution and caching.

The system must handle high traffic and provide analytics. What is the MOST efficient architecture?', '{"A": "Use Amazon CloudFront with S3 as origin and Lambda@Edge for custom logic.", "B": "Use Application Load Balancer with EC2 instances for content serving.", "C": "Use API Gateway with Lambda functions for content delivery.", "D": "Use ElastiCache for Redis with CloudFront for caching."}', 'A', '✔ A is correct: CloudFront provides global content delivery with edge caching, S3 serves as the origin for static content, and Lambda@Edge enables custom logic at the edge. This combination provides optimal performance and cost-effectiveness.

✖ B: ALB with EC2 instances doesn''t provide global distribution and requires infrastructure management.

✖ C: API Gateway with Lambda is not suitable for static content delivery and doesn''t provide global caching.

✖ D: ElastiCache Redis doesn''t provide global content distribution capabilities.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.79416');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_144', 'A database migration service needs to migrate data from on-premises databases to AWS.

The service must handle large datasets with minimal downtime and provide progress monitoring. What is the MOST reliable approach?', '{"A": "Use AWS Database Migration Service (DMS) with replication instances and CloudWatch monitoring.", "B": "Use Lambda functions with custom migration scripts and SQS for job queuing.", "C": "Use EC2 instances with database-specific migration tools and S3 for data staging.", "D": "Use Step Functions to orchestrate custom migration workflows."}', 'A', '✔ A is correct: AWS DMS is purpose-built for database migration with support for multiple database engines, minimal downtime through continuous replication, and comprehensive monitoring through CloudWatch.

✖ B: Lambda functions have limitations for large-scale database migrations and don''t provide the same level of database engine support.

✖ C: EC2 instances require significant infrastructure management and don''t provide the same level of integration.

✖ D: Step Functions would require custom development for database-specific migration logic.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.798345');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_145', 'A centralized authentication service needs to support multiple applications with single sign-on (SSO) capabilities. The service must handle user management, role-based access control, and audit logging.

What AWS service combination should be used?', '{"A": "Use Amazon Cognito User Pools with Identity Pools for application access and CloudTrail for audit logging.", "B": "Use AWS IAM with custom Lambda functions for user management and DynamoDB for audit logs.", "C": "Use API Gateway with Lambda authorizers and DynamoDB for user data storage.", "D": "Use ElastiCache for Redis with Lambda functions for session management."}', 'A', '✔ A is correct: Cognito User Pools provides user management and SSO capabilities, Identity Pools grant AWS resource access, and CloudTrail provides comprehensive audit logging. This combination provides a complete authentication solution.

✖ B: IAM is for AWS resource access, not for application-level user authentication and management.

✖ C: API Gateway with Lambda requires significant custom development for authentication features.

✖ D: ElastiCache Redis is not suitable for user management and doesn''t provide SSO capabilities.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.802813');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_146', 'An event sourcing system needs to store and replay application events. The system must handle high event throughput and provide event versioning. What is the MOST scalable architecture?', '{"A": "Use DynamoDB Streams with Lambda functions for event processing and S3 for event storage.", "B": "Use Kinesis Data Streams with Lambda functions for event processing and DynamoDB for storage.", "C": "Use SQS FIFO queues with Lambda functions for event processing and RDS for storage.", "D": "Use EventBridge with Lambda functions for event routing and S3 for storage."}', 'B', '✔ B is correct: Kinesis Data Streams provides high-throughput event streaming with ordering capabilities, Lambda handles event processing, and DynamoDB provides scalable event storage with versioning support.

✖ A: DynamoDB Streams are limited to DynamoDB table changes and don''t provide the same level of event sourcing capabilities.

✖ C: SQS FIFO queues don''t provide the same level of throughput and replay capabilities as Kinesis.

✖ D: EventBridge is for event routing, not for event sourcing and replay functionality.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.807451');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_147', 'A configuration management system needs to store and distribute application configurations across multiple environments. The system must support configuration versioning and secure access.

What AWS service should be used?', '{"A": "Use AWS Systems Manager Parameter Store with hierarchical organization and IAM access control.", "B": "Use DynamoDB with encryption enabled for configuration storage and Lambda for distribution.", "C": "Use S3 with versioning enabled for configuration files and CloudFront for distribution.", "D": "Use ElastiCache for Redis with encryption for configuration caching."}', 'A', '✔ A is correct: Parameter Store provides hierarchical parameter management, encryption, versioning, and IAM-based access control. It''s specifically designed for configuration management with secure access.

✖ B: DynamoDB is not designed for configuration management and doesn''t provide the same level of integration.

✖ C: S3 with versioning doesn''t provide the same level of configuration management features and secure access.

✖ D: ElastiCache Redis is not suitable for persistent configuration storage and doesn''t provide versioning.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.81199');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_148', 'A data validation service needs to validate incoming data against business rules and schemas. The service must handle high throughput and provide validation error reporting.

What is the MOST efficient approach?', '{"A": "Use API Gateway with Lambda functions for validation and SQS for error handling.", "B": "Use Kinesis Data Streams with Lambda functions for validation and CloudWatch for error reporting.", "C": "Use SQS queues with Lambda functions for validation and DynamoDB for error storage.", "D": "Use EventBridge with Lambda functions for validation and SNS for error notifications."}', 'C', '✔ C is correct: SQS provides reliable message queuing for high throughput, Lambda handles data validation, and DynamoDB stores validation errors for analysis and reporting.

✖ A: API Gateway with Lambda doesn''t provide the same level of throughput as SQS-based processing.

✖ B: Kinesis Data Streams is more suitable for real-time streaming, not batch data validation.

✖ D: EventBridge is for event routing, not for high-throughput data validation.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.816863');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_149', 'A cache invalidation system needs to invalidate cached content across multiple regions when data changes.

The system must handle high-frequency updates and provide invalidation tracking. What is the MOST efficient approach?', '{"A": "Use CloudFront invalidation with SNS notifications for tracking and Lambda for automation.", "B": "Use ElastiCache for Redis with pub/sub for cache invalidation and DynamoDB for tracking.", "C": "Use API Gateway with Lambda functions for invalidation requests and SQS for queuing.", "D": "Use EventBridge with Lambda functions for invalidation routing and CloudWatch for monitoring."}', 'A', '✔ A is correct: CloudFront provides global cache invalidation, SNS notifications track invalidation status, and Lambda can automate invalidation based on data changes. This combination provides efficient global cache management.

✖ B: ElastiCache Redis doesn''t provide global cache invalidation capabilities across multiple regions.

✖ C: API Gateway with Lambda doesn''t provide the same level of cache invalidation features as CloudFront.

✖ D: EventBridge is for event routing, not for cache invalidation management.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.822915');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_150', 'A rate limiting service needs to enforce different rate limits for different user tiers and API endpoints. The service must handle high traffic and provide rate limit analytics. What is the MOST scalable approach?', '{"A": "Use API Gateway usage plans with API keys and CloudWatch for analytics.", "B": "Use ElastiCache for Redis with Lambda functions for rate limiting and DynamoDB for analytics.", "C": "Use DynamoDB with TTL for rate limit tracking and Lambda for enforcement.", "D": "Use SQS with Lambda functions for rate limit checking and CloudWatch for monitoring."}', 'A', '✔ A is correct: API Gateway usage plans provide built-in rate limiting with API keys, different tiers, and CloudWatch integration for analytics. This is the most scalable and maintainable approach.

✖ B: ElastiCache with Lambda requires custom development and doesn''t provide the same level of integration.

✖ C: DynamoDB with TTL requires custom rate limiting logic and doesn''t provide the same level of features.

✖ D: SQS with Lambda doesn''t provide real-time rate limiting capabilities needed for API protection.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.82694');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_151', 'A data encryption service needs to encrypt sensitive data before storage and provide key rotation capabilities. The service must handle multiple data types and provide audit trails. What AWS service combination should be used?', '{"A": "Use AWS KMS for key management, Lambda for encryption/decryption, and CloudTrail for audit logging.", "B": "Use DynamoDB with encryption at rest and Lambda functions for custom encryption logic.", "C": "Use S3 with server-side encryption and Lambda@Edge for client-side encryption.", "D": "Use ElastiCache for Redis with encryption and Lambda for key management."}', 'A', '✔ A is correct: KMS provides centralized key management with automatic rotation, Lambda handles encryption/decryption operations, and CloudTrail provides comprehensive audit trails for all KMS operations.

✖ B: DynamoDB encryption at rest doesn''t provide the same level of key management and rotation capabilities.

✖ C: S3 server-side encryption doesn''t provide custom encryption logic for different data types.

✖ D: ElastiCache Redis is not suitable for persistent encrypted data storage.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.830483');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_152', 'A data synchronization service needs to keep data consistent across multiple databases and regions.

The service must handle conflicts and provide synchronization status monitoring. What is the MOST reliable approach?', '{"A": "Use DynamoDB Global Tables with conflict resolution and CloudWatch for monitoring.", "B": "Use RDS with read replicas and Lambda functions for synchronization logic.", "C": "Use SQS queues with Lambda functions for data synchronization and DynamoDB for status tracking.", "D": "Use EventBridge with Lambda functions for synchronization events and CloudWatch for monitoring."}', 'A', '✔ A is correct: DynamoDB Global Tables provide automatic multi-region replication with built-in conflict resolution and CloudWatch integration for monitoring. This is the most reliable approach for cross-region data synchronization.

✖ B: RDS read replicas don''t provide the same level of multi-region synchronization and conflict resolution.

✖ C: SQS with Lambda requires custom synchronization logic and doesn''t provide the same level of reliability.

✖ D: EventBridge is for event routing, not for data synchronization management.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.834248');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_153', 'An API documentation system needs to automatically generate and maintain API documentation from code.

The system must support multiple API versions and provide interactive testing capabilities. What AWS service combination should be used?', '{"A": "Use API Gateway with OpenAPI/Swagger integration and Lambda for documentation generation.", "B": "Use S3 for documentation storage, CloudFront for delivery, and Lambda for generation.", "C": "Use DynamoDB for documentation storage and API Gateway for documentation serving.", "D": "Use ElastiCache for Redis with Lambda functions for documentation caching."}', 'A', '✔ A is correct: API Gateway supports OpenAPI/Swagger specifications for automatic documentation generation, and Lambda can handle custom documentation logic and interactive testing capabilities.

✖ B: S3 with CloudFront doesn''t provide the same level of API documentation integration and interactive testing.

✖ C: DynamoDB is not designed for API documentation storage and serving.

✖ D: ElastiCache Redis is not suitable for API documentation storage and doesn''t provide interactive testing.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.839815');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_154', 'A data archiving system needs to automatically move old data to cost-effective storage and provide data retrieval capabilities.

The system must handle large datasets and provide archive lifecycle management. What is the MOST cost-effective approach?', '{"A": "Use S3 lifecycle policies with S3 Glacier for archiving and Lambda for retrieval automation.", "B": "Use DynamoDB with TTL and S3 for archive storage with custom retrieval logic.", "C": "Use RDS with automated backups and S3 for archive storage.", "D": "Use ElastiCache for Redis with Lambda functions for archive management."}', 'A', '✔ A is correct: S3 lifecycle policies provide automated data movement to cost-effective Glacier storage, and Lambda can handle archive retrieval automation. This combination provides the most cost-effective archiving solution.

✖ B: DynamoDB TTL doesn''t provide the same level of cost-effective archiving as S3 Glacier.

✖ C: RDS automated backups don''t provide the same level of archive lifecycle management.

✖ D: ElastiCache Redis is not suitable for data archiving and doesn''t provide cost-effective storage.
[SET 3] Domain 2: Security
Lesson Notes', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.84756');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_155', 'A secure key management system for a financial application needs to handle multiple encryption keys with different access levels and provide comprehensive audit trails. What is the MOST secure approach?', '{"A": "Use AWS KMS with customer managed keys and CloudTrail for audit logging.", "B": "Store encryption keys in DynamoDB with encryption enabled and custom access control.", "C": "Use AWS Secrets Manager for key storage with automatic rotation.", "D": "Implement custom key management using Lambda functions and S3 for storage."}', 'A', '✔ A is correct: AWS KMS provides centralized key management with customer managed keys, fine-grained access control through IAM policies, and comprehensive audit trails through CloudTrail. It''s specifically designed for secure key management.

✖ B: DynamoDB is not designed for key management and doesn''t provide the same level of security features as KMS.

✖ C: Secrets Manager is for secret storage, not for encryption key management with different access levels.

✖ D: Custom implementation requires significant development effort and increases security risks compared to using managed services.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.852003');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_156', 'A data loss prevention (DLP) system for a cloud storage platform must scan files for sensitive data patterns and automatically apply encryption or access restrictions. What is the MOST effective approach?', '{"A": "Use AWS Macie with S3 bucket policies and Lambda functions for automated response.", "B": "Implement custom scanning logic in Lambda functions with DynamoDB for pattern storage.", "C": "Use AWS GuardDuty with custom rules for data protection.", "D": "Use CloudWatch Logs with custom metrics for data access monitoring."}', 'A', '✔ A is correct: AWS Macie provides automated discovery of sensitive data using machine learning, while Lambda functions can implement automated responses like encryption or access restrictions based on Macie findings.

✖ B: Custom scanning logic requires significant development effort and may not provide the same level of accuracy as Macie''s ML-based detection.

✖ C: GuardDuty is for threat detection, not for data loss prevention and sensitive data discovery.

✖ D: CloudWatch Logs provides monitoring but doesn''t include data scanning and classification capabilities.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.856895');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_157', 'An enterprise application needs a single sign-on (SSO) solution that integrates with Active Directory and supports role-based access control across multiple AWS accounts. What is the MOST secure and scalable approach?', '{"A": "Use AWS SSO with AWS Organizations and Active Directory integration.", "B": "Use Amazon Cognito User Pools with custom federation logic.", "C": "Implement custom SSO using Lambda functions and DynamoDB for user management.", "D": "Use AWS IAM Identity Center with SAML providers."}', 'A', '✔ A is correct: AWS SSO provides centralized access management across multiple AWS accounts, integrates with Active Directory, and supports role-based access control. It''s specifically designed for enterprise SSO scenarios.

✖ B: Cognito User Pools is for application-level authentication, not for enterprise SSO across multiple AWS accounts.

✖ C: Custom implementation requires significant development effort and doesn''t provide the same level of integration and security.

✖ D: IAM Identity Center is the new name for AWS SSO, but the integration with Active Directory and Organizations provides the complete solution.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.860749');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_158', 'A compliance monitoring system for a healthcare application must monitor data access patterns, detect unauthorized access attempts, and generate compliance reports. What AWS service combination should be used?', '{"A": "Use AWS Config with custom rules, CloudTrail for API monitoring, and CloudWatch for alerting.", "B": "Use AWS GuardDuty with custom threat detection rules and S3 for report storage.", "C": "Use CloudWatch Logs with custom metrics and Lambda functions for compliance checking.", "D": "Use AWS Security Hub with custom security standards and automated remediation."}', 'A', '✔ A is correct: AWS Config monitors resource configuration compliance, CloudTrail logs all API access for audit purposes, and CloudWatch provides alerting and monitoring capabilities. This combination provides comprehensive compliance monitoring.

✖ B: GuardDuty is for threat detection, not for compliance monitoring and reporting.

✖ C: CloudWatch Logs with custom metrics doesn''t provide the same level of compliance monitoring as dedicated compliance services.

✖ D: Security Hub is for security posture management, not specifically for healthcare compliance monitoring.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.864617');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_159', 'A microservices application needs a secure network architecture where services communicate securely within a VPC and access external APIs through a controlled gateway. What is the MOST secure network design?', '{"A": "Use private subnets for all services, NAT Gateway for outbound internet access, and VPC endpoints for AWS services.", "B": "Use public subnets for all services with security groups for access control.", "C": "Use a mix of public and private subnets with internet gateway for all external access.", "D": "Use private subnets with VPC peering for cross-region communication."}', 'A', '✔ A is correct: Private subnets provide network isolation, NAT Gateway allows controlled outbound internet access, and VPC endpoints enable secure access to AWS services without internet exposure. This design maximizes security while maintaining functionality.

✖ B: Public subnets expose services to the internet, creating unnecessary security risks.

✖ C: Internet gateway for all external access bypasses security controls and monitoring.

✖ D: VPC peering is for connecting VPCs, not for controlling external API access.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.868466');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_160', 'A secure backup system for customer data must encrypt backups, implement access controls, and provide disaster recovery capabilities. What is the MOST secure approach?', '{"A": "Use AWS Backup with KMS encryption, IAM access control, and cross-region replication.", "B": "Use S3 with lifecycle policies, server-side encryption, and custom backup scripts.", "C": "Use DynamoDB point-in-time recovery with encryption enabled.", "D": "Use RDS automated backups with encryption and custom retention policies."}', 'A', '✔ A is correct: AWS Backup provides centralized backup management with KMS encryption, IAM-based access control, and cross-region replication for disaster recovery. It''s specifically designed for secure, compliant backup solutions.

✖ B: S3 with lifecycle policies requires custom implementation and doesn''t provide the same level of backup management features.

✖ C: DynamoDB point-in-time recovery is limited to DynamoDB and doesn''t provide comprehensive backup management.

✖ D: RDS automated backups are database-specific and don''t provide centralized backup management.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.872449');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_161', 'A financial services application needs a secure API gateway that prevents common web attacks, implements rate limiting, and provides detailed access logging. What security measures should be implemented?', '{"A": "Use API Gateway with AWS WAF integration, usage plans for rate limiting, and CloudWatch Logs for access logging.", "B": "Use Application Load Balancer with security groups and custom logging to S3.", "C": "Use CloudFront with Lambda@Edge for security and custom access control.", "D": "Use API Gateway with custom Lambda authorizers and DynamoDB for logging."}', 'A', '✔ A is correct: API Gateway with WAF provides protection against common web attacks, usage plans implement rate limiting, and CloudWatch Logs provides comprehensive access logging. This combination provides complete API security.

✖ B: ALB doesn''t provide the same level of API management features and security controls as API Gateway.

✖ C: CloudFront is for content delivery, not for API security and management.

✖ D: Custom Lambda authorizers add complexity and don''t provide the same level of security features as WAF.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.876175');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_162', 'A mobile application needs a biometric authentication system that supports fingerprint, face recognition, and fallback to traditional authentication methods. What is the MOST secure and user-friendly approach?', '{"A": "Use Amazon Cognito User Pools with custom authentication challenges and Lambda triggers.", "B": "Implement custom biometric authentication using Lambda functions and DynamoDB.", "C": "Use AWS IAM with hardware security key requirements for all users.", "D": "Use third-party biometric services with Cognito federation."}', 'A', '✔ A is correct: Cognito User Pools provides secure authentication infrastructure, custom authentication challenges enable biometric verification, and Lambda triggers allow integration with biometric services while maintaining security.

✖ B: Custom implementation requires significant development effort and increases security risks compared to using managed services.

✖ C: IAM is for AWS resource access, not for application-level biometric authentication.

✖ D: Third-party services may not provide the same level of integration and security as Cognito.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.879864');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_163', 'A threat detection system for cloud infrastructure must detect suspicious activities, provide real-time alerts, and enable automated response actions. What is the MOST effective approach?', '{"A": "Use AWS GuardDuty with CloudWatch Events for automated response and SNS for alerting.", "B": "Use CloudTrail with custom Lambda functions for threat analysis and DynamoDB for storage.", "C": "Use AWS Config with custom rules and CloudWatch for monitoring.", "D": "Use AWS Security Hub with custom security standards and automated remediation."}', 'A', '✔ A is correct: GuardDuty provides ML-based threat detection, CloudWatch Events enables automated response actions, and SNS provides real-time alerting. This combination provides comprehensive threat detection and response capabilities.

✖ B: CloudTrail with custom analysis requires significant development effort and may not provide the same level of threat detection as GuardDuty.

✖ C: AWS Config monitors resource configuration, not for threat detection and suspicious activity monitoring.

✖ D: Security Hub is for security posture management, not specifically for real-time threat detection.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.883575');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_164', 'An enterprise application needs a data governance system that classifies data, enforces access policies, and provides data lineage tracking. What AWS service combination should be used?', '{"A": "Use AWS Lake Formation with AWS Glue Data Catalog, IAM for access control, and CloudTrail for audit logging.", "B": "Use DynamoDB with custom classification logic and CloudWatch for monitoring.", "C": "Use S3 with bucket policies and custom metadata for data classification.", "D": "Use AWS Config with custom rules for data governance compliance."}', 'A', '✔ A is correct: Lake Formation provides data governance capabilities, Glue Data Catalog enables data classification and lineage tracking, IAM enforces access policies, and CloudTrail provides audit logging. This combination provides comprehensive data governance.

✖ B: DynamoDB is not designed for data governance and doesn''t provide data lineage tracking capabilities.

✖ C: S3 with bucket policies provides basic access control but doesn''t offer comprehensive data governance features.

✖ D: AWS Config monitors resource configuration, not for data governance and classification.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.887018');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_165', 'A secure deployment pipeline for containerized applications must scan container images for vulnerabilities, enforce security policies, and provide deployment approval workflows. What is the MOST secure approach?', '{"A": "Use AWS CodePipeline with ECR image scanning, AWS Config for policy enforcement, and manual approval stages.", "B": "Use GitHub Actions with custom security scanning and AWS deployment.", "C": "Use AWS CodeBuild with custom security scripts and S3 for artifact storage.", "D": "Use AWS CodeDeploy with custom deployment scripts and CloudWatch for monitoring."}', 'A', '✔ A is correct: CodePipeline provides deployment orchestration, ECR image scanning detects vulnerabilities, AWS Config enforces security policies, and manual approval stages ensure deployment control. This combination provides secure deployment automation.

✖ B: GitHub Actions with custom scanning requires significant development effort and doesn''t provide the same level of AWS integration.

✖ C: CodeBuild with custom scripts doesn''t provide the same level of security scanning and policy enforcement.

✖ D: CodeDeploy focuses on deployment strategies, not on security scanning and policy enforcement.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.891245');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_166', 'A customer data platform needs a data privacy system that supports data anonymization, consent management, and data subject rights (GDPR compliance). What is the MOST effective approach?', '{"A": "Use AWS Glue with custom data transformation jobs, DynamoDB for consent tracking, and Lambda functions for data subject requests.", "B": "Use Amazon Macie for data discovery and custom Lambda functions for privacy controls.", "C": "Use S3 with custom encryption and DynamoDB for privacy metadata.", "D": "Use AWS Config with custom privacy rules and CloudWatch for monitoring."}', 'A', '✔ A is correct: AWS Glue provides data transformation capabilities for anonymization, DynamoDB tracks consent and privacy preferences, and Lambda functions handle data subject requests. This combination provides comprehensive privacy management.

✖ B: Macie is for data discovery, not for data anonymization and consent management.

✖ C: S3 with custom encryption doesn''t provide data anonymization and consent management capabilities.

✖ D: AWS Config monitors resource configuration, not for data privacy and GDPR compliance.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.895559');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_167', 'A cloud infrastructure needs a security operations center (SOC) that provides centralized security monitoring, incident response automation, and security metrics dashboards. What is the MOST effective approach?', '{"A": "Use AWS Security Hub with AWS Config, CloudTrail, and CloudWatch for centralized monitoring and automated response.", "B": "Use CloudWatch Logs with custom Lambda functions for security analysis and S3 for data storage.", "C": "Use AWS GuardDuty with custom threat detection and DynamoDB for incident tracking.", "D": "Use AWS Config with custom rules and CloudWatch for security monitoring."}', 'A', '✔ A is correct: Security Hub provides centralized security findings, AWS Config monitors compliance, CloudTrail logs API activity, and CloudWatch enables automated response and dashboards. This combination provides comprehensive SOC capabilities.

✖ B: CloudWatch Logs with custom analysis requires significant development effort and doesn''t provide the same level of security integration.

✖ C: GuardDuty is for threat detection, not for comprehensive SOC operations and metrics dashboards.

✖ D: AWS Config alone doesn''t provide the same level of security monitoring and incident response capabilities.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.900031');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_168', 'A microservices architecture needs a zero-trust security model that implements least-privilege access, continuous verification, and micro-segmentation. What is the MOST secure approach?', '{"A": "Use AWS App Mesh with IAM roles for service authentication, security groups for network segmentation, and CloudTrail for access logging.", "B": "Use API Gateway with Lambda authorizers and DynamoDB for access control.", "C": "Use AWS WAF with custom rules and CloudWatch for monitoring.", "D": "Use AWS Shield Advanced with custom DDoS protection and monitoring."}', 'A', '✔ A is correct: App Mesh provides service-to-service authentication and authorization, IAM roles implement least-privilege access, security groups provide micro-segmentation, and CloudTrail provides continuous verification through audit logging.

✖ B: API Gateway with Lambda authorizers is for external API access, not for internal service-to-service zero-trust security.

✖ C: WAF protects against web attacks but doesn''t implement zero-trust principles for internal services.

✖ D: Shield Advanced protects against DDoS attacks but doesn''t implement zero-trust security model.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.903889');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_169', 'A financial services application needs an automated compliance auditing system that checks regulatory compliance, generates audit reports, and provides remediation recommendations.

What is the MOST effective approach?', '{"A": "Use AWS Config with custom compliance rules, CloudTrail for audit data, and Lambda functions for automated remediation.", "B": "Use AWS Security Hub with custom security standards and CloudWatch for monitoring.", "C": "Use CloudWatch Logs with custom compliance checking and S3 for report storage.", "D": "Use AWS GuardDuty with custom threat detection and DynamoDB for compliance tracking."}', 'A', '✔ A is correct: AWS Config monitors resource compliance with custom rules, CloudTrail provides audit data, and Lambda functions enable automated remediation. This combination provides comprehensive compliance auditing and reporting.

✖ B: Security Hub is for security posture management, not specifically for regulatory compliance auditing.

✖ C: CloudWatch Logs with custom checking requires significant development effort and doesn''t provide the same level of compliance integration.

✖ D: GuardDuty is for threat detection, not for regulatory compliance auditing and reporting.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.907962');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_170', 'A remote workforce needs a secure VPN solution that provides secure access to VPC resources, supports multiple authentication methods, and provides access logging. What is the MOST secure and scalable approach?', '{"A": "Use AWS Client VPN with Active Directory integration, CloudWatch Logs for access logging, and IAM for access control.", "B": "Use AWS Site-to-Site VPN with custom authentication and CloudTrail for monitoring.", "C": "Use AWS Direct Connect with custom security groups and CloudWatch for monitoring.", "D": "Use third-party VPN services with AWS integration and custom logging."}', 'A', '✔ A is correct: AWS Client VPN provides secure remote access to VPC resources, Active Directory integration supports enterprise authentication, CloudWatch Logs provides access logging, and IAM enables fine-grained access control.

✖ B: Site-to-Site VPN is for connecting networks, not for remote user access.

✖ C: Direct Connect is for dedicated network connections, not for remote user VPN access.

✖ D: Third-party VPN services may not provide the same level of AWS integration and security features.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.911789');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_171', 'A compliance system needs a data retention and archival system that automatically archives data based on retention policies, provides legal hold capabilities, and ensures data immutability.

What is the MOST secure approach?', '{"A": "Use S3 with lifecycle policies, S3 Object Lock for immutability, and Lambda functions for legal hold management.", "B": "Use DynamoDB with TTL and custom archival logic with S3 for storage.", "C": "Use AWS Glacier with custom retention policies and CloudWatch for monitoring.", "D": "Use RDS with automated backups and custom retention scripts."}', 'A', '✔ A is correct: S3 lifecycle policies provide automated archival, S3 Object Lock ensures data immutability for compliance, and Lambda functions enable legal hold management. This combination provides comprehensive data retention and compliance capabilities.

✖ B: DynamoDB TTL doesn''t provide the same level of retention policy management and immutability features.

✖ C: Glacier is for long-term storage but doesn''t provide the same level of retention policy management and legal hold capabilities.

✖ D: RDS automated backups are database-specific and don''t provide comprehensive data retention management.

[SET 3] Domain 3: Deployment
Lesson Notes', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.916324');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_172', 'A Kubernetes application on Amazon EKS needs a GitOps deployment strategy that automatically deploys changes when code is pushed to specific branches and maintains deployment history.

What is the MOST effective approach?', '{"A": "Use AWS CodePipeline with EKS deployment actions and CloudFormation for infrastructure.", "B": "Use ArgoCD with Git repository integration and AWS EKS for Kubernetes deployment.", "C": "Use GitHub Actions with AWS EKS deployment and custom Kubernetes manifests.", "D": "Use AWS CodeDeploy with EKS blue-green deployment and Git integration."}', 'B', '✔ B is correct: ArgoCD is a GitOps continuous delivery tool that automatically syncs Kubernetes applications with Git repositories. It provides deployment history, rollback capabilities, and declarative deployment management for EKS clusters.

✖ A: CodePipeline with EKS deployment actions doesn''t provide the same level of GitOps capabilities and deployment history as ArgoCD.

✖ C: GitHub Actions with EKS deployment requires custom implementation and doesn''t provide built-in GitOps features.

✖ D: CodeDeploy with EKS is more suitable for blue-green deployments, not for GitOps continuous delivery.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.920176');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_173', 'A stateful application using Amazon EKS with persistent storage needs rolling updates that preserve data and ensure zero downtime during deployments. What is the MOST appropriate approach?', '{"A": "Use Kubernetes StatefulSets with rolling update strategy and persistent volume claims.", "B": "Use ECS with Fargate and EFS for persistent storage and rolling deployments.", "C": "Use AWS CodeDeploy with EKS blue-green deployment and EBS volumes.", "D": "Use Application Load Balancer with weighted target groups and persistent storage."}', 'A', '✔ A is correct: Kubernetes StatefulSets provide ordered deployment and scaling for stateful applications. They maintain persistent storage across pod restarts and support rolling updates with zero downtime while preserving data.

✖ B: ECS with Fargate doesn''t provide the same level of stateful application management as Kubernetes StatefulSets.

✖ C: CodeDeploy blue-green deployment is more suitable for stateless applications, not for stateful applications with persistent data.

✖ D: ALB with weighted target groups doesn''t provide the same level of stateful application management and data preservation.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.923897');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_174', 'A microservices application needs a comprehensive testing strategy that runs unit tests, integration tests, performance tests, and chaos engineering tests in the CI/CD pipeline. What is the MOST scalable approach?', '{"A": "Use AWS CodeBuild with parallel build phases and Step Functions for test orchestration.", "B": "Use separate Lambda functions for each test type and orchestrate with EventBridge.", "C": "Use ECS tasks for different test types and coordinate with SQS queues.", "D": "Use EC2 instances with custom test runners and CloudWatch for monitoring."}', 'A', '✔ A is correct: CodeBuild supports parallel build phases for different test types, while Step Functions can orchestrate complex testing workflows including chaos engineering tests. This approach provides scalability and comprehensive test coverage.

✖ B: Lambda functions have timeout limitations and may not be suitable for long-running performance and chaos engineering tests.

✖ C: ECS tasks with SQS adds complexity and doesn''t provide the same level of orchestration as Step Functions.

✖ D: EC2 instances require infrastructure management and are more expensive than managed services.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.927015');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_175', 'A multi-environment deployment needs a centralized configuration management system that supports feature flags, environment-specific settings, and configuration validation. What is the MOST effective approach?', '{"A": "Use AWS AppConfig with feature flags, validation rules, and environment-specific configurations.", "B": "Use AWS Systems Manager Parameter Store with hierarchical organization and validation.", "C": "Use DynamoDB with custom validation logic and CloudWatch for monitoring.", "D": "Use S3 with configuration files and Lambda functions for validation."}', 'A', '✔ A is correct: AWS AppConfig provides feature flags, configuration validation, and environment-specific settings. It supports gradual deployment of configuration changes and integrates well with Lambda and other AWS services.

✖ B: Parameter Store provides configuration management but doesn''t include feature flags and advanced validation capabilities.

✖ C: DynamoDB with custom validation requires significant development effort and doesn''t provide the same level of integration.

✖ D: S3 with Lambda validation adds complexity and doesn''t provide the same level of configuration management features.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.930329');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_176', 'A serverless application using AWS SAM with multiple Lambda functions and API Gateway needs progressive deployment with automatic rollback capabilities. What is the MOST appropriate approach?', '{"A": "Use AWS CodePipeline with SAM builds, CloudFormation for deployment, and CloudWatch alarms for rollback.", "B": "Use GitHub Actions with SAM CLI and custom rollback scripts.", "C": "Use AWS CodeDeploy with Lambda deployment and automatic rollback configuration.", "D": "Use AWS Amplify with custom build settings and deployment hooks."}', 'A', '✔ A is correct: CodePipeline with SAM provides managed CI/CD, CloudFormation handles progressive deployment with built-in rollback capabilities, and CloudWatch alarms can trigger automatic rollback based on metrics and errors.

✖ B: GitHub Actions with custom scripts requires significant development effort and doesn''t provide the same level of AWS integration.

✖ C: CodeDeploy with Lambda is more suitable for blue-green deployments, not for progressive serverless deployments.

✖ D: Amplify is more suitable for web and mobile applications, not for general serverless applications.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.934682');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_177', 'A global application needs a multi-region deployment strategy that ensures consistent deployment across regions, centralized management, and disaster recovery capabilities. What is the MOST effective approach?', '{"A": "Use AWS CodePipeline with multi-region deployment actions and CloudFormation StackSets.", "B": "Use separate deployment pipelines for each region with shared artifacts.", "C": "Use AWS Global Accelerator with regional deployment and health checks.", "D": "Use Route 53 with latency-based routing and regional deployment."}', 'A', '✔ A is correct: CodePipeline with multi-region deployment actions provides centralized management, while CloudFormation StackSets ensures consistent infrastructure across regions. This combination provides comprehensive multi-region deployment capabilities.

✖ B: Separate pipelines increase complexity and can lead to inconsistencies between regions.

✖ C: Global Accelerator is for traffic distribution, not for deployment management across regions.

✖ D: Route 53 routing doesn''t address deployment consistency and management across regions.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.938331');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_178', 'A CI/CD pipeline needs a secure artifact management system that stores Docker images, application binaries, and configuration files with versioning, security scanning, and access control. What is the MOST secure approach?', '{"A": "Use Amazon ECR for Docker images with vulnerability scanning, S3 for binaries with versioning, and AWS CodeArtifact for packages.", "B": "Use S3 with versioning and encryption for all artifacts with custom security scanning.", "C": "Use DynamoDB for artifact metadata and S3 for storage with custom access control.", "D": "Use AWS CodeArtifact for all artifacts with built-in security features."}', 'A', '✔ A is correct: ECR provides Docker image storage with built-in vulnerability scanning, S3 provides secure binary storage with versioning and encryption, and CodeArtifact manages packages with access control. This combination provides comprehensive artifact management.

✖ B: S3 alone doesn''t provide the same level of container-specific features and security scanning as ECR.

✖ C: DynamoDB is not suitable for storing large binary artifacts and doesn''t provide built-in security scanning.

✖ D: CodeArtifact is primarily for package management, not for Docker images and general binaries.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.941709');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_179', 'A microservices application needs an advanced canary deployment strategy that gradually shifts traffic based on performance metrics, error rates, and business metrics. What is the MOST sophisticated approach?', '{"A": "Use AWS CodeDeploy with custom Lambda functions for traffic shifting and CloudWatch for metric analysis.", "B": "Use Application Load Balancer with weighted target groups and custom monitoring.", "C": "Use AWS App Mesh with traffic splitting and CloudWatch integration for advanced metrics.", "D": "Use API Gateway with canary deployment and custom metric evaluation."}', 'C', '✔ C is correct: AWS App Mesh provides advanced traffic management with fine-grained traffic splitting based on custom metrics. It integrates with CloudWatch for comprehensive monitoring and can make deployment decisions based on performance and business metrics.

✖ A: CodeDeploy with custom Lambda functions requires significant development effort and doesn''t provide the same level of traffic management as App Mesh.

✖ B: ALB with weighted target groups requires manual traffic shifting and doesn''t provide automatic metric-based decisions.

✖ D: API Gateway canary deployment is more suitable for API-level deployments, not for microservices traffic management.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.945429');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_180', 'Development teams need an automated environment provisioning system that creates isolated environments on-demand, manages resource quotas, and automatically cleans up unused environments.

What is the MOST efficient approach?', '{"A": "Use AWS Service Catalog with CloudFormation templates, resource tagging, and automated cleanup with Lambda.", "B": "Use separate AWS accounts for each environment with Organizations and automated management.", "C": "Use different VPCs with custom provisioning scripts and manual cleanup processes.", "D": "Use AWS Control Tower with custom blueprints and automated governance."}', 'A', '✔ A is correct: Service Catalog provides self-service environment provisioning with CloudFormation templates, resource tagging enables cost tracking and cleanup automation, and Lambda functions can handle automated environment lifecycle management.

✖ B: Separate accounts provide isolation but increase management overhead and cost.

✖ C: Custom provisioning scripts require significant development effort and don''t provide the same level of governance.

✖ D: Control Tower is for multi-account governance, not for on-demand environment provisioning.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.94918');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_181', 'A CI/CD pipeline needs comprehensive deployment analytics that tracks deployment metrics, performance impact, user experience changes, and business metrics.

What is the MOST comprehensive approach?', '{"A": "Use CloudWatch for deployment metrics, X-Ray for performance tracing, and custom Lambda functions for business metric collection.", "B": "Use AWS X-Ray for deployment tracing and application performance monitoring.", "C": "Use CloudTrail for deployment logs and CloudWatch for basic metrics.", "D": "Use AWS Config for deployment configuration tracking and CloudWatch for monitoring."}', 'A', '✔ A is correct: CloudWatch provides deployment metrics and dashboards, X-Ray provides performance tracing and impact analysis, and custom Lambda functions can collect and analyze business metrics. This combination provides comprehensive deployment analytics.

✖ B: X-Ray is for application performance monitoring, not for comprehensive deployment analytics.

✖ C: CloudTrail and CloudWatch provide basic monitoring but don''t include performance impact and business metric analysis.

✖ D: AWS Config tracks resource configuration, not deployment performance and business impact.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.952541');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_182', 'An AWS infrastructure using AWS CDK needs to deploy complex infrastructure patterns, implement custom constructs, and ensure type safety across multiple environments. What is the MOST effective approach?', '{"A": "Use AWS CDK with TypeScript, custom constructs, and CloudFormation for deployment with environment-specific stacks.", "B": "Use CloudFormation templates with parameters and conditions for environment-specific configurations.", "C": "Use Terraform with custom modules and variable files for each environment.", "D": "Use AWS SAM with custom resources and environment-specific parameters."}', 'A', '✔ A is correct: AWS CDK with TypeScript provides type safety, custom constructs enable reusable infrastructure patterns, and CloudFormation handles deployment with environment-specific stacks. This approach provides the most flexibility and maintainability.

✖ B: CloudFormation templates don''t provide type safety and require more manual configuration management.

✖ C: Terraform is not an AWS-native solution and doesn''t provide the same level of AWS service integration.

✖ D: SAM is more suitable for serverless applications, not for general infrastructure management.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.95595');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_183', 'A deployment pipeline needs an intelligent rollback system that automatically rollbacks based on multiple criteria including error rates, performance degradation, and business metrics.

What is the MOST sophisticated approach?', '{"A": "Use AWS CodeDeploy with CloudWatch alarms, custom Lambda functions for business metric evaluation, and automated rollback triggers.", "B": "Use CloudWatch alarms to trigger Lambda functions for rollback with custom business logic.", "C": "Use Application Load Balancer with health check-based rollback and CloudWatch monitoring.", "D": "Use Route 53 with health check-based routing changes and custom rollback logic."}', 'A', '✔ A is correct: CodeDeploy provides built-in rollback capabilities, CloudWatch alarms monitor technical metrics, and custom Lambda functions can evaluate business metrics and trigger intelligent rollback decisions based on multiple criteria.

✖ B: Custom Lambda-based rollback requires significant development effort and may not be as reliable as built-in solutions.

✖ C: ALB health checks don''t provide the same level of sophisticated rollback logic and business metric evaluation.

✖ D: Route 53 health checks are for DNS-level failover, not for deployment rollback with business metric evaluation.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.959823');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_184', 'A deployment pipeline needs comprehensive security scanning that scans code for vulnerabilities, checks for secrets, validates infrastructure security, and enforces security policies. What is the MOST comprehensive approach?', '{"A": "Use AWS CodeBuild with security scanning plugins, AWS Security Hub integration, and custom security validation rules.", "B": "Use Amazon ECR with built-in vulnerability scanning and AWS Config for infrastructure validation.", "C": "Use AWS Security Hub for comprehensive security monitoring and policy enforcement.", "D": "Use AWS GuardDuty for threat detection during deployment and custom security checks."}', 'A', '✔ A is correct: CodeBuild with security scanning plugins provides code-level security checks, Security Hub integration provides comprehensive security monitoring, and custom validation rules ensure security policy enforcement throughout the deployment pipeline.

✖ B: ECR and Config provide container and infrastructure security but don''t cover code-level security scanning.

✖ C: Security Hub is for overall security posture, not specifically for deployment pipeline security scanning.

✖ D: GuardDuty is for threat detection, not for comprehensive security scanning in deployment pipelines.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.963574');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_185', 'A regulated application needs a compliance-aware deployment pipeline that enforces compliance checks, requires approvals for certain changes, and maintains audit trails for all deployments.

What is the MOST compliant approach?', '{"A": "Use AWS CodePipeline with approval actions, AWS Config for compliance validation, and CloudTrail for audit logging.", "B": "Use Lambda functions to send approval notifications via SNS and store compliance data in DynamoDB.", "C": "Use AWS Step Functions with manual approval states and custom compliance checking.", "D": "Use CloudWatch Events to trigger compliance workflows and approval processes."}', 'A', '✔ A is correct: CodePipeline provides built-in approval actions for compliance gates, AWS Config validates infrastructure compliance, and CloudTrail provides comprehensive audit trails. This combination ensures compliance throughout the deployment process.

✖ B: Custom Lambda-based approval requires significant development effort and doesn''t provide the same level of compliance integration.

✖ C: Step Functions is more complex and not specifically designed for CI/CD compliance gates.

✖ D: CloudWatch Events can trigger workflows but doesn''t provide built-in compliance validation and approval mechanisms.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.967205');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_186', 'A high-traffic application needs a performance-aware deployment strategy that monitors performance impact during deployments, implements gradual traffic shifting, and automatically rollbacks if performance degrades.

What is the MOST effective approach?', '{"A": "Use AWS CodeDeploy with CloudWatch performance monitoring, custom Lambda functions for performance analysis, and automatic rollback based on performance thresholds.", "B": "Use Application Load Balancer with weighted target groups and CloudWatch performance metrics.", "C": "Use API Gateway with canary deployment and CloudWatch performance monitoring.", "D": "Use Route 53 with health checks and performance-based routing decisions."}', 'A', '✔ A is correct: CodeDeploy provides deployment control, CloudWatch monitors performance metrics, custom Lambda functions can analyze performance impact and trigger rollback based on performance thresholds. This approach provides comprehensive performance-aware deployment.

✖ B: ALB with weighted target groups requires manual traffic shifting and doesn''t provide automatic performance-based rollback.

✖ C: API Gateway canary deployment is more suitable for API-level deployments, not for comprehensive application performance monitoring.

✖ D: Route 53 health checks are for DNS-level decisions, not for deployment performance monitoring and rollback.
[SET 3] Domain 4: Troubleshooting and Optimization
Lesson Notes', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.970532');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_187', 'A serverless application using Lambda functions that connect to an RDS instance in a VPC is experiencing intermittent connection failures. What is the FIRST step in troubleshooting this connectivity issue?', '{"A": "Check the Lambda function''s VPC configuration and security group settings.", "B": "Increase the Lambda function timeout to handle connection delays.", "C": "Add more RDS read replicas to distribute the connection load.", "D": "Implement connection pooling in the Lambda functions."}', 'A', '✔ A is correct: VPC configuration and security group settings are the most common causes of connectivity issues between Lambda and RDS. Checking these configurations should be the first step in troubleshooting connection failures.

✖ B: Increasing timeout doesn''t address the root cause of connection failures.

✖ C: Adding read replicas doesn''t solve connectivity issues between Lambda and the primary RDS instance.

✖ D: Connection pooling should be implemented after identifying and resolving the underlying connectivity issue.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.9743');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_188', 'Lambda functions are experiencing frequent cold start issues with high latency during the first invocation after periods of inactivity. What is the MOST effective optimization strategy?', '{"A": "Use Lambda provisioned concurrency to keep functions warm.", "B": "Increase Lambda function memory allocation to improve initialization speed.", "C": "Implement Lambda function consolidation to reduce the number of cold starts.", "D": "Use Lambda SnapStart for Java functions to reduce cold start latency."}', 'A', '✔ A is correct: Lambda provisioned concurrency keeps a specified number of function instances initialized and ready to respond immediately, eliminating cold start latency for those instances.

✖ B: Increasing memory may improve CPU performance but doesn''t address cold start initialization time.

✖ C: Function consolidation may reduce the number of functions but doesn''t eliminate cold starts.

✖ D: SnapStart is specific to Java functions and doesn''t apply to all Lambda functions.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.977844');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_189', 'A containerized application running on EKS has predictable traffic patterns with known peak and off-peak periods. What is the MOST cost-effective optimization strategy?', '{"A": "Use EKS with Spot instances for all worker nodes to reduce costs.", "B": "Implement EKS with mixed instance types and auto-scaling based on traffic patterns.", "C": "Use EKS with reserved instances for predictable workloads and Spot instances for variable workloads.", "D": "Migrate to ECS Fargate to eliminate infrastructure management costs."}', 'C', '✔ C is correct: Using reserved instances for predictable workloads provides cost savings, while Spot instances handle variable workloads. This hybrid approach optimizes costs for applications with predictable traffic patterns.

✖ A: Using only Spot instances may cause availability issues during peak periods.

✖ B: Mixed instance types with auto-scaling doesn''t provide the same cost savings as reserved instances for predictable workloads.

✖ D: Fargate may not provide cost savings for predictable workloads compared to reserved instances.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.982195');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_190', 'An Aurora PostgreSQL database is experiencing slow query performance with queries taking longer than expected and high CPU utilization. What is the FIRST step in troubleshooting this issue?', '{"A": "Add Aurora read replicas to distribute read load.", "B": "Check CloudWatch metrics for Aurora performance indicators and enable Performance Insights.", "C": "Increase the Aurora instance size to improve performance.", "D": "Implement Aurora Serverless v2 for automatic scaling."}', 'B', '✔ B is correct: CloudWatch metrics show Aurora performance indicators, and Performance Insights provides detailed query analysis to identify slow queries and performance bottlenecks. This should be the first step before making any changes.

✖ A: Adding read replicas should be based on query patterns identified through analysis.

✖ C: Increasing instance size should be based on actual performance metrics and analysis.

✖ D: Aurora Serverless v2 should be implemented after identifying the root cause of performance issues.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.985831');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_191', 'A containerized application running on EKS is experiencing memory leaks with gradual memory growth and eventual OOM (Out of Memory) kills. What is the BEST approach to diagnose this issue?', '{"A": "Increase the container memory limits to handle memory growth.", "B": "Use CloudWatch Container Insights to monitor memory usage patterns and identify leaks.", "C": "Implement X-Ray tracing to identify memory-intensive operations.", "D": "Use Kubernetes native monitoring tools to track memory consumption."}', 'B', '✔ B is correct: CloudWatch Container Insights provides detailed memory metrics, including memory usage patterns over time, which helps identify memory leaks and optimization opportunities in containerized applications.

✖ A: Increasing memory limits doesn''t address the root cause of memory leaks.

✖ C: X-Ray is for tracing request flow, not for memory leak analysis.

✖ D: Kubernetes native tools provide basic metrics but don''t offer the same level of analysis as Container Insights.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.989095');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_192', 'An event-driven application using EventBridge, Lambda functions, and SQS queues is experiencing high latency. What is the MOST effective way to identify the latency bottleneck?', '{"A": "Check EventBridge CloudWatch metrics for event processing times.", "B": "Use X-Ray tracing to identify which component in the event flow is causing the latency.", "C": "Monitor SQS CloudWatch metrics for message processing latency.", "D": "Implement CloudWatch custom metrics to track end-to-end event processing time."}', 'B', '✔ B is correct: X-Ray tracing provides detailed timing information for each component in the event flow, making it easy to identify which service (EventBridge, Lambda, or SQS) is causing the latency.

✖ A: EventBridge metrics only show event processing times, not the complete event flow.

✖ C: SQS metrics only show queue processing latency, not the complete event flow.

✖ D: Custom metrics provide high-level data but not detailed component-level analysis.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.99257');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_193', 'A microservices application using multiple Lambda functions and external APIs has distributed tracing issues with errors difficult to correlate across services.

What is the BEST approach to implement comprehensive error tracking?', '{"A": "Use CloudWatch Logs with structured logging and correlation IDs across all services.", "B": "Implement custom error reporting in each Lambda function.", "C": "Use X-Ray tracing with error annotation and CloudWatch Logs integration.", "D": "Set up CloudWatch alarms for error thresholds across all services."}', 'C', '✔ C is correct: X-Ray tracing with error annotation provides distributed error tracking across services, while CloudWatch Logs integration ensures comprehensive error collection and correlation. This combination provides the most effective error tracking for microservices.

✖ A: CloudWatch Logs with correlation IDs provides good error tracking but doesn''t offer the same level of distributed tracing as X-Ray.

✖ B: Custom error reporting adds complexity and may not provide the same level of integration.

✖ D: CloudWatch alarms are for monitoring, not for detailed error tracking and correlation.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.996012');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_194', 'An application using Lambda functions triggered by DynamoDB Streams needs optimization for high scalability. What is the MOST effective optimization strategy?', '{"A": "Increase the Lambda function timeout to handle more stream records per invocation.", "B": "Use Lambda batch processing to process multiple DynamoDB Stream records in a single invocation.", "C": "Implement Lambda reserved concurrency to control scaling.", "D": "Use DynamoDB Streams enhanced fan-out to reduce Lambda invocations."}', 'B', '✔ B is correct: Lambda batch processing allows processing multiple DynamoDB Stream records in a single invocation, reducing overhead and improving throughput. This is the most effective way to optimize DynamoDB Streams-Lambda integration.

✖ A: Increasing timeout doesn''t improve scalability; it just allows longer processing time.

✖ C: Reserved concurrency limits scaling, which is counterproductive for high scalability.

✖ D: Enhanced fan-out improves consumer performance but doesn''t optimize Lambda processing efficiency.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:30.999975');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_195', 'An application frequently reads the same data from multiple DynamoDB tables and needs performance improvement through caching. What is the MOST cost-effective caching strategy?', '{"A": "Use ElastiCache for Redis to cache data from all DynamoDB tables.", "B": "Implement DynamoDB Accelerator (DAX) for each table with separate clusters.", "C": "Use CloudFront to cache API responses that include DynamoDB data.", "D": "Implement application-level caching in Lambda functions with DynamoDB integration."}', 'A', '✔ A is correct: ElastiCache for Redis provides the most cost-effective caching solution for multiple DynamoDB tables. It offers high performance, supports complex data structures, and can cache data from multiple sources efficiently.

✖ B: Multiple DAX clusters would be expensive and complex to manage for multiple tables.

✖ C: CloudFront is for content delivery, not for database query caching.

✖ D: Lambda function caching is limited by function lifecycle and doesn''t persist across invocations.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:31.003349');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_196', 'An event-driven serverless application needs comprehensive monitoring to track event processing performance, errors, and business metrics across multiple event sources. What is the MOST effective monitoring strategy?', '{"A": "Use CloudWatch Logs for all event processing logging and metrics.", "B": "Implement custom CloudWatch metrics for business-specific event monitoring.", "C": "Use X-Ray for event flow tracing and CloudWatch for centralized logging and error tracking.", "D": "Use third-party monitoring tools with AWS integration."}', 'C', '✔ C is correct: X-Ray provides detailed event flow tracing across multiple event sources and Lambda functions, while CloudWatch provides comprehensive logging and error tracking. This combination offers the most effective monitoring for event-driven applications.

✖ A: CloudWatch Logs alone doesn''t provide the same level of event flow tracing as X-Ray.

✖ B: Custom metrics are useful but don''t replace the need for comprehensive logging and tracing.

✖ D: Third-party tools add complexity and may not provide better integration than native AWS services.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:31.007456');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_197', 'An application is experiencing DynamoDB throttling during unpredictable peak usage periods and needs to handle variable read/write throughput with automatic scaling. What is the MOST effective optimization strategy?', '{"A": "Increase provisioned capacity units for the DynamoDB table.", "B": "Implement exponential backoff and retry logic in the application.", "C": "Use DynamoDB on-demand capacity for automatic scaling during unpredictable peaks.", "D": "Implement DynamoDB Accelerator (DAX) for read caching and reduce read load."}', 'C', '✔ C is correct: DynamoDB on-demand capacity automatically scales based on actual usage, eliminating throttling issues during unpredictable peak periods. It''s the most effective solution for variable workloads.

✖ A: Provisioned capacity requires capacity planning and may still result in throttling during unexpected peaks.

✖ B: Retry logic helps handle throttling but doesn''t prevent it.

✖ D: DAX helps with read performance but doesn''t address write throttling issues.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:31.011465');
INSERT INTO public.questions (id, text, options, correct_answer, explanation, domain, topics, difficulty, source_file, created_at) VALUES ('CloudFluently_198', 'A Lambda function for a data processing application processes large datasets and makes multiple calls to AWS services. What is the MOST effective cost optimization strategy?', '{"A": "Increase Lambda function memory to reduce execution time.", "B": "Implement connection reuse and batching for AWS service calls.", "C": "Use Lambda provisioned concurrency to reduce cold starts.", "D": "Optimize the function code to reduce AWS service calls and implement efficient data processing algorithms."}', 'D', '✔ D is correct: Optimizing function code to reduce AWS service calls and implementing efficient data processing algorithms directly reduces both Lambda execution time and AWS service costs. This is the most effective optimization strategy for data processing functions.

✖ A: Increasing memory may reduce execution time but also increases cost per 100ms.

✖ B: Connection reuse and batching are important but don''t address the core optimization of reducing service calls and improving algorithms.

✖ C: Provisioned concurrency increases costs and is primarily for reducing latency, not optimizing costs.', 'Development', '{cloudfluently}', 'medium', 'cloudfluently.md', '2026-01-14 03:56:31.015188');


--
-- PostgreSQL database dump complete
--

\unrestrict zcUzGi11y2f7RwWY5WyZXyhfgvUcCGgRmEjBCyY9g1C6HRRCNmshx3zRKiEGeyt

