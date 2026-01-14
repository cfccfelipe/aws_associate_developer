--
-- PostgreSQL database dump
--

\restrict yuFocPzVzyUbuzT6oFkYG0yVKP2rUfaSCGQtvNMw5lV8caLJRVYU70yDLHxThkL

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
-- Data for Name: flashcards; Type: TABLE DATA; Schema: public; Owner: aws_exam_user
--

INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4ddef08c-34b5-43c5-915f-51be48aed9a5', 'fc_developer_associate_1_development_apps_well_architected_operational_excellence_md', 'fc_developer_associate_1_development_apps_well_architected_operational_excellence_md', '**Well-architected operational excellence**

Operational excellence: means treating operations as code, embedding automation, feedback loops, and safe experimentation into every workload. Like a pilot’s checklist before takeoff, it ensures repeatability, resilience, and clarity. Ask yourself: do your current processes allow you to learn from failure without risk?', '**Best Practices:**
• Treat operations as code to reduce manual error.
• Implement continuous monitoring and feedback loops.
• Conduct safe failure experiments to strengthen resilience.
• Align metrics with business outcomes for relevance.

**Key Insights:**
• Automation transforms operations into reliable, repeatable processes.
• Feedback loops enable continuous improvement.

**Common Pitfalls:**
• Avoid manual deployments; they increase risk of downtime.
• Do not ignore feedback loops; issues persist undetected.
• Avoid neglecting chaos experiments; resilience gaps remain hidden.
• Do not measure only technical KPIs; business alignment is lost.

**AWS Services/Tools:**
• "CloudFormation - Infrastructure as code for repeatable operations."
• "CloudWatch - Metrics, logs, alarms for visibility."
• "X-Ray - Distributed tracing for debugging."
• "CI/CD pipelines - Automate build, test, and deploy workflows."
• "Chaos engineering - Controlled experiments to validate resilience."
• "Well-Architected Framework - Guidance for operational excellence pillars."
• "Operational KPIs - Latency, error rates, MTTR mapped to business outcomes."', 'Development', '{}', 2.36, 1, 1, '2026-01-14 00:10:03.944557', '2026-01-15 00:10:03.944557', '2026-01-13 22:44:51.80322', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6bfb3483-2ec2-42e0-875e-d59d93a421d9', 'fc_developer_associate_1_development_data_stores_ephemeral_vs_persistent_data_md', 'fc_developer_associate_1_development_data_stores_ephemeral_vs_persistent_data_md', '**Ephemeral vs persistent data**

Ephemeral and persistent data patterns define how information is stored and retained. Like writing on a whiteboard versus carving into stone, ephemeral data vanishes quickly while persistent data endures. Reflect: do your workloads require temporary speed or long-term durability?', '**Best Practices:**
• Use ephemeral storage for transient workloads.
• Store critical data in persistent storage.
• Apply lifecycle policies for governance.

**Key Insights:**
• Ephemeral storage suits transient workloads.
• Persistent storage ensures durability and compliance.

**Common Pitfalls:**
• Avoid storing all data persistently; costs escalate.
• Do not ignore lifecycle policies; governance gaps occur.
• Avoid neglecting ephemeral optimization; performance suffers.

**AWS Services/Tools:**
• "Ephemeral storage - Temporary files for transient tasks."
• "Persistent storage - Durable retention for critical data."
• "Lifecycle policies - Automate expiration and transitions."
• "CDNs ;; Distribute ephemeral content globally."', 'Development', '{}', 2.36, 1, 1, '2026-01-14 00:47:46.055581', '2026-01-15 00:47:46.055581', '2026-01-13 22:44:51.868828', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0fe488ee-6edc-42ed-8649-594866169e36', 'fc_developer_associate_1_development_lambda_cold_starts_and_tuning_md', 'fc_developer_associate_1_development_lambda_cold_starts_and_tuning_md', '**Cold starts and tuning**

Cold starts: occur when Lambda initializes a new environment, adding latency, while warm starts reuse existing contexts. Like starting a car engine versus keeping it idling, the choice impacts speed and cost. Reflect: do your workloads tolerate cold start delays, or do they demand instant responsiveness?', '**Best Practices:**
• Use provisioned concurrency for critical workloads.
• Optimize initialization code to minimize delays.
• Apply Power Tuning for balanced performance.

**Key Insights:**
• Provisioned concurrency stabilizes latency.
• Initialization optimization reduces startup delays.

**Common Pitfalls:**
• Avoid ignoring cold starts; they impact user experience.
• Do not over-provision resources; it increases costs.
• Avoid unoptimized initialization; it prolongs startup times.

**AWS Services/Tools:**
• "Provisioned concurrency ;;- Pre-warms environments for low latency."
• "Lambda Power Tuning ;;- Optimize memory and CPU allocation."
• "CloudWatch metrics - Monitor latency and cold start frequency."
• "Initialization optimization - Reduce static startup tasks."', 'Development', '{}', 2.18, 1, 1, '2026-01-14 01:25:04.339562', '2026-01-15 01:25:04.339562', '2026-01-13 22:44:51.948601', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('80f3b5d5-543f-4452-acb8-fe2288c07f75', 'fc_resources_observability_eventbridge_amazon_eventbridge_advanced_event_patterns_md', 'fc_resources_observability_eventbridge_amazon_eventbridge_advanced_event_patterns_md', '**Amazon Eventbridge Advanced Event Patterns**

context:: EventBridge Advanced Event Patterns enable fine-grained filtering of events based on complex matching rules, allowing precise routing to targets and reducing unnecessary processing in event-driven architectures.', 'context:: EventBridge Advanced Event Patterns enable fine-grained filtering of events based on complex matching rules, allowing precise routing to targets and reducing unnecessary processing in event-driven architectures.', 'Troubleshooting and Optimization', '{}', 2.18, 1, 1, '2026-01-14 03:52:15.338473', '2026-01-15 03:52:15.338473', '2026-01-14 00:06:20.786153', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('495c7dd2-2251-4ae7-9cf2-d4d8931da49a', 'fc_resources_containers_eks_operations_karpenter_basics_md', 'fc_resources_containers_eks_operations_karpenter_basics_md', '**Karpenter basics**

What if your cluster could provision the *perfect* node, just in time, for every workload? That''s the magic of Karpenter. Unlike the traditional Cluster Autoscaler, which manages groups of similar nodes, Karpenter is a flexible, intent-driven node provisioner. It observes pending pods and makes intelligent, real-time decisions to launch the most efficient and cost-effective instance, revolutionizing cluster autoscaling with its speed and efficiency.', '**Best Practices:**
• Start with a single, cluster-wide default `Provisioner` and only create additional, more specific provisioners for teams or workloads that have truly unique requirements.
• Heavily leverage Spot Instances in your `Provisioner` constraints to dramatically reduce costs. Karpenter''s built-in interruption handling makes it easy and safe to use Spot for even production workloads.

**Key Insight:**
Karpenter shifts the paradigm from a reactive, group-based scaling model to a proactive, workload-centric provisioning model.

**Use Case:**
A company running a large, multi-tenant EKS cluster with the Cluster Autoscaler is facing challenges. They have many different teams running diverse workloads (CPU-intensive, memory-intensive, GPU-based), forcing them to manage dozens of different Managed Node Groups. This is complex, slow, and leads to significant resource wastage as nodes are often poorly utilized. The goal is to simplify node management and reduce costs.

**Results:**
The company replaced dozens of complex Managed Node Groups with a single Karpenter provisioner. Their pod scheduling times dropped from minutes to seconds, and their EC2 costs were reduced by over 30% due to better bin-packing and consolidation.

**AWS Services:**
- "Karpenter - An open-source, flexible, high-performance Kubernetes cluster autoscaler built by AWS that provisions new nodes in response to unschedulable pods."
• "Provisioner - A Karpenter CRD that defines a set of rules and constraints for how new nodes should be provisioned (e.g., allowed instance types, taints, startup scripts)."
• "Consolidation - A key feature of Karpenter that allows it to actively monitor the cluster and replace or terminate nodes to reduce cost and improve utilization."
• "Intent-driven Provisioning - The core concept of Karpenter. It provisions nodes based on the declared intent (the pod spec) of the workload itself, rather than on abstract group metrics."', 'Development', '{}', 2.36, 1, 1, '2026-01-14 04:15:53.68834', '2026-01-15 04:15:53.68834', '2026-01-14 00:06:21.981744', 1);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('2d636735-4203-4c2b-8eae-3603868db9de', 'fc_aws_exam_resources_serverless_messaging_vs_streaming_md', 'fc_aws_exam_resources_serverless_messaging_vs_streaming_md', '**Messaging vs streaming**

summary:: Messaging and streaming are two paradigms for delivering events. Messaging is like sending letters—discrete, reliable, and retried if lost. Streaming is like a live broadcast—continuous, ordered, and replayable. Reflect: does your system need discrete delivery guarantees or continuous event replay?', 'summary:: Messaging and streaming are two paradigms for delivering events. Messaging is like sending letters—discrete, reliable, and retried if lost. Streaming is like a live broadcast—continuous, ordered, and replayable. Reflect: does your system need discrete delivery guarantees or continuous event replay?', 'Development', '{}', 2.18, 1, 1, '2026-01-14 04:23:00.338871', '2026-01-15 04:23:00.338871', '2026-01-14 00:06:22.233723', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d8aabd55-9db2-472e-abd9-ecddedc4d804', 'fc_developer_associate_1_development_data_stores_rds_and_aurora_design_md', 'fc_developer_associate_1_development_data_stores_rds_and_aurora_design_md', '**RDS and Aurora design**

RDS and Aurora design ensures relational workloads are scalable, resilient, and secure. Like building a library with multiple reading rooms, replication and distributed storage allow many readers without overwhelming one space. Reflect: do your current relational workloads balance throughput, availability, and compliance effectively?', '**Best Practices:**
• Use Multi-AZ for high availability.
• Apply Aurora for scalable workloads.
• Configure read replicas for performance.
• Enforce encryption for compliance.

**Key Insights:**
• Multi-AZ improves resilience and availability.
• Aurora provides distributed storage and higher throughput.

**Common Pitfalls:**
• Avoid single-instance RDS; it risks downtime.
• Do not ignore encryption; compliance violations occur.
• Avoid neglecting read replicas; performance will degrade.

**AWS Services/Tools:**
• "RDS Multi-AZ - Automatic failover for resilience."
• "Aurora Serverless v2 - Scalable distributed storage."
• "Read replicas - Offload queries for performance."
• "KMS encryption - Secure data at rest."', 'Development', '{}', 2.36, 1, 1, '2026-01-14 01:10:26.49191', '2026-01-15 01:10:26.49191', '2026-01-13 22:44:51.894734', 1);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0b5296db-7d91-4499-940d-2cc6e5ae8c33', 'fc_developer_associate_2_security_encryption_encryption_patterns_and_kms_md', 'fc_developer_associate_2_security_encryption_encryption_patterns_and_kms_md', '**Encryption patterns and KMS**

Encryption patterns with KMS safeguard data at rest and in transit. Like sealing letters with wax, encryption ensures only trusted parties can open them. Reflect: do your current workloads apply envelope encryption and rotation policies consistently?', '**Best Practices:**
• Use CMKs for sensitive workloads.
• Apply envelope encryption for scalability.
• Configure rotation based on compliance.
• Enforce cross-account policies carefully.

**Key Insights:**
• Customer-managed CMKs provide governance.
• Envelope encryption improves scalability.

**Common Pitfalls:**
• Avoid relying only on AWS-managed keys; governance gaps occur.
• Do not ignore rotation; compliance risks arise.
• Avoid careless cross-account access; data leaks occur.

**AWS Services/Tools:**
• "Customer-managed CMKs - Control lifecycle and policies."
• "Envelope encryption;; Doble encryption Symmetric and Asymmetric for the small data key."
• "GenerateDataKey - Create data keys securely."
• "Rotation policies - Enforce compliance."
• "Cross-account key policies - Secure collaboration."', 'Security', '{}', 2.36, 1, 1, '2026-01-14 01:35:11.493611', '2026-01-15 01:35:11.493611', '2026-01-13 22:44:51.977139', 1);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('67d7eafd-8748-46f8-a69c-c9c51bc1ef18', 'fc_developer_associate_2_security_sensitive_data_sensitive_data_handling_md', 'fc_developer_associate_2_security_sensitive_data_sensitive_data_handling_md', '**Sensitive data handling**

Sensitive data handling ensures PII, PHI, and intellectual property are protected across ingestion, storage, and processing. Like locking valuables in a vault before moving them, classification and encryption safeguard data at every stage. Reflect: do your current pipelines sanitize, encrypt, and monitor sensitive data consistently?', '**Best Practices:**
• Classify data before ingestion.
• Sanitize sensitive fields proactively.
• Encrypt runtime secrets with KMS.
• Separate secrets from configs.
• Monitor pipelines continuously.

**Key Insights:**
• Classification defines governance boundaries.
• Sanitization prevents raw exposure.

**Common Pitfalls:**
• Avoid ingesting raw sensitive data; leaks occur.
• Do not ignore encryption; secrets risk exposure.
• Avoid neglecting monitoring; compliance gaps persist.

**AWS Services/Tools:**
• "Data classification - Define governance boundaries."
• "Sanitization/redaction - Prevent raw exposure."
• "KMS encryption - Secure environment variables."
• "Secrets Manager - Manage credentials securely."
• "Parameter Store - Organize configs."
• "Macie/GuardDuty/Config;; - Monitor compliance."', 'Security', '{}', 2.36, 1, 1, '2026-01-14 01:40:41.490102', '2026-01-15 01:40:41.490102', '2026-01-13 22:44:52.016245', 1);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4e2cc6c3-81ca-462a-99d0-6216c68a8ccc', 'fc_developer_associate_3_deployment_automation_cross_account_pipelines_md', 'fc_developer_associate_3_deployment_automation_cross_account_pipelines_md', '**Cross-account pipelines**

Cross-account pipelines enforce isolation while enabling federated deployments. Like secure bridges between islands, they connect accounts with scoped roles and artifact governance. Reflect: do your current CI/CD pipelines isolate environments across accounts and regions effectively?', '**Best Practices:**
• Use StackSets for governance.
• Assume roles with STS for scoped access.
• Encrypt artifacts with KMS.
• Isolate environments by accounts/regions.
• Tag releases for traceability.

**Key Insights:**
• StackSets automate multi-account deployments.
• STS enforces scoped federation.

**Common Pitfalls:**
• Avoid monolithic pipelines; governance gaps occur.
• Do not skip artifact encryption; leaks arise.
• Avoid neglecting tagging; traceability weakens.

**AWS Services/Tools:**
• "StackSets;; - Multi-account IaC deployments."
• "STS AssumeRole - Scoped federation."
• "S3/KMS policies - Artifact encryption."
• "Environment isolation - Segregate workloads."
• "Tagging strategies - Controlled releases."', 'Deployment', '{}', 2.18, 1, 1, '2026-01-14 01:48:59.205254', '2026-01-15 01:48:59.205254', '2026-01-13 22:44:52.04215', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('eeab4d73-187d-488c-88c9-fd661db331c1', 'fc_aws_exam_resources_containers_container_security_isolation_md', 'fc_aws_exam_resources_containers_container_security_isolation_md', '**Container Security Isolation**

summary:: Container security isolation is the invisible armor that protects workloads from each other and the outside world. It defines how processes, networks, and filesystems are segmented to prevent unauthorized access and resource contention. Like a submarine with sealed compartments, each container must be isolated to survive breaches without sinking the whole system. Are your containers truly isolated, or just loosely packed?', 'summary:: Container security isolation is the invisible armor that protects workloads from each other and the outside world. It defines how processes, networks, and filesystems are segmented to prevent unauthorized access and resource contention. Like a submarine with sealed compartments, each container must be isolated to survive breaches without sinking the whole system. Are your containers truly isolated, or just loosely packed?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.868934', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('1f143a27-c452-4a11-9962-c7d5dfa09040', 'fc_resources_observability_eventbridge_amazon_eventbridge_archives_and_replays_md', 'fc_resources_observability_eventbridge_amazon_eventbridge_archives_and_replays_md', '**Amazon Eventbridge Archives And Replays**

- step-name:: Monitor archive - step-description:: Track stored event count and retention usage. - step-importance:: Ensures storage efficiency and compliance. - step-result:: Optimized archive usage. - step-pitfalls:: Ignoring storage growth leading to cost overruns. - step-traceability:: CloudWatch metrics. - step-example:: Reviewing daily event ingestion metrics.', '- step-name:: Monitor archive - step-description:: Track stored event count and retention usage. - step-importance:: Ensures storage efficiency and compliance. - step-result:: Optimized archive usage. - step-pitfalls:: Ignoring storage growth leading to cost overruns. - step-traceability:: CloudWatch metrics. - step-example:: Reviewing daily event ingestion metrics.', 'Troubleshooting and Optimization', '{}', 2.18, 1, 1, '2026-01-14 05:59:51.002634', '2026-01-15 05:59:51.002634', '2026-01-14 00:06:20.797895', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('93fc0fd9-cd60-462c-9a19-89a09643cd3d', 'fc_aws_exam_resources_serverless_dynamodb_design_rules_md', 'fc_aws_exam_resources_serverless_dynamodb_design_rules_md', '**DynamoDB design rules**

"DynamoDB design rules ensure scalable, efficient NoSQL data models. Think of it like city planning: partition keys are roads, indexes are intersections, and queries are traffic. Reflect: are your DynamoDB tables designed for smooth traffic flow, or do they suffer from bottlenecks and hot spots?"', '**Key Insight:**
- Queries outperform scans for efficiency.
  - GSIs enable flexible access patterns.
  - High-cardinality keys prevent hot partitions.
  - DAX accelerates read-heavy workloads.
  - Streams enable event-driven architectures.

**Use Case:**
A gaming platform must handle millions of concurrent players with real-time leaderboards and session data. How can DynamoDB design rules ensure performance and scalability?', 'Development', '{}', 2.36, 1, 1, '2026-01-14 15:08:20.567979', '2026-01-15 15:08:20.567979', '2026-01-14 00:06:22.120163', 1);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('64b13360-2515-4b82-82b6-7d296374e182', 'fc_developer_associate_1_development_apps_retries_backoff_with_jitter_md', 'fc_developer_associate_1_development_apps_retries_backoff_with_jitter_md', '**Retries backoff with jitter**

Exponential backoff with jitter: spreads retries randomly to avoid synchronized storms. Like cars leaving a parking lot at staggered times, it prevents traffic jams. Reflect: do your retry strategies reduce contention or amplify failures?', '**Best Practices:**
• Always use jitter in retry strategies.
• Configure orchestration retries with Step Functions.
• Monitor retry metrics continuously.

**Key Insights:**
• Jitter prevents synchronized retry storms.
• Step Functions orchestrate retries effectively.

**Common Pitfalls:**
• Avoid synchronized retries; they amplify failures.
• Do not ignore DLQs; failures will be lost.
• Avoid retrying indefinitely; it wastes resources.

**AWS Services/Tools:**
• "AWS SDK retry logic ;;- Built-in exponential backoff with jitter."
• "Step Functions retry policies - Control retries and errors."
• "DLQs;; - Capture failed messages."
• "CloudWatch metrics - Monitor retry patterns."', 'Development', '{}', 2.22, 6, 2, '2026-01-14 15:08:54.394223', '2026-01-20 15:08:54.394223', '2026-01-13 22:44:51.728025', 2);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('620deb2f-4775-4459-b36b-ada6d0d1710b', 'fc_developer_associate_1_development_data_stores_caching_strategies_dev_md', 'fc_developer_associate_1_development_data_stores_caching_strategies_dev_md', '**Caching strategies**

Caching strategies accelerate performance by reducing repeated data fetches. Like keeping a water bottle at your desk instead of walking to the kitchen each time, caching saves time and resources. Reflect: do your current workloads avoid stale data while maximizing speed?', '**Best Practices:**
• Use lazy loading for efficiency.
• Apply write-through for critical updates.
• Enforce TTLs to prevent stale data.
• Combine edge caching with data-layer acceleration.

**Key Insights:**
• Lazy loading optimizes cache usage.
• Write-through ensures consistency.

**Common Pitfalls:**
• Avoid ignoring TTLs; stale data persists.
• Do not skip write-through; cache may be inconsistent.
• Avoid relying only on DB queries; latency spikes occur.

**AWS Services/Tools:**
• "Lazy loading ;;- Populate cache on demand."
• "Write-through caching;; - Update cache with every write."
• "TTL enforcement;; - Prevent stale data."
• "CloudFront - Edge caching for global delivery."
• "ElastiCache;; - In-memory caching for acceleration."
• "RDS replicas - Offload queries from primary DB."', 'Development', '{}', 2.36, 1, 1, '2026-01-14 00:12:21.684921', '2026-01-15 00:12:21.684921', '2026-01-13 22:44:51.818098', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e982fd6e-63de-4ea5-9ad7-60a0a3a45cf8', 'fc_developer_associate_1_development_data_stores_dynamodb_consistency_and_gsis_md', 'fc_developer_associate_1_development_data_stores_dynamodb_consistency_and_gsis_md', '**DynamoDB consistency and GSIs**

Consistency models and GSIs: define how DynamoDB handles queries. Like reading a newspaper immediately versus waiting for the next edition, strong vs eventual consistency impacts accuracy and latency. Reflect: do your workloads require immediate consistency or tolerate eventual updates?', '**Best Practices:**
• Use strong consistency for critical data.
• Apply GSIs for scalable analytics.
• Calculate throughput based on item size.

**Key Insights:**
• Strong consistency ensures accuracy but increases latency.
• GSIs provide scalability but only eventual consistency.

**Common Pitfalls:**
• Avoid assuming GSIs provide strong consistency.
• Do not ignore throughput calculations; throttling will occur.
• Avoid unnecessary GSIs; they waste capacity.

**AWS Services/Tools:**
• "Strong consistency ;;- Immediate accuracy for reads."
• "Eventual consistency - Lower latency, scalable queries."
• "GSIs;; - Secondary indexes for flexible queries."
• "RCU/WCU calculations;; - Balance performance and cost."', 'Development', '{}', 2.36, 1, 1, '2026-01-14 00:16:45.223045', '2026-01-15 00:16:45.223045', '2026-01-13 22:44:51.830425', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('8914c1f0-42c6-4593-b17f-f96028b12670', 'fc_developer_associate_1_development_data_stores_dynamodb_schema_design_md', 'fc_developer_associate_1_development_data_stores_dynamodb_schema_design_md', '**DynamoDB schema design**

DynamoDB schema design determines scalability and performance. Like designing city roads, partition keys distribute traffic evenly. Reflect: do your current schemas prevent hot partitions and optimize queries?', '**Best Practices:**
• Use high-cardinality partition keys.
• Apply sharding for balanced traffic.
• Cache popular items with DAX.

**Key Insights:**
• Partition key design drives scalability.
• Composite attributes optimize queries.

**Common Pitfalls:**
• Avoid low-cardinality keys; they cause throttling.
• Do not rely on scans; they increase latency.
• Avoid ignoring caching; performance will degrade.

**AWS Services/Tools:**
• "Partition keys - Distribute load across partitions."
• "Composite attributes;; - Enable efficient queries."
• "Sharding;; - Prevent hot partitions."', 'Development', '{}', 2.36, 1, 1, '2026-01-14 00:20:38.251665', '2026-01-15 00:20:38.251665', '2026-01-13 22:44:51.845037', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('dbb0bf67-f9d2-4261-9308-56023fb15cda', 'fc_developer_associate_1_development_data_stores_etl_foundations_on_aws_md', 'fc_developer_associate_1_development_data_stores_etl_foundations_on_aws_md', '**ETL foundations on AWS**

ETL foundations on AWS enable structured ingestion, transformation, and persistence of data. Like refining raw ore into usable metal, ETL processes turn raw data into actionable insights. Reflect: do your current pipelines handle schema evolution and serialization effectively?', '**Best Practices:**
• Use Glue for schema automation.
• Apply EMR for large-scale workloads.
• Use Lambda for lightweight ETL.
• Align serialization with downstream persistence.

**Key Insights:**
• Glue automates schema discovery and transformation.
• EMR scales big data workloads.

**Common Pitfalls:**
• Avoid manual scripts; they cause errors.
• Do not ignore schema evolution; compatibility issues arise.
• Avoid neglecting serialization; downstream failures occur.

**AWS Services/Tools:**
• "AWS Glue;; - Automates schema discovery and transformation."
• "EMR;; - Scales big data workloads."
• "Lambda - Lightweight transformations."
• "Kinesis - Real-time ingestion."
• "Data Catalog;; - Schema management."', 'Development', '{}', 2.36, 1, 1, '2026-01-14 00:47:28.043167', '2026-01-15 00:47:28.043167', '2026-01-13 22:44:51.857123', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('dcf85cb9-105c-4f22-aece-292e332837ff', 'fc_developer_associate_1_development_data_stores_microservice_data_isolation_md', 'fc_developer_associate_1_development_data_stores_microservice_data_isolation_md', '**Microservice data isolation**

Microservice data isolation: ensures each service owns its data, avoiding cross-service coupling. Like each tenant having their own apartment keys, isolation enforces autonomy and resilience. Reflect: do your current microservices share databases or maintain strict ownership boundaries?', '**Best Practices:**
• Assign each service its own database.
• Use APIs/events for sharing.
• Choose storage per domain.
• Monitor isolation boundaries.

**Key Insights:**
• Isolation enforces autonomy and resilience.
• APIs and events enable controlled sharing.

**Common Pitfalls:**
• Avoid shared databases; they cause conflicts.
• Do not ignore observability; isolation violations go unnoticed.
• Avoid one-size-fits-all storage; domains suffer inefficiency.

**AWS Services/Tools:**
• "Service-owned databases - Enforce autonomy."
• "APIs - Controlled data sharing."
• "Event-driven communication - Decoupled integration."
• "Relational vs NoSQL - Fit-for-purpose storage."
• "Observability tools - Monitor compliance."', 'Development', '{}', 2.36, 1, 1, '2026-01-14 01:02:41.711122', '2026-01-15 01:02:41.711122', '2026-01-13 22:44:51.883832', 1);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('08bf4af9-53ff-4479-ba0c-87dff5078e7f', 'fc_developer_associate_1_development_data_stores_serverless_crud_pattern_md', 'fc_developer_associate_1_development_data_stores_serverless_crud_pattern_md', '**Serverless CRUD pattern**

The serverless CRUD pattern enables lightweight APIs to manage data without provisioning servers. Like a self-service kiosk, it validates inputs, performs operations, and returns results instantly. Reflect: do your current APIs enforce idempotent writes and handle concurrency safely?', '**Best Practices:**
• Use idempotent writes for consistency.
• Validate inputs with mapping templates.
• Apply throttling to balance load.
• Monitor metrics continuously.

**Key Insights:**
• CRUD pattern simplifies API design.
• Idempotent writes ensure consistency.

**Common Pitfalls:**
• Avoid ignoring idempotency; duplicates occur.
• Do not skip validation; invalid requests cause failures.
• Avoid neglecting throttling; APIs risk overload.

**AWS Services/Tools:**
• "API Gateway routes - Map CRUD operations."
• "Lambda handlers - Execute CRUD logic."
• "DynamoDB conditional writes - Ensure idempotency."
• "Mapping templates - Validate inputs."
• "Usage plans - Control API consumption."
• "CloudWatch - Monitor logs and metrics."', 'Development', '{}', 2.36, 1, 1, '2026-01-14 01:15:57.803508', '2026-01-15 01:15:57.803508', '2026-01-13 22:44:51.910826', 1);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('62932443-3ea7-4eb0-be78-3a44e6080fc1', 'fc_developer_associate_1_development_data_stores_streaming_data_services_md', 'fc_developer_associate_1_development_data_stores_streaming_data_services_md', '**Streaming data services**

Streaming data services enable real-time ingestion and processing of continuous data flows. Like a river carrying water downstream, streams deliver events to consumers instantly. Reflect: do your current pipelines handle velocity, durability, and scaling without bottlenecks?', '**Best Practices:**
• Use managed services for durability.
• Automate delivery with Firehose.
• Monitor shard utilization continuously.
• Apply replication for fault tolerance.

**Key Insights:**
• Streaming services enable real-time analytics.
• Managed platforms reduce operational overhead.

**Common Pitfalls:**
• Avoid relying only on batch ETL; delays reduce value.
• Do not ignore shard scaling; bottlenecks occur.
• Avoid neglecting monitoring; consumer lag increases.

**AWS Services/Tools:**
• "Kinesis Data Streams;; - Real-time ingestion."
• "Kinesis Firehose;; - Delivery to storage/analytics."
• "MSK;; - Managed Kafka workloads."
• "Flume/Spark/Storm;; - Self-managed streaming options."
• "CloudWatch - Monitor shard utilization and lag."', 'Development', '{}', 2.36, 1, 1, '2026-01-14 01:16:47.738741', '2026-01-15 01:16:47.738741', '2026-01-13 22:44:51.923338', 1);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('a86a7816-7e1d-4250-857d-b1c0317b4d81', 'fc_developer_associate_1_development_data_stores_user_data_synchronization_md', 'fc_developer_associate_1_development_data_stores_user_data_synchronization_md', '**User data synchronization**

User data synchronization ensures consistent identity and profile information across devices. Like carrying a single passport that works everywhere, synchronization avoids fragmentation and duplication. Reflect: do your current identity systems provide seamless access across platforms?', '**Best Practices:**
• Use Cognito Sync for profile consistency.
• Apply identity pools for secure access.
• Configure user pools for authentication.
• Monitor metrics continuously.

**Key Insights:**
• Synchronization improves user experience.
• Identity pools provide secure resource access.

**Common Pitfalls:**
• Avoid manual synchronization; it frustrates users.
• Do not ignore authentication policies; security risks arise.
• Avoid neglecting monitoring; sync failures go unnoticed.

**AWS Services/Tools:**
• "Cognito Sync - Synchronize user profile data."
• "Identity pools - Provide AWS resource access."
• "User pools - Manage authentication tokens."
• "CloudWatch - Monitor synchronization metrics."', 'Development', '{}', 2.36, 1, 1, '2026-01-14 01:16:50.635564', '2026-01-15 01:16:50.635564', '2026-01-13 22:44:51.937166', 1);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('bd559e32-125d-4f6e-afac-a4edb1b2abd0', 'fc_developer_associate_2_security_encryption_certificates_and_private_ca_md', 'fc_developer_associate_2_security_encryption_certificates_and_private_ca_md', '**Certificates and private CA**

Certificates and private CAs secure communication channels and enforce trust boundaries. Like a passport that proves identity across borders, certificates validate authenticity between systems. Reflect: do your current workloads automate certificate issuance and enforce mutual TLS where required?', '**Best Practices:**
• Automate certificate issuance with ACM.
• Use Private CA for internal PKI.
• Bind certificates to all edge services.
• Apply mutual TLS for sensitive workloads.

**Key Insights:**
• ACM automates public certificate lifecycle.
• Private CA builds internal PKI.

**Common Pitfalls:**
• Avoid manual certificate management; outages occur.
• Do not ignore internal PKI; trust boundaries weaken.
• Avoid neglecting mutual TLS; authentication gaps persist.

**AWS Services/Tools:**
• "ACM;; - Issues and renews public TLS certificates."
• "ACM Private CA;; - Builds internal PKI."
• "ELB/CloudFront/API Gateway;; - Bind certificates for secure communication."
• "Mutual TLS - Enforces client and server validation."', 'Security', '{}', 2.36, 1, 1, '2026-01-14 01:28:08.674713', '2026-01-15 01:28:08.674713', '2026-01-13 22:44:51.962433', 1);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('a5fbb8f1-ed1b-473c-8cf9-9eeba32e5cf5', 'fc_developer_associate_2_security_sensitive_data_compliance_aware_data_pipelines_md', 'fc_developer_associate_2_security_sensitive_data_compliance_aware_data_pipelines_md', '**Compliance-aware data pipelines**

Compliance-aware data pipelines embed security and governance checkpoints throughout ingestion, storage, and processing. Like guardrails on a mountain road, they prevent accidental violations while enabling safe progress. Reflect: do your current pipelines enforce encryption, redaction, and auditability at every stage?', '**Best Practices:**
• Enforce encryption at ingestion.
• Apply tokenization/redaction before storage.
• Catalog data for governance.
• Align lifecycle policies with compliance mandates.
• Audit access continuously.

**Key Insights:**
• Encryption enforces compliance at ingestion.
• Tokenization reduces sensitive exposure.

**Common Pitfalls:**
• Avoid storing raw sensitive data; compliance risks increase.
• Do not ignore lifecycle policies; retention violations occur.
• Avoid neglecting audits; transparency gaps persist.

**AWS Services/Tools:**
• "S3 bucket policies ;;- Enforce encryption."
• "Tokenization/redaction;; - Remove sensitive identifiers."
• "Glue Data Catalog;; - Inventory and classify data."
• "Lifecycle policies;; - Enforce retention/deletion."
• "CloudTrail ;;- Audit access events."', 'Security', '{}', 2.36, 1, 1, '2026-01-14 01:40:32.498891', '2026-01-15 01:40:32.498891', '2026-01-13 22:44:51.989253', 1);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('8558bc7b-3135-4e11-966a-da6acc23d6bc', 'fc_developer_associate_2_security_sensitive_data_defense_in_depth_blueprint_md', 'fc_developer_associate_2_security_sensitive_data_defense_in_depth_blueprint_md', '**Defense in depth blueprint**

Defense in depth applies multiple layers of security controls to reduce risk. Like a castle with walls, moats, and guards, layered defenses ensure attackers must bypass multiple barriers. Reflect: do your current architectures combine preventative and detective controls effectively?', '**Best Practices:**
• Apply least privilege and segmentation.
• Encrypt data consistently.
• Enforce WAF rules at the edge.
• Monitor and detect anomalies continuously.

**Key Insights:**
• Preventative controls reduce blast radius.
• Detective controls identify anomalies.

**Common Pitfalls:**
• Avoid relying only on preventative controls; breaches may go undetected.
• Do not ignore detective tools; anomalies persist.
• Avoid neglecting segmentation; blast radius increases.

**AWS Services/Tools:**
• "IAM least privilege - Prevent unauthorized access."
• "KMS encryption - Secure data lifecycle."
• "WAF rules - Block malicious inputs."
• "CloudTrail/Config - Monitor activity."
• "GuardDuty/Macie - Detect anomalies."', 'Security', '{}', 2.18, 1, 1, '2026-01-14 01:40:36.480801', '2026-01-15 01:40:36.480801', '2026-01-13 22:44:52.000815', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c959d99f-4668-4dc9-9d0e-29b188d7b4f1', 'fc_aws_exam_resources_containers_docker_basics_md', 'fc_aws_exam_resources_containers_docker_basics_md', '**Docker basics**

Docker is the magic box that solves the age-old problem of "it works on my machine." Imagine a standardized, sealed container that holds your application, its dependencies, and its configuration. This container runs identically anywhere—on your laptop, in a testing environment, or in the cloud. Docker isn''t just a tool; it''s the foundation of modern software delivery, enabling speed, consistency, and portability.', '**Best Practices:**
• Use a minimal base image (e.g., `python:3.9-slim`, `node:16-alpine`) to reduce the size of your image and its attack surface.
• Structure your `Dockerfile` to leverage layer caching. Order your instructions from least frequently changing (e.g., installing system dependencies) to most frequently changing (e.g., copying your source code).

**Key Insight:**
A `Dockerfile` is not just a script; it''s a form of living documentation for your application''s environment.

**Use Case:**
A development team is building a new Python web application. Developers on the team use different operating systems (macOS, Windows, Linux), and they are constantly running into issues with mismatched dependency versions and environment inconsistencies. The goal is to create a standardized development environment and a reliable way to package the application for deployment.

**Results:**
The development team eliminated environment-related bugs. New developers can get a full development environment running in minutes, and the same container image built locally is deployed to production, guaranteeing consistency.

**AWS Services:**
- "Dockerfile - A text document that contains all the commands a user could call on the command line to assemble an image."
• "Docker Image - A lightweight, standalone, executable package of software that includes everything needed to run an application: code, runtime, system tools, system libraries, and settings."
• "Docker Container - A runtime instance of a Docker image."
• "Multi-stage builds - A feature that allows you to use multiple `FROM` statements in your Dockerfile. It lets you selectively copy artifacts from one stage to another, leaving behind everything you don''t want in the final image."
• "Immutable Image Tagging - The practice of tagging images with unique, non-reusable identifiers (like a Git commit hash or a semantic version number) instead of mutable tags like `latest`."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.880675', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('f1bb3055-adaf-455b-ad34-8d26d9b0d12b', 'fc_developer_associate_3_deployment_artifacts_lambda_packaging_options_md', 'fc_developer_associate_3_deployment_artifacts_lambda_packaging_options_md', '**Lambda packaging options**

Lambda packaging options determine how code and dependencies are delivered. Like choosing between a backpack or a shipping container, zip archives and container images offer different trade-offs. Reflect: do your current functions optimize package size and dependency management?', '**Best Practices:**
• Use zip archives for small functions.
• Apply layers for shared libraries.
• Package native libraries in containers.
• Build with SAM for compatibility.
• Add extensions for observability.

**Key Insights:**
• Zip archives suit lightweight functions.
• Layers reduce duplication.

**Common Pitfalls:**
• Avoid bloated zip archives; deployments slow.
• Do not ignore layers; duplication grows.
• Avoid neglecting observability; governance gaps persist.

**AWS Services/Tools:**
• "Zip archives - Lightweight packaging."
• "Lambda layers - Shared dependencies."
• "Container images - Native compatibility."
• "SAM build --use-container - Native builds."
• "Extensions - Secrets and telemetry."', 'Deployment', '{}', 2.18, 1, 1, '2026-01-14 01:48:56.206195', '2026-01-15 01:48:56.206195', '2026-01-13 22:44:52.031917', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('9c0968eb-dff9-40e5-83c7-0c31f1734e10', 'fc_developer_associate_3_deployment_automation_deployment_strategies_dev_md', 'fc_developer_associate_3_deployment_automation_deployment_strategies_dev_md', '**Deployment strategies**

Deployment strategies balance speed and safety when releasing changes. Like traffic lights controlling flow, strategies such as blue/green, rolling, and canary manage exposure and rollback. Reflect: do your current releases minimize downtime while protecting users from faulty updates?', '**Best Practices:**
• Use blue/green for major changes.
• Apply rolling for incremental updates.
• Implement canary for early detection.
• Promote versions with aliases/stages.
• Always maintain rollback options.

**Key Insights:**
• Blue/green ensures safe cutover with rollback.
• Rolling deployments reduce risk incrementally.

**Common Pitfalls:**
• Avoid all-at-once deployments; outages occur.
• Do not skip rollback planning; risks increase.
• Avoid neglecting staged rollouts; user experience suffers.
• Do not ignore monitoring; issues may go undetected.

**AWS Services/Tools:**
• "Blue/green deployments;; - Safe cutover with rollback capability."
• "Rolling deployments;; - Gradual updates across subsets of instances."
• "Canary deployments;; - Limited exposure for early detection."
• "Immutable/rolling batch;; - Zero downtime with full capacity maintained."
• "Lambda aliases/API Gateway stages - Versioning and staged promotions."
• "CodeDeploy - Automates deployment strategies with rollback support."', 'Deployment', '{}', 2.36, 1, 1, '2026-01-14 01:49:27.955001', '2026-01-15 01:49:27.955001', '2026-01-13 22:44:52.055696', 1);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('f968a038-d145-4393-9c15-5c7befc144a0', 'fc_developer_associate_3_deployment_cicd_api_testing_and_staging_md', 'fc_developer_associate_3_deployment_cicd_api_testing_and_staging_md', '**API testing and staging**

API testing and staging ensure reliability before production. Like rehearsals before a concert, staged environments validate integrations, performance, and resilience. Reflect: do your current APIs enforce staged rollouts with throttling, caching, and logging?', '**Best Practices:**
• Separate environments with stages.
• Use mock integrations for faster testing.
• Apply canary releases for safe rollouts.
• Configure throttling and caching.
• Log all staged decisions.

**Key Insights:**
• Staging environments reduce risk.
• Mock integrations accelerate validation.

**Common Pitfalls:**
• Avoid direct-to-prod deployments; outages occur.
• Do not skip staging; regressions slip through.
• Avoid neglecting logging; governance gaps persist.

**AWS Services/Tools:**
• "API Gateway stages - Dev/test/prod isolation."
• "Mock integrations - Simulate backend responses."
• "Canary releases - Limited exposure."
• "Throttling/caching - Optimize performance."
• "Logging - Enforce governance."', 'Deployment', '{}', 2.36, 1, 1, '2026-01-14 02:21:47.809061', '2026-01-15 02:21:47.809061', '2026-01-13 22:44:52.067473', 1);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('95c9ccf6-e549-4b47-8eae-5cabaa12e206', 'fc_developer_associate_3_deployment_cicd_cicd_orchestration_md', 'fc_developer_associate_3_deployment_cicd_cicd_orchestration_md', '**CI/CD orchestration**

CI/CD orchestration automates build, test, and deployment workflows. Like a conductor leading an orchestra, CodePipeline coordinates stages while CodeBuild, CodeDeploy, and other services play their parts. Reflect: do your current pipelines integrate dependency governance and rollback strategies?', '**Best Practices:**
• Automate pipelines with CodePipeline.
• Validate builds with CodeBuild.
• Use safe deployment strategies in CodeDeploy.
• Govern dependencies with CodeArtifact.
• Integrate source control with CodeCommit.

**Key Insights:**
• CodePipeline orchestrates workflows.
• CodeBuild validates code.

**Common Pitfalls:**
• Avoid manual deployments; outages occur.
• Do not ignore dependency governance; drift arises.
• Avoid neglecting rollback strategies; downtime increases.

**AWS Services/Tools:**
• "CodePipeline;; - Orchestrates CI/CD workflows."
• "CodeBuild;; - Compiles and tests code."
• "CodeDeploy;; - Deploys with safe strategies."
• "CodeArtifact;; - Governs dependencies."
• "CodeCommit;; - Provides Git repositories."', 'Deployment', '{}', 2.36, 1, 1, '2026-01-14 02:28:56.711081', '2026-01-15 02:28:56.711081', '2026-01-13 22:44:52.081538', 1);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('af008553-69ca-4c9a-8668-245834eb0029', 'fc_developer_associate_4_troubleshooting_and_optimization_observability_observability_pillars_dev_md', 'fc_developer_associate_4_troubleshooting_and_optimization_observability_observability_pillars_dev_md', '**Observability pillars**

Observability pillars—metrics, logs, traces, and dashboards—provide visibility into system health. Like a compass guiding explorers, they help teams navigate complexity and detect issues early. Reflect: do your current systems integrate all four pillars for holistic reliability?', '**Best Practices:**
• Collect metrics for KPIs.
• Emit structured logs consistently.
• Trace distributed flows with X-Ray.
• Build dashboards for visibility.
• Apply analytics for RCA.

**Key Insights:**
• Metrics quantify system health.
• Logs provide semantic context.

**Common Pitfalls:**
• Avoid relying only on metrics; context is lost.
• Do not skip tracing; bottlenecks remain hidden.
• Avoid neglecting dashboards; visibility gaps persist.

**AWS Services/Tools:**
• "CloudWatch Metrics/EMF - Quantitative visibility."
• "CloudWatch Logs/Insights - Structured event analysis."
• "X-Ray - Distributed tracing and service maps."
• "ServiceLens/Dashboards - Centralized visibility."
• "VPC Flow Logs/OpenSearch/Athena/Kinesis - Network and log analytics."', 'Troubleshooting and Optimization', '{}', 2.18, 1, 1, '2026-01-14 03:00:22.413911', '2026-01-15 03:00:22.413911', '2026-01-13 22:44:52.092402', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('a2544a5d-c27c-4ba6-824b-780b3aee7984', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_guardduty_integration_md', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_guardduty_integration_md', '**Guardduty Integration**

GuardDuty Integration enables findings from GuardDuty—such as reconnaissance, instance compromise, account compromise, and malware detection—to be ingested into Security Hub or routed via EventBridge to trigger automated remediation workflows, ticketing systems, or partner SIEM/SOAR platforms.', '**Best Practices:**
• Enable GuardDuty in all AWS regions for full coverage.
• Use EventBridge filters to target only relevant findings.
• Encrypt findings stored in S3 with SSE-KMS.

**Key Insight:**
- Integration shortens detection-to-response time.
  - Standardized findings simplify multi-source correlation.
  - Automation reduces manual workload for SOC teams.

**Use Case:**
- "**Centralized Threat Visibility** – Aggregate GuardDuty findings in Security Hub for unified monitoring."
  - "**Automated Remediation** – Trigger Lambda to isolate compromised EC2 instances."
  - "**Incident Escalation** – Send high-severity findings to SOC ticketing system."

**Results:**
- Faster containment of security incidents.
  - Improved visibility into AWS threat landscape.
  - Reduced operational overhead for incident response.

**AWS Services:**
- "**GuardDuty Findings** – Threat detections from DNS logs, VPC Flow Logs, S3 data events, EKS audit logs."
• "**Severity Levels** – High, medium, low classification for prioritization."
• "**Security Hub Integration** – Centralizes findings in a standardized format (ASFF)."
• "**EventBridge Rules** – Automates workflows based on finding attributes."
• "**Partner Integrations** – SIEM, SOAR, chatbots, and incident management tools."
• "**Malware Protection** – Detects and reports malicious files in workloads."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.650574', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('436472cc-dafb-4c84-b275-6bcdb6aa2a5d', 'fc_resources_serverless_aws_apis_api_gateway_data_mapping_md', 'fc_resources_serverless_aws_apis_api_gateway_data_mapping_md', '**API Gateway Data Mapping**

summary:: API Gateway data mapping transforms incoming requests and outgoing responses—enabling validation, security, and backend simplification. Mapping templates act like translators, converting payloads and enforcing schemas before they reach your logic. Are your APIs speaking the right language to your backend?', 'summary:: API Gateway data mapping transforms incoming requests and outgoing responses—enabling validation, security, and backend simplification. Mapping templates act like translators, converting payloads and enforcing schemas before they reach your logic. Are your APIs speaking the right language to your backend?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.003311', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('85c86e87-8025-4f0d-bbde-1f8d5d82468c', 'fc_aws_exam_resources_serverless_observability_pillars_md', 'fc_aws_exam_resources_serverless_observability_pillars_md', '**Observability pillars**

summary:: Observability pillars—metrics, logs, and traces—provide the visibility needed to understand and optimize serverless systems. Think of them as the vital signs of your application: heart rate (metrics), medical history (logs), and MRI scans (traces). Reflect: do you monitor your system’s vital signs continuously, or only when something goes wrong?', 'summary:: Observability pillars—metrics, logs, and traces—provide the visibility needed to understand and optimize serverless systems. Think of them as the vital signs of your application: heart rate (metrics), medical history (logs), and MRI scans (traces). Reflect: do you monitor your system’s vital signs continuously, or only when something goes wrong?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.245741', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('17da8d21-d021-4be3-b89b-270e7a356d83', 'fc_aws_exam_resources_serverless_performance_tunables_md', 'fc_aws_exam_resources_serverless_performance_tunables_md', '**Performance tunables**

summary:: Performance tunables in Lambda—memory, timeout, and concurrency—are levers that directly influence speed, cost, and reliability. Think of them as the knobs on a sound mixer: adjusting each changes the balance of clarity, volume, and tone. Reflect: are your current Lambda settings tuned for efficiency or are they default values left unoptimized?', 'summary:: Performance tunables in Lambda—memory, timeout, and concurrency—are levers that directly influence speed, cost, and reliability. Think of them as the knobs on a sound mixer: adjusting each changes the balance of clarity, volume, and tone. Reflect: are your current Lambda settings tuned for efficiency or are they default values left unoptimized?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.265939', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('005017da-a0a2-4356-b813-33c9372e8c42', 'fc_resources_serverless_serverless_patterns_lambda_observability_tools_md', 'fc_resources_serverless_serverless_patterns_lambda_observability_tools_md', '**Lambda Observability Tools**

summary:: Observability in Lambda is the difference between silent failure and actionable insight. With ephemeral runtimes and distributed triggers, visibility must be engineered—not assumed. Like a cockpit for serverless flight, CloudWatch, X-Ray, and CloudTrail provide the instruments to navigate latency, errors, and cold starts. Are your functions flying blind or fully instrumented?', 'summary:: Observability in Lambda is the difference between silent failure and actionable insight. With ephemeral runtimes and distributed triggers, visibility must be engineered—not assumed. Like a cockpit for serverless flight, CloudWatch, X-Ray, and CloudTrail provide the instruments to navigate latency, errors, and cold starts. Are your functions flying blind or fully instrumented?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.42593', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('25845a40-9d09-41a0-9445-d75525c4c4cf', 'fc_aws_exam_resources_observability_security_automation_deployment_summary_md', 'fc_aws_exam_resources_observability_security_automation_deployment_summary_md', '**Security Automation Deployment Summary**

summary:: Security automation deployment summary is your blueprint for cloud resilience—connecting detection, routing, mitigation, and alerting into a unified workflow. Like a fire drill mapped to every floor, it ensures readiness across accounts. Is your security automation fully wired or still fragmented?', 'summary:: Security automation deployment summary is your blueprint for cloud resilience—connecting detection, routing, mitigation, and alerting into a unified workflow. Like a fire drill mapped to every floor, it ensures readiness across accounts. Is your security automation fully wired or still fragmented?', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.017889', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('b9d48826-73fb-4a96-809e-5d9b61e8e8b1', 'fc_aws_exam_resources_serverless_event_driven_patterns_md', 'fc_aws_exam_resources_serverless_event_driven_patterns_md', '**Event-driven patterns**

summary:: Event-driven patterns decouple producers and consumers, enabling scalable, resilient workflows. Imagine a relay race: each runner (service) passes the baton (event) without waiting for the next to finish. Reflect: are your systems designed to react to events asynchronously, or are they still tightly coupled?', 'summary:: Event-driven patterns decouple producers and consumers, enabling scalable, resilient workflows. Imagine a relay race: each runner (service) passes the baton (event) without waiting for the next to finish. Reflect: are your systems designed to react to events asynchronously, or are they still tightly coupled?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.131419', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('3b282639-2ae2-4b68-9ccd-63bf2226faa2', 'fc_aws_exam_resources_serverless_packaging_and_deployment_md', 'fc_aws_exam_resources_serverless_packaging_and_deployment_md', '**Packaging and deployment**

summary:: Packaging and deployment in AWS Lambda transitions from console prototyping to automated pipelines. It’s the difference between cooking a meal at home versus running a restaurant kitchen—manual steps don’t scale, automation ensures consistency. Reflect: are your deployments reproducible and safe, or do they rely on manual effort?', 'summary:: Packaging and deployment in AWS Lambda transitions from console prototyping to automated pipelines. It’s the difference between cooking a meal at home versus running a restaurant kitchen—manual steps don’t scale, automation ensures consistency. Reflect: are your deployments reproducible and safe, or do they rely on manual effort?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.25588', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('63c5a908-12c6-4cd9-bab6-c0861b004613', 'fc_aws_exam_resources_serverless_polyglot_persistence_md', 'fc_aws_exam_resources_serverless_polyglot_persistence_md', '**Polyglot persistence**

summary:: Polyglot persistence embraces the idea that no single database fits all workloads. It’s like a toolbox: you wouldn’t use a hammer for every job, so why rely on one database for all tasks? Reflect: are your systems locked into one database, or do they leverage the right tool for each workload?', 'summary:: Polyglot persistence embraces the idea that no single database fits all workloads. It’s like a toolbox: you wouldn’t use a hammer for every job, so why rely on one database for all tasks? Reflect: are your systems locked into one database, or do they leverage the right tool for each workload?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.277471', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('28c80a47-a6d3-4b30-bb45-004d6dac7552', 'fc_developer_associate_1_development_apps_choreography_vs_orchestration_md', 'fc_developer_associate_1_development_apps_choreography_vs_orchestration_md', '**Choreography vs orchestration**

Choreography and orchestration: are two patterns for coordinating distributed systems. Choreography is like a dance where each participant reacts to cues independently, while orchestration is like a conductor guiding the entire symphony. Reflect: does your system need autonomous reactions or centralized control?', '**Best Practices:**
• Use choreography for loosely coupled services.
• Apply orchestration for complex, error-prone workflows.
• Combine both for hybrid resilience.

**Key Insights:**
• Choreography;; enables autonomy and agility.
• Orchestration;; provides visibility and control.

**Common Pitfalls:**
• Avoid using only choreography for complex flows; errors may go unnoticed.
• Do not over-centralize orchestration; it reduces agility.
• Avoid neglecting observability; compliance risks increase.

**AWS Services/Tools:**
• "Step Functions;; - Centralized orchestration for complex workflows."
• "EventBridge;; - Distributed event bus for choreography."
• "SNS/SQS;; - Messaging backbone for decoupling."
• "CloudWatch/X-Ray - Observability for workflows."', 'Development', '{}', 2.50, 1, 1, '2026-01-13 23:43:47.326153', '2026-01-14 00:06:59.738064', '2026-01-13 22:44:51.667437', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('73f4b31c-a9fa-4981-8384-0d3bc79dacbd', 'fc_developer_associate_1_development_apps_fanout_and_filtering_patterns_md', 'fc_developer_associate_1_development_apps_fanout_and_filtering_patterns_md', '**Fanout and filtering patterns**

Fanout and filtering patterns allow one event to reach multiple consumers while ensuring only relevant services process it. Like a radio broadcast where listeners tune in only to the channels they care about, these patterns maximize efficiency and scalability. Reflect: are your events reaching too many consumers unnecessarily?', '**Best Practices:**
• Use SNS fanout for scalable, decoupled delivery.
• Apply EventBridge filters to reduce noise.
• Use S3 filters to target object events precisely.
• Monitor consumer load with CloudWatch.
• Implement DLQs to handle failures gracefully.

**Key Insights:**
• Fanout enables scalable, decoupled event delivery.
• Filtering reduces unnecessary processing and costs.

**Common Pitfalls:**
• Avoid sending all events to all consumers; leads to wasted processing.
• Do not ignore filtering; costs and latency increase.
• Avoid neglecting monitoring; over-processing remains hidden.
• Do not skip DLQs; failed events get lost.

**AWS Services/Tools:**
• "SNS fanout ;;- Publish once, deliver to many subscribers."
• "SQS queues ;;- Buffer and decouple event processing."
• "EventBridge filtering;; - Route events based on content rules."
• "S3 prefix/suffix filters ;;- Trigger only on relevant object names."
• "CloudWatch metrics/alarms - Monitor consumer load and detect over-processing."
• "Dead-letter queues (DLQ) - Capture failed event deliveries."
• "Lambda destinations;; - Route success/failure outcomes for event-driven workflows."', 'Development', '{}', 2.36, 1, 1, '2026-01-13 23:45:26.923227', '2026-01-14 00:06:59.738064', '2026-01-13 22:44:51.681551', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('76068916-63d4-4a27-b290-ad15d549509c', 'fc_aws_exam_resources_cicd_buildspec_reports_md', 'fc_aws_exam_resources_cicd_buildspec_reports_md', '**Buildspec reports**

summary:: A CI build that only tells you "pass" or "fail" is a missed opportunity. What if your build could give you a rich, detailed report card of your code''s quality? The `reports` feature in AWS CodeBuild''s `buildspec.yml` does exactly that. It transforms your build process from a simple gatekeeper into an insightful quality analyst, giving you detailed test results, code coverage metrics, and a clear, historical view of your project''s health.', 'summary:: A CI build that only tells you "pass" or "fail" is a missed opportunity. What if your build could give you a rich, detailed report card of your code''s quality? The `reports` feature in AWS CodeBuild''s `buildspec.yml` does exactly that. It transforms your build process from a simple gatekeeper into an insightful quality analyst, giving you detailed test results, code coverage metrics, and a clear, historical view of your project''s health.', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.745813', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('edc05ae4-819a-43be-9d18-113640b29c40', 'fc_developer_associate_1_development_apps_idempotency_in_serverless_md', 'fc_developer_associate_1_development_apps_idempotency_in_serverless_md', '**Idempotency in serverless**

Idempotency: ensures repeated invocations produce the same effect, preventing duplication and inconsistency. Like pressing a light switch multiple times—it only toggles once—idempotency guarantees predictable outcomes. Reflect: do your current serverless functions handle retries and duplicates safely?', '**Best Practices:**
• Always design Lambda functions to be idempotent.
• Use conditional writes for critical data.
• Monitor retries to detect anomalies.

**Key Insights:**
• Idempotency prevents duplication and ensures consistency.
• Conditional writes enforce uniqueness at the database level.

**Common Pitfalls:**
• Avoid ignoring duplicate events; they cause inconsistencies.
• Do not rely solely on retries without idempotency.
• Avoid weak identifiers; they fail to enforce uniqueness.

**AWS Services/Tools:**
• "DynamoDB conditional writes - Enforce uniqueness in records."
• "CloudWatch - Monitor duplicate attempts."
• "API dedupe tokens - Prevent duplicate submissions."
• "AWS SDK retry logic - Built-in backoff and retry handling."', 'Development', '{}', 1.96, 1, 1, '2026-01-13 23:53:37.114392', '2026-01-14 00:06:59.738064', '2026-01-13 22:44:51.694083', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4547d29c-497d-4ccc-b6f6-f980af9ba98b', 'fc_developer_associate_1_development_apps_stateful_vs_stateless_md', 'fc_developer_associate_1_development_apps_stateful_vs_stateless_md', '**Stateful vs stateless**

Stateful and stateless designs: define how applications manage session and persistence. Stateful systems store context on servers, while stateless systems externalize state for scalability. Like carrying your own backpack (stateless) versus leaving belongings in a locker (stateful), the choice impacts elasticity and resilience. Reflect: do your workloads scale freely or depend on server-bound sessions?', '**Best Practices:**
• Favor stateless design for scalability.
• Externalize session state to resilient stores.
• Use caching/CDNs to reduce latency.

**Key Insights:**
• Stateless design enables horizontal scaling and resilience.
• Externalizing state reduces bottlenecks.

**Common Pitfalls:**
• Avoid tying sessions to servers; limits scalability.
• Do not ignore caching; latency will increase.
• Avoid overusing stateful design; it reduces resilience.

**AWS Services/Tools:**
• "DynamoDB - External state store for sessions."
• "ElastiCache - In-memory caching for session data."
• "ECS/EKS - Stateless container orchestration."
• "CloudFront - CDN for caching and distribution."', 'Development', '{}', 2.36, 1, 1, '2026-01-13 23:57:02.205248', '2026-01-14 00:06:59.738064', '2026-01-13 22:44:51.752068', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('123f6f87-c180-4350-a350-069d1eb368d7', 'fc_developer_associate_1_development_apps_streams_and_concurrency_md', 'fc_developer_associate_1_development_apps_streams_and_concurrency_md', '**Streams and concurrency**

Streams and concurrency: define how Lambda functions scale when processing records from sources like Kinesis or DynamoDB. Like checkout lanes in a supermarket, each shard is a lane processed sequentially, and concurrency equals the number of lanes. Reflect: do your current stream-based workloads scale efficiently across shards?', '**Best Practices:**
• Tune batch size and window for throughput.
• Scale shard count to increase concurrency.
• Use bisect on error for reliability.

**Key Insights:**
• Concurrency in streams is tied to shard count.
• Batch tuning improves throughput.

**Common Pitfalls:**
• Avoid ignoring shard limits; they cap concurrency.
• Do not skip monitoring; bottlenecks go unnoticed.
• Avoid oversized batches; they increase latency and error risk.

**AWS Services/Tools:**
• "Event source mappings ;;- Configure batch size and window."
• "Kinesis shards ;;- Define concurrency lanes."
• "Bisect on error ;;- Split failed batches."
• "CloudWatch metrics - Monitor concurrency and throughput."', 'Development', '{}', 2.18, 1, 1, '2026-01-14 00:03:59.800757', '2026-01-14 00:06:59.738064', '2026-01-13 22:44:51.771438', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('3eabd367-d1e2-4d02-ace2-4f2e00e9ddb1', 'fc_resources_security_aws_governance_and_multi_account_account_factory_aws_md', 'fc_resources_security_aws_governance_and_multi_account_account_factory_aws_md', '**Account Factory AWS**

summary:: Account Factory provides a self-service mechanism for provisioning AWS accounts that comply with organizational governance policies. It uses AWS Service Catalog to present account templates, enforces OU placement, applies SCPs, and deploys baseline resources such as logging, security services, and network configurations. It supports both new account creation and enrollment of existing accounts into Control Tower governance.', 'summary:: Account Factory provides a self-service mechanism for provisioning AWS accounts that comply with organizational governance policies. It uses AWS Service Catalog to present account templates, enforces OU placement, applies SCPs, and deploys baseline resources such as logging, security services, and network configurations. It supports both new account creation and enrollment of existing accounts into Control Tower governance.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.530933', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('9c171dc0-f1b6-41b1-9aa8-96be3044100f', 'fc_developer_associate_1_development_apps_synchronous_vs_asynchronous_md', 'fc_developer_associate_1_development_apps_synchronous_vs_asynchronous_md', '**Synchronous vs asynchronous**

Synchronous: APIs provide immediate responses, while asynchronous flows persist work for later processing. Like ordering coffee: synchronous is waiting at the counter, asynchronous is getting a text when it’s ready. Reflect: do your workloads demand instant responses or can they tolerate eventual completion?', '**Best Practices:**
• Use sync for customer-critical APIs, async for background tasks.
• Always configure retries and DLQs for async workflows.
• Monitor latency to balance responsiveness and reliability.

**Key Insights:**
• Synchronous APIs deliver immediate responses but risk latency.
• Asynchronous workflows improve scalability and resilience.

**Common Pitfalls:**
• Avoid making all workflows synchronous; it increases latency and costs.
• Do not ignore async error handling; failures will accumulate.
• Avoid neglecting monitoring; blind spots reduce reliability.

**AWS Services/Tools:**
• "API Gateway - Manages synchronous API requests."
• "Lambda - Executes synchronous and asynchronous tasks."
• "SQS - Queues for async workflows."
• "Step Functions - Orchestrates async processes."
• "CloudWatch - Monitors latency and throughput."', 'Development', '{}', 2.36, 1, 1, '2026-01-14 00:06:30.124172', '2026-01-14 00:06:59.738064', '2026-01-13 22:44:51.785823', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('8245731b-fdd8-43db-bd26-5d4a187dff0b', 'fc_aws_exam_resources_cicd_approvals_transitions_md', 'fc_aws_exam_resources_cicd_approvals_transitions_md', '**Approvals & transitions**

summary:: A CI/CD pipeline is a powerful engine of automation, but sometimes you need to apply the brakes. Pipeline approvals and transitions are your control panel, allowing you to inject manual oversight, pause deployments, or even implement automated gates. They are the tools that transform a simple, linear pipeline into a sophisticated, governance-aware release workflow that balances speed with control.', 'summary:: A CI/CD pipeline is a powerful engine of automation, but sometimes you need to apply the brakes. Pipeline approvals and transitions are your control panel, allowing you to inject manual oversight, pause deployments, or even implement automated gates. They are the tools that transform a simple, linear pipeline into a sophisticated, governance-aware release workflow that balances speed with control.', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.735078', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('75792554-b8b8-44be-93b1-d494c058a951', 'fc_aws_exam_resources_observability_security_automation_deployment_md', 'fc_aws_exam_resources_observability_security_automation_deployment_md', '**Security Automation Deployment**

summary:: Security automation deployment is the blueprint for cloud resilience—assembling the tools, permissions, and event flows that enable rapid mitigation. Like wiring a fire suppression system, it requires precision, scope control, and alerting. Are your security workflows manually patched or orchestrated for scale?', 'summary:: Security automation deployment is the blueprint for cloud resilience—assembling the tools, permissions, and event flows that enable rapid mitigation. Like wiring a fire suppression system, it requires precision, scope control, and alerting. Are your security workflows manually patched or orchestrated for scale?', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.029599', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4a353631-fa15-4707-8561-597c5b8cc9c7', 'fc_developer_associate_1_development_apps_lambda_execution_environment_md', 'fc_developer_associate_1_development_apps_lambda_execution_environment_md', '**Lambda execution environment**

The Lambda execution environment defines how code runs, scales, and interacts with AWS services. Like a stage prepared for a performance, it sets the boundaries and resources for each function. Reflect: do your current Lambda configurations maximize efficiency and resilience?', '**Best Practices:**
• Tune memory and timeout per workload.
• Use provisioned concurrency for latency-sensitive functions.
• Apply reserved concurrency to critical workloads.

**Key Insights:**
• Memory tuning directly impacts CPU and latency.
• Provisioned concurrency stabilizes performance.

**Common Pitfalls:**
• Avoid default configurations; they rarely fit workloads.
• Do not ignore monitoring; blind spots reduce efficiency.
• Avoid over-provisioning memory; it increases costs unnecessarily.

**AWS Services/Tools:**
• "Memory configuration;; - Adjust memory to balance speed and cost."
• "Timeout configuration;; - Prevent long-running failures."
• "Provisioned concurrency;; - Pre-warm environments for latency-sensitive tasks."
• "Reserved concurrency;; - Guarantee capacity for critical functions."
• "CloudWatch - Monitor metrics and logs."', 'Development', '{}', 2.36, 1, 1, '2026-01-13 23:55:10.110569', '2026-01-14 00:06:59.738064', '2026-01-13 22:44:51.711643', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d8b1abae-a80b-41a9-b394-ef9db298f79a', 'fc_resources_security_aws_governance_and_multi_account_aws_config_organization_aggregator_md', 'fc_resources_security_aws_governance_and_multi_account_aws_config_organization_aggregator_md', '**AWS Config Organization Aggregator**

summary:: An AWS Config Organization Aggregator collects AWS Config data from all accounts in an AWS Organization (or selected accounts) and consolidates it into a central aggregator account. This requires enabling trusted access between AWS Config and AWS Organizations, and optionally designating a Delegated Administrator AWS for AWS Config. Aggregated data can be queried using AWS Config advanced queries, enabling cross-account, cross-region compliance checks and inventory reporting.', 'summary:: An AWS Config Organization Aggregator collects AWS Config data from all accounts in an AWS Organization (or selected accounts) and consolidates it into a central aggregator account. This requires enabling trusted access between AWS Config and AWS Organizations, and optionally designating a Delegated Administrator AWS for AWS Config. Aggregated data can be queried using AWS Config advanced queries, enabling cross-account, cross-region compliance checks and inventory reporting.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.472714', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('eff44a27-1913-43e6-9fe5-4ec4dad42f1c', 'fc_resources_security_aws_governance_and_multi_account_aws_control_tower_md', 'fc_resources_security_aws_governance_and_multi_account_aws_control_tower_md', '**AWS Control Tower**

summary:: AWS Control Tower automates the creation of a well-architected multi-account environment following AWS best practices. It provides a central dashboard for account provisioning, guardrail management, and compliance monitoring. Control Tower is ideal for organizations adopting a multi-account strategy, ensuring that all accounts adhere to security, compliance, and operational standards from day one.', 'summary:: AWS Control Tower automates the creation of a well-architected multi-account environment following AWS best practices. It provides a central dashboard for account provisioning, guardrail management, and compliance monitoring. Control Tower is ideal for organizations adopting a multi-account strategy, ensuring that all accounts adhere to security, compliance, and operational standards from day one.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.507526', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('610a05d9-1eb4-43f6-91ce-bdbd865ddcbe', 'fc_resources_security_aws_governance_and_multi_account_centralized_logging_aws_md', 'fc_resources_security_aws_governance_and_multi_account_centralized_logging_aws_md', '**Centralized Logging AWS**

Centralized logging in AWS is the cornerstone of security, operations, and compliance in a multi-account environment. It involves aggregating logs from various AWS services (CloudTrail, VPC Flow Logs, S3 access logs, etc.) into a dedicated logging account. This provides a single source of truth for audit, incident response, and operational troubleshooting.', '**Best Practices:**
• 1. Use a dedicated logging account for all your log data.
• 2. Enable CloudTrail in all regions and ensure its integrity.
• 3. Encrypt your logs at rest and in transit.
• 4. Implement a robust log retention policy.
• 5. Use automation to analyze your log data for anomalies.

**Key Insight:**
- 1. Centralized logging is essential for security, operations, and compliance.
  - 2. Log integrity and immutability are paramount.
  - 3. Automation is key to managing log volume and analysis.

**Use Case:**
A security operations team needs to monitor all AWS API calls for suspicious activity, a compliance team needs to retain audit logs for seven years, and a DevOps team needs to troubleshoot application issues across multiple accounts.

**Results:**
- 1. A single source of truth for all your log data.
  - 2. Improved security posture and compliance readiness.
  - 3. Faster incident response and operational troubleshooting.

**AWS Services:**
- "AWS CloudTrail – Records all API calls made in your AWS account."
• "Amazon S3 – Secure and durable storage for your log data."
• "AWS Kinesis Firehose – Delivers streaming data to S3, OpenSearch Service, and other destinations."
• "Amazon Athena – Interactive query service to analyze data in S3 using standard SQL."
• "Amazon OpenSearch Service – Managed service for deploying, operating, and scaling OpenSearch clusters."
• "AWS Lambda – Serverless compute service for processing log data."
• "AWS Config – Evaluates resource configurations for compliance."
• "VPC Flow Logs – Captures information about the IP traffic going to and from network interfaces in your VPC."
• "S3 Access Logs – Records all requests made to your S3 buckets."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.54363', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ea46cd96-2212-4c6f-9d66-b561ae43a617', 'fc_resources_security_aws_governance_and_multi_account_compliance_frameworks_aws_md', 'fc_resources_security_aws_governance_and_multi_account_compliance_frameworks_aws_md', '**Compliance Frameworks AWS**

summary:: AWS offers a broad portfolio of compliance programs, certifications, attestations, laws/regulations alignments, and industry frameworks. These include global standards like ISO 27001, SOC 1/2/3, PCI DSS, HIPAA, FedRAMP, GDPR, and NIST 800-53, as well as regional and sector-specific programs. AWS provides compliance enablers—such as AWS Artifact, AWS Audit Manager, and service-specific security features—that help customers implement and evidence controls mapped to these frameworks. Comp', 'summary:: AWS offers a broad portfolio of compliance programs, certifications, attestations, laws/regulations alignments, and industry frameworks. These include global standards like ISO 27001, SOC 1/2/3, PCI DSS, HIPAA, FedRAMP, GDPR, and NIST 800-53, as well as regional and sector-specific programs. AWS provides compliance enablers—such as AWS Artifact, AWS Audit Manager, and service-specific security features—that help customers implement and evidence controls mapped to these frameworks. Comp', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.554964', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('86420ce2-ba8e-4b15-871b-dce17357d69e', 'fc_resources_security_aws_governance_and_multi_account_cost_governance_aws_md', 'fc_resources_security_aws_governance_and_multi_account_cost_governance_aws_md', '**Cost Governance AWS**

summary:: Cost governance in AWS is all about keeping your cloud spending in check. It''s about establishing the policies, processes, and controls that you need to manage, monitor, and optimize your costs. In a multi-account environment, this means centralized visibility, accountability, and control over your spending across the entire organization. Your key weapons in this fight are AWS Cost Explorer, AWS Budgets, the AWS Cost and Usage Report (CUR), consolidated billing, and cost allocation tag', 'summary:: Cost governance in AWS is all about keeping your cloud spending in check. It''s about establishing the policies, processes, and controls that you need to manage, monitor, and optimize your costs. In a multi-account environment, this means centralized visibility, accountability, and control over your spending across the entire organization. Your key weapons in this fight are AWS Cost Explorer, AWS Budgets, the AWS Cost and Usage Report (CUR), consolidated billing, and cost allocation tag', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.567577', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e44daa34-e4be-401a-be6b-48e61af27596', 'fc_resources_security_aws_governance_and_multi_account_cross_account_roles_aws_md', 'fc_resources_security_aws_governance_and_multi_account_cross_account_roles_aws_md', '**Cross-Account Roles AWS**

summary:: Cross-account roles are the secret handshake of a multi-account AWS environment. They are the foundational mechanism that allows you to centralize your services, audit your accounts, and share your resources. A cross-account role is defined in the target account with a trust policy that specifies which external account or principal can assume the role, and an IAM policy that defines the allowed actions. Access is granted via the `sts:AssumeRole` API call, which returns a set of tempora', 'summary:: Cross-account roles are the secret handshake of a multi-account AWS environment. They are the foundational mechanism that allows you to centralize your services, audit your accounts, and share your resources. A cross-account role is defined in the target account with a trust policy that specifies which external account or principal can assume the role, and an IAM policy that defines the allowed actions. Access is granted via the `sts:AssumeRole` API call, which returns a set of tempora', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.578811', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('1026e4e9-7425-4621-a151-c85919c96f68', 'fc_resources_security_aws_governance_and_multi_account_delegated_administrator_aws_md', 'fc_resources_security_aws_governance_and_multi_account_delegated_administrator_aws_md', '**Delegated Administrator AWS**

summary:: The Delegated Administrator is a powerful feature in AWS Organizations that allows you to delegate the administration of your AWS services to a member account. This means you can offload the day-to-day management of services like GuardDuty, Security Hub, and AWS Config to a dedicated account, reducing the operational burden on your management account and improving your security posture.', 'summary:: The Delegated Administrator is a powerful feature in AWS Organizations that allows you to delegate the administration of your AWS services to a member account. This means you can offload the day-to-day management of services like GuardDuty, Security Hub, and AWS Config to a dedicated account, reducing the operational burden on your management account and improving your security posture.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.590906', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c4f804f6-05df-4529-b555-09906de546b4', 'fc_resources_security_aws_governance_and_multi_account_detective_guardrails_aws_md', 'fc_resources_security_aws_governance_and_multi_account_detective_guardrails_aws_md', '**Detective Guardrails AWS**

summary:: Detective guardrails are your eyes and ears in the cloud. They continuously evaluate your resource configurations against your predefined compliance rules, and they alert you when something is out of place. Think of them as the security cameras in your AWS environment, constantly watching for suspicious activity. When a violation is detected, like a public S3 bucket or disabled logging, an alert is generated and surfaced in your AWS Control Tower dashboard.', 'summary:: Detective guardrails are your eyes and ears in the cloud. They continuously evaluate your resource configurations against your predefined compliance rules, and they alert you when something is out of place. Think of them as the security cameras in your AWS environment, constantly watching for suspicious activity. When a violation is detected, like a public S3 bucket or disabled logging, an alert is generated and surfaced in your AWS Control Tower dashboard.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.601521', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e1646c36-54f9-4477-8cc1-b2268f61931b', 'fc_resources_security_aws_governance_and_multi_account_governance_ou_design_md', 'fc_resources_security_aws_governance_and_multi_account_governance_ou_design_md', '**Governance OU Design**

summary:: Governance OU Design is the art and science of building a multi-account structure that works for your business. It''s about planning and implementing an OU hierarchy that aligns with your security, compliance, and operational requirements. A well-designed OU structure is the key to scalable governance, ensuring that your workloads are isolated, your policies are consistently applied, and your governance can grow with your organization.', 'summary:: Governance OU Design is the art and science of building a multi-account structure that works for your business. It''s about planning and implementing an OU hierarchy that aligns with your security, compliance, and operational requirements. A well-designed OU structure is the key to scalable governance, ensuring that your workloads are isolated, your policies are consistently applied, and your governance can grow with your organization.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.612798', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('27d34c5a-ad82-4caa-8b02-d8332941fa89', 'fc_resources_security_aws_governance_and_multi_account_landing_zone_blueprint_md', 'fc_resources_security_aws_governance_and_multi_account_landing_zone_blueprint_md', '**Landing Zone Blueprint**

summary:: A Landing Zone Blueprint is your master plan for building a secure and scalable multi-account AWS environment. It''s a prescriptive design pattern that guides the setup of your accounts, organizational units, guardrails, and centralized services. Think of it as the foundation of your house, ensuring that everything is built on a solid and consistent base. AWS Control Tower can automate the deployment of your landing zone, but you can also create custom blueprints to meet your specific c', 'summary:: A Landing Zone Blueprint is your master plan for building a secure and scalable multi-account AWS environment. It''s a prescriptive design pattern that guides the setup of your accounts, organizational units, guardrails, and centralized services. Think of it as the foundation of your house, ensuring that everything is built on a solid and consistent base. AWS Control Tower can automate the deployment of your landing zone, but you can also create custom blueprints to meet your specific c', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.623603', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0766dd07-2cd7-42af-b1a5-0668f2b66887', 'fc_resources_security_aws_governance_and_multi_account_organizational_units_aws_md', 'fc_resources_security_aws_governance_and_multi_account_organizational_units_aws_md', '**Organizational Units AWS**

summary:: AWS Organizational Units (OUs) are the building blocks of a well-governed multi-account environment. They allow you to group your accounts in a way that reflects your business, whether it''s by environment (dev, prod), business unit (finance, marketing), or compliance domain (HIPAA, PCI). OUs are the key to scalable governance, allowing you to apply policies, manage account provisioning, and delegate administrative responsibilities with ease.', 'summary:: AWS Organizational Units (OUs) are the building blocks of a well-governed multi-account environment. They allow you to group your accounts in a way that reflects your business, whether it''s by environment (dev, prod), business unit (finance, marketing), or compliance domain (HIPAA, PCI). OUs are the key to scalable governance, allowing you to apply policies, manage account provisioning, and delegate administrative responsibilities with ease.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.634751', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4daae957-71a8-4d92-b9c5-96e4d830fa04', 'fc_resources_security_aws_governance_and_multi_account_preventive_guardrails_aws_md', 'fc_resources_security_aws_governance_and_multi_account_preventive_guardrails_aws_md', '**Preventive Guardrails AWS**

summary:: Preventive guardrails are your first line of defense against policy violations. They are the proactive security controls that stop bad things from happening in the first place. Think of them as the bouncers at the door of your AWS environment, checking IDs and making sure only the right people get in. Unlike detective guardrails, which clean up the mess after a party, preventive guardrails stop the party from getting out of hand in the first place.', 'summary:: Preventive guardrails are your first line of defense against policy violations. They are the proactive security controls that stop bad things from happening in the first place. Think of them as the bouncers at the door of your AWS environment, checking IDs and making sure only the right people get in. Unlike detective guardrails, which clean up the mess after a party, preventive guardrails stop the party from getting out of hand in the first place.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.645913', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('a7f2201a-89fe-43bc-bd46-985702ee6985', 'fc_resources_security_aws_governance_and_multi_account_security_services_integration_aws_md', 'fc_resources_security_aws_governance_and_multi_account_security_services_integration_aws_md', '**Security Services Integration AWS**

summary:: Integrating AWS security services is like assembling a team of superheroes. Each service has its own unique powers, but when they work together, they become an unstoppable force for good. The goal is to create a layered defense, where each service provides its own unique telemetry and controls, all feeding into a central platform like AWS Security Hub. This gives you a single pane of glass for threat detection, compliance monitoring, and incident response.', 'summary:: Integrating AWS security services is like assembling a team of superheroes. Each service has its own unique powers, but when they work together, they become an unstoppable force for good. The goal is to create a layered defense, where each service provides its own unique telemetry and controls, all feeding into a central platform like AWS Security Hub. This gives you a single pane of glass for threat detection, compliance monitoring, and incident response.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.657649', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('666e658f-3788-4057-9465-e2a22724d87b', 'fc_resources_security_aws_governance_and_multi_account_service_control_policies_aws_md', 'fc_resources_security_aws_governance_and_multi_account_service_control_policies_aws_md', '**Service Control Policies AWS**

Service Control Policies (SCPs) are the guardrails of your AWS Organization. They don''t grant permissions; they set boundaries. Think of them as a fence around your AWS environment, preventing users and roles from wandering into dangerous territory. SCPs are essential for enforcing your security, compliance, and operational standards at scale, especially in a multi-account setup.', '**Best Practices:**
• 1. Start with a deny list strategy to block high-risk actions, and then gradually move to a more restrictive allow list strategy as your security posture matures.
• 2. Always test your SCPs in a non-production OU before you roll them out to your production accounts.
• 3. Use service last accessed data to refine your SCPs and ensure they are not overly restrictive.
• 4. Document and version-control all your SCPs, just like you would with any other code.

**Key Insight:**
- 1. SCPs are preventive guardrails, not permission grants. They set boundaries, they don''t give access.
  - 2. The effective permissions for a user or role are the intersection of their IAM policies and the applicable SCPs.
  - 3. The design of your OU hierarchy has a direct impact on the complexity of managing your SCPs.

**Use Case:**
You are a cloud security architect for a large enterprise. Your CISO has mandated that all AWS accounts must restrict access to specific regions, enforce encryption for all new S3 buckets, block public access to all resources, and prohibit the use of any unapproved AWS services. Your weapon of choice? Service Control Policies.

**Results:**
- 1. Consistent enforcement of your organizational security guardrails across all your AWS accounts.
  - 2. A significant reduction in the risk of misconfigurations and unauthorized actions.
  - 3. An improved compliance posture, with clear evidence of your security controls.

**AWS Services:**
- "Policy Scope – SCPs apply to all IAM users and roles in your member accounts, with the exception of the management account."
• "Attachment Points – You can attach SCPs to the root of your organization, to specific OUs, or to individual accounts."
• "Deny List Strategy – A strategy where you deny specific actions or services, while allowing all others. This is a good starting point for most organizations."
• "Allow List Strategy – A more restrictive strategy where you explicitly allow only specific actions or service', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.668819', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('7acaa6a8-802b-4ec3-8025-76dad925dd67', 'fc_aws_exam_resources_security_aws_governance_and_multi_account_md', 'fc_aws_exam_resources_security_aws_governance_and_multi_account_md', '**Aws Governance And Multi Account**

AWS recommends a multi-account strategy to isolate workloads, manage security boundaries, and simplify billing. Governance in this context involves designing an account hierarchy (via Organizational Units), applying preventive controls (SCPs, permission boundaries), detective controls (AWS Config, CloudTrail, Access Analyzer), and provisioning automation (Control Tower, Account Factory). The goal is to balance centralized control with delegated autonomy, ensuring that each account operates within approved security and compliance parameters.', '**Best Practices:**
• Plan OU and account structure before deployment.
• Enable all mandatory guardrails and review elective ones regularly.
• Centralize logging and monitoring for all accounts.
• Use delegated administrators to distribute operational load.

**Key Insight:**
- Multi-account governance improves security isolation and operational clarity.
  - SCPs and OUs are foundational for consistent policy enforcement.
  - Automation via Control Tower accelerates compliant account provisioning.

**Use Case:**
- "**Enterprise Landing Zone** – Deploy a compliant multi-account environment for a new business unit."
  - "**Regulatory Compliance** – Enforce mandatory controls to meet industry regulations."
  - "**Environment Isolation** – Separate production, staging, and development workloads."
  - "**Cost Segmentation** – Track and control costs by account or OU."

**Results:**
- Secure, compliant, and scalable AWS environment.
  - Faster onboarding of new accounts and workloads.
  - Continuous compliance monitoring and enforcement.

**AWS Services:**
- "**AWS Organizations** – Core service for account grouping, policy enforcement, and consolidated billing."
• "**Organizational Units (OUs)** – Logical groupings for applying governance policies."
• "**Service Control Policies (SCPs)** – Preventive guardrails restricting actions across accounts."
• "**AWS Control Tower** – Automated landing zone deployment and governance orchestration."
• "**Account Factory** – Self-service account provisioning with pre-approved configurations."
• "**Delegated Administrators** – Accounts authorized to manage specific AWS services."
• "**Centralized Logging** – Aggregated CloudTrail and Config logs for auditing."
• "**Security Services Integration** – Security Hub, GuardDuty, IAM Access Analyzer at org level."
• "**Cost Governance** – Budgets, cost allocation tags, and consolidated billing."
• "**Compliance Frameworks** – Mapping guardrails to standards like ISO 27001, SOC 2, PCI DSS."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.682845', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d10b480b-58dd-4384-91d8-e8393a3c87b5', 'fc_resources_security_aws_identity_and_access_aws_identity_and_access_md', 'fc_resources_security_aws_identity_and_access_aws_identity_and_access_md', '**Aws Identity And Access**

AWS Access Management encompasses the creation and enforcement of permissions, authentication methods, and access policies for AWS resources. It includes identity-based policies, resource-based policies, permission boundaries, service control policies (SCPs), and session policies. It ensures that only authorized identities—human or machine—can perform approved actions, supporting least privilege and compliance requirements.', '**Best Practices:**
• Use least privilege as the default stance.
• Regularly review and refine policies with Access Analyzer.
• Separate duties by using distinct roles for different functions.

**Key Insight:**
- Access management is the enforcement arm of AWS identity strategy.
  - Combining multiple policy types provides layered security.
  - Explicit denies override all allows in AWS policy evaluation.

**Use Case:**
- "**Enforcing Least Privilege** – Grant only the permissions necessary for a role or user."
  - "**Cross-Account Access** – Use roles and resource policies to allow secure access between accounts."
  - "**Temporary Access** – Grant time-bound permissions for contractors or workloads."
  - "**Compliance Guardrails** – Apply SCPs to enforce regulatory requirements."

**Results:**
- Controlled, auditable access to AWS resources.
  - Reduced risk of unauthorized actions.
  - Compliance with internal and external security standards.

**AWS Services:**
- "**Identity-Based Policies** – Permissions attached to IAM users, groups, or roles."
• "**Resource-Based Policies** – Permissions attached directly to AWS resources (e.g., S3 bucket policies)."
• "**Permission Boundaries** – Limits the maximum permissions an IAM entity can have."
• "**Service Control Policies (SCPs)** – Organization-wide permission guardrails."
• "**Session Policies** – Temporary, inline policies applied to a session."
• "**MFA Enforcement** – Requiring multi-factor authentication for sensitive actions."
• "**Access Analyzer** – Identifies resources shared outside the account."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.695678', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('46ee2812-9e67-403f-aa5b-259e357c160e', 'fc_resources_observability_eventbridge_amazon_eventbridge_pipes_md', 'fc_resources_observability_eventbridge_amazon_eventbridge_pipes_md', '**Amazon Eventbridge Pipes**

- step-name:: Configure source - step-description:: Select and authorize source service. - step-importance:: Establishes event ingestion point. - step-result:: Source connected to Pipe. - step-pitfalls:: Missing permissions to read from source. - step-traceability:: Source configuration logs. - step-example:: Granting read access to DynamoDB stream.', '- step-name:: Configure source - step-description:: Select and authorize source service. - step-importance:: Establishes event ingestion point. - step-result:: Source connected to Pipe. - step-pitfalls:: Missing permissions to read from source. - step-traceability:: Source configuration logs. - step-example:: Granting read access to DynamoDB stream.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.845479', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('481f4c27-8d43-422d-8e3b-99ac3ed96f18', 'fc_security_aws_identity_and_access_aws_permanent_access_control_aws_access_key_management_md', 'fc_security_aws_identity_and_access_aws_permanent_access_control_aws_access_key_management_md', '**Aws Access Key Management**

"AWS access keys consist of two parts: an Access Key ID (public identifier) and a Secret Access Key (private credential). They are used together to authenticate programmatic requests. Best practice is to avoid creating long-term access keys when possible, preferring temporary credentials via IAM roles and AWS STS. When access keys are necessary, they must be created, stored, rotated, and deleted according to strict security policies."', '**Best Practices:**
• Prefer IAM roles and STS over long-term access keys.
• Store keys in a secure secrets manager.
• Rotate keys regularly and remove unused ones.
• Monitor usage with CloudTrail and set CloudWatch alarms.

**Key Insight:**
- Access keys are high-risk if compromised; minimize their use.
  - Rotation and monitoring are essential for security.
  - Never embed keys in code or public repositories.

**Use Case:**
- "**Legacy Applications** – Systems that cannot assume IAM roles."
  - "**Automation Scripts** – CLI or SDK scripts requiring programmatic access."
  - "**Third-Party Integrations** – External tools needing AWS API access."

**Results:**
- Reduced risk of credential compromise.
  - Compliance with security standards.
  - Auditable key lifecycle management.

**AWS Services:**
- "**Access Key ID** – Public identifier for the key pair."
• "**Secret Access Key** – Confidential credential used to sign requests."
• "**Key Pair Creation** – Generated via AWS Console, CLI, or API."
• "**Key Storage** – Secure storage in secrets managers or encrypted vaults."
• "**Rotation Policy** – Regular replacement of keys to reduce exposure."
• "**Deactivation/Deletion** – Disabling or removing unused or compromised keys."
• "**Monitoring** – Tracking key usage via CloudTrail and CloudWatch."
• "**Limits** – Maximum of two active keys per IAM user."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.707178', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4e5aa5e2-b47f-444e-9c4d-6f4caf772a6d', 'fc_security_aws_identity_and_access_aws_permanent_access_control_aws_mfa_md', 'fc_security_aws_identity_and_access_aws_permanent_access_control_aws_mfa_md', '**Aws Mfa**

MFA in AWS can be enabled for the root user, IAM users, and federated identities. It supports multiple device types, including virtual authenticator apps, hardware tokens, passkeys, and FIDO2 security keys. MFA is a critical component of AWS security best practices, especially for privileged accounts and sensitive operations. AWS allows registering up to eight MFA devices per user for redundancy.', '**Best Practices:**
• Enable MFA for all root and privileged IAM accounts.
• Use hardware MFA for high-value accounts.
• Combine MFA with least privilege policies.
• Register multiple MFA devices to avoid lockout.

**Key Insight:**
- MFA significantly reduces the risk of unauthorized access due to stolen credentials.
  - Hardware-based MFA offers stronger phishing resistance than virtual MFA apps.
  - MFA should be part of a layered security strategy.

**Use Case:**
- "**Protect Root Account** – Enforce MFA for the AWS root user to prevent account takeover."
  - "**Privileged User Access** – Require MFA for IAM users with administrative permissions."
  - "**Sensitive Operations** – Require MFA for actions like deleting resources or changing configurations."

**Results:**
- Stronger authentication for AWS accounts.
  - Reduced risk of account compromise.
  - Compliance with security frameworks requiring MFA.

**AWS Services:**
- "**Virtual MFA Device** – Software-based TOTP generator (e.g., Google Authenticator, Authy)."
• "**Hardware MFA Device** – Physical device generating time-based one-time passwords."
• "**FIDO2 Security Keys / Passkeys** – Hardware or synced credentials providing phishing-resistant authentication."
• "**Root User MFA** – MFA specifically for the AWS account root user."
• "**IAM User MFA** – MFA for individual IAM users."
• "**Federated MFA** – MFA integrated with external IdPs via SAML or OIDC."
• "**Multiple Device Support** – Up to eight MFA devices per user for redundancy."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.717755', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('503f798e-79ef-4614-af83-871f2207a3fd', 'fc_security_aws_identity_and_access_aws_permanent_access_control_aws_permanent_access_control_md', 'fc_security_aws_identity_and_access_aws_permanent_access_control_aws_permanent_access_control_md', '**Aws Permanent Access Control**

Permanent access control in AWS involves creating, securing, and managing identities with long-lived credentials. These credentials are convenient for continuous access but pose higher security risks if compromised. Best practices focus on minimizing their use, enforcing least privilege, and implementing strong authentication and rotation policies.', '**Best Practices:**
• Avoid using root user for daily operations.
• Enable MFA for all permanent identities.
• Rotate access keys regularly (every 90 days or less).
• Use groups to manage permissions consistently.

**Key Insight:**
- Permanent credentials are higher risk and should be minimized.
  - Root user should be locked down with MFA and used rarely.
  - Rotation and monitoring are critical for security.

**Use Case:**
- "**Continuous Service Access** – Applications requiring uninterrupted access to AWS APIs."
  - "**Administrative Accounts** – Long-term accounts for system administrators."
  - "**Automation Scripts** – Legacy scripts using static access keys."

**Results:**
- Secure, controlled long-term access to AWS resources.
  - Reduced risk of credential compromise.
  - Compliance with security frameworks requiring credential management.

**AWS Services:**
- "**Root User** – The account owner with unrestricted access; should be used only for critical tasks."
• "**IAM Users** – Named identities with long-term credentials for individuals or applications."
• "**Access Keys** – Long-lived programmatic credentials for IAM users."
• "**Passwords** – Console login credentials for IAM users."
• "**Groups** – Logical collections of IAM users for permission management."
• "**Managed Policies** – AWS or customer-managed reusable permission sets."
• "**Inline Policies** – Policies embedded directly in a single IAM identity."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.72945', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6cbf584e-5738-4850-94fa-a75c97fa2fdb', 'fc_resources_observability_eventbridge_amazon_eventbridge_event_buses_md', 'fc_resources_observability_eventbridge_amazon_eventbridge_event_buses_md', '**Amazon Eventbridge Event Buses**

- step-name:: Create or select event bus - step-description:: Use AWS console, CLI, or SDK to create a custom bus or select an existing one. - step-importance:: Establishes the event entry point. - step-result:: Event bus ready to receive events. - step-pitfalls:: Not granting correct permissions to event producers. - step-traceability:: Event bus creation logs. - step-example:: Creating `AppTelemetryBus` for application metrics.', '- step-name:: Create or select event bus - step-description:: Use AWS console, CLI, or SDK to create a custom bus or select an existing one. - step-importance:: Establishes the event entry point. - step-result:: Event bus ready to receive events. - step-pitfalls:: Not granting correct permissions to event producers. - step-traceability:: Event bus creation logs. - step-example:: Creating `AppTelemetryBus` for application metrics.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.808181', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('510e3750-f661-482d-8c02-137818d37d31', 'fc_security_aws_identity_and_access_aws_temporary_access_control_aws_iam_identity_center_md', 'fc_security_aws_identity_and_access_aws_temporary_access_control_aws_iam_identity_center_md', '**Aws Iam Identity Center**

AWS IAM Identity Center connects your existing workforce identity source (e.g., Okta, Google Workspace, Microsoft Entra ID, Active Directory) or uses its built-in directory to manage user and group access. It allows administrators to assign permissions to AWS accounts and applications based on roles or attributes, streamlining onboarding, auditing, and compliance. It works alongside IAM roles and policies to enforce least privilege while improving user experience with centralized authentication and temporary session credentials.', '**AWS Services:**
- "**Identity Source Integration** – Connect to external IdPs or use the built-in directory."
• "**Single Sign-On (SSO)** – Unified login for AWS accounts and supported applications."
• "**Permission Sets** – Predefined collections of IAM policies assigned to users/groups."
• "**Attribute-Based Access Control (ABAC)** – Use user attributes to dynamically grant access."
• "**Multi-Account Access Management** – Assign and manage permissions across AWS Organizations."
• "**Application Integration** – SSO for AWS services and third-party SAML 2.0 apps."
• "**Audit and Reporting** – Track access assignments and usage for compliance"', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.788398', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('8a62eafa-8e73-43c1-8d6e-7736f5e7a4eb', 'fc_security_aws_identity_and_access_aws_permanent_access_control_iam_aws_md', 'fc_security_aws_identity_and_access_aws_permanent_access_control_iam_aws_md', '**Iam Aws**

IAM AWS provides authentication and authorization controls for AWS resources. It supports users, groups, roles, and policies, enabling fine-grained permissions. It integrates with AWS Organizations, IAM Identity Center, and STS for centralized governance, temporary credentials, and federated access.', '**Best Practices:**
• Enable MFA for all IAM users with console access.
• Use managed policies as templates, then refine to custom policies.
• Rotate access keys every 90 days or less.

**Key Insight:**
- IAM is the backbone of AWS security and governance.
  - Roles and temporary credentials reduce credential exposure risk.
  - Regular audits prevent privilege creep.

**Use Case:**
- "**Developer Access Control** – Assign least privilege policies to developers."
  - "**Service Role Assignment** – Grant EC2 instances permissions to access S3."
  - "**Cross-Account Access** – Allow an audit account to assume roles in other accounts."

**Results:**
- Secure, auditable access control.
  - Reduced risk of unauthorized access.
  - Compliance with internal and external security standards.

**AWS Services:**
- "**Users** – Individual identities with long-term credentials."
• "**Groups** – Collections of users sharing permissions."
• "**Roles** – Identities assumed by trusted entities for temporary access."
• "**Policies** – JSON documents defining allowed or denied actions."
• "**MFA** – Multi-factor authentication for enhanced security."
• "**Access Analyzer** – Detects resources shared outside the account."
• "**STS Temporary Credentials** – Short-lived keys for secure access."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.741751', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('96e5c7bc-bc01-4b25-88fd-5a7ca7a3231c', 'fc_security_aws_identity_and_access_aws_permanent_access_control_iam_groups_aws_md', 'fc_security_aws_identity_and_access_aws_permanent_access_control_iam_groups_aws_md', '**Iam Groups Aws**

An IAM group is a logical container for IAM users. Permissions assigned to a group are inherited by all its members. Groups cannot be nested and cannot be used as principals in resource-based policies. They are a best practice for managing permissions consistently across multiple IAM users, reducing administrative overhead and the risk of inconsistent access.', '**Best Practices:**
• Use descriptive group names reflecting their purpose.
• Regularly review group memberships and attached policies.
• Combine groups with least privilege principles.

**Key Insight:**
- Groups simplify permission management and reduce errors.
  - Users inherit all permissions from all groups they belong to.
  - Groups are not authentication entities; they only manage permissions.

**Use Case:**
- "**Role-Based Access Control (RBAC)** – Create groups for roles like Admins, Developers, Auditors."
  - "**Departmental Access** – Assign permissions based on department (Finance, HR, Engineering)."
  - "**Project-Based Access** – Temporary groups for project teams."

**Results:**
- Consistent, scalable permission management.
  - Reduced administrative overhead.
  - Improved compliance through structured access control.

**AWS Services:**
- "**Group Name** – Unique identifier for the group within the account."
• "**Members** – IAM users assigned to the group."
• "**Attached Policies** – Managed or inline policies granting permissions to all members."
• "**Non-Nestable** – Groups cannot contain other groups."
• "**Multiple Memberships** – A user can belong to multiple groups."
• "**No Principal Role** – Groups cannot be directly referenced as principals in policies."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.753208', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c4b3deed-3326-4ff4-8404-74856f6143f7', 'fc_security_aws_identity_and_access_aws_permanent_access_control_iam_users_aws_md', 'fc_security_aws_identity_and_access_aws_permanent_access_control_iam_users_aws_md', '**Iam Users Aws**

An IAM user is an entity in AWS Identity and Access Management that can be assigned permissions to access AWS resources. IAM users are distinct from the AWS root user and can be organized into groups for easier permission management. They can have both console and programmatic access, and their permissions are defined through IAM policies. AWS recommends using IAM users only when federation or temporary credentials are not feasible.', '**Best Practices:**
• Minimize the number of IAM users; prefer temporary credentials.
• Enable MFA for all IAM users.
• Rotate access keys every 90 days or less.
• Use groups for permission assignments.

**Key Insight:**
- IAM users are permanent identities; manage them with strict controls.
  - Groups simplify permission management for multiple users.
  - Access keys should be rotated regularly.

**Use Case:**
- "**Dedicated Admin Accounts** – Separate named accounts for administrators."
  - "**Service Accounts** – For workloads that cannot use roles."
  - "**Legacy Automation** – Scripts requiring static access keys."

**Results:**
- Secure, auditable long-term access for specific identities.
  - Reduced risk of unauthorized access.
  - Compliance with credential management policies.

**AWS Services:**
- "**User Name** – Friendly name for identification; appears in ARNs."
• "**ARN** – Amazon Resource Name uniquely identifying the IAM user."
• "**Unique ID** – Internal AWS identifier for the user."
• "**Console Password** – For AWS Management Console access."
• "**Access Keys** – For AWS CLI, SDK, or API access."
• "**Permissions** – Defined via managed or inline IAM policies."
• "**Groups** – Logical collections of IAM users for shared permissions."
• "**MFA** – Multi-factor authentication for enhanced security."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.765334', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('146110aa-babb-4466-b73d-98ff0c955c3a', 'fc_security_aws_identity_and_access_aws_temporary_access_control_aws_cognito_md', 'fc_security_aws_identity_and_access_aws_temporary_access_control_aws_cognito_md', '**Aws Cognito**

"AWS Cognito has two main components: User Pools for authentication and user directory management, and Identity Pools for granting AWS credentials to authenticated or guest users. User Pools handle sign-up/sign-in flows, password policies, and MFA, while Identity Pools enable authorized access to AWS resources via temporary credentials from AWS STS. Cognito supports OAuth 2.0, OpenID Connect (OIDC), and SAML 2.0 for federated identity, and can integrate with both consumer and enterprise IdPs."', '**Best Practices:**
• Enable MFA and adaptive authentication for sensitive applications.
• Use short-lived credentials from Identity Pools to reduce risk.
• Regularly rotate app client secrets and review token lifetimes.

**Key Insight:**
- Cognito separates authentication (User Pools) from AWS resource authorization (Identity Pools).
  - Federation allows seamless integration with existing identity ecosystems.
  - Lambda triggers enable deep customization of authentication flows.

**Use Case:**
- "**Customer Identity and Access Management (CIAM)** – Manage authentication for consumer-facing apps."
  - "**Federated Workforce Access** – Allow employees to log in with corporate credentials."
  - "**Anonymous Guest Access** – Provide limited AWS resource access without sign-in."
  - "**Custom Authentication Flows** – Implement business-specific login logic with Lambda triggers."

**Results:**
- Secure, scalable authentication for applications.
  - Simplified integration with AWS services via temporary credentials.
  - Improved user experience with SSO and social login options.

**AWS Services:**
- "**User Pools** – Managed user directories with authentication flows, MFA, and password policies."
• "**Identity Pools** – Federated identity broker that issues temporary AWS credentials."
• "**Federated Identities** – Integration with IdPs like Google, Facebook, Apple, Amazon, and enterprise SAML/OIDC providers."
• "**Hosted UI** – Prebuilt, customizable sign-in/sign-up interface."
• "**Tokens** – JWTs (ID, access, refresh) issued after authentication."
• "**Triggers** – Lambda functions for customizing authentication and user management workflows."
• "**Security Features** – MFA, adaptive authentication, compromised credential checks."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.776902', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6f1ec7e8-ff8b-40c6-9466-8a0507f2a1f9', 'fc_aws_identity_and_access_aws_temporary_access_control_aws_identity_federation_oidc_federation_aws_md', 'fc_aws_identity_and_access_aws_temporary_access_control_aws_identity_federation_oidc_federation_aws_md', '**Oidc Federation Aws**

OIDC federation in AWS is commonly used for machine-to-machine authentication (e.g., CI/CD pipelines, serverless apps, automated scripts) and for human user authentication in certain scenarios. The IdP issues a JSON Web Token (JWT) after authentication, which AWS validates against a registered OIDC identity provider configuration. AWS then maps the authenticated principal to an IAM role and issues temporary credentials. This approach is widely used with GitHub Actions, Kubernetes service accounts (via IRSA), and other OIDC-compatible systems.', '**Context:**
OIDC Federation AWS refers to the use of the OpenID Connect (OIDC) standard to establish trust between an external OIDC-compatible Identity Provider (IdP) and AWS. It allows workloads or users authenticated by the IdP to obtain temporary AWS credentials via AWS STS, without storing long-term AWS access keys.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.799688', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4473fa06-18dc-4c31-a5ff-e6223dc5ae3c', 'fc_aws_identity_and_access_aws_temporary_access_control_aws_identity_federation_saml_federation_aws_md', 'fc_aws_identity_and_access_aws_temporary_access_control_aws_identity_federation_saml_federation_aws_md', '**Saml Federation Aws**

SAML 2.0 federation in AWS enables Single Sign-On (SSO) to the AWS Management Console and programmatic access to AWS APIs. The IdP authenticates the user and issues a SAML assertion containing identity and attribute information. AWS validates the assertion, maps it to an IAM role, and issues temporary security credentials. This approach centralizes authentication in the IdP, supports MFA at the IdP level, and reduces the need for long-term AWS credentials.', '**Context:**
SAML Federation AWS refers to the use of the Security Assertion Markup Language 2.0 (SAML 2.0) standard to enable identity federation between an external Identity Provider (IdP) and AWS. It allows users authenticated in the IdP to access AWS resources without creating IAM users, by assuming IAM roles via AWS STS.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.812457', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('1727f0cf-d26f-43eb-88a8-9eed3d9b3cd0', 'fc_security_aws_identity_and_access_aws_temporary_access_control_aws_temporary_access_control_md', 'fc_security_aws_identity_and_access_aws_temporary_access_control_aws_temporary_access_control_md', '**Aws Temporary Access Control**

Temporary Access Control enforces the principle of least privilege by ensuring that elevated permissions are granted only when needed and for a limited duration. This approach mitigates the risk of credential compromise, privilege creep, and unauthorized actions. It is a key component of Zero Trust and modern cloud security strategies, often combined with approval workflows, MFA, and detailed auditing.', '**Best Practices:**
• Use AWS STS for all temporary credentials.
• Enforce MFA and approval for elevated access.
• Limit scope and duration to the minimum necessary.
• Integrate with PAM for sensitive workloads.

**Key Insight:**
- Temporary access reduces attack surface compared to permanent privileges.
  - Combining TEA with approval workflows enforces operational discipline.
  - Audit trails are essential for compliance and forensic analysis.

**Use Case:**
- "**Incident Response** – Grant temporary admin rights to investigate and remediate."
  - "**Maintenance Windows** – Provide elevated access for scheduled changes."
  - "**Third-Party Access** – Allow contractors to perform tasks without permanent credentials."
  - "**Break-Glass Scenarios** – Emergency access with strict monitoring and expiry."

**Results:**
- Reduced risk of privilege misuse.
  - Improved compliance with least privilege policies.
  - Enhanced operational security posture.

**AWS Services:**
- "**Temporary Security Credentials** – Short-lived credentials issued by AWS STS."
• "**IAM Roles** – Assumed temporarily to perform specific tasks."
• "**Temporary Elevated Access (TEA)** – Just-in-time access via IAM Identity Center."
• "**Approval Workflows** – Manual or automated processes to approve access requests."
• "**Session Policies** – Inline policies applied to temporary sessions for extra restrictions."
• "**PAM Integration** – External tools like CyberArk, Okta, Apono for controlled access."
• "**Audit Logging** – CloudTrail and Access Analyzer for tracking and reviewing usage."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.824143', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('7579e95a-28d5-426c-9aa1-ec0f9e845932', 'fc_security_aws_identity_and_access_aws_temporary_access_control_iam_roles_aws_md', 'fc_security_aws_identity_and_access_aws_temporary_access_control_iam_roles_aws_md', '**Iam Roles Aws**

An IAM role is similar to an IAM user in that it has permission policies defining what actions are allowed or denied. However, unlike a user, a role does not have permanent credentials. When a role is assumed, AWS STS issues temporary credentials for the session. Roles are used for cross-account access, service-to-service communication, identity federation, and granting temporary elevated permissions. They can also be service-linked, allowing AWS services to perform actions on your behalf.', '**Best Practices:**
• Use roles for all AWS service-to-service access.
• Require MFA for sensitive role assumptions.
• Monitor role usage with CloudTrail.
• Limit trust relationships to specific principals.

**Key Insight:**
- IAM roles are central to AWS’s least privilege and Zero Trust models.
  - They eliminate the need to distribute long-term credentials.
  - Trust and permission policies together define the security boundary.

**Use Case:**
- "**Cross-Account Access** – Grant access to resources in another AWS account."
  - "**Service Access** – Allow AWS services (e.g., EC2, Lambda) to access other AWS resources."
  - "**Federated Access** – Enable external identities to access AWS resources via SAML/OIDC."
  - "**Temporary Elevated Permissions** – Grant admin rights for a limited time."

**Results:**
- Secure, auditable, temporary access to AWS resources.
  - Reduced risk of credential compromise.
  - Simplified credential management.

**AWS Services:**
- "**Trust Policy** – Defines which principals (users, accounts, services) can assume the role."
• "**Permission Policies** – Define what actions and resources the role can access."
• "**Temporary Credentials** – Issued by STS when the role is assumed."
• "**Role Session Name** – Identifier for the session, useful for auditing."
• "**Service Roles** – Roles assumed by AWS services to perform actions."
• "**Service-Linked Roles** – Predefined roles linked to specific AWS services."
• "**Cross-Account Roles** – Allow principals in other AWS accounts to assume the role."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.836351', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('47bddbae-752c-4da9-83d2-eb0d3ecb2953', 'fc_security_aws_identity_and_access_aws_temporary_access_control_manage_role_sessions_aws_md', 'fc_security_aws_identity_and_access_aws_temporary_access_control_manage_role_sessions_aws_md', '**Manage Role Sessions Aws**

When an IAM role is assumed—via AWS STS APIs like `AssumeRole`, `AssumeRoleWithSAML`, or `AssumeRoleWithWebIdentity`—AWS creas a **role ssion** with temporary credentials. Administrators can control aspects of these sessions, such as maximum duration, required MFA, allowed session tags, and additional session policies that further restrict permissions. Effective session management ensures that temporary access is both secure and auditable.', '**Best Practices:**
• Use the minimum session duration necessary for the task.
• Enforce MFA for all privileged role assumptions.
• Standardize session naming for easier log correlation.
• Limit allowed session tags in trust policies.

**Key Insight:**
- Shorter sessions reduce the window of opportunity for credential misuse.
  - Session names and tags improve traceability in logs.
  - Session policies provide an extra layer of least privilege.

**Use Case:**
- "**Just-in-Time Privilege** – Grant elevated permissions for a short period during incident response."
  - "**Federated Workforce Access** – Enforce MFA and tag-based ABAC for federated sessions."
  - "**Break-Glass Access** – Apply restrictive session policies for emergency admin access."

**Results:**
- Secure, time-bound access with clear audit trails.
  - Reduced risk of privilege escalation.
  - Compliance with least privilege and Zero Trust principles.

**AWS Services:**
- "**MaxSessionDuration** – Role setting defining the maximum session length (15 min to 12 hours)."
• "**MFA Enforcement** – Require MFA for role assumption using condition keys like `aws:MultiFactorAuthPresent`."
• "**Role Session Name** – Identifier for the session, useful for CloudTrail auditing."
• "**Session Policies** – Inline policies passed at session creation to limit permissions."
• "**Session Tags** – Attributes passed into the session for ABAC."
• "**Transitive Tags** – Tags that persist across role chaining."
• "**CloudTrail Logging** – Records session activity for auditing."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.848125', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('885be2af-2bc8-47e7-b214-910051256e11', 'fc_security_aws_identity_and_access_aws_temporary_access_control_sts_temporary_credentials_md', 'fc_security_aws_identity_and_access_aws_temporary_access_control_sts_temporary_credentials_md', '**Sts Temporary Credentials**

AWS STS issues temporary credentials consisting of an Access Key ID, Secret Access Key, and Session Token. These credentials function like long-term access keys but expire automatically after a set duration (from a few minutes up to several hours). They are commonly used for identity federation, cross-account access, and granting temporary elevated permissions. Once expired, they cannot be reused, reducing the risk of credential compromise.', '**Best Practices:**
• Use STS for all temporary access scenarios.
• Require MFA for privileged role assumptions.
• Limit session duration and scope to the minimum necessary.
• Monitor usage via CloudTrail.

**Key Insight:**
- Temporary credentials reduce the attack surface compared to long-term keys.
  - STS integrates with IAM roles, federation, and external IdPs.
  - Expiry enforces automatic revocation without manual intervention.

**Use Case:**
- "**Identity Federation** – Allow external users from an IdP to access AWS resources."
  - "**Cross-Account Access** – Grant temporary access to resources in another AWS account."
  - "**Temporary Elevated Permissions** – Provide just-in-time admin access for maintenance or incident response."
  - "**Service-to-Service Access** – Enable AWS services to interact securely without long-term keys."

**Results:**
- Secure, time-bound access to AWS resources.
  - Reduced risk of credential compromise.
  - Compliance with least privilege and Zero Trust principles.

**AWS Services:**
- "**Access Key ID** – Public identifier for the temporary credential."
• "**Secret Access Key** – Confidential key used to sign requests."
• "**Session Token** – Additional security token required for temporary credentials."
• "**Duration** – Configurable validity period (minutes to hours)."
• "**Issuance Methods** – `AssumeRole`, `GetSessionToken`, `AssumeRoleWithSAML`, `AssumeRoleWithWebIdentity`, `GetFederationToken`."
• "**Scope** – Permissions defined by the IAM role or policy associated with the session."
• "**Automatic Expiry** – Credentials become invalid after the set duration."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.859201', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4c26cc5a-c083-4841-a6eb-84c78f01d33d', 'fc_security_aws_identity_and_access_aws_temporary_access_control_session_tagging_aws_md', 'fc_security_aws_identity_and_access_aws_temporary_access_control_session_tagging_aws_md', '**Session Tagging Aws**

Session tagging allows dynamic injection of attributes into temporary credentials, enabling fine-grained, context-aware access control without modifying IAM identities or long-term tags. Tags can be passed via AWS CLI, AWS API, or through SAML/OIDC federation attributes. Transitive tags propagate through role chaining, maintaining ABAC context across multiple sessions.', '**Best Practices:**
• Limit allowed session tags in trust policies using `aws:TagKeys` and `aws:RequestTag/*`.
• Pass only necessary attributes to reduce exposure.
• Audit session tags in CloudTrail for compliance.

**Key Insight:**
- Session tags enable dynamic ABAC without changing IAM identity configuration.
  - Transitive tags preserve context across role chains.
  - Trust policy restrictions are critical for security.

**Use Case:**
- "**Workforce ABAC** – Pass department or project attributes from IdP to AWS for access control."
  - "**Temporary Attribute Injection** – Add context-specific tags for a short-lived task."
  - "**Role Chaining with Context** – Maintain attributes across multiple assumed roles."

**Results:**
- Flexible, context-aware access control for temporary sessions.
  - Consistent ABAC enforcement across federated and assumed roles.
  - Reduced need for static IAM identity changes.

**AWS Services:**
- "**Session Tags** – Tags passed at session creation, available as `aws:PrincipalTag/*`."
• "**Transitive Tags** – Session tags marked to persist across role chaining."
• "**STS Operations** – `AssumeRole`, `AssumeRoleWithSAML`, `AssumeRoleWithWebIdentity`, `GetFederationToken`."
• "**Trust Policy Conditions** – Restrict which tags can be passed using `aws:RequestTag/*` and `aws:TagKeys`."
• "**Federation Mapping** – Map IdP attributes (SAML assertions, OIDC claims) to session tags."
• "**CloudTrail Visibility** – Session tags appear in CloudTrail events for auditing."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.870381', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('70f61538-943d-4bf7-89cd-f1a5133701c2', 'fc_resources_security_aws_identity_and_access_access_control_principles_md', 'fc_resources_security_aws_identity_and_access_access_control_principles_md', '**Access Control Principles**

summary:: Access control principles are the bedrock of a secure system. They are the fundamental doctrines that govern who can do what, when, and from where. Think of them as the constitution for your digital world, with principles like least privilege, separation of duties, and defense in depth as its core amendments. In AWS, these principles are brought to life through IAM, STS, and a rich set of policy conditions and monitoring tools.', 'summary:: Access control principles are the bedrock of a secure system. They are the fundamental doctrines that govern who can do what, when, and from where. Think of them as the constitution for your digital world, with principles like least privilege, separation of duties, and defense in depth as its core amendments. In AWS, these principles are brought to life through IAM, STS, and a rich set of policy conditions and monitoring tools.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.881358', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4cb32c93-544a-4e87-a0e0-28ace16c571f', 'fc_resources_security_aws_identity_and_access_iam_best_practices_aws_md', 'fc_resources_security_aws_identity_and_access_iam_best_practices_aws_md', '**IAM Best Practices AWS**

summary:: Mastering AWS IAM is not just about security, it''s about survival. The core principle is simple: eliminate long-term static credentials. For humans, this means federating with an external identity provider and using temporary credentials. For your applications and services, it means using IAM roles with temporary credentials. MFA, permission boundaries, and continuous auditing are your weapons in this fight.', 'summary:: Mastering AWS IAM is not just about security, it''s about survival. The core principle is simple: eliminate long-term static credentials. For humans, this means federating with an external identity provider and using temporary credentials. For your applications and services, it means using IAM roles with temporary credentials. MFA, permission boundaries, and continuous auditing are your weapons in this fight.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.892286', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('9a61e1bd-47e8-4d4c-b508-6d3fcd07d5eb', 'fc_security_aws_identity_and_access_iam_policies_aws_abac_in_aws_iam_md', 'fc_security_aws_identity_and_access_iam_policies_aws_abac_in_aws_iam_md', '**Abac In Aws Iam**

ABAC in AWS IAM allows you to define a single policy or a small set of policies that apply broadly, with access decisions made at request time by comparing principal attributes (tags) to resource attributes (tags). This approach reduces policy sprawl, supports multi-team and multi-project environments, and integrates with AWS services that support tagging. Attributes can be defined directly in AWS or passed from an external IdP via federation (SAML/OIDC) and session tags.', '**Best Practices:**
• Establish and enforce a global tagging standard.
• Use automation to apply and validate tags at resource creation.
• Combine ABAC with RBAC for layered security.
• Pass attributes from IdP to AWS via federation for workforce ABAC.

**Key Insight:**
- ABAC reduces policy sprawl by enabling reusable, tag-driven policies.
  - Tag governance is critical; inconsistent tags break ABAC logic.
  - Session tags extend ABAC to federated and temporary credentials.

**Use Case:**
- "**Project-Based Isolation** – Developers can only manage resources tagged with their project name."
  - "**Environment Segregation** – Separate access for `Env=Dev` vs. `Env=Prod` resources."
  - "**Cost Center Control** – Finance team can view only resources tagged with their cost center."

**Results:**
- Scalable, maintainable access control aligned with organizational structure.
  - Reduced need for policy updates when adding resources or identities.
  - Improved alignment between security and operational tagging practices.

**AWS Services:**
- "**Principal Tags** – Tags assigned to IAM users or roles, e.g., `Project=Alpha`."
• "**Resource Tags** – Tags assigned to AWS resources, e.g., `Project=Alpha`."
• "**Condition Keys** – Keys like `aws:PrincipalTag/` and `aws:ResourceTag/` used in IAM policy conditions."
• "**Session Tags** – Tags passed during role assumption or federation for temporary ABAC."
• "**Tagging Enforcement** – Mechanisms (SCPs, AWS Config rules, IaC hooks) to ensure consistent tagging."
• "**Policy Structure** – IAM policy statements using `Condition` to compare attributes."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.903675', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('8e554703-21d9-4f89-8423-1cdda41524f0', 'fc_security_aws_identity_and_access_iam_policies_aws_global_condition_keys_aws_md', 'fc_security_aws_identity_and_access_iam_policies_aws_global_condition_keys_aws_md', '**Global Condition Keys Aws**

Global condition keys apply to multiple AWS services and are evaluated in the `Condition` element of a policy. They allow policy authors to enforce organization-wide controls without service-specific syntax. While they are available across AWS, some keys are only populated in certain request contexts. Using `IfExists` operators can prevent unintended denies when a key is absent. Common use cases include enforcing MFA, restricting access by IP or VPC, limiting actions to specific AWS Organizations, and implementing ABAC.', '**Best Practices:**
• Validate key availability for targeted API actions.
• Use `ForAllValues` or `ForAnyValue` for multi-valued keys.
• Combine with service-specific keys for precision.

**Key Insight:**
- Global condition keys provide reusable, cross-service access controls.
  - Not all keys are present in every request; plan for absence.
  - Combining multiple keys strengthens defense-in-depth.

**Use Case:**
- "**Enforce MFA** – Require MFA for sensitive API calls."
  - "**Restrict by Organization** – Allow access only to principals in your AWS Organization."
  - "**Network Perimeter Control** – Limit access to requests from specific IP ranges or VPCs."
  - "**ABAC Enforcement** – Match principal and resource tags for dynamic access control."

**Results:**
- Consistent enforcement of organization-wide access rules.
  - Reduced policy duplication across services.
  - Easier governance in multi-account environments.

**AWS Services:**
- "**aws:PrincipalArn** – ARN of the principal making the request."
• "**aws:PrincipalOrgID** – AWS Organization ID of the principal."
• "**aws:SourceIp** – IP address from which the request originated."
• "**aws:SourceVpc** / **aws:SourceVpce** – VPC or VPC endpoint from which the request originated."
• "**aws:RequestedRegion** – AWS Region targeted by the request."
• "**aws:MultiFactorAuthPresent** – Boolean indicating if MFA was used."
• "**aws:MultiFactorAuthAge** – Time since MFA was last used."
• "**aws:ResourceTag/tag-key** – Tag on the resource."
• "**aws:PrincipalTag/tag-key** – Tag on the principal."
• "**aws:RequestTag/tag-key** – Tag being passed in the request."
• "**aws:TagKeys** – Keys of tags being modified in the request."
• "**aws:SourceAccount** – AWS account ID making the request."
• "**aws:SourceArn** – ARN of the resource making the request (used for cross-service access)."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.915432', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('05851738-fd8f-4d23-ae5f-30461c7f1936', 'fc_security_aws_identity_and_access_iam_policies_aws_iam_access_analyzer_aws_md', 'fc_security_aws_identity_and_access_iam_policies_aws_iam_access_analyzer_aws_md', '**Iam Access Analyzer Aws**

IAM Access Analyzer supports external access analyzers (detecting resources shared outside your account), internal access analyzers (detecting unintended internal access), and unused access analyzers (identifying unused permissions). It can also validate IAM policies against AWS best practices and your own security standards, and generate policies based on actual access activity from CloudTrail logs. Findings are presented in a centralized dashboard, enabling security teams to review, approve, or remediate access configurations before deployment.', '**Best Practices:**
• Enable organization-wide analyzers for maximum visibility.
• Regularly review and act on findings.
• Integrate custom policy checks into CI/CD pipelines.
• Use policy generation to replace over-permissive policies.

**Key Insight:**
- IAM Access Analyzer is a proactive tool for preventing unintended access.
  - Automated reasoning provides high assurance in access analysis.
  - Policy generation accelerates least privilege adoption.

**Use Case:**
- "**Data Perimeter Enforcement** – Detect and remediate unintended public or cross-account access."
  - "**Least Privilege Implementation** – Refine permissions based on actual usage."
  - "**Pre-Deployment Policy Validation** – Integrate checks into CI/CD to prevent insecure policies from being deployed."
  - "**Compliance Auditing** – Provide evidence of access reviews for regulatory requirements."

**Results:**
- Reduced risk of unintended data exposure.
  - Faster remediation of insecure access configurations.
  - Improved compliance posture.

**AWS Services:**
- "**External Access Analyzer** – Detects resources shared with external AWS accounts, anonymous users, or federated identities."
• "**Internal Access Analyzer** – Identifies unintended access within your organization."
• "**Unused Access Analyzer** – Flags unused permissions, roles, access keys, or passwords."
• "**Policy Validation** – Checks IAM policies for syntax errors, best practice violations, and compliance with custom rules."
• "**Custom Policy Checks** – Validates policies against your defined security standards in CI/CD pipelines."
• "**Policy Generation** – Creates least-privilege policies based on CloudTrail access activity."
• "**Findings Dashboard** – Visual summary of public, cross-account, and internal access findings."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.927553', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('2f79c2f6-df19-4e2b-88cf-a55d8b6f3d0d', 'fc_security_aws_identity_and_access_iam_policies_aws_iam_condition_keys_aws_md', 'fc_security_aws_identity_and_access_iam_policies_aws_iam_condition_keys_aws_md', '**Iam Condition Keys Aws**

Condition keys in AWS IAM enable dynamic policy enforcement by evaluating attributes at request time. They can be global condition keys (prefixed with `aws:` and usable across most services) o**service-specific condition ke** (prefixed with the service name, e.g., `s3:`). By combining condition keys with operators, you can enforce rules such as requiring MFA, restricting access by IP, limiting actions to specific tags, or controlling access by time of day.', '**Best Practices:**
• Validate condition key availability for the API actions you target.
• Use `ForAllValues` or `ForAnyValue` set operators for multi-valued keys.
• Combine multiple conditions for layered security.

**Key Insight:**
- Condition keys enable context-aware, fine-grained access control.
  - Global keys provide broad applicability; service-specific keys offer precision.
  - Tag-based keys are essential for ABAC implementations.

**Use Case:**
- "**Enforce MFA** – Require MFA for sensitive actions using `Bool: aws:MultiFactorAuthPresent`."
  - "**Restrict by IP** – Allow access only from corporate IP ranges using `IpAddress: aws:SourceIp`."
  - "**Tag-Based Access Control** – Match principal and resource tags for ABAC."
  - "**Region Restriction** – Deny actions outside approved regions using `StringEquals: aws:RequestedRegion`."

**Results:**
- Policies that adapt to request context without frequent updates.
  - Reduced risk of unauthorized access.
  - Easier scaling of access control in dynamic environments.

**AWS Services:**
- "**Global Condition Keys** – Keys starting with `aws:` that apply to most AWS services (e.g., `aws:SourceIp`, `aws:RequestedRegion`)."
• "**Service-Specific Condition Keys** – Keys unique to a service (e.g., `s3:prefix`, `ec2:InstanceType`)."
• "**Principal Tag Keys** – `aws:PrincipalTag/` for ABAC."
• "**Resource Tag Keys** – `aws:ResourceTag/` for ABAC."
• "**Request Tag Keys** – `aws:RequestTag/` and `aws:TagKeys` for controlling tagging operations."
• "**MFA Keys** – `aws:MultiFactorAuthPresent`, `aws:MultiFactorAuthAge`."
• "**Org Keys** – `aws:PrincipalOrgID` to restrict access to your AWS Organization."
• "**Network Keys** – `aws:SourceVpc`, `aws:SourceVpce`, `aws:SourceIp`."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.93913', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('5f2d0b37-e318-4e17-8bb6-414b100f207b', 'fc_resources_containers_eks_operations_amazon_eks_anywhere_md', 'fc_resources_containers_eks_operations_amazon_eks_anywhere_md', '**Amazon Eks Anywhere**

summary:: Amazon EKS Anywhere brings the power of Kubernetes to your own infrastructure, enabling consistent cluster operations across cloud and on-prem environments. It empowers teams constrained by latency, regulation, or hardware to deploy modern workloads with GitOps, curated packages, and native AWS integrations. Think of it as Kubernetes with a passport—ready to operate wherever your compliance or edge needs demand. Have you ever needed cloud-native tooling without the cloud?', 'summary:: Amazon EKS Anywhere brings the power of Kubernetes to your own infrastructure, enabling consistent cluster operations across cloud and on-prem environments. It empowers teams constrained by latency, regulation, or hardware to deploy modern workloads with GitOps, curated packages, and native AWS integrations. Think of it as Kubernetes with a passport—ready to operate wherever your compliance or edge needs demand. Have you ever needed cloud-native tooling without the cloud?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.892791', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('89758c79-85e9-4b9e-9316-a6d6a54eeb7f', 'fc_security_aws_identity_and_access_iam_policies_aws_iam_policies_aws_md', 'fc_security_aws_identity_and_access_iam_policies_aws_iam_policies_aws_md', '**Iam Policies Aws**

IAM policies are the mechanism by which AWS controls access to resources. They can be identity-based (attached to users, groups, or roles) or resource-based (attached directly to resources like S3 buckets or IAM roles). AWS also supports permissions boundaries, service control policies (SCPs) via AWS Organizations, access control lists (ACLs), and session policies. Policies are written in JSON and consist of statements that include `Effect`, `Action`, `Resource`, and optional `Condition` elements.', '**Best Practices:**
• Follow least privilege principles in all policies.
• Prefer AWS managed policies for common use cases.

**Key Insight:**
- Policies are the foundation of AWS access control.
  - Combining multiple policy types enables fine-grained governance.
  - Conditions and variables make policies context-aware.

**Use Case:**
- "**Least Privilege Enforcement** – Grant only the permissions required for a task."
  - "**Cross-Account Access** – Use resource-based policies to allow access from other AWS accounts."
  - "**Temporary Session Restrictions** – Apply session policies to limit temporary credentials."
  - "**Organization-Wide Governance** – Use SCPs to enforce compliance across multiple accounts."

**AWS Services:**
- "**Identity-Based Policies** – Managed or inline policies attached to IAM identities."
• "**Resource-Based Policies** – Policies attached directly to resources, granting permissions to specified principals."
• "**Permissions Boundaries** – Managed policies that set the maximum permissions an identity-based policy can grant."
• "**Service Control Policies (SCPs)** – Organization-level policies that limit permissions across accounts."
• "**Access Control Lists (ACLs)** – Legacy mechanism for controlling access to certain AWS resources."
• "**Session Policies** – Policies passed when creating temporary credentials to further restrict permissions."
• "**Policy Variables** – Dynamic placeholders like `${aws:username}` for contextual access control."
• "**Condition Keys** – Keys used in `Condition` elements to enforce context-based rules."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.949191', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6a33ce68-e7c9-4095-901d-6710ef3cdc5e', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_certificate_management_aws_certificate_manager_md', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_certificate_management_aws_certificate_manager_md', '**Aws Certificate Manager**

AWS Certificate Manager simplifies the process of obtaining and managing SSL/TLS certificates by handling validation, issuance, deployment, and renewal. It supports both public certificates from Amazon’s CA and private certificates from ACM Private CA, enabling secure HTTPS endpoints and mutual TLS authentication without manual certificate lifecycle management.', '**Best Practices:**
• Use DNS validation for automation and scalability.
• Monitor certificate status in ACM to avoid service disruption.
• Use ACM Private CA for internal PKI needs.

**Key Insight:**
- ACM removes the operational burden of certificate lifecycle management.
  - DNS validation enables fully automated issuance and renewal.
  - Integration with AWS services streamlines secure endpoint deployment.

**Use Case:**
- "**Secure Web Applications** – Deploy HTTPS for CloudFront distributions and ALBs."
  - "**Internal Service Authentication** – Use private certificates for service-to-service encryption."
  - "**IoT Device Authentication** – Issue device certificates for mutual TLS."

**Results:**
- Secure, encrypted communication for AWS-hosted services.
  - Reduced operational overhead for certificate management.
  - Improved compliance with encryption requirements.

**AWS Services:**
- "**Public Certificates** – Issued by Amazon Trust Services for internet-facing endpoints."
• "**Private Certificates** – Issued by ACM Private CA for internal services."
• "**Validation Methods** – DNS validation (recommended) or email validation."
• "**Automatic Renewal** – ACM renews certificates before expiration."
• "**Integration** – Works with CloudFront, ELB, API Gateway, and custom domains."
• "**Mutual TLS** – Supports client certificate authentication."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.28867', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4526b6e8-4b15-480a-a6b6-deb80ef9b36b', 'fc_security_aws_identity_and_access_iam_policies_aws_iam_policy_evaluation_logic_aws_md', 'fc_security_aws_identity_and_access_iam_policies_aws_iam_policy_evaluation_logic_aws_md', '**Iam Policy Evaluation Logic Aws**

AWS evaluates IAM policies in a specific order. By default, all requests are implicitly denied. An explicit allow in any applicable policy can override the default deny, but an explicit deny in any policy type overrides all allows. The effective permissions are the result of combining identity-based and resource-based policies (union), then intersecting with permission boundaries, SCPs, and session policies. This layered evaluation ensures that multiple governance controls can coexist.', '**Best Practices:**
• Use IAM Policy Simulator to test scenarios before deployment.
• Document all governance layers affecting critical resources.
• Apply explicit denies for high-risk actions.

**Key Insight:**
- Explicit deny always wins, regardless of other allows.
  - Effective permissions are the intersection of all applicable policy types.
  - Understanding evaluation order is key to resolving access issues.

**Use Case:**
- "**Troubleshooting Access Denials** – Identify whether a deny is from SCP, permission boundary, or policy."
  - "**Designing Governance Layers** – Combine SCPs, boundaries, and policies for multi-level control."
  - "**Security Auditing** – Verify that explicit denies are in place for critical operations."

**Results:**
- Predictable, auditable access decisions.
  - Reduced time to troubleshoot access issues.
  - Stronger enforcement of least privilege.

**AWS Services:**
- "**Default Deny** – All requests start as denied until explicitly allowed."
• "**Explicit Allow** – Grants permission if no explicit deny exists."
• "**Explicit Deny** – Overrides any allows."
• "**Identity-Based Policies** – Attached to IAM users, groups, or roles."
• "**Resource-Based Policies** – Attached directly to AWS resources."
• "**Permission Boundaries** – Limit the maximum permissions an identity can have."
• "**Service Control Policies (SCPs)** – Organization-level limits applied via AWS Organizations."
• "**Session Policies** – Additional restrictions applied to temporary credentials."
• "**Policy Variables and Condition Keys** – Contextual controls for fine-grained access."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.961126', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('7c0bd62a-c233-4bbb-9dcd-278f7e2ee4db', 'fc_security_aws_security_aws_cloud_security_principle_aws_access_governance_md', 'fc_security_aws_security_aws_cloud_security_principle_aws_access_governance_md', '**Aws Access Governance**

AWS Access Governance is the strategic framework for defining, enforcing, and auditing access policies across AWS environments. It integrates identity management, permission boundaries, guardrails, and continuous monitoring to ensure that access rights are appropriate, traceable, and compliant. It leverages AWS Organizations, IAM Access Analyzer, Service Control Policies (SCPs), and automated remediation to maintain security posture.', '**Best Practices:**
• Apply SCPs at the OU level for consistent enforcement.
• Regularly review IAM policies for unused permissions.
• Use permission boundaries for delegated administration.
• Automate detection and remediation of violations.

**Key Insight:**
- Centralized governance reduces risk in multi-account environments.
  - SCPs enforce organization-wide access boundaries.
  - Continuous review prevents privilege creep.
  - Automated remediation accelerates compliance enforcement.
  - Access governance is both a security and compliance function.

**Use Case:**
- Applying SCPs to restrict creation of internet-facing resources across all AWS accounts.
  - Using IAM Access Analyzer to detect and remediate public S3 buckets.

**AWS Services:**
- AWS Organizations – Centralized account management and policy enforcement.
• Service Control Policies – Organization-wide permission boundaries.
• IAM Access Analyzer – Detects unintended resource sharing.
• Permission Boundaries – Limits maximum permissions for IAM entities.
• CloudTrail – Audits access changes and usage.
• Config Rules – Validates compliance with access policies.
• Automated Remediation – Lambda or SSM automation to fix violations.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.972425', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d48a5bdc-cc84-4d17-bc6d-f957fccd531f', 'fc_resources_containers_eks_operations_control_vs_data_md', 'fc_resources_containers_eks_operations_control_vs_data_md', '**Control vs data**

A Kubernetes cluster is like a well-run company. You have the management team (the control plane) and the employees who do the actual work (the data plane). The management team decides what needs to be done, who does it, and monitors the state of the business. The employees execute the tasks. Understanding this fundamental separation between the cluster''s brain and its muscle is the key to mastering Kubernetes architecture and operations.', '**Best Practices:**
• Use namespaces to create virtual clusters within your physical cluster for different teams, projects, or environments. Combine them with resource quotas to limit the amount of CPU and memory a namespace can consume.
• Apply labels to your pods and other resources to identify them for specific purposes (e.g., `app=my-app`, `env=production`). Label selectors are then used to apply policies or group resources.

**Key Insight:**
The separation of the control plane and data plane is a core principle of Kubernetes that enables flexibility and modularity.

**Use Case:**
An operations team is managing a growing EKS cluster and needs to make decisions about how to provision and manage their worker nodes. They have some workloads that require custom AMIs and specific kernel parameters, while other, more standard applications just need a place to run. They also want to explore serverless options for spiky workloads. The goal is to choose the right data plane option for each use case.

**Results:**
The operations team is able to support a wide variety of application requirements by mixing and matching different data plane options within the same EKS cluster.

**AWS Services:**
- "Control Plane - In EKS, this is the AWS-managed component that runs the core Kubernetes software (API server, scheduler, etc.) and maintains the desired state of the cluster in `etcd`."
• "Data Plane - The set of worker nodes (EC2 instances or Fargate) that run your application pods. You are responsible for managing the data plane, but E.g., with varying degrees of automation."
• "Self-Managed Node Groups - You have full control and responsibility for the lifecycle of the worker nodes. You create and manage the Auto Scaling Groups and AMIs."
• "EKS Managed Node Groups - EKS automates the provisioning and lifecycle management of nodes, including version upgrades and graceful termination."
• "AWS Fargate - A serverless compute engine that allows you to run pods without managing any ', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.90429', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('a3f2905e-68c8-4ed5-9ff3-a117afcc10ff', 'fc_security_aws_security_aws_cloud_security_principle_aws_cloud_security_principle_md', 'fc_security_aws_security_aws_cloud_security_principle_aws_cloud_security_principle_md', '**Aws Cloud Security Principle**

AWS cloud security principles combine physical, infrastructure, and data protection with identity governance, monitoring, and automation. The approach enforces least privilege, enables traceability, applies security at all layers, and integrates encryption for data in transit and at rest. It leverages AWS-native services for compliance, incident response, and DDoS mitigation.', '**Best Practices:**
• Enforce least privilege with IAM Access Analyzer.
• Store logs in a separate, secured account.
• Automate compliance checks with AWS Config rules.
• Rotate keys and credentials regularly.
• Test incident response workflows quarterly.

**Key Insight:**
- Security must be embedded at every architectural layer.
  - Least privilege and strong identity controls reduce attack surface.
  - Continuous monitoring and auditing enable rapid detection and response.
  - Encryption safeguards data confidentiality and integrity.
  - Automation scales security practices efficiently.

**Use Case:**
- Designing a multi-account AWS environment with centralized logging, IAM guardrails, and automated compliance checks to meet ISO 27001 requirements.
  - Implementing encryption and DDoS protection for a global e-commerce platform to ensure uptime and protect customer data.

**AWS Services:**
- Physical security layers – perimeter, infrastructure, and data destruction controls.
• IAM Identity Center – centralized SSO with SAML and Active Directory integration.
• AWS Config – compliance monitoring and configuration auditing.
• AWS CloudTrail – API activity logging and traceability.
• AWS KMS and CloudHSM – key management for encryption.
• AWS WAF and Shield – web application and DDoS protection.
• Route 53 and CloudFront – resilient traffic routing and CDN.
• AWS Step Functions – automated incident response workflows.
• EBS Snapshots – forensic data capture.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.982673', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('b2fe6e87-eb07-4a97-822c-63d022368f6e', 'fc_security_aws_security_aws_cloud_security_principle_aws_compliance_automation_md', 'fc_security_aws_security_aws_cloud_security_principle_aws_compliance_automation_md', '**Aws Compliance Automation**

AWS Compliance Automation uses AWS-native services and integrations to detect, report, and remediate compliance violations in real time. It leverages AWS Config, Security Hub, CloudTrail, and Lambda automation to enforce policies, maintain evidence, and align with frameworks like ISO 27001, PCI-DSS, and HIPAA. The approach integrates with governance models to ensure traceability and accountability.', '**Best Practices:**
• Use AWS Organizations to apply compliance policies globally.
• Test remediation scripts in non-production before deployment.
• Integrate compliance alerts with incident management systems.
• Regularly update Config rules to match evolving standards.

**Key Insight:**
- Automation reduces compliance drift and audit preparation time.
  - Continuous monitoring ensures early detection of violations.
  - Automated remediation enforces policies consistently.
  - Evidence collection must be secure and immutable.
  - Compliance automation complements, not replaces, human oversight.

**Use Case:**
- Enforcing encryption on all S3 buckets using AWS Config rules with automated remediation via Lambda.
  - Aggregating compliance findings from multiple accounts into Security Hub for centralized reporting.

**AWS Services:**
- AWS Config – Monitors resource configurations against compliance rules.
• AWS Security Hub – Aggregates and prioritizes security and compliance findings.
• AWS CloudTrail – Provides audit logs for compliance evidence.
• AWS Lambda – Executes automated remediation actions.
• AWS Organizations – Applies compliance policies across accounts.
• AWS Audit Manager – Maps controls to compliance frameworks and generates reports.
• SNS Notifications – Alerts stakeholders of compliance events.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:53.99539', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c56be4dc-80a6-44ba-9ac0-9a960a4c81d8', 'fc_security_aws_security_aws_cloud_security_principle_aws_identity_management_md', 'fc_security_aws_security_aws_cloud_security_principle_aws_identity_management_md', '**Aws Identity Management**

AWS Identity Management encompasses services and practices for managing user identities, roles, and permissions. It includes centralized SSO, integration with corporate directories, enforcement of least privilege, and use of temporary credentials. It leverages AWS IAM, IAM Identity Center, AWS Directory Service, and related tools to secure access and maintain traceability.', '**Best Practices:**
• Use temporary credentials via STS instead of long-term keys.
• Regularly review and remove unused IAM entities.
• Apply conditions in IAM policies for context-aware access.
• Separate duties across roles to prevent privilege escalation.

**Key Insight:**
- Centralized identity reduces complexity and improves security oversight.
  - Temporary credentials limit exposure from compromised keys.
  - MFA is critical for privileged accounts.
  - Policy analysis tools help enforce least privilege.
  - Federation enables seamless integration with enterprise identity systems.

**Use Case:**
- Implementing IAM Identity Center with SAML integration to provide SSO for AWS accounts and business applications.
  - Using IAM Access Analyzer to detect and remediate overly permissive policies.

**AWS Services:**
- IAM Identity Center – SSO for AWS and business apps with SAML and AD integration.
• AWS Directory Service – Managed Microsoft AD for federated access.
• IAM Roles and Policies – Define permissions and trust relationships.
• MFA – Multi-factor authentication for enhanced security.
• IAM Access Analyzer – Detects public and cross-account access.
• AWS STS – Issues temporary security credentials.
• AWS Secrets Manager – Stores and rotates sensitive credentials.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.006808', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('810360dc-1525-41de-a360-04b2dc761e22', 'fc_security_aws_security_aws_cloud_security_principle_audit_readiness_md', 'fc_security_aws_security_aws_cloud_security_principle_audit_readiness_md', '**Audit Readiness**

Audit Readiness is the proactive alignment of processes, documentation, and evidence to meet audit requirements without last-minute preparation. In AWS, it involves continuous compliance monitoring, secure evidence management, and clear mapping of controls to frameworks. It integrates automation, governance, and training to ensure that all stakeholders can respond effectively to auditor requests.', '**Best Practices:**
• Maintain a living compliance dashboard accessible to key stakeholders.
• Automate evidence collection and tagging.
• Conduct internal mock audits to identify gaps.
• Keep control mappings updated with AWS service changes.

**Key Insight:**
- Being audit-ready is a continuous operational state, not a one-time event.
  - Clear mapping of controls to frameworks accelerates audit response.
  - Immutable, well-organized evidence is critical for credibility.
  - Automation reduces manual effort and human error in audit preparation.
  - Training ensures staff can respond accurately to auditor inquiries.

**Use Case:**
- Preparing for a PCI-DSS audit by maintaining continuous encryption compliance and evidence storage.
  - Passing a surprise ISO 27001 surveillance audit with no non-conformities due to ongoing readiness practices.

**AWS Services:**
- Compliance Baseline – Defined set of controls and configurations.
• Evidence Repository – Centralized, immutable storage for audit artifacts.
• Control Mapping – Linking AWS services and configurations to compliance frameworks.
• Compliance Dashboard – Real-time view of compliance status.
• Audit Response Playbook – Step-by-step guide for handling auditor requests.
• Stakeholder Training – Ensures consistent and accurate responses.
• Automation Scripts – Enforce and verify compliance continuously.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.017284', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('98478127-c8fe-466a-bd15-3a7dc7e9098f', 'fc_security_aws_security_aws_cloud_security_principle_audit_trail_optimization_md', 'fc_security_aws_security_aws_cloud_security_principle_audit_trail_optimization_md', '**Audit Trail Optimization**

Audit Trail Optimization is the process of designing, configuring, and maintaining AWS logging systems to maximize the value of recorded events for compliance, security, and operational analysis. It balances detail with efficiency, ensuring logs are comprehensive, structured, and stored securely for the required retention period. It leverages AWS CloudTrail, Config, VPC Flow Logs, and service-specific logs, combined with aggregation, indexing, and alerting mechanisms.', '**Best Practices:**
• Enable CloudTrail for all accounts and regions.
• Store logs in immutable, encrypted storage.
• Regularly review logging configurations for coverage gaps.
• Integrate logs with SIEM for advanced analytics.
• Apply retention policies aligned with compliance needs.

**Key Insight:**
- Well-structured audit trails accelerate investigations and audits.
  - Over-logging can create noise and increase storage costs.
  - Centralized log aggregation improves searchability and correlation.
  - Immutable storage ensures log integrity.
  - Audit trail design must align with compliance and operational needs.

**Use Case:**
- Configuring CloudTrail to log all management and data events across all AWS accounts and regions, storing them in an immutable S3 bucket.
  - Aggregating VPC Flow Logs, ELB access logs, and application logs into a centralized analytics platform for security monitoring.

**AWS Services:**
- AWS CloudTrail – Captures API calls and account activity.
• AWS Config – Records configuration changes for compliance tracking.
• VPC Flow Logs – Captures IP traffic metadata for network analysis.
• ELB Access Logs – Records requests to load balancers.
• S3 Server Access Logs – Tracks requests to S3 buckets.
• CloudWatch Logs – Centralized log storage and analysis.
• S3 Object Lock – Ensures log immutability.
• AWS KMS – Encrypts logs at rest.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.028452', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('1403b6b0-4e69-4567-a84f-ee9c686a04ae', 'fc_resources_observability_eventbridge_amazon_eventbridge_event_filtering_strategies_md', 'fc_resources_observability_eventbridge_amazon_eventbridge_event_filtering_strategies_md', '**Amazon Eventbridge Event Filtering Strategies**

context:: EventBridge Event Filtering Strategies define how to design, implement, and optimize event patterns and routing logic to ensure only relevant events reach their intended targets, reducing noise, cost, and processing overhead in event-driven systems.', 'context:: EventBridge Event Filtering Strategies define how to design, implement, and optimize event patterns and routing logic to ensure only relevant events reach their intended targets, reducing noise, cost, and processing overhead in event-driven systems.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.820083', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('079fd46d-b78f-4d34-afa6-f09416a6b4a6', 'fc_security_aws_security_aws_cloud_security_principle_automated_compliance_remediation_md', 'fc_security_aws_security_aws_cloud_security_principle_automated_compliance_remediation_md', '**Automated Compliance Remediation**

Automated Compliance Remediation uses AWS-native services and automation frameworks to detect non-compliant resources and apply corrective actions in real time or near real time. It integrates with monitoring tools like AWS Config, Security Hub, and EventBridge to trigger remediation workflows via Lambda, Systems Manager (SSM), or Step Functions. This approach enforces compliance baselines, maintains audit readiness, and supports continuous security posture management.', '**Best Practices:**
• Start with low-risk, high-impact remediations before expanding scope.
• Use least-privilege IAM roles for automation.
• Maintain version control for remediation scripts.
• Log all remediation actions for audit purposes.
• Test automation in non-production environments first.

**Key Insight:**
- Automation enforces compliance faster than manual processes.
  - Remediation logic must be tested to avoid unintended impacts.
  - Integration with alerts ensures immediate corrective action.
  - Automation reduces operational overhead and human error.
  - Governance policies must define when automation is appropriate.

**Use Case:**
- Automatically enabling encryption on S3 buckets when AWS Config detects they are unencrypted.
  - Removing public access from security groups that allow 0.0.0.0/0 on sensitive ports.

**AWS Services:**
- AWS Config Rules – Detect non-compliance and trigger remediation.
• AWS Security Hub – Aggregates findings and initiates remediation workflows.
• Amazon EventBridge – Routes compliance events to automation targets.
• AWS Lambda – Executes remediation scripts.
• AWS Systems Manager Automation – Runs predefined remediation documents (SSM Documents).
• AWS Step Functions – Orchestrates multi-step remediation processes.
• IAM Roles – Provide least-privilege permissions for remediation actions.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.0383', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('f292069f-52f0-4601-bcdd-67a4dae4011b', 'fc_security_aws_security_aws_cloud_security_principle_automated_governance_deployment_md', 'fc_security_aws_security_aws_cloud_security_principle_automated_governance_deployment_md', '**Automated Governance Deployment**

Automated Governance Deployment uses Infrastructure as Code (IaC), AWS Organizations, Service Control Policies (SCPs), AWS Config rules, and automation pipelines to provision and enforce governance controls. It integrates with CI/CD workflows to ensure governance is applied during environment creation and updated automatically when policies change. This approach reduces configuration drift, accelerates onboarding, and maintains compliance alignment.', '**Best Practices:**
• Store governance code in version control with peer reviews.
• Test governance deployments in non-production environments.
• Use StackSets or Terraform for multi-account, multi-region rollouts.
• Integrate drift detection into governance pipelines.
• Align governance code with compliance frameworks.

**Key Insight:**
- Automation ensures governance is applied uniformly across all accounts.
  - IaC enables repeatable, version-controlled governance deployments.
  - Integration with CI/CD ensures governance is part of the provisioning process.
  - Automated updates reduce lag between policy changes and enforcement.
  - Governance deployment must be validated to avoid misconfigurations.

**Use Case:**
- Deploying AWS Config rules and SCPs to all accounts in an AWS Organization via Terraform.
  - Using CloudFormation StackSets to roll out security baselines across multiple regions.

**AWS Services:**
- AWS Organizations – Centralized account and policy management.
• Service Control Policies – Enforce organization-wide permission boundaries.
• AWS Config Rules – Continuous compliance checks.
• CloudFormation StackSets – Deploy governance resources across accounts/regions.
• Terraform Modules – Codify governance deployments.
• CI/CD Pipelines – Automate governance provisioning and updates.
• Drift Detection – Identify deviations from deployed governance controls.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.050669', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d24ae7da-ec34-4db0-8972-ba6113c3d257', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_amazon_detective_md', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_amazon_detective_md', '**Amazon Detective**

Amazon Detective ingests data from sources such as AWS CloudTrail, Amazon VPC Flow Logs, and Amazon GuardDuty findings. It organizes this data into a behavior graph that maps relationships and interactions between AWS resources, accounts, and IP addresses over time. Investigators can explore this graph to understand the scope, impact, and sequence of events in a security incident. Detective integrates with AWS Security Hub to provide context for findings and supports up to one year of historical data for deep-dive analysis.', '**Best Practices:**
• Enable Detective in all accounts that produce GuardDuty findings.
• Train SOC analysts on using the behavior graph effectively.
• Regularly review finding groups for patterns and recurring threats.

**Key Insight:**
- Detective accelerates investigations by providing context-rich visualizations.
  - Grouping related findings reduces noise and focuses analysis.
  - Integration with Security Hub streamlines triage and investigation.

**Use Case:**
- "**Incident Investigation** – Trace the sequence of events leading to a security incident."
  - "**Threat Verification** – Validate or disprove suspicious findings from GuardDuty or other tools."
  - "**Root Cause Analysis** – Identify the origin and propagation path of a compromise."

**Results:**
- Faster, more accurate root cause identification.
  - Reduced investigation time and effort.
  - Improved incident response effectiveness.

**AWS Services:**
- "**Behavior Graph** – A visual representation of entities and their interactions over time."
• "**Data Sources** – CloudTrail logs, VPC Flow Logs, GuardDuty findings."
• "**Finding Groups** – Related findings grouped to represent a single security event."
• "**Entity Profiles** – Detailed timelines and activity summaries for AWS resources, accounts, and IPs."
• "**Visual Investigation Tools** – Interactive charts and relationship maps."
• "**Integration Points** – Security Hub, GuardDuty, partner security products."
• "**Historical Data Retention** – Up to 12 months of event history."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.597557', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e69b223a-3b7f-4454-8b9e-795ae731d8a5', 'fc_security_aws_security_aws_cloud_security_principle_compliance_evidence_management_md', 'fc_security_aws_security_aws_cloud_security_principle_compliance_evidence_management_md', '**Compliance Evidence Management**

Compliance Evidence Management in AWS involves systematically capturing, securing, and organizing logs, reports, and configuration snapshots that prove compliance with defined controls. It uses AWS-native services like CloudTrail, AWS Config, and Audit Manager, combined with immutable storage solutions, to ensure evidence integrity and accessibility for audits.', '**Best Practices:**
• Use immutable storage for all compliance evidence.
• Automate evidence collection and tagging.
• Regularly review evidence against control requirements.
• Secure evidence with encryption and strict IAM policies.

**Key Insight:**
- Evidence must be tamper-proof to be admissible in audits.
  - Centralized evidence storage simplifies retrieval and review.
  - Automation reduces the risk of missing critical evidence.
  - Evidence retention policies must align with regulatory requirements.
  - Evidence management is a continuous process, not just pre-audit.

**Use Case:**
- Storing CloudTrail logs in an S3 bucket with Object Lock enabled to meet PCI-DSS evidence retention requirements.
  - Using AWS Audit Manager to automatically map collected evidence to ISO 27001 controls.

**AWS Services:**
- AWS CloudTrail – Captures API activity logs for traceability.
• AWS Config – Records configuration states for compliance verification.
• AWS Audit Manager – Maps evidence to compliance frameworks.
• S3 Object Lock – Provides immutable storage for logs and reports.
• AWS Organizations – Applies evidence collection policies across accounts.
• SNS Notifications – Alerts compliance teams of new evidence or anomalies.
• AWS Backup – Ensures long-term retention of evidence data.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.062285', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('92dd36ac-48cb-4f88-828c-eceb7899a204', 'fc_security_aws_security_aws_cloud_security_principle_continuous_compliance_monitoring_md', 'fc_security_aws_security_aws_cloud_security_principle_continuous_compliance_monitoring_md', '**Continuous Compliance Monitoring**

Continuous Compliance Monitoring is the ongoing process of tracking AWS resource configurations, activities, and security posture against defined compliance baselines. It uses AWS-native services like Config, Security Hub, and CloudTrail to detect deviations, trigger alerts, and support automated remediation. This approach ensures that compliance is not a periodic event but a constant operational state.', '**Best Practices:**
• Enable monitoring in all AWS regions to avoid blind spots.
• Integrate compliance alerts with incident management systems.
• Regularly review and update compliance baselines.
• Use automation to remediate common violations.

**Key Insight:**
- Real-time monitoring reduces the window of exposure for violations.
  - Centralized dashboards improve oversight across multiple accounts.
  - Automated alerts enable faster incident response.
  - Immutable evidence supports audit readiness.
  - Continuous monitoring complements compliance automation.

**Use Case:**
- Monitoring all AWS accounts for unencrypted EBS volumes and triggering remediation workflows.
  - Aggregating compliance status across regions into a single Security Hub dashboard.

**AWS Services:**
- AWS Config – Tracks configuration changes and evaluates compliance.
• AWS Security Hub – Aggregates and prioritizes compliance findings.
• AWS CloudTrail – Logs API activity for traceability.
• AWS Config Aggregator – Consolidates compliance data across accounts and regions.
• SNS Notifications – Sends alerts to compliance teams.
• AWS Lambda – Executes remediation or notification logic.
• AWS Audit Manager – Maps findings to compliance frameworks.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.074535', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c97afe67-e903-4503-8c61-0cf21516a94a', 'fc_security_aws_security_aws_cloud_security_principle_continuous_policy_validation_md', 'fc_security_aws_security_aws_cloud_security_principle_continuous_policy_validation_md', '**Continuous Policy Validation**

Continuous Policy Validation is the ongoing process of verifying that AWS policies—whether implemented via SCPs, AWS Config rules, or IaC templates—are correctly applied and functioning as intended. It integrates automated checks, drift detection, and remediation workflows into operational pipelines, ensuring that deviations are detected and addressed promptly. This approach maintains alignment between declared governance standards and actual deployed configurations.', '**Best Practices:**
• Validate policies in all AWS regions to avoid blind spots.
• Integrate validation into both pre- and post-deployment stages.
• Regularly update validation rules for new AWS services.
• Combine automated checks with periodic manual reviews.

**Key Insight:**
- Validation must be continuous to catch drift early.
  - Automated checks reduce manual review overhead.
  - Integration with CI/CD prevents non-compliant changes from deployment.
  - Drift detection is essential for long-lived resources.
  - Validation complements, not replaces, enforcement mechanisms.

**Use Case:**
- Running daily AWS Config compliance scans to ensure all IAM roles comply with least privilege policies.
  - Integrating Terraform compliance checks into a CI/CD pipeline to block non-compliant infrastructure changes.

**AWS Services:**
- AWS Config – Evaluates resource configurations against compliance rules.
• Service Control Policies – Enforce organization-wide permissions.
• Infrastructure as Code – Codifies and validates policies during deployment.
• Drift Detection – Identifies changes from intended configurations.
• CI/CD Integration – Runs validation checks before and after deployment.
• AWS Security Hub – Aggregates compliance findings.
• Automated Remediation – Corrects detected violations.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.084857', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('3b996217-f748-414d-af19-7aa0d8635290', 'fc_security_aws_security_aws_cloud_security_principle_evidence_disposal_procedures_md', 'fc_security_aws_security_aws_cloud_security_principle_evidence_disposal_procedures_md', '**Evidence Disposal Procedures**

Evidence Disposal Procedures in AWS involve securely deleting or destroying compliance evidence, such as logs, reports, and configuration snapshots, in a way that prevents recovery. This includes following regulatory standards like NIST 800-88, documenting disposal actions, and ensuring that destruction is authorized and auditable. Proper disposal protects sensitive information and demonstrates adherence to data minimization principles.', '**Best Practices:**
• Automate disposal processes with lifecycle policies.
• Require multi-factor authentication for disposal actions.
• Maintain disposal logs for the same duration as retention policies require.
• Periodically audit disposal processes for compliance.
• Train staff on secure disposal procedures.

**Key Insight:**
- Secure disposal reduces the risk of data breaches from outdated evidence.
  - Disposal must be documented for audit purposes.
  - Regulatory standards dictate acceptable destruction methods.
  - Disposal processes should be automated where possible to reduce human error.
  - Access to disposal actions must be restricted to authorized personnel.

**Use Case:**
- Deleting CloudTrail logs older than 7 years in compliance with PCI-DSS retention requirements.
  - Securely wiping EBS snapshots containing sensitive configuration data after project closure.

**AWS Services:**
- Retention Expiry Check – Identifies evidence eligible for disposal.
• Authorization Workflow – Ensures only approved personnel can initiate disposal.
• Secure Deletion Methods – NIST 800-88 compliant destruction techniques.
• Automation Scripts – Lifecycle policies or Lambda functions for disposal.
• Audit Logging – Records all disposal actions for compliance verification.
• Verification Process – Confirms evidence is irretrievable after disposal.
• Disposal Documentation – Maintains records of what was destroyed, when, and by whom.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.095405', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d766bf65-0ab6-4ccc-87d4-68c8c140d9cc', 'fc_security_aws_security_aws_cloud_security_principle_evidence_retention_strategy_md', 'fc_security_aws_security_aws_cloud_security_principle_evidence_retention_strategy_md', '**Evidence Retention Strategy**

An Evidence Retention Strategy establishes policies, processes, and technical controls for storing compliance evidence such as logs, reports, and configuration snapshots. It ensures evidence is retained for the required duration, stored securely, and disposed of in a compliant manner. The strategy balances regulatory obligations, storage costs, and operational needs while maintaining audit readiness.', '**Best Practices:**
• Align retention periods with the most stringent applicable requirement.
• Use immutable storage for all compliance evidence.
• Automate lifecycle management to reduce errors.
• Regularly review retention policies for relevance.
• Maintain detailed audit logs of evidence access and disposal.

**Key Insight:**
- Retention periods must align with applicable regulations and contracts.
  - Immutable storage prevents tampering and ensures evidence integrity.
  - Automated lifecycle policies reduce manual management overhead.
  - Secure access controls protect sensitive evidence from unauthorized use.
  - Evidence disposal must be documented and compliant.

**Use Case:**
- Retaining CloudTrail logs for 7 years to meet PCI-DSS and SOX requirements.
  - Applying lifecycle policies to archive AWS Config snapshots after 1 year and delete after 7 years.

**AWS Services:**
- Retention Policy – Defines duration and scope of evidence storage.
• Immutable Storage – Prevents alteration or deletion of stored evidence.
• Access Controls – Restrict evidence access to authorized personnel.
• Lifecycle Management – Automates archival and deletion processes.
• Encryption – Protects evidence at rest and in transit.
• Audit Logging – Tracks access and changes to evidence.
• Disposal Procedures – Securely remove evidence after retention period.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.106397', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('2b7f040c-0167-43fd-8cf7-fc249b121335', 'fc_security_aws_security_aws_cloud_security_principle_governance_as_code_md', 'fc_security_aws_security_aws_cloud_security_principle_governance_as_code_md', '**Governance As Code**

Governance as Code embeds organizational policies, compliance rules, and operational standards into version-controlled code. This enables automated deployment, validation, and enforcement of governance controls using tools like AWS CloudFormation, Terraform, AWS Config, and Service Control Policies (SCPs). It integrates with CI/CD pipelines for continuous validation and supports traceability, repeatability, and audit readiness.', '**Best Practices:**
• Store governance code in version control with peer reviews.
• Test governance templates in non-production environments.
• Automate drift detection and remediation.
• Align governance code with compliance frameworks.
• Document governance decisions and rationale.

**Key Insight:**
- Codifying governance ensures consistency and repeatability.
  - Version control enables change tracking and rollback.
  - Integration with CI/CD allows governance checks before deployment.
  - Automated enforcement reduces manual oversight needs.
  - Governance as Code bridges security, compliance, and DevOps practices.

**Use Case:**
- Using Terraform to deploy AWS Organizations SCPs and Config rules across all accounts.
  - Embedding compliance checks into a CI/CD pipeline to block non-compliant infrastructure changes.

**AWS Services:**
- Infrastructure as Code – Templates defining governance controls.
• AWS Organizations – Centralized account and policy management.
• Service Control Policies – Organization-wide permission boundaries.
• AWS Config Rules – Continuous compliance checks.
• CI/CD Integration – Automated validation during deployment.
• Version Control – Tracks governance policy changes.
• Automated Remediation – Corrects violations detected by governance code.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.119189', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('40e1040a-cdf6-4ae2-ac72-d04a8b7c107d', 'fc_resources_cicd_deployment_patterns_deployment_strategies_md', 'fc_resources_cicd_deployment_patterns_deployment_strategies_md', '**Deployment strategies**

summary:: How you introduce a new version of your application to the world is one of the most critical decisions in release engineering. It''s a choice that directly impacts your users'' experience and your ability to recover from failure. Do you roll out the change slowly and cautiously (rolling), create a complete clone of your environment (blue/green), or test the waters with a small group of users first (canary)? Each strategy offers a different trade-off between speed, safety, and cost.', 'summary:: How you introduce a new version of your application to the world is one of the most critical decisions in release engineering. It''s a choice that directly impacts your users'' experience and your ability to recover from failure. Do you roll out the change slowly and cautiously (rolling), create a complete clone of your environment (blue/green), or test the waters with a small group of users first (canary)? Each strategy offers a different trade-off between speed, safety, and cost.', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.81386', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('a1b34375-1444-4cbc-ab54-adf2ae5530e9', 'fc_security_aws_security_aws_cloud_security_principle_immutable_storage_implementation_md', 'fc_security_aws_security_aws_cloud_security_principle_immutable_storage_implementation_md', '**Immutable Storage Implementation**

Immutable Storage Implementation in AWS uses features like S3 Object Lock, Glacier Vault Lock, and Write Once Read Many (WORM) configurations to protect data integrity. It enforces retention periods, prevents unauthorized changes, and provides verifiable proof of immutability for audits and investigations. This approach is critical for compliance frameworks such as PCI-DSS, HIPAA, and SEC Rule 17a-4.', '**Best Practices:**
• Use compliance mode for regulatory requirements.
• Apply legal holds for ongoing investigations.
• Monitor lock-related actions via CloudTrail.
• Combine immutability with encryption for layered security.
• Document and review immutability configurations regularly.

**Key Insight:**
- Immutability ensures evidence integrity and audit credibility.
  - Retention enforcement prevents premature deletion.
  - Immutable storage supports regulatory and legal defensibility.
  - Access controls must complement immutability to prevent misuse.
  - Implementation must be tested to verify enforcement.

**Use Case:**
- Using S3 Object Lock in compliance mode to store CloudTrail logs for 7 years.
  - Applying Glacier Vault Lock to archive compliance evidence with a fixed retention policy.

**AWS Services:**
- S3 Object Lock – Prevents object deletion or modification for a set retention period.
• Glacier Vault Lock – Enforces WORM policies on archived data.
• Retention Modes – Governance mode (privileged users can override) and Compliance mode (no overrides).
• Retention Periods – Duration for which objects remain immutable.
• Legal Holds – Prevent deletion regardless of retention period.
• Access Controls – IAM policies restricting who can place or remove locks.
• Audit Logging – CloudTrail logs for all lock-related actions.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.131015', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('437ebedd-b401-4031-8eb5-7ace26f35bb0', 'fc_security_aws_security_aws_cloud_security_principle_infrastructure_compliance_testing_md', 'fc_security_aws_security_aws_cloud_security_principle_infrastructure_compliance_testing_md', '**Infrastructure Compliance Testing**

Infrastructure Compliance Testing is the process of validating AWS infrastructure against compliance baselines using automated and repeatable tests. It integrates with Infrastructure as Code (IaC) pipelines, AWS-native compliance tools, and third-party scanners to enforce standards. This approach reduces risk, accelerates audits, and ensures that infrastructure changes do not introduce vulnerabilities or compliance violations.', '**Best Practices:**
• Validate infrastructure in both pre- and post-deployment stages.
• Use version-controlled compliance baselines.
• Test compliance automation in non-production environments.
• Regularly update testing rules for new AWS services.
• Integrate compliance results into dashboards for visibility.

**Key Insight:**
- Testing before deployment prevents non-compliant resources from reaching production.
  - Automated compliance tests reduce manual review time.
  - Integration with CI/CD ensures continuous enforcement.
  - Post-deployment testing detects drift and misconfigurations.
  - Compliance testing supports audit readiness.

**Use Case:**
- Running Terraform compliance checks in a CI/CD pipeline to block non-compliant infrastructure changes.
  - Using AWS Config and custom Lambda functions to validate deployed resources against CIS benchmarks.

**AWS Services:**
- AWS Config – Evaluates deployed resources against compliance rules.
• AWS Security Hub – Aggregates compliance findings from multiple sources.
• IaC Testing Tools – Validate templates before deployment (e.g., cfn-lint, tfsec, Checkov).
• CI/CD Integration – Automates compliance checks in build pipelines.
• Custom Lambda Validators – Enforce organization-specific rules.
• Drift Detection – Identifies changes from intended configurations.
• Compliance Baselines – Defined set of rules and standards.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.141625', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('3c89fa4b-dff4-4163-8f24-97a819dde65e', 'fc_security_aws_security_aws_cloud_security_principle_infrastructure_as_code_security_testing_md', 'fc_security_aws_security_aws_cloud_security_principle_infrastructure_as_code_security_testing_md', '**Infrastructure As Code Security Testing**

IaC Security Testing is the practice of scanning, validating, and enforcing security requirements on infrastructure code using automated tools and policy-as-code frameworks. It integrates into CI/CD pipelines to detect misconfigurations early, enforce compliance baselines, and prevent insecure resources from being deployed. This approach complements runtime monitoring and drift detection by ensuring security is built in from the start.', '**Best Practices:**
• Integrate IaC testing into every commit and build.
• Use policy-as-code for scalable enforcement.
• Store IaC and testing rules in version control.
• Regularly update testing tools and rules.
• Combine pre-deployment testing with post-deployment monitoring.

**Key Insight:**
- Early detection of misconfigurations reduces remediation costs.
  - Automated testing enforces consistent security standards.
  - Integration with CI/CD ensures security checks are part of every deployment.
  - Policy-as-code enables scalable, repeatable enforcement.
  - IaC testing complements post-deployment compliance monitoring.

**Use Case:**
- Running tfsec and Checkov scans on Terraform code before merging changes.
  - Using cfn-lint and AWS CloudFormation Guard to validate CloudFormation templates against security baselines.

**AWS Services:**
- Static Analysis Tools – tfsec, Checkov, cfn-lint for pre-deployment scanning.
• Policy-as-Code – OPA, Sentinel, or CloudFormation Guard for rule enforcement.
• CI/CD Integration – Automated security testing in build pipelines.
• Compliance Baselines – Defined security and compliance rules.
• Secrets Detection – Tools to prevent hardcoded credentials in code.
• AWS Config Rules – Post-deployment validation for continuous assurance.
• Version Control – Tracks changes and supports rollback.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.153281', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('470f8a94-0f44-4697-81a9-adf7038400c6', 'fc_security_aws_security_aws_cloud_security_principle_infrastructure_as_code_security_md', 'fc_security_aws_security_aws_cloud_security_principle_infrastructure_as_code_security_md', '**Infrastructure As Code Security**

IaC Security is the practice of embedding security controls, compliance checks, and governance policies directly into infrastructure code and its deployment pipelines. It uses static analysis, policy-as-code frameworks, and AWS-native services to detect and prevent insecure configurations. This approach integrates security into the development lifecycle, enabling secure-by-design infrastructure provisioning.', '**Best Practices:**
• Store IaC in version control with peer reviews.
• Scan IaC templates for security issues before every deployment.
• Use policy-as-code for consistent enforcement.
• Avoid hardcoding secrets in templates; use AWS Secrets Manager.
• Regularly update scanning rules for new AWS services.

**Key Insight:**
- Security must be integrated into IaC from the start, not added later.
  - Automated scanning reduces human error and accelerates reviews.
  - Policy-as-code enforces compliance consistently across environments.
  - IaC security complements runtime monitoring and drift detection.
  - Version control enables traceability and rollback of infrastructure changes.

**Use Case:**
- Using Checkov to scan Terraform templates for CIS AWS compliance before deployment.
  - Embedding AWS Config rule creation into CloudFormation templates to enforce encryption.

**AWS Services:**
- IaC Templates – Infrastructure definitions in Terraform, CloudFormation, or CDK.
• Static Analysis Tools – Scanners like tfsec, Checkov, cfn-lint for pre-deployment checks.
• Policy-as-Code – Frameworks like Open Policy Agent (OPA) or HashiCorp Sentinel.
• AWS Config Rules – Continuous compliance checks post-deployment.
• CI/CD Integration – Automated security validation in pipelines.
• Version Control – Tracks changes and supports rollback.
• Secrets Management – Prevents hardcoding sensitive data in templates.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.163832', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4a187f23-d810-4cbc-840c-59514565c604', 'fc_resources_cicd_deployment_patterns_halting_rollbacks_md', 'fc_resources_cicd_deployment_patterns_halting_rollbacks_md', '**Halting & rollbacks**

In the world of deployments, failure is not just an option; it''s an inevitability. Your success is not defined by avoiding failure, but by how quickly and gracefully you can recover from it. Halting a bad deployment and rolling back to a known good state is your most critical safety net. It''s the emergency brake and the undo button for your release process, and mastering it is what separates the amateurs from the pros.', '**Best Practices:**
• Rehearse your rollback procedure regularly, just as you would a fire drill. This ensures that the process works as expected and that your team is familiar with it before a real incident occurs.
• After a rollback, perform a thorough post-mortem to understand the root cause of the failure. The goal is not to blame, but to improve the testing and validation process so that a similar bug cannot escape to production in the future.

**Key Insight:**
A fast rollback is a feature. Design your deployment process to make rolling back as easy and as fast as possible.

**Use Case:**
A team is using AWS CodeDeploy to perform a blue/green deployment for their ECS service. During a deployment, they discover a critical bug in the new version that was not caught in testing. The new version is currently receiving 10% of the traffic as part of a canary release. The goal is to immediately stop the deployment from proceeding further and revert all traffic back to the stable, previous version.

**Results:**
The team can now deploy to production with high confidence, knowing that if a problem occurs, their automated rollback system will protect them and their users, ensuring a low MTTR and a resilient service.

**AWS Services:**
- "Rollback - The process of restoring a system to a previous, known-good state after a failed deployment or other issue. In CodeDeploy, this typically means re-deploying a previous, successful application revision."
• "Automatic Rollback - A configuration in CodeDeploy that automatically initiates a rollback if a specified CloudWatch Alarm is triggered or if a deployment lifecycle event fails."
• "Mean Time To Recovery (MTTR) - A primary metric for measuring the stability of your system. It is the average time it takes to recover from a failure. Fast, automated rollbacks are a key driver for a low MTTR."
• "Immutable Artifact - A core principle of modern CI/CD, where the application package (e.g., Docker image, ZIP file) is built once and p', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.824861', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('acc1676d-d835-4057-99ee-e0ea555caf27', 'fc_security_aws_security_aws_cloud_security_principle_policy_drift_detection_md', 'fc_security_aws_security_aws_cloud_security_principle_policy_drift_detection_md', '**Policy Drift Detection**

Policy Drift Detection is the process of continuously monitoring AWS environments to identify deviations from established governance and compliance baselines. It uses AWS Config, drift detection tools, and automated alerts to detect changes in Service Control Policies (SCPs), IAM roles, resource configurations, and other critical settings. This enables timely remediation and maintains alignment with organizational and regulatory requirements.', '**Best Practices:**
• Validate baselines regularly to avoid outdated references.
• Prioritize drift detection for high-impact policies.
• Integrate drift detection with compliance dashboards.
• Test remediation workflows before enabling automation.

**Key Insight:**
- Drift can occur gradually and go unnoticed without continuous monitoring.
  - Automated detection reduces manual oversight burden.
  - Drift detection is essential for long-lived resources and policies.
  - Integration with remediation workflows accelerates correction.
  - Drift detection complements compliance automation and validation.

**Use Case:**
- Detecting when an IAM policy gains new permissions outside of approved change processes.
  - Identifying changes to SCPs that weaken organization-wide restrictions.

**AWS Services:**
- AWS Config – Monitors resource configurations for changes.
• Drift Detection Tools – Identify deviations from IaC templates or baselines.
• Service Control Policies – Organization-wide permission boundaries to monitor.
• IAM Policy Analyzer – Detects changes in permissions.
• CloudTrail – Logs policy changes for traceability.
• EventBridge – Routes drift events to alerting or remediation workflows.
• Automated Remediation – Corrects detected drift.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.174498', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('8871ed7c-7848-425b-bbd1-236c371716aa', 'fc_security_aws_security_aws_cloud_security_principle_policy_enforcement_automation_md', 'fc_security_aws_security_aws_cloud_security_principle_policy_enforcement_automation_md', '**Policy Enforcement Automation**

Policy Enforcement Automation in AWS uses automated mechanisms to apply, validate, and maintain compliance with predefined policies. It leverages AWS Organizations, Service Control Policies (SCPs), AWS Config rules, and Infrastructure as Code (IaC) templates to enforce standards at scale. Event-driven automation via EventBridge, Lambda, and Systems Manager ensures that deviations are corrected immediately, reducing compliance drift and operational risk.', '**Best Practices:**
• Use SCPs for non-negotiable organization-wide restrictions.
• Embed policy checks into CI/CD pipelines.
• Test enforcement logic in non-production environments.
• Maintain version control for all policy definitions.
• Integrate enforcement with compliance dashboards.

**Key Insight:**
- Automation ensures consistent policy application across all environments.
  - SCPs provide organization-wide guardrails that cannot be bypassed by account admins.
  - IaC templates embed policy enforcement into provisioning workflows.
  - Event-driven remediation minimizes the time between violation and correction.
  - Policy enforcement must be continuously validated to remain effective.

**Use Case:**
- Applying SCPs to block creation of untagged resources across all AWS accounts.
  - Using AWS Config rules to enforce encryption on all storage services, with automated remediation.

**AWS Services:**
- AWS Organizations – Centralized policy management across accounts.
• Service Control Policies – Enforce permission boundaries at the organization level.
• AWS Config Rules – Detect and enforce compliance with configuration policies.
• Infrastructure as Code – Embed policies into provisioning templates.
• Amazon EventBridge – Detect policy violations and trigger automation.
• AWS Lambda – Execute remediation or enforcement logic.
• AWS Systems Manager – Apply operational policies at scale.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.186426', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ba4b235c-c94a-4719-bf64-5063ad5f3457', 'fc_security_aws_security_aws_cloud_security_principle_policy_as_code_frameworks_md', 'fc_security_aws_security_aws_cloud_security_principle_policy_as_code_frameworks_md', '**Policy As Code Frameworks**

Policy-as-Code Frameworks translate organizational rules and compliance requirements into executable code that can be integrated into development and deployment pipelines. They allow automated validation of infrastructure and application configurations against defined standards, reducing manual oversight and ensuring consistent enforcement. Common frameworks include Open Policy Agent (OPA), HashiCorp Sentinel, and AWS CloudFormation Guard.', '**Best Practices:**
• Store policies in version control with peer reviews.
• Test policies in non-production environments before enforcement.
• Align policy code with compliance frameworks.
• Use reusable policy libraries for consistency.
• Automate policy validation in all deployment stages.

**Key Insight:**
- Codifying policies ensures they are version-controlled and auditable.
  - Integration with CI/CD prevents non-compliant changes from being deployed.
  - Policy-as-code enables consistent enforcement across teams and environments.
  - Automated validation reduces human error and accelerates compliance checks.
  - Framework choice should align with existing tooling and workflows.

**Use Case:**
- Using OPA to enforce tagging standards in Terraform deployments.
  - Applying AWS CloudFormation Guard to validate CloudFormation templates against security baselines.

**AWS Services:**
- Open Policy Agent (OPA) – General-purpose policy engine for multiple platforms.
• HashiCorp Sentinel – Policy-as-code framework integrated with Terraform Enterprise.
• AWS CloudFormation Guard – Validates CloudFormation templates against rules.
• Policy Libraries – Reusable collections of policy definitions.
• CI/CD Integration – Automated policy checks in pipelines.
• Version Control – Tracks policy changes and supports rollback.
• Compliance Baselines – Defined rules mapped to regulatory requirements.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.196455', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('de1788a7-1984-45db-9028-8e6f55b98a53', 'fc_security_aws_security_aws_cloud_security_principle_real_time_compliance_alerts_md', 'fc_security_aws_security_aws_cloud_security_principle_real_time_compliance_alerts_md', '**Real Time Compliance Alerts**

Real-Time Compliance Alerts in AWS are automated notifications triggered by monitoring services like AWS Config, Security Hub, and CloudWatch when a compliance rule is violated. They can be integrated with SNS, EventBridge, or third-party tools to inform stakeholders instantly, enabling rapid investigation and remediation. This approach ensures that compliance issues are addressed before they escalate into security incidents or audit findings.', '**Best Practices:**
• Prioritize alerts for high-impact compliance violations.
• Integrate alerts with incident management systems.
• Regularly review and adjust alert thresholds.
• Include remediation guidance in alert messages.

**Key Insight:**
- Immediate alerts reduce the window of vulnerability.
  - Integration with automation enables near-instant remediation.
  - Alert thresholds must balance responsiveness and noise reduction.
  - Alerts should be actionable, with clear remediation guidance.
  - Real-time alerts complement continuous monitoring and evidence collection.

**Use Case:**
- Triggering an SNS notification when AWS Config detects an unencrypted S3 bucket.
  - Sending a Slack alert via EventBridge when Security Hub flags a high-severity compliance finding.

**AWS Services:**
- AWS Config Rules – Define compliance checks that trigger alerts.
• AWS Security Hub – Aggregates findings and sends alerts for high-priority issues.
• Amazon SNS – Delivers notifications to email, SMS, or endpoints.
• Amazon EventBridge – Routes events to automation or messaging systems.
• AWS Lambda – Executes remediation or enrichment logic before alerting.
• CloudWatch Alarms – Monitors metrics and triggers alerts on thresholds.
• Third-Party Integrations – Connects alerts to collaboration or ticketing systems.', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.206911', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ef2cec88-92b8-4d05-8c05-c7dc4ac9bd39', 'fc_aws_security_aws_security_data_and_monitoring_aws_security_data_managment_aws_security_data_management_md', 'fc_aws_security_aws_security_data_and_monitoring_aws_security_data_managment_aws_security_data_management_md', '**Aws Security Data Management**

AWS Security Data Management provides the foundation for correlating and analyzing security events at scale. It leverages services like AWS Security Hub for findings aggregation and AWS Security Lake AWS for centralized storage and analytics. By adopting open standards such as the Open Cybersecurity Schema Framework (OCSF), it enables interoperability between AWS-native and external security tools. This approach supports compliance reporting, threat hunting, and incident investigations across hybrid and multicloud environments.', '**Best Practices:**
• Enable organization-wide data aggregation via delegated admin accounts.
• Adopt OCSF for schema consistency.
• Apply encryption at rest and in transit for all stored security data.
• Implement fine-grained IAM policies for data access.

**Key Insight:**
- Centralized, normalized data is essential for effective detection and response.
  - Open standards like OCSF improve interoperability.
  - Data governance policies must align with regulatory obligations.

**Use Case:**
- "**Unified Threat Analysis** – Correlate findings from multiple detection services for faster triage."
  - "**Compliance Reporting** – Generate evidence for PCI DSS, HIPAA, ISO 27001 from centralized logs."
  - "**Incident Investigation** – Query historical security data to reconstruct attack timelines."

**Results:**
- Improved visibility and faster incident response.
  - Streamlined compliance reporting.
  - Enhanced threat hunting capabilities.

**AWS Services:**
- "**Data Ingestion** – Collect security data from AWS services (GuardDuty, Inspector, Macie, IAM Access Analyzer, Config) and third-party sources."
• "**Normalization** – Standardize data formats (e.g., ASFF, OCSF) for consistent analysis."
• "**Centralized Storage** – Use services like Security Lake to store normalized data in Amazon S3."
• "**Data Governance** – Define retention, access control, and residency policies."
• "**Analytics Integration** – Enable use of preferred analytics tools (Athena, OpenSearch, partner SIEMs)."
• "**Multi-Account Aggregation** – Consolidate data across AWS Organizations."
• "**Compliance Enablement** – Support audits and regulatory reporting with centralized datasets."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.218474', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('db9628ee-1687-46a7-8a87-fd56d8ee3521', 'fc_aws_security_aws_security_data_and_monitoring_aws_security_data_managment_aws_security_hub_md', 'fc_aws_security_aws_security_data_and_monitoring_aws_security_data_managment_aws_security_hub_md', '**Aws Security Hub**

AWS Security Hub continuously evaluates AWS accounts against security best practices and compliance standards such as AWS Foundational Security Best Practices, CIS AWS Foundations Benchmark, PCI DSS, and NIST 800‑53. It collects findings from integrated services like Amazon GuardDuty, Amazon Inspector, Amazon Macie, and AWS IAM Access Analyzer, as well as third-party tools. Findings are standardized in the AWS Security Finding Format (ASFF), enabling correlation, prioritization, and automated response through integrations with Amazon EventBridge and SIEM/SOAR platforms.', '**Best Practices:**
• Enable Security Hub in all active regions.
• Use delegated admin for organization-wide management.
• Regularly review and tune automation rules.
• Integrate with SIEM/SOAR for advanced analytics and response.

**Key Insight:**
- Security Hub is the central aggregation point for AWS-native and partner security findings.
  - Built-in standards provide immediate compliance visibility.
  - Automation reduces mean time to detect and respond.

**Use Case:**
- "**Centralized Security Visibility** – Aggregate findings from multiple accounts into a single dashboard."
  - "**Continuous Compliance** – Monitor adherence to security standards and frameworks."
  - "**Automated Remediation** – Trigger workflows to address high-priority findings."
  - "**Incident Response** – Integrate with SOAR platforms for coordinated response."

**Results:**
- Unified, real-time view of security posture.
  - Faster detection and remediation of threats.
  - Improved compliance reporting.

**AWS Services:**
- "**Security Standards** – Built-in frameworks for continuous compliance checks."
• "**Findings Aggregation** – Collects findings from AWS services, partners, and custom sources."
• "**ASFF** – Standardized JSON schema for findings."
• "**Integration with AWS Services** – GuardDuty, Inspector, Macie, IAM Access Analyzer, Config."
• "**Third-Party Integrations** – SIEM, SOAR, vulnerability scanners, and compliance tools."
• "**Automation Rules** – Automatically update or respond to findings based on conditions."
• "**EventBridge Integration** – Trigger automated workflows for remediation."
• "**Multi-Account Management** – Organization-wide visibility via delegated administrator."
• "**Cross-Region Aggregation** – Consolidated findings from multiple AWS regions."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.23095', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('910aa27c-2d7d-4454-9313-873fe0ddc15d', 'fc_aws_security_aws_security_data_and_monitoring_aws_security_data_managment_aws_security_lake_md', 'fc_aws_security_aws_security_data_and_monitoring_aws_security_data_managment_aws_security_lake_md', '**Aws Security Lake**

Security Lake collects and normalizes security data using the Open Cybersecurity Schema Framework (OCSF), making it easier to combine and analyze data from multiple sources. It integrates with AWS-native services like Amazon GuardDuty, AWS Security Hub, AWS IAM Access Analyzer, and AWS CloudTrail, as well as partner solutions. Data can be queried with Amazon Athena, integrated into Amazon OpenSearch Service, or exported to external SIEM/SOAR platforms.', '**Best Practices:**
• Enable Security Lake in all active AWS regions.
• Apply encryption at rest and in transit.
• Use fine-grained IAM policies for data access.
• Regularly review retention and lifecycle policies.

**Key Insight:**
- OCSF normalization simplifies multi-source analysis.
  - Centralized storage improves investigation speed and accuracy.
  - Integration with analytics tools enables proactive threat hunting.

**Use Case:**
- "**Threat Hunting** – Query historical data to identify attack patterns."
  - "**Compliance Auditing** – Provide auditors with centralized, normalized datasets."
  - "**Incident Investigation** – Correlate events from multiple sources to reconstruct incidents."

**Results:**
- Faster, more accurate investigations.
  - Simplified compliance reporting.
  - Enhanced threat detection through data correlation.

**AWS Services:**
- "**Data Sources** – AWS services, on-premises systems, and partner tools."
• "**Normalization** – OCSF schema for consistent data structure."
• "**Centralized Storage** – Amazon S3 buckets managed by Security Lake."
• "**Partitioning and Indexing** – Optimized for query performance."
• "**Multi-Account Aggregation** – Organization-wide data ingestion."
• "**Analytics Integration** – Athena, OpenSearch, partner SIEM/SOAR."
• "**Retention Policies** – Configurable data lifecycle management."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.241515', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('241e4ddb-9360-41a2-928e-4e2d0c88da04', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_amazon_guardduty_md', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_amazon_guardduty_md', '**Amazon Guardduty**

GuardDuty analyzes AWS data sources such as AWS CloudTrail management and data events, Amazon VPC Flow Logs, and DNS logs. It can extend detection to Amazon S3 data events, Amazon EKS audit logs, Amazon ECS tasks, and AWS Fargate workloads. GuardDuty detects threats like credential compromise, data exfiltration, ransomware indicators, cryptomining, malware, and anomalous API activity. Findings are categorized by severity and can be integrated with AWS Security Hub for centralized visibility and with Amazon EventBridge for automated response.', '**Best Practices:**
• Enable GuardDuty in all AWS regions and accounts.
• Activate relevant extended data sources (S3, EKS) for critical workloads.
• Integrate with automated response workflows for high-severity findings.
• Regularly review suppression rules to minimize false positives.

**Key Insight:**
- GuardDuty provides agentless, continuous threat detection.
  - Extended data sources expand coverage to storage and container workloads.
  - Integration with Security Hub centralizes triage and reporting.

**Use Case:**
- "**Credential Compromise Detection** – Identify unauthorized use of IAM credentials."
  - "**Data Exfiltration Monitoring** – Detect unusual S3 access patterns."
  - "**Container Security** – Monitor EKS/ECS workloads for suspicious activity."
  - "**Cryptomining Prevention** – Detect CPU/network patterns consistent with mining."

**Results:**
- Faster detection of malicious activity.
  - Reduced dwell time for attackers.
  - Improved incident response efficiency.

**AWS Services:**
- "**Foundational Data Sources** – CloudTrail management events, VPC Flow Logs, DNS logs."
• "**Extended Data Sources** – S3 data events, EKS audit logs, ECS/Fargate runtime events."
• "**Threat Intelligence Feeds** – AWS-managed and third-party curated lists of malicious IPs, domains, and file hashes."
• "**Machine Learning Models** – Behavioral baselines and anomaly detection."
• "**Finding Types** – Categorized by resource type, threat family, and severity."
• "**Multi-Account Management** – Organization-wide enablement via delegated administrator."
• "**Integration Points** – Security Hub, EventBridge, Lambda, SIEM/SOAR platforms."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.607937', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0deb8b03-3976-4353-8e11-d148f4a0f892', 'fc_aws_security_aws_security_data_and_monitoring_aws_security_data_managment_security_hub_integration_md', 'fc_aws_security_aws_security_data_and_monitoring_aws_security_data_managment_security_hub_integration_md', '**Security Hub Integration**

Security Hub Integration aggregates findings from AWS services like GuardDuty, Inspector, Macie, and Detective, as well as partner products, into a standardized AWS Security Finding Format (ASFF). It supports automated workflows via EventBridge, enabling remediation, ticketing, and alerting across multi-account and multi-region environments.', '**Best Practices:**
• Enable all relevant AWS service integrations.
• Use EventBridge rules to route findings to the right teams.
• Map findings to compliance frameworks for audit readiness.

**Key Insight:**
- Integration reduces detection-to-response time.
  - Standardized format simplifies multi-source analysis.
  - Automation improves operational efficiency.

**Use Case:**
- "**Centralized Security Monitoring** – Aggregate and view all findings in one dashboard."
  - "**Automated Remediation** – Trigger Lambda functions to fix detected issues."
  - "**Compliance Reporting** – Map findings to compliance controls for audits."

**Results:**
- Faster incident detection and remediation.
  - Improved compliance visibility.
  - Reduced operational overhead for security monitoring.

**AWS Services:**
- "**ASFF Standardization** – Normalizes findings into a consistent format."
• "**AWS Service Integrations** – GuardDuty, Inspector, Macie, Detective, Config."
• "**Partner Integrations** – SIEM, SOAR, GRC, ticketing, and chat platforms."
• "**EventBridge Automation** – Triggers workflows based on findings."
• "**Cross-Account Aggregation** – Consolidates findings from multiple accounts/regions."
• "**Compliance Frameworks** – CIS, PCI DSS, NIST mappings for findings."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.253669', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('58562675-f2a2-49d5-9393-9e694cbf8ed3', 'fc_aws_security_aws_security_data_and_monitoring_encryption_and_key_managment_aws_secrets_manager_md', 'fc_aws_security_aws_security_data_and_monitoring_encryption_and_key_managment_aws_secrets_manager_md', '**Aws Secrets Manager**

AWS Secrets Manager centralizes secret storage with fine-grained access control via IAM policies, integrates with AWS services for automatic credential rotation, and provides audit logging through CloudTrail. Secrets are encrypted at rest using AWS KMS keys and transmitted securely over TLS.', '**Best Practices:**
• Enable automatic rotation for all supported secret types.
• Use resource-based policies to restrict cross-account access.
• Monitor CloudTrail logs for unusual secret access patterns.

**Key Insight:**
- Centralized secret management reduces operational risk.
  - Automated rotation improves security posture.
  - Integration with KMS ensures strong encryption.

**Use Case:**
- "**Database Credential Management** – Store and rotate RDS credentials automatically."
  - "**API Key Storage** – Securely store third-party API keys for applications."
  - "**Token Management** – Manage OAuth tokens for service integrations."

**Results:**
- Reduced risk of secret leakage.
  - Improved compliance with security standards.
  - Simplified secret lifecycle management.

**AWS Services:**
- "**Secrets** – Key-value pairs containing sensitive information."
• "**Encryption** – Secrets encrypted with KMS CMKs."
• "**Rotation** – Automated rotation using Lambda functions."
• "**Access Control** – IAM policies defining who can retrieve or manage secrets."
• "**Versioning** – Maintain multiple versions of a secret for rollback."
• "**Audit Logging** – CloudTrail logs all secret access and management actions."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.265296', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('5f16ce3f-5a67-4436-894d-58e14d645e0e', 'fc_aws_security_aws_security_data_and_monitoring_encryption_and_key_managment_application_level_encryption_aws_md', 'fc_aws_security_aws_security_data_and_monitoring_encryption_and_key_managment_application_level_encryption_aws_md', '**Application Level Encryption Aws**

Application-level encryption encrypts data as close to its source as possible—within the application logic—before it leaves the trust boundary. AWS provides libraries and SDKs to simplify encryption and decryption, manage data keys, and enforce encryption context. This approach complements server-side encryption by protecting data throughout its lifecycle, including in transit and at rest.', '**Best Practices:**
• Encrypt only sensitive fields to minimize performance impact.
• Use encryption context to prevent misuse of ciphertext.
• Rotate keys regularly and re-encrypt data as needed.

**Key Insight:**
- Application-level encryption provides end-to-end data protection.
  - It mitigates risks from compromised infrastructure or insider threats.
  - AWS SDKs simplify integration with managed key services.

**Use Case:**
- "**Sensitive Field Encryption** – Encrypt PII fields before storing in a database."
  - "**Secure File Storage** – Encrypt files before uploading to S3."
  - "**Encrypted API Payloads** – Protect sensitive data in API requests and responses."

**Results:**
- Confidentiality of sensitive data across its lifecycle.
  - Compliance with data protection regulations.
  - Reduced risk from data breaches.

**AWS Services:**
- "**AWS Encryption SDK** – Client-side library for encrypting and decrypting data."
• "**Data Keys** – Symmetric keys generated by KMS for encrypting application data."
• "**Encryption Context** – Metadata binding encryption to specific use cases."
• "**Key Providers** – KMS, CloudHSM, or custom key stores."
• "**Integration Points** – Databases, file storage, API payloads."
• "**Language Support** – SDKs for Java, Python, C, and JavaScript."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.27728', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('9cd3fbb1-aa1b-4597-bf9c-1fbc0a9f753d', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_certificate_management_certificate_management_md', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_certificate_management_certificate_management_md', '**Certificate Management**

AWS provides AWS Certificate Manager (ACM) to simplify certificate lifecycle management. ACM supports both public and private certificates, integrates with AWS services like CloudFront, Elastic Load Balancing, and API Gateway, and offers managed renewal for Amazon-issued certificates. Certificates can be used to secure websites, APIs, and internal workloads, whether hosted in AWS, on-premises, or in hybrid environments. Proper certificate management reduces the risk of expired certificates, misconfigurations, and man-in-the-middle attacks.', '**Best Practices:**
• Use ACM-managed certificates for AWS-integrated services to leverage automatic renewal.
• Monitor certificate expiration dates for imported certificates.
• Enforce strong key algorithms and sizes (e.g., RSA 2048+, ECDSA).
• Limit access to private keys and certificate management APIs.

**Key Insight:**
- Automated certificate management reduces operational risk.
  - Private CA integration enables secure internal communications.
  - Exportable certificates provide flexibility for hybrid deployments.

**Use Case:**
- "**Website Security** – Deploy SSL/TLS certificates to secure HTTPS traffic for public websites."
  - "**API Protection** – Use certificates to secure API Gateway endpoints."
  - "**Internal Service Encryption** – Issue private certificates for internal microservices communication."

**Results:**
- Secure, encrypted communication channels.
  - Reduced downtime from expired certificates.
  - Compliance with industry encryption standards.

**AWS Services:**
- "**Public Certificates** – Issued by AWS or imported from external Certificate Authorities (CAs) for internet-facing workloads."
• "**Private Certificates** – Issued via AWS Private CA for internal services and private networks."
• "**Certificate Provisioning** – Requesting and validating domain ownership for public certificates."
• "**Certificate Deployment** – Associating certificates with AWS resources (e.g., ALB, CloudFront, API Gateway)."
• "**Managed Renewal** – Automatic renewal for ACM-issued certificates."
• "**Exportable Certificates** – Option to export certificates and private keys for use outside AWS."
• "**Key Management** – Secure storage and handling of private keys."
• "**Monitoring and Alerts** – Tracking certificate expiration and usage."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.300419', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('65fc84e8-2456-4ffe-8e33-b7552835113a', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_certificate_management_public_key_infrastructure_md', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_certificate_management_public_key_infrastructure_md', '**Public Key Infrastructure**

PKI uses asymmetric cryptography to bind public keys to entities via digital certificates issued by trusted Certificate Authorities (CAs). It establishes trust hierarchies, enabling secure communications and identity verification across networks. AWS provides managed PKI capabilities through ACM and ACM Private CA, integrating with workloads for TLS/SSL, code signing, and device authentication.', '**Best Practices:**
• Use short-lived certificates to reduce exposure risk.
• Automate certificate issuance and renewal.
• Protect CA private keys with HSMs or CloudHSM.

**Key Insight:**
- PKI is the foundation for secure identity and encryption in AWS.
  - Proper CA hierarchy design improves security and scalability.
  - Certificate lifecycle management is critical for maintaining trust.

**Use Case:**
- "**TLS/SSL for Web Applications** – Secure HTTPS connections using ACM-issued certificates."
  - "**Mutual TLS Authentication** – Authenticate clients and servers in IoT or API workloads."
  - "**Code Signing** – Verify authenticity of software packages."

**Results:**
- Secure, authenticated communications.
  - Compliance with encryption and identity verification standards.
  - Reduced risk of man-in-the-middle attacks.

**AWS Services:**
- "**Certificate Authority (CA)** – Entity that issues and manages digital certificates."
• "**Root CA** – The top-level CA in a trust hierarchy."
• "**Intermediate CA** – Subordinate CA that issues certificates on behalf of the root."
• "**Digital Certificate** – Document binding a public key to an entity, signed by a CA."
• "**Certificate Revocation List (CRL)** – List of invalidated certificates."
• "**Online Certificate Status Protocol (OCSP)** – Real-time certificate status checking."
• "**Trust Store** – Repository of trusted root certificates."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.312681', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('a36fdff9-1872-43de-94ed-1320d20a70dc', 'fc_aws_exam_resources_observability_synthetic_canaries_md', 'fc_aws_exam_resources_observability_synthetic_canaries_md', '**Synthetic canaries**

How do you know your application is working when no one is using it? You can''t wait for a customer to call to find out your login page is broken. CloudWatch Synthetics Canaries are your 24/7 robot users, constantly probing your application, simulating real user journeys, and alerting you the moment something goes wrong. They are the proactive guardians of your user experience, finding problems before your customers do.', '**Best Practices:**
• Don''t just monitor your homepage. Create canaries for the 3-5 most critical business transactions in your application (e.g., login, search, checkout). These are the journeys that have the most impact on your users and your business.
• Run your canaries from multiple geographic locations. A website might be fast in `us-east-1` but slow for users in `ap-southeast-2`. CloudWatch Synthetics makes it easy to run the same canary from different AWS regions.

**Key Insight:**
Synthetic monitoring shifts you from a reactive posture (waiting for errors) to a proactive one (simulating user behavior to find errors).

**Use Case:**
An e-commerce company wants to ensure its critical user journeys—such as searching for a product, adding it to the cart, and completing a checkout—are always working in their production environment. They have monitoring and alarms, but these only tell them if a server is down, not if a subtle bug is preventing users from completing a purchase. The goal is to create an automated system that continuously validates the end-to-end user experience.

**Results:**
The company is now able to detect and fix user-facing issues, like a broken checkout button, before any customers are impacted. This has increased customer trust and protected revenue.

**AWS Services:**
- "CloudWatch Synthetics - A service that allows you to create configurable scripts (canaries) that run on a schedule to monitor your endpoints and APIs from the outside-in."
• "Canary - A script that navigates your application, collects data, and reports on its health and performance. Canaries can be simple heartbeat monitors or complex, multi-step GUI workflows."
• "Puppeteer - A Node.js library which provides a high-level API to control headless Chrome or Chromium. It is the engine behind GUI-based canaries."
• "Blueprints - Pre-built templates for creating canaries, such as the Heartbeat Monitor, API Canary, and GUI Webdriver Script, which provide a starting point for your', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.048949', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('7500c3a1-86a3-4fa0-8d31-36750822a077', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_encryption_fundamentals_asymmetric_encryption_aws_md', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_encryption_fundamentals_asymmetric_encryption_aws_md', '**Asymmetric Encryption Aws**

"Asymmetric encryption in AWS separates encryption and decryption operations between two keys: the public key (shared) and the private key (kept secret). This model enables secure communication without sharing secret keys and supports digital signatures for verifying authenticity. AWS implements asymmetric encryption using algorithms like RSA and ECC, with keys managed in KMS or CloudHSM for compliance and security."', '**Best Practices:**
• Use the smallest key size that meets security requirements to optimize performance.
• Store private keys only in secure, managed services like KMS or CloudHSM.
• Rotate keys periodically and retire compromised keys immediately.

**Key Insight:**
- Asymmetric encryption enables secure communication without sharing secret keys.
  - Private key protection is critical—compromise undermines all security guarantees.
  - AWS services integrate asymmetric keys for encryption and authentication workflows.

**Use Case:**
- "**Secure Key Exchange** – Encrypt a symmetric key with a public key for safe transmission."
  - "**Digital Signatures** – Sign data with a private key to prove authenticity."
  - "**TLS/SSL Certificates** – Use asymmetric keys for secure web communication."

**Results:**
- Secure, authenticated communication channels.
  - Compliance with encryption and signature requirements.
  - Reduced risk of key compromise through managed services.

**AWS Services:**
- "**Public Key** – Used to encrypt data or verify signatures; can be shared openly."
• "**Private Key** – Used to decrypt data or create signatures; must be kept secure."
• "**Algorithms** – RSA (2048, 3072, 4096 bits), ECC (P-256, P-384, P-521)."
• "**Key Management** – Keys generated and stored in KMS or CloudHSM."
• "**Use Cases** – Secure key exchange, digital signatures, certificate-based authentication."
• "**Integration** – Works with AWS Certificate Manager, ACM Private CA, and custom applications."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.323944', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('efe6bffd-c899-425c-91e1-444b8111966f', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_encryption_fundamentals_digital_signatures_aws_md', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_encryption_fundamentals_digital_signatures_aws_md', '**Digital Signatures Aws**

A digital signature is created by hashing the data and encrypting the hash with a private key. The recipient verifies the signature by decrypting it with the corresponding public key and comparing the result to their own hash of the data. AWS supports digital signatures through KMS asymmetric keys (RSA, ECC) and integrates them into workflows for code signing, document verification, and secure communications.', '**Best Practices:**
• Use strong, modern algorithms (RSA-PSS, ECDSA with P-256 or higher).
• Protect private keys in managed services like KMS or CloudHSM.
• Combine with timestamping to prove when the signature was created.

**Key Insight:**
- Digital signatures ensure both integrity and authenticity.
  - Private key security is paramount—compromise invalidates trust.
  - AWS services integrate signatures into deployment and compliance workflows.

**Use Case:**
- "**Code Signing** – Verify that application code has not been altered."
  - "**Document Authentication** – Ensure legal documents are unmodified and from a trusted source."
  - "**API Request Signing** – Authenticate requests between systems."

**Results:**
- Verified authenticity of data and its source.
  - Compliance with integrity and non-repudiation requirements.
  - Reduced risk of accepting tampered or forged data.

**AWS Services:**
- "**Private Key** – Used to create the signature; must be kept secure."
• "**Public Key** – Used to verify the signature; can be shared openly."
• "**Hash Function** – Produces a digest of the data to sign."
• "**Signature Algorithm** – Combines hashing and encryption (e.g., RSA-PSS, ECDSA)."
• "**Verification Process** – Confirms data integrity and signer authenticity."
• "**Integration** – AWS Signer, ACM Private CA, custom PKI solutions."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.334419', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('430292ac-5d77-4dcb-9fdf-abe50cce87ae', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_encryption_fundamentals_envelope_encryption_aws_md', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_encryption_fundamentals_envelope_encryption_aws_md', '**Envelope Encryption Aws**

Envelope encryption separates the encryption of data from the encryption of keys. AWS services generate a unique data key for each encryption operation, encrypt the data with it, and then encrypt the data key with a master key (CMK). This approach improves performance, limits key exposure, and simplifies key rotation without re-encrypting all data.', '**Best Practices:**
• Never store plaintext data keys; discard them immediately after use.
• Use encryption context to bind data keys to specific operations or resources.
• Enable CloudTrail logging for all KMS operations.

**Key Insight:**
- Envelope encryption improves scalability by avoiding direct use of master keys for bulk data.
  - It limits the exposure of master keys, reducing risk.
  - Key rotation is simplified—only data keys need re-encryption.

**Use Case:**
- "**S3 Server-Side Encryption (SSE-KMS)** – Each object encrypted with a unique data key, which is encrypted with a CMK."
  - "**Application-Level Encryption** – Use AWS Encryption SDK to implement envelope encryption in custom apps."
  - "**Database Encryption** – RDS uses envelope encryption for storage and backups."

**Results:**
- Secure, scalable encryption for large datasets.
  - Simplified key rotation and compliance management.
  - Reduced risk of master key compromise.

**AWS Services:**
- "**Data Key** – Symmetric key used to encrypt the actual data."
• "**Master Key (CMK)** – Key in KMS or CloudHSM used to encrypt the data key."
• "**Plaintext Data Key** – Temporarily available in memory for encryption/decryption."
• "**Encrypted Data Key (EDK)** – Data key encrypted with the master key."
• "**Encryption Context** – Optional metadata binding encryption to a specific context."
• "**Key Rotation** – Rotating the master key only requires re-encrypting the data keys, not the data."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.344663', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('5104424e-8953-4a29-8c9c-542241c47208', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_encryption_fundamentals_hash_functions_aws_md', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_encryption_fundamentals_hash_functions_aws_md', '**Hash Functions Aws**

A hash function takes arbitrary-length input and produces a fixed-length output (hash or digest) that uniquely represents the input. AWS uses secure hash algorithms (SHA-256, SHA-512) for integrity checks, digital signatures, and authentication protocols. Hashes are one-way functions—impractical to reverse—and small changes in input produce drastically different outputs.', '**Best Practices:**
• Use SHA-256 or stronger for new applications.
• Combine hashing with digital signatures for authenticity.
• Avoid MD5 and SHA-1 for security-critical workloads.

**Key Insight:**
- Hash functions are essential for verifying data integrity in AWS.
  - They are one-way functions—cannot retrieve original data from hash.
  - Collision resistance is critical for security-sensitive applications.

**Use Case:**
- "**Data Integrity Verification** – Compare stored hash with computed hash to detect changes."
  - "**Digital Signatures** – Hash data before signing with a private key."
  - "**Password Storage** – Store hashed passwords instead of plaintext."

**Results:**
- Reliable detection of data tampering.
  - Compliance with integrity verification requirements.
  - Enhanced trust in data authenticity.

**AWS Services:**
- "**Input Data** – Any file, message, or object to be hashed."
• "**Digest** – Fixed-size output representing the input."
• "**Algorithms** – SHA-1 (legacy), SHA-256, SHA-384, SHA-512."
• "**Collision Resistance** – Property ensuring different inputs produce different hashes."
• "**Integration** – Used in AWS S3 ETag, CloudTrail log file validation, AWS Signer."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.358848', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('a5ce654e-8a0f-4909-87ee-19a0f2140220', 'fc_aws_exam_resources_observability_trusted_advisor_integration_md', 'fc_aws_exam_resources_observability_trusted_advisor_integration_md', '**Trusted Advisor Integration**

summary:: Trusted Advisor integration turns recommendations into action—automating alerts and remediation for cost, security, and performance risks. Like connecting a diagnostic dashboard to a repair bot, it closes the loop between insight and impact. Are your findings just reports or triggers for change?', 'summary:: Trusted Advisor integration turns recommendations into action—automating alerts and remediation for cost, security, and performance risks. Like connecting a diagnostic dashboard to a repair bot, it closes the loop between insight and impact. Are your findings just reports or triggers for change?', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.06122', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('a2ec0b25-61fb-410c-9cbf-927259d85e1f', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_encryption_fundamentals_symmetric_encryption_aws_md', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_encryption_fundamentals_symmetric_encryption_aws_md', '**Symmetric Encryption Aws**

Symmetric encryption in AWS relies on a single shared secret key to transform plaintext into ciphertext and back. It is computationally efficient, making it ideal for encrypting large volumes of data. AWS implements symmetric encryption using algorithms like AES-256 in GCM or CBC mode, with keys managed by KMS or CloudHSM for security and compliance.', '**Best Practices:**
• Use customer-managed CMKs for sensitive workloads.
• Rotate keys regularly to limit exposure.
• Use encryption context to prevent misuse of ciphertext.

**Key Insight:**
- Symmetric encryption is fast and suitable for large datasets.
  - Key protection is critical—compromise of the key compromises all data.
  - AWS services integrate encryption seamlessly with minimal code changes.

**Use Case:**
- "**Encrypting S3 Objects** – SSE-KMS or SSE-S3 for data at rest."
  - "**Database Encryption** – RDS or Aurora encryption using KMS CMKs."
  - "**Application-Level Encryption** – Using AWS Encryption SDK for end-to-end security."

**Results:**
- Confidentiality of data at rest and in transit.
  - Compliance with encryption requirements.
  - Minimal performance overhead for encryption operations.

**AWS Services:**
- "**Single Shared Key** – Same key used for encryption and decryption."
• "**Algorithms** – Commonly AES-256-GCM or AES-256-CBC."
• "**Key Management** – Keys stored and controlled in KMS or CloudHSM."
• "**Data Keys** – Generated by KMS for client-side encryption."
• "**Encryption Context** – Optional metadata to bind encryption to specific context."
• "**Integration** – Supported across AWS services (S3, EBS, RDS, DynamoDB)."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.369334', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('2f6f9cf2-66ff-4528-88ed-186508e0dcfb', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_audit_evidence_management_md', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_audit_evidence_management_md', '**Audit Evidence Management**

AWS Audit Evidence Management centralizes the process of capturing logs, configurations, and reports from services like CloudTrail, Config, Security Hub, and Audit Manager. It ensures evidence is complete, tamper-proof, and traceable, supporting regulatory compliance, governance, and security assurance.', '**Best Practices:**
• Use dedicated, access-controlled S3 buckets for evidence storage.
• Apply encryption and versioning to all stored evidence.
• Tag evidence with metadata for easy retrieval.

**Key Insight:**
- Centralized evidence management reduces audit preparation time.
  - Automation ensures completeness and consistency.
  - Strong integrity controls maintain trust in evidence.

**Use Case:**
- "**Regulatory Audit Preparation** – Gather and organize evidence for PCI DSS, HIPAA, or ISO 27001 audits."
  - "**Internal Compliance Checks** – Provide proof of control effectiveness to governance teams."
  - "**Incident Investigation Support** – Supply historical logs and configurations for forensic analysis."

**Results:**
- Faster, more efficient audit processes.
  - Improved compliance posture and readiness.
  - Enhanced trust with auditors and stakeholders.

**AWS Services:**
- "**Evidence Sources** – CloudTrail logs, Config snapshots, Security Hub findings, GuardDuty alerts."
• "**Collection Automation** – AWS Audit Manager, Lambda scripts, or third-party tools."
• "**Integrity Controls** – Encryption (SSE-KMS), versioning, and access restrictions."
• "**Metadata Tagging** – Classify evidence by framework, control, and audit period."
• "**Storage and Retention** – Centralized S3 buckets with lifecycle policies."
• "**Retrieval and Presentation** – Searchable repositories and auditor-ready formats."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.426423', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('498b50b8-4880-4931-aa17-c3695c0058aa', 'fc_developer_associate_4_troubleshooting_and_optimization_observability_structured_logging_standards_md', 'fc_developer_associate_4_troubleshooting_and_optimization_observability_structured_logging_standards_md', '**Structured logging standards**

Structured logging standards ensure consistency and semantic clarity across services. Like a shared language among teams, JSON logs with correlation IDs enable efficient queries and RCA. Reflect: do your current workloads emit structured logs with consistent schemas?', '**Best Practices:**
• Emit JSON logs consistently.
• Apply correlation IDs across requests.
• Align schemas across services.
• Query logs with Logs Insights.
• Enforce standards for governance.

**Key Insights:**
• JSON logs provide semantic clarity.
• Correlation IDs enable distributed tracing.

**Common Pitfalls:**
• Avoid unstructured logs; RCA slows.
• Do not skip correlation IDs; tracing fails.
• Avoid inconsistent schemas; queries break.

**AWS Services/Tools:**
• "JSON logs - Semantic clarity."
• "Correlation IDs - Distributed tracing."
• "Lambda Powertools - Structured logging utilities."
• "Logs Insights - Query and analysis."
• "Schema alignment - Unified observability."', 'Troubleshooting and Optimization', '{}', 2.18, 1, 1, '2026-01-14 03:45:51.949859', '2026-01-15 03:45:51.949859', '2026-01-13 22:44:52.125166', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('3ede9471-2e95-4add-8e4b-86d2df850b1c', 'fc_aws_security_aws_security_data_and_monitoring_encryption_and_key_managment_encryption_and_key_management_md', 'fc_aws_security_aws_security_data_and_monitoring_encryption_and_key_managment_encryption_and_key_management_md', '**Encryption And Key Management**

AWS provides multiple services and features for encryption and key management, including AWS Key Management Service (KMS), AWS CloudHSM, AWS Certificate Manager, and the AWS Encryption SDK. These services enable customers to create, store, rotate, and control cryptographic keys, as well as manage certificates and implement encryption for data in transit and at rest. AWS supports both symmetric and asymmetric encryption, integrates with most AWS services, and offers hardware-based key protection for high-security workloads.', '**Best Practices:**
• Enable encryption at rest and in transit for all sensitive data.
• Use customer-managed keys for greater control and auditing.
• Rotate keys regularly and enforce least privilege access.
• Monitor key usage with CloudTrail and Config.

**Key Insight:**
- Encryption is only as strong as the key management practices in place.
  - AWS integrates encryption and key management into most services.
  - Hardware-based solutions like CloudHSM provide higher assurance for sensitive workloads.

**Use Case:**
- "**Regulatory Compliance** – Implement encryption to meet PCI DSS, HIPAA, GDPR, and FedRAMP requirements."
  - "**Data Protection** – Encrypt sensitive data in S3, EBS, RDS, and other AWS services."
  - "**Secure Communications** – Use ACM to manage TLS certificates for secure endpoints."

**Results:**
- Enhanced data confidentiality and integrity.
  - Compliance with industry and regulatory standards.
  - Reduced risk of data breaches.

**AWS Services:**
- "**Encryption at Rest** – Protects stored data using server-side or client-side encryption."
• "**Encryption in Transit** – Secures data during transmission using TLS/SSL and certificate management."
• "**AWS Key Management Service (KMS)** – Centralized key creation, storage, rotation, and policy enforcement."
• "**AWS CloudHSM** – Dedicated hardware security modules for regulatory compliance and custom key management."
• "**AWS Certificate Manager (ACM)** – Provisioning, managing, and deploying SSL/TLS certificates."
• "**AWS Encryption SDK** – Client-side encryption library for application-level encryption."
• "**Key Lifecycle Management** – Generation, rotation, revocation, and destruction of keys."
• "**Access Control and Auditing** – IAM policies, key policies, and CloudTrail logging for key usage."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.380541', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('da999840-8c84-4e24-ab07-11bcb2f9af1b', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_hardware_security_modules_aws_cloudhsm_md', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_hardware_security_modules_aws_cloudhsm_md', '**Aws Cloudhsm**

AWS CloudHSM delivers secure key management and cryptographic processing in dedicated hardware under the customer''s exclusive control. Unlike AWS KMS, where AWS manages the HSMs, CloudHSM gives customers administrative access to the HSM cluster, enabling compliance with strict regulatory requirements and integration with custom applications.', '**Best Practices:**
• Deploy HSMs in multiple Availability Zones for HA.
• Use secure key backup and recovery procedures.
• Restrict administrative access to authorized security personnel.

**Key Insight:**
- CloudHSM provides full control over keys, unlike managed KMS keys.
  - Dedicated hardware meets stringent compliance requirements.
  - Integration with KMS allows hybrid control models.

**Use Case:**
- "**Regulatory Compliance** – Meet requirements for dedicated HSMs in finance, healthcare, or government."
  - "**Custom Cryptographic Applications** – Use APIs like PKCS#11, JCE, or CNG for specialized encryption."
  - "**Custom Key Store for KMS** – Back KMS CMKs with CloudHSM for full key control."

**Results:**
- Compliance with strict key management regulations.
  - Secure, dedicated cryptographic processing.
  - Flexible integration with AWS and on-premises systems.

**AWS Services:**
- "**HSM Cluster** – One or more HSM instances in a VPC for high availability."
• "**FIPS 140-2 Level 3 Validation** – Compliance standard for cryptographic modules."
• "**Key Management** – Generate, import, and manage symmetric/asymmetric keys."
• "**Client Software** – AWS CloudHSM client for secure application integration."
• "**Integration** – Works with AWS services (e.g., KMS custom key store, ACM Private CA) and on-premises systems."
• "**Scalability** – Add or remove HSMs to meet performance needs."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.391352', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('41172119-ba97-4973-80df-fa73688b6ef3', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_key_management_services_aws_kms_md', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_key_management_services_aws_kms_md', '**Aws Kms**

AWS KMS provides centralized management of encryption keys, supporting both symmetric and asymmetric keys. It offers fine-grained access control via KMS Key Policies, automatic key rotation, and integration with AWS services for encryption at rest and in transit. KMS can use AWS-managed keys, customer-managed keys (CMKs), or keys stored in AWS CloudHSM for higher assurance.', '**Best Practices:**
• Use customer-managed CMKs for sensitive or regulated data.
• Apply least privilege in key policies and grants.
• Enable CloudTrail logging for all KMS API calls.

**Key Insight:**
- KMS centralizes key lifecycle management for AWS workloads.
  - Customer-managed keys provide maximum control and auditability.
  - Integration with CloudHSM increases assurance for sensitive workloads.

**Use Case:**
- "**Encrypt S3 Objects** – Use a CMK to encrypt data at rest in Amazon S3."
  - "**Database Encryption** – Enable TDE in RDS using a KMS CMK."
  - "**Application-Level Encryption** – Generate data keys for client-side encryption."

**Results:**
- Secure, compliant encryption key management.
  - Simplified integration with AWS services for encryption.
  - Improved auditability of cryptographic operations.

**AWS Services:**
- "**Customer Managed Keys (CMKs)** – Keys created and managed by the customer with full control over policies and rotation."
• "**AWS Managed Keys** – Keys automatically created and managed by AWS for specific services."
• "**AWS Owned Keys** – Keys used internally by AWS, not visible to customers."
• "**Key Policies** – Resource-based policies controlling access to CMKs."
• "**Grants** – Temporary permissions to use a CMK without changing the key policy."
• "**Automatic Rotation** – Annual rotation for symmetric CMKs."
• "**Encryption Context** – Additional authenticated data for cryptographic operations."
• "**API Operations** – `Encrypt`, `Decrypt`, `ReEncrypt`, `GenerateDataKey`, `CreateGrant`, etc."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.403685', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d93b692a-0e8d-4064-a139-750d9d27bfc3', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_key_management_services_kms_key_policies_md', 'fc_aws_security_data_and_monitoring_encryption_and_key_managment_key_management_services_kms_key_policies_md', '**Kms Key Policies**

A KMS Key Policy is a resource-based policy attached directly to a KMS key. It determines which IAM principals can perform cryptographic operations (encrypt, decrypt, re-encrypt, generate data keys) and administrative actions (enable, disable, rotate keys). Key policies work in conjunction with IAM policies and grants, but they are the authoritative control for key access.', '**Best Practices:**
• Follow least privilege—grant only necessary actions to specific principals.
• Use conditions to bind key usage to specific contexts.
• Regularly review and update key policies for compliance.

**Key Insight:**
- Key policies are the ultimate authority for KMS key access.
  - Combining key policies with IAM policies enables fine-grained control.
  - Conditions can enforce strong contextual restrictions.

**Use Case:**
- "**Restrict Key Usage** – Limit decryption to specific IAM roles in production."
  - "**Enable Cross-Account Access** – Allow another AWS account to use the key for encryption."
  - "**Compliance Enforcement** – Enforce encryption context for regulated data."

**Results:**
- Controlled, auditable access to encryption keys.
  - Compliance with regulatory requirements.
  - Reduced risk of unauthorized decryption.

**AWS Services:**
- "**Policy Document** – JSON structure defining statements, actions, resources, and conditions."
• "**Principals** – IAM users, roles, or AWS services allowed to use or manage the key."
• "**Actions** – KMS API operations permitted (e.g., `kms:Encrypt`, `kms:Decrypt`, `kms:CreateGrant`)."
• "**Conditions** – Contextual restrictions (e.g., source VPC, encryption context)."
• "**Default Policy** – Automatically created when a CMK is provisioned."
• "**Integration** – Works with IAM policies and grants for layered control."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.415374', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('b4dded88-b07d-4ca4-bec9-3a96edc3bcfa', 'fc_aws_exam_resources_serverless_sqs_integration_patterns_md', 'fc_aws_exam_resources_serverless_sqs_integration_patterns_md', '**SQS integration patterns**

summary:: SQS integration patterns ensure reliable, scalable message processing in serverless systems. Think of it like a post office: FIFO queues guarantee strict ordering, while standard queues handle massive throughput. Reflect: are your queues tuned for reliability and efficiency, or do they risk duplicates and bottlenecks?', 'summary:: SQS integration patterns ensure reliable, scalable message processing in serverless systems. Think of it like a post office: FIFO queues guarantee strict ordering, while standard queues handle massive throughput. Reflect: are your queues tuned for reliability and efficiency, or do they risk duplicates and bottlenecks?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.298822', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('10f62cba-e7d3-4dd5-9fee-d32ce3313541', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_automated_incident_management_md', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_automated_incident_management_md', '**Automated Incident Management**

AWS Automated Incident Management leverages services like Security Hub, GuardDuty, EventBridge, Lambda, and Systems Manager to detect threats, trigger predefined workflows, and execute remediation steps. It reduces MTTR, enforces standardized responses, and integrates with SOC processes for visibility and auditability.', '**Best Practices:**
• Start with high-frequency, low-complexity incidents for automation.
• Maintain version-controlled automation scripts and workflows.
• Include rollback procedures for automated actions.

**Key Insight:**
- Automation enforces consistency and reduces human error.
  - Integration with detection and orchestration tools accelerates response.
  - Case management ensures traceability and accountability.

**Use Case:**
- "**EC2 Compromise** – Automatically isolate instance, capture forensic data, and notify SOC."
  - "**IAM Key Leak** – Disable compromised keys, rotate credentials, and log actions."
  - "**S3 Public Exposure** – Remove public access, alert stakeholders, and enforce bucket policies."

**Results:**
- Reduced MTTR for security incidents.
  - Improved SOC efficiency and consistency.
  - Enhanced compliance through auditable workflows.

**AWS Services:**
- "**Detection Sources** – GuardDuty, Inspector, Macie, CloudTrail, Config."
• "**Event Routing** – EventBridge rules filtering by severity, type, or resource."
• "**Remediation Actions** – Lambda functions, SSM Automation documents, Step Functions workflows."
• "**Case Management** – Integration with SOAR or ticketing systems for tracking."
• "**Notification Channels** – SNS, chatbots, email, or incident dashboards."
• "**Audit Logging** – CloudTrail and centralized logging for compliance."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.436264', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('03c290c4-215c-48dc-96f3-2e0eeee57599', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_cloud_data_lifecycle_management_md', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_cloud_data_lifecycle_management_md', '**Cloud Data Lifecycle Management**

AWS Cloud Data Lifecycle Management orchestrates the secure handling of data through its entire lifecycle—creation, storage, usage, sharing, archival, and deletion. It leverages AWS services like S3 Lifecycle Policies, Glacier, Config, and Macie to enforce governance, reduce costs, and meet compliance requirements.', '**Best Practices:**
• Align lifecycle policies with data classification and retention requirements.
• Use encryption at all stages of the lifecycle.
• Regularly review lifecycle rules for relevance and accuracy.

**Key Insight:**
- Lifecycle management reduces storage costs and security risks.
  - Automation ensures consistent enforcement across environments.
  - Integration with classification ensures appropriate handling at each stage.

**Use Case:**
- "**Cost Optimization** – Automatically move old logs to Glacier Deep Archive."
  - "**Compliance Retention** – Retain regulated data for mandated periods."
  - "**Data Minimization** – Securely delete outdated data to reduce risk."

**Results:**
- Reduced storage costs through tiered management.
  - Improved compliance and audit readiness.
  - Lower risk of data breaches from outdated data.

**AWS Services:**
- "**Data Creation** – Controlled onboarding of new data with classification and tagging."
• "**Active Use** – Secure access, encryption, and monitoring during operational use."
• "**Archival** – Transition to lower-cost storage tiers when data becomes infrequently accessed."
• "**Retention** – Maintain data for required periods based on compliance and business needs."
• "**Secure Disposal** – Permanent deletion after retention period, ensuring irrecoverability."
• "**Automation** – Lifecycle policies and workflows to enforce rules consistently."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.448083', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('fff5cbcf-bce9-457d-9837-08d501260eb2', 'fc_aws_exam_resources_cicd_merge_strategies_md', 'fc_aws_exam_resources_cicd_merge_strategies_md', '**Merge strategies**

summary:: How you merge your code is a reflection of your team''s philosophy. It''s a choice that impacts the clarity of your project''s history, the ease of your code reviews, and the simplicity of your release process. Do you prefer a clean, linear story (fast-forward or squash), or a detailed, historically accurate novel with all its subplots (three-way merge)? Understanding the trade-offs between these strategies is key to maintaining a healthy and understandable codebase.', 'summary:: How you merge your code is a reflection of your team''s philosophy. It''s a choice that impacts the clarity of your project''s history, the ease of your code reviews, and the simplicity of your release process. Do you prefer a clean, linear story (fast-forward or squash), or a detailed, historically accurate novel with all its subplots (three-way merge)? Understanding the trade-offs between these strategies is key to maintaining a healthy and understandable codebase.', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.83499', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('8df6721c-ea89-4a41-87d4-749dcca9c87f', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_cloudtrail_log_management_md', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_cloudtrail_log_management_md', '**Cloudtrail Log Management**

AWS CloudTrail Log Management involves enabling trails across all accounts and regions, securing log storage, applying retention policies, and integrating with monitoring and analysis tools. It ensures that all API activity is captured, protected, and available for operational, forensic, and compliance purposes.', '**Best Practices:**
• Enable CloudTrail in all regions and for all accounts.
• Store logs in a dedicated, access-controlled S3 bucket.
• Enable log file integrity validation.

**Key Insight:**
- Organization-wide, multi-region trails ensure complete visibility.
  - Integrity validation protects against log tampering.
  - Integration with analysis tools accelerates investigations.

**Use Case:**
- "**Security Investigations** – Trace actions taken by compromised credentials."
  - "**Compliance Audits** – Provide evidence of control operation."
  - "**Operational Troubleshooting** – Identify misconfigurations or failed API calls."

**Results:**
- Comprehensive, tamper-evident record of AWS activity.
  - Faster incident detection and response.
  - Improved compliance posture.

**AWS Services:**
- "**Trails** – Configurations that deliver CloudTrail events to S3, CloudWatch Logs, or EventBridge."
• "**Multi-Region Logging** – Captures activity from all AWS regions for full coverage."
• "**Log File Integrity Validation** – Detects tampering with delivered log files."
• "**Encryption** – SSE-KMS encryption for logs at rest."
• "**Retention Policies** – Lifecycle rules for cost-effective storage."
• "**Integration** – Connects logs to SIEM, Security Hub, or analytics platforms."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.460226', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4489f17e-d3a3-44a8-b1c1-d0fd46f8dcbc', 'fc_resources_observability_eventbridge_amazon_eventbridge_rules_md', 'fc_resources_observability_eventbridge_amazon_eventbridge_rules_md', '**Amazon Eventbridge Rules**

- step-name:: Define event pattern or schedule - step-description:: Create JSON pattern or cron/rate expression. - step-importance:: Filters events or sets timing. - step-result:: Rule triggers only when conditions are met. - step-pitfalls:: Incorrect pattern syntax. - step-traceability:: Rule definition logs. - step-example:: Pattern matching `detail.state = stopped`.', '- step-name:: Define event pattern or schedule - step-description:: Create JSON pattern or cron/rate expression. - step-importance:: Filters events or sets timing. - step-result:: Rule triggers only when conditions are met. - step-pitfalls:: Incorrect pattern syntax. - step-traceability:: Rule definition logs. - step-example:: Pattern matching `detail.state = stopped`.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.857', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('8fa79ef0-7484-4012-b78b-7e3c4f1e0b21', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_compliance_reporting_md', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_compliance_reporting_md', '**Compliance Reporting**

AWS Compliance Reporting aggregates data from services like Security Hub, AWS Config, CloudTrail, and Audit Manager to produce reports aligned with frameworks such as CIS, NIST, PCI DSS, HIPAA, and ISO 27001. These reports provide proof of control implementation, operational effectiveness, and continuous compliance.', '**Best Practices:**
• Use AWS Audit Manager for automated evidence gathering.
• Integrate compliance reporting with Security Hub for real-time updates.
• Maintain versioned report archives for historical reference.

**Key Insight:**
- Automated evidence collection reduces audit preparation time.
  - Continuous compliance monitoring prevents last-minute remediation rush.
  - Framework mapping ensures reports are relevant and targeted.

**Use Case:**
- "**Regulatory Audits** – Provide evidence for PCI DSS, HIPAA, or SOC 2 certification."
  - "**Internal Governance** – Demonstrate adherence to corporate security policies."
  - "**Customer Assurance** – Share compliance status with clients and partners."

**Results:**
- Faster, more accurate audit preparation.
  - Improved compliance posture visibility.
  - Reduced operational burden on security teams.

**AWS Services:**
- "**Framework Mapping** – Aligns AWS controls with compliance requirements."
• "**Evidence Collection** – Gathers logs, configurations, and findings from AWS services."
• "**Automated Assessments** – Uses AWS Audit Manager or Config rules to evaluate compliance."
• "**Gap Analysis** – Identifies non-compliant resources and control failures."
• "**Remediation Tracking** – Monitors progress on fixing compliance gaps."
• "**Report Generation** – Produces auditor-ready documents and dashboards."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.470529', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('89b21e7a-6319-40cc-b85f-d74817125851', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_continuous_security_improvement_md', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_continuous_security_improvement_md', '**Continuous Security Improvement**

AWS Continuous Security Improvement integrates detection, response, and governance processes into a feedback-driven cycle. It uses metrics, post-incident reviews, compliance audits, and threat intelligence to iteratively enhance configurations, policies, and workflows, ensuring resilience against emerging risks.', '**Best Practices:**
• Automate data collection for security metrics.
• Include cross-functional teams in post-incident reviews.
• Regularly update automation scripts and playbooks.

**Key Insight:**
- Security is a continuous process, not a one-time setup.
  - Metrics-driven improvement ensures measurable progress.
  - Feedback loops accelerate adaptation to new threats.

**Use Case:**
- "**SOC Optimization** – Use incident metrics to refine detection and response workflows."
  - "**Policy Hardening** – Adjust IAM policies based on Access Analyzer findings."
  - "**Threat Adaptation** – Update GuardDuty and WAF rules based on new threat intel."

**Results:**
- Stronger, more adaptive security posture.
  - Reduced incident frequency and impact.
  - Improved compliance and audit readiness.

**AWS Services:**
- "**Metrics and KPIs** – Quantitative measures of security performance (e.g., MTTR, incident volume)."
• "**Post-Incident Reviews** – Lessons learned from incidents to improve processes."
• "**Threat Intelligence** – External and internal data to anticipate new attack vectors."
• "**Automation Enhancements** – Refining automated workflows for accuracy and coverage."
• "**Compliance Audits** – Regular checks against frameworks like CIS, NIST, PCI DSS."
• "**Training and Awareness** – Continuous upskilling of security teams."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.480912', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('65c17a8c-d432-463c-811b-bca1a50ba03e', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_data_classification_standards_md', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_data_classification_standards_md', '**Data Classification Standards**

AWS Data Classification Standards establish categories (e.g., Public, Internal, Confidential, Restricted) and associated handling requirements. They enable consistent application of security controls, compliance measures, and operational practices across all AWS accounts, services, and regions.', '**Best Practices:**
• Align classification schema with the strictest applicable regulation.
• Automate tagging and enforcement using AWS Config and Lambda.
• Train staff on classification criteria and handling procedures.

**Key Insight:**
- Classification is the foundation for effective data protection.
  - Tagging enables automated enforcement of handling requirements.
  - Regular reviews ensure classifications remain accurate.

**Use Case:**
- "**Compliance Enforcement** – Apply stricter controls to data classified as Restricted."
  - "**Access Control** – Limit access to Confidential data to specific IAM roles."
  - "**Data Loss Prevention** – Use Macie to detect and alert on sensitive data in S3."

**Results:**
- Consistent application of security controls across AWS environments.
  - Improved compliance posture.
  - Reduced risk of data breaches.

**AWS Services:**
- "**Classification Levels** – Defined tiers such as Public, Internal, Confidential, Restricted."
• "**Criteria for Classification** – Sensitivity, regulatory impact, contractual obligations, business value."
• "**Labeling and Tagging** – Metadata applied to resources (e.g., S3 buckets, RDS instances) for enforcement."
• "**Handling Requirements** – Encryption, access restrictions, monitoring, retention."
• "**Review and Reclassification** – Periodic reassessment of data classification."
• "**Integration with AWS Services** – IAM, SCPs, Macie, Config for enforcement and monitoring."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.491154', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4a34a31d-9a2d-416a-9492-53579a2b2978', 'fc_aws_exam_resources_observability_trusted_advisor_recommendations_md', 'fc_aws_exam_resources_observability_trusted_advisor_recommendations_md', '**Trusted Advisor Recommendations**

summary:: Trusted Advisor is your cloud’s second opinion—scanning for misconfigurations, inefficiencies, and risks across accounts. Like a diagnostic dashboard, it offers prioritized recommendations to improve cost, performance, security, and fault tolerance. Are you optimizing proactively or reacting to outages and overspend?', 'summary:: Trusted Advisor is your cloud’s second opinion—scanning for misconfigurations, inefficiencies, and risks across accounts. Like a diagnostic dashboard, it offers prioritized recommendations to improve cost, performance, security, and fault tolerance. Are you optimizing proactively or reacting to outages and overspend?', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.071604', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d56d9e2b-4560-4880-b25f-cb8605726b42', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_data_governance_frameworks_md', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_data_governance_frameworks_md', '**Data Governance Frameworks**

AWS Data Governance Frameworks provide a structured approach to managing data lifecycle and security. They integrate compliance mandates, security controls, and operational processes to ensure that data is accurate, available, and protected, while enabling traceability and accountability across multi-account and multi-region environments.', '**Best Practices:**
• Align governance with the strictest applicable regulatory requirements.
• Automate enforcement using AWS Config, SCPs, and IAM policies.
• Regularly review and update governance policies.

**Key Insight:**
- Governance frameworks ensure consistent, compliant data management.
  - Clear roles and responsibilities reduce operational ambiguity.
  - Continuous monitoring enforces adherence to policies.

**Use Case:**
- "**Regulatory Compliance** – Implement governance aligned with GDPR or HIPAA."
  - "**Data Security** – Enforce encryption, access controls, and monitoring."
  - "**Operational Efficiency** – Standardize data handling across teams and accounts."

**Results:**
- Improved compliance posture and reduced risk.
  - Standardized data handling across the organization.
  - Enhanced trust with regulators, partners, and customers.

**AWS Services:**
- "**Governance Policies** – Rules for data handling, access, and protection."
• "**Roles and Responsibilities** – Defined ownership for data stewardship and compliance."
• "**Data Classification** – Categorization by sensitivity, regulatory impact, and business value."
• "**Access Control Models** – IAM, SCPs, and conditional access policies."
• "**Lifecycle Management** – Retention, archival, and secure disposal processes."
• "**Compliance Mapping** – Alignment with frameworks like GDPR, HIPAA, PCI DSS, ISO 27001."
• "**Monitoring and Auditing** – Continuous oversight using AWS services."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.501576', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('237bf752-0bb8-4b88-887a-bee90fbe765a', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_evidence_retention_policies_md', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_evidence_retention_policies_md', '**Evidence Retention Policies**

AWS Evidence Retention Policies establish the duration, storage location, and protection mechanisms for compliance evidence. They align with legal requirements, industry standards, and internal governance, balancing accessibility, cost, and security.', '**Best Practices:**
• Align retention periods with the strictest applicable requirement.
• Use Glacier or Deep Archive for long-term, infrequently accessed evidence.
• Document and enforce secure disposal procedures.

**Key Insight:**
- Retention policies protect against premature deletion and ensure audit readiness.
  - Lifecycle automation reduces storage costs without losing compliance.
  - Secure disposal prevents data leakage after retention ends.

**Use Case:**
- "**Regulatory Compliance** – Meet PCI DSS, HIPAA, or ISO 27001 evidence retention requirements."
  - "**Forensic Investigations** – Maintain historical logs for incident analysis."
  - "**Contractual Obligations** – Retain evidence for the duration of client agreements."

**Results:**
- Consistent, compliant evidence retention across AWS environments.
  - Reduced storage costs through tiered lifecycle management.
  - Minimized risk of unauthorized access to outdated evidence.

**AWS Services:**
- "**Retention Duration** – Time period evidence must be kept (e.g., 1, 3, 7 years)."
• "**Storage Location** – Centralized, access-controlled S3 buckets or Glacier vaults."
• "**Security Controls** – Encryption (SSE-KMS), IAM access restrictions, versioning."
• "**Data Classification** – Categorization by sensitivity and compliance framework."
• "**Lifecycle Policies** – Automated transitions to lower-cost storage tiers."
• "**Disposal Procedures** – Secure deletion methods after retention period ends."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.510738', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('a17233d8-72ca-4b8f-864a-92eb43be831f', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_executive_security_dashboards_md', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_executive_security_dashboards_md', '**Executive Security Dashboards**

AWS Executive Security Dashboards aggregate data from Security Hub, GuardDuty, Config, and other sources into a single, role-tailored view. They present KPIs, trends, and alerts in a format optimized for executives, enabling quick assessment of security health and prioritization of resources.', '**Best Practices:**
• Automate data refresh for near real-time accuracy.
• Use clear visualizations and avoid technical jargon.
• Align dashboard content with organizational goals.

**Key Insight:**
- Dashboards translate technical data into strategic insights.
  - Real-time visibility supports faster, informed decisions.
  - Customization ensures relevance to the audience.

**Use Case:**
- "**Board Presentations** – Provide concise security summaries for governance meetings."
  - "**Strategic Planning** – Identify areas needing investment or policy changes."
  - "**Crisis Management** – Monitor real-time security status during incidents."

**Results:**
- Improved executive engagement with security initiatives.
  - Faster strategic decision-making.
  - Enhanced alignment between security operations and business objectives.

**AWS Services:**
- "**Data Aggregation** – Pulls from multiple AWS accounts, regions, and services."
• "**KPI Visualization** – Displays MTTR, MTTD, compliance rates, incident volume."
• "**Compliance Status** – Shows alignment with frameworks like CIS, NIST, PCI DSS."
• "**Threat Landscape** – Highlights active threats and recent incidents."
• "**Trend Analysis** – Visualizes posture changes over time."
• "**Custom Views** – Filters and layouts tailored to executive priorities."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.521357', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('126fe8c5-5fb2-4a8e-927d-3b1f1f1baf91', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_log_analysis_and_correlation_md', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_log_analysis_and_correlation_md', '**Log Analysis And Correlation**

AWS Log Analysis and Correlation combines centralized log collection with analytics and correlation rules to detect anomalies, investigate incidents, and generate actionable insights. It often integrates with SIEM platforms or AWS-native tools like CloudWatch Logs Insights, Athena, and OpenSearch for querying and visualization.', '**Best Practices:**
• Centralize logs from all AWS accounts and regions.
• Use structured logging formats for easier parsing.
• Regularly tune correlation rules to reduce false positives.

**Key Insight:**
- Correlation across multiple log sources provides richer context for security events.
  - Normalization is critical for effective cross-source analysis.
  - Automation accelerates detection and reduces analyst workload.

**Use Case:**
- "**Threat Detection** – Correlate VPC Flow Logs with GuardDuty findings to detect data exfiltration."
  - "**Incident Investigation** – Link CloudTrail API calls with application logs to trace attacker actions."
  - "**Performance Troubleshooting** – Combine ALB logs with CloudWatch metrics to identify bottlenecks."

**Results:**
- Faster detection and investigation of security incidents.
  - Improved operational visibility.
  - Enhanced compliance reporting.

**AWS Services:**
- "**Log Sources** – CloudTrail, VPC Flow Logs, ALB/ELB logs, WAF logs, application logs."
• "**Centralized Storage** – S3 buckets, CloudWatch Logs, or OpenSearch domains."
• "**Parsing and Normalization** – Converting logs into a consistent schema for analysis."
• "**Correlation Rules** – Logic to link related events across sources."
• "**Anomaly Detection** – Identifying deviations from normal patterns."
• "**Visualization** – Dashboards and reports for SOC and compliance teams."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.531442', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('885e55e2-2405-4bba-b122-b2152a65e1c1', 'fc_aws_exam_resources_serverless_failure_handling_design_md', 'fc_aws_exam_resources_serverless_failure_handling_design_md', '**Failure handling design**

summary:: Failure handling design ensures serverless systems recover gracefully from errors. Think of it like airbags in a car: you hope never to use them, but when failure strikes, they protect lives. Reflect: do your current architectures anticipate failure as a certainty or treat it as an exception?', 'summary:: Failure handling design ensures serverless systems recover gracefully from errors. Think of it like airbags in a car: you hope never to use them, but when failure strikes, they protect lives. Reflect: do your current architectures anticipate failure as a certainty or treat it as an exception?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.14316', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('85b4348a-9127-4a90-886f-3933b545d7c5', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_siem_integration_md', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_siem_integration_md', '**Siem Integration**

AWS SIEM Integration aggregates logs and findings from services like CloudTrail, GuardDuty, Security Hub, and VPC Flow Logs into SIEM platforms such as Splunk, QRadar, or Elastic SIEM. This centralization supports threat detection, incident response, and compliance audits with enriched context and correlation capabilities.', '**Best Practices:**
• Use AWS-native services (Kinesis, Firehose) for scalable log delivery.
• Normalize AWS logs to SIEM schema before ingestion.
• Regularly tune correlation rules to reduce false positives.

**Key Insight:**
- SIEM integration extends AWS visibility into enterprise-wide security monitoring.
  - Normalization is critical for effective cross-source correlation.
  - Automation accelerates response and reduces analyst workload.

**Use Case:**
- "**Centralized Threat Detection** – Correlate AWS GuardDuty findings with on-prem firewall logs."
  - "**Compliance Auditing** – Produce PCI DSS or ISO 27001 reports from aggregated AWS and enterprise logs."
  - "**Incident Investigation** – Trace attacker activity across AWS and corporate networks."

**Results:**
- Improved threat detection through enriched event context.
  - Faster incident investigation and response.
  - Enhanced compliance reporting capabilities.

**AWS Services:**
- "**Log Ingestion** – Streaming AWS logs to SIEM via Kinesis, Firehose, or direct API."
• "**Normalization** – Mapping AWS log formats to SIEM schemas."
• "**Correlation Rules** – Linking AWS events with other enterprise data sources."
• "**Dashboards and Alerts** – Visualizing AWS security posture and triggering notifications."
• "**Compliance Reporting** – Generating framework-aligned reports from integrated data."
• "**Automation Hooks** – Triggering SOAR playbooks from SIEM alerts."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.542377', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0124bad8-1cc4-4b76-9a4f-da517defa917', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_soar_integration_md', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_soar_integration_md', '**Soar Integration**

SOAR Integration enables AWS services like GuardDuty, Security Hub, and CloudTrail to feed standardized findings into SOAR platforms (e.g., Splunk Phantom, Palo Alto Cortex XSOAR). These platforms orchestrate multi-step workflows, automate repetitive tasks, and provide centralized dashboards for SOC operations.', '**Best Practices:**
• Use ASFF for consistent data exchange.
• Start with high-value, low-risk automated actions.
• Maintain updated connectors and API credentials.

**Key Insight:**
- SOAR integration extends AWS security capabilities into enterprise-wide orchestration.
  - Reduces manual workload for SOC teams.
  - Improves incident response consistency and speed.

**Use Case:**
- "**Multi-Tool Response** – Coordinate AWS and on-premises security tools in a single workflow."
  - "**Automated Remediation** – Trigger SOAR playbooks to isolate compromised resources."
  - "**Compliance Reporting** – Generate audit-ready reports from integrated incident data."

**Results:**
- Faster, coordinated incident response across environments.
  - Improved SOC efficiency and reduced MTTR.
  - Enhanced compliance through centralized reporting.

**AWS Services:**
- "**Data Ingestion** – Pull findings from AWS services via APIs or EventBridge."
• "**Normalization** – Convert AWS findings (ASFF) into SOAR-compatible formats."
• "**Playbook Execution** – Trigger automated workflows for incident handling."
• "**Case Management** – Track incidents from detection to resolution."
• "**Integration Connectors** – Prebuilt or custom connectors for AWS services."
• "**Reporting and Metrics** – Measure MTTR, incident volume, and automation effectiveness."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.553842', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c61f5eb5-d5fb-47c6-8808-077e4f26d15e', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_security_metrics_and_kpis_md', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_security_metrics_and_kpis_md', '**Security Metrics And Kpis**

Security Metrics and KPIs quantify the effectiveness of security controls, processes, and incident response in AWS environments. They enable data-driven decision-making, help prioritize improvements, and demonstrate compliance to stakeholders and auditors.', '**Best Practices:**
• Automate metric collection using AWS services like CloudWatch, Security Hub, and Config.
• Use dashboards for real-time visibility.
• Review and adjust KPIs regularly to reflect evolving priorities.

**Key Insight:**
- Metrics provide objective evidence of security performance.
  - KPIs align security efforts with organizational goals.
  - Continuous tracking enables proactive risk management.

**Use Case:**
- "**SOC Performance Tracking** – Measure detection and response efficiency."
  - "**Compliance Monitoring** – Track adherence to frameworks like CIS, NIST, PCI DSS."
  - "**Risk Reduction Measurement** – Quantify improvements after implementing new controls."

**Results:**
- Improved decision-making through data-driven insights.
  - Enhanced accountability and transparency.
  - Demonstrable compliance and security improvements.

**AWS Services:**
- "**MTTR (Mean Time to Respond)** – Average time to contain and remediate incidents."
• "**MTTD (Mean Time to Detect)** – Average time to identify security events."
• "**Incident Volume** – Number of incidents over a defined period."
• "**Policy Compliance Rate** – Percentage of resources compliant with defined policies."
• "**Vulnerability Remediation Time** – Time taken to patch or mitigate vulnerabilities."
• "**False Positive Rate** – Percentage of alerts that are non-actionable."
• "**Coverage Metrics** – Percentage of AWS accounts, regions, and services monitored."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.565353', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ef994351-2301-4b14-8867-0ea94a78df3f', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_security_posture_reporting_md', 'fc_aws_security_aws_security_data_and_monitoring_security_orchestration_security_posture_reporting_md', '**Security Posture Reporting**

AWS Security Posture Reporting compiles data from services like Security Hub, GuardDuty, Config, and CloudTrail into structured outputs that highlight strengths, weaknesses, and areas for improvement. It supports decision-making, compliance audits, and continuous improvement initiatives.', '**Best Practices:**
• Automate report generation and distribution.
• Customize content for technical vs. executive audiences.
• Include both current status and historical trends.

**Key Insight:**
- Reporting transforms raw security data into actionable intelligence.
  - Tailored reports improve stakeholder engagement and decision-making.
  - Trend analysis supports proactive risk management.

**Use Case:**
- "**Executive Briefings** – Provide leadership with high-level security summaries."
  - "**Audit Preparation** – Deliver evidence of compliance to auditors."
  - "**Operational Reviews** – Help SOC teams prioritize remediation efforts."

**Results:**
- Improved visibility into security posture.
  - Faster, more informed decision-making.
  - Enhanced compliance readiness.

**AWS Services:**
- "**Data Sources** – Security Hub findings, GuardDuty alerts, Config compliance status, CloudTrail logs."
• "**Metrics Integration** – Incorporates KPIs such as MTTR, MTTD, compliance rates."
• "**Compliance Mapping** – Aligns findings with frameworks like CIS, NIST, PCI DSS."
• "**Visualization Tools** – QuickSight dashboards, partner BI tools, or custom reports."
• "**Distribution Channels** – Scheduled email reports, executive summaries, SOC dashboards."
• "**Historical Trends** – Tracks posture changes over time for improvement tracking."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.575975', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('109e21d0-65eb-4518-b1da-790dafeac950', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_aws_cloudtrail_md', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_aws_cloudtrail_md', '**Aws Cloudtrail**

AWS CloudTrail is a logging service that records account activity across AWS services. It captures API calls, CLI commands, SDK actions, and console events, storing them in S3 and optionally forwarding to CloudWatch or EventBridge for analysis and alerting.', '**Best Practices:**
• Store logs in a centralized S3 bucket with versioning and encryption
• Enable multi-region trails for complete visibility
• Use CloudTrail Insights to detect anomalies automatically

**Key Insight:**
- CloudTrail provides immutable, timestamped records for accountability
  - Integration with analytics tools enables proactive threat detection

**Use Case:**
- Audit IAM role changes and access attempts across accounts
  - Detect unusual API activity indicating possible credential compromise
  - Analyze historical activity for incident investigation and compliance reporting

**Results:**
- Improved auditability and compliance posture
  - Faster incident response through historical activity analysis

**AWS Services:**
- Event History – Viewable, searchable record of past 90 days of management events
• Trails – Configurable streams of events delivered to S3, CloudWatch Logs, or EventBridge
• CloudTrail Lake – Managed data lake for long-term storage and analysis of activity logs
• Insights – Detects unusual API call patterns and error rates
• Advanced Event Selectors – Filter events by resource type, operation, or user
• Integration – Compatible with SIEMs, Athena, and third-party analytics tools', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.586315', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e8fd70f8-2593-4e63-accb-cd479d4e6518', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_amazon_inspector_md', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_amazon_inspector_md', '**Amazon Inspector**

Amazon Inspector automatically discovers eligible resources such as Amazon EC2 instances, container images in Amazon ECR, and AWS Lambda functions. It continuously assesses these resources for known vulnerabilities (CVEs) and network exposure risks, rescanning automatically when changes occur (e.g., new package installation, patching, or publication of a new CVE). Findings include detailed vulnerability information, affected resources, and remediation recommendations. Inspector integrates with AWS Security Hub for centralized visibility and with Amazon EventBridge for automated remediation workflows.', '**Best Practices:**
• Enable Inspector in all AWS regions and accounts.
• Integrate with patch management workflows.
• Regularly review and act on high-severity findings.
• Use delegated admin for centralized control.

**Key Insight:**
- Inspector provides agentless, continuous vulnerability assessment.
  - Automatic rescanning ensures up-to-date vulnerability status.
  - Integration with Security Hub centralizes vulnerability management.

**Use Case:**
- "**Vulnerability Management** – Identify and prioritize vulnerabilities in workloads."
  - "**Network Exposure Detection** – Detect publicly reachable resources unintentionally exposed."
  - "**Compliance Support** – Provide evidence for security audits and compliance frameworks."

**Results:**
- Reduced vulnerability exposure time.
  - Improved compliance posture.
  - Streamlined vulnerability remediation process.

**AWS Services:**
- "**Resource Discovery** – Automatic identification of EC2 instances, ECR container images, and Lambda functions."
• "**Continuous Scanning** – Ongoing assessment without manual scheduling."
• "**Vulnerability Database** – CVE-based detection with AWS-managed updates."
• "**Network Reachability Analysis** – Detects unintended network exposure."
• "**Risk Scoring** – Environment-specific severity scoring."
• "**Integration Points** – Security Hub, EventBridge, AWS Organizations."
• "**Delegated Administrator Support** – Centralized management across accounts."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.618197', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('8e2c40b7-0e71-4da6-8910-5f193aa51b82', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_amazon_macie_md', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_amazon_macie_md', '**Amazon Macie**

Amazon Macie automatically provides an inventory of S3 buckets, evaluates their security and access controls, and monitors them for potential data security risks such as public access or unencrypted storage. It can perform automated sensitive data discovery across the S3 environment or run targeted discovery jobs. Findings include details about the type of sensitive data detected (e.g., PII, financial data, credentials), the location, and recommended remediation steps. Macie integrates with AWS Security Hub for centralized visibility and with Amazon EventBridge for automated workflows.', '**Best Practices:**
• Enable Macie in all AWS regions where S3 is used.
• Use both managed and custom data identifiers for comprehensive coverage.
• Integrate with automated remediation workflows for high-risk findings.
• Regularly review and update data identifiers to match evolving data types.

**Key Insight:**
- Macie provides continuous visibility into the security posture of S3 data.
  - Custom identifiers allow detection of organization-specific sensitive data.
  - Integration with Security Hub centralizes sensitive data risk management.

**Use Case:**
- "**Compliance Auditing** – Demonstrate adherence to data protection regulations (e.g., GDPR, HIPAA, PCI DSS)."
  - "**Data Exposure Prevention** – Detect and remediate publicly accessible or unencrypted S3 buckets containing sensitive data."
  - "**Incident Response** – Identify and respond to data leaks or unauthorized access."

**Results:**
- Reduced risk of sensitive data exposure.
  - Improved compliance posture.
  - Faster detection and remediation of data security issues.

**AWS Services:**
- "**S3 Bucket Inventory** – Automatic listing and evaluation of all S3 buckets."
• "**Automated Sensitive Data Discovery** – Continuous sampling and scanning of S3 objects for sensitive data."
• "**Custom Data Identifiers** – User-defined patterns for detecting organization-specific sensitive data."
• "**Managed Data Identifiers** – AWS-provided patterns for common sensitive data types."
• "**Findings** – Detailed reports on detected sensitive data and security risks."
• "**Integration Points** – Security Hub, EventBridge, SIEM/SOAR platforms."
• "**Multi-Account Management** – Organization-wide enablement via delegated administrator."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.629463', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('61dbd448-d1c3-4175-ac25-6ec85727be14', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_automated_threat_response_md', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_automated_threat_response_md', '**Automated Threat Response**

Automated Threat Response uses AWS native services such as EventBridge, Lambda, Systems Manager, and Step Functions to trigger and execute remediation steps when a threat is detected. This approach minimizes human delay, enforces consistent responses, and integrates with SOC processes.', '**Best Practices:**
• Start with low-risk automated actions before expanding scope.
• Use tagging to target automation to specific resources.
• Maintain version-controlled remediation scripts.

**Key Insight:**
- Automation reduces MTTR and enforces consistent incident handling.
  - Integration with detection services enables proactive defense.
  - Playbooks codify best practices into executable workflows.

**Use Case:**
- "**EC2 Isolation** – Quarantine compromised instances by modifying security groups."
  - "**IAM Key Revocation** – Disable compromised access keys upon detection."
  - "**S3 Public Access Removal** – Automatically remove public ACLs from sensitive buckets."

**Results:**
- Faster containment of threats.
  - Reduced operational burden on SOC teams.
  - Improved consistency in incident response.

**AWS Services:**
- "**Detection Sources** – GuardDuty, Security Hub, Inspector, Macie, CloudWatch alarms."
• "**Event Routing** – EventBridge rules filtering by finding type, severity, or resource."
• "**Remediation Actions** – Lambda functions, SSM Automation documents, Step Functions workflows."
• "**Notification Channels** – SNS topics, chatbots, ticketing systems."
• "**Integration Points** – SIEM/SOAR platforms, incident management tools."
• "**Security Controls** – IAM roles and permissions for automation execution."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.640331', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('94852d74-6668-4639-86a0-df461537cda2', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_incident_response_playbooks_md', 'fc_aws_security_aws_security_data_and_monitoring_threat_detection_services_incident_response_playbooks_md', '**Incident Response Playbooks**

AWS Incident Response Playbooks define step-by-step procedures for handling specific security events. They integrate detection sources like GuardDuty and Security Hub with automation tools such as Lambda, Systems Manager, and Step Functions to execute predefined actions, reducing MTTR and ensuring compliance.', '**Best Practices:**
• Test playbooks regularly in staging environments.
• Include clear decision points for human intervention.
• Align playbooks with compliance and regulatory requirements.

**Key Insight:**
- Playbooks standardize incident handling across teams.
  - Automation enforces consistency and reduces response time.
  - Continuous improvement is essential for evolving threats.

**Use Case:**
- "**EC2 Compromise** – Isolate instance, capture forensic data, terminate malicious processes."
  - "**IAM Key Compromise** – Disable keys, investigate usage, rotate credentials."
  - "**S3 Data Leak** – Remove public access, notify stakeholders, review access logs."

**Results:**
- Faster, more consistent incident resolution.
  - Reduced MTTR and improved SOC efficiency.
  - Enhanced compliance and audit readiness.

**AWS Services:**
- "**Detection Triggers** – GuardDuty findings, CloudWatch alarms, Security Hub alerts."
• "**Decision Points** – Criteria for automated vs. manual intervention."
• "**Remediation Steps** – Actions to contain and resolve the incident."
• "**Communication Plan** – Notifications to SOC, stakeholders, and compliance teams."
• "**Automation Scripts** – Lambda functions, SSM documents, Step Functions workflows."
• "**Post-Incident Review** – Lessons learned and playbook refinement."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.6605', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('fd8e85c3-0210-4a3b-ac8b-dbe2314ec044', 'fc_aws_security_aws_security_data_and_monitoring_threat_intelligence_automation_guardduty_custom_threat_lists_md', 'fc_aws_security_aws_security_data_and_monitoring_threat_intelligence_automation_guardduty_custom_threat_lists_md', '**Guardduty Custom Threat Lists**

A GuardDuty Custom Threat List is a user-defined set of IP addresses or domains stored in an S3 bucket and referenced by GuardDuty. When GuardDuty detects activity involving these IOCs, it generates findings. This extends GuardDuty’s native detection capabilities with organization-specific intelligence.', '**Best Practices:**
• Use automation (Lambda, EventBridge) to refresh lists from trusted feeds.
• Apply strict access controls to the S3 bucket hosting the list.
• Regularly review and prune outdated IOCs.

**Key Insight:**
- Custom lists tailor GuardDuty to the organization’s unique threat landscape.
  - Automation ensures timely updates and reduces analyst workload.
  - Validation prevents ingestion of malformed or irrelevant data.

**Use Case:**
- "**Internal IOC Integration** – Add IPs from internal incident investigations."
  - "**Third-Party Feed Application** – Integrate commercial threat feeds for targeted detection."
  - "**Partner Network Monitoring** – Detect traffic to/from known risky partner infrastructure."

**Results:**
- Enhanced detection of targeted threats.
  - Reduced dwell time for known malicious activity.
  - Improved SOC efficiency through focused alerts.

**AWS Services:**
- "**Threat List File** – CSV or TXT file containing IPs or domains."
• "**S3 Bucket Storage** – Secure location for hosting the threat list."
• "**GuardDuty Detector** – The active GuardDuty instance referencing the list."
• "**Update Mechanism** – Manual upload or automated pipeline from threat feeds."
• "**Validation** – Ensuring file format and data integrity."
• "**Findings Generation** – GuardDuty alerts triggered by matches."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.67095', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('3c4c5083-8211-4e2e-91f4-e7dfe5e395b5', 'fc_aws_security_aws_security_data_and_monitoring_threat_intelligence_automation_threat_intelligence_feeds_md', 'fc_aws_security_aws_security_data_and_monitoring_threat_intelligence_automation_threat_intelligence_feeds_md', '**Threat Intelligence Feeds**

AWS Threat Intelligence Feeds provide actionable data that can be ingested into services like GuardDuty, WAF, Security Hub, and SIEM platforms. They enable proactive defense by identifying known malicious activity and enriching security events with context for faster triage and remediation.', '**Best Practices:**
• Use multiple feed sources to improve coverage.
• Automate feed ingestion and distribution to detection systems.
• Regularly review and prune outdated IOCs.

**Key Insight:**
- Threat intelligence enhances detection capabilities beyond native AWS baselines.
  - IOC enrichment accelerates incident triage.
  - Feed quality and freshness directly impact detection accuracy.

**Use Case:**
- "**Proactive Blocking** – Use WAF IP sets to block known malicious IPs."
  - "**Alert Enrichment** – Add IOC context to GuardDuty or SIEM alerts for faster investigation."
  - "**Threat Hunting** – Search historical logs for activity linked to known IOCs."

**Results:**
- Improved detection of known threats.
  - Faster, more accurate incident investigations.
  - Reduced dwell time for malicious actors.

**AWS Services:**
- "**Indicators of Compromise (IOCs)** – IPs, domains, URLs, file hashes linked to malicious activity."
• "**TTPs** – Behavioral patterns and attack methods from frameworks like MITRE ATTandCK."
• "**Feed Sources** – Commercial providers, open-source intelligence (OSINT), ISACs, government agencies."
• "**Integration Points** – GuardDuty threat lists, WAF IP sets, SIEM enrichment pipelines."
• "**Update Frequency** – Real-time, hourly, or daily updates depending on source."
• "**Confidence Scoring** – Ratings indicating reliability of the intelligence."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.682815', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('17a1b7f7-2b0b-4f02-82da-1b605c899396', 'fc_aws_security_aws_security_data_and_monitoring_threat_intelligence_automation_waf_ip_set_management_md', 'fc_aws_security_aws_security_data_and_monitoring_threat_intelligence_automation_waf_ip_set_management_md', '**Waf Ip Set Management**

An AWS WAF IP Set is a reusable object containing IP addresses or ranges that can be referenced in multiple WAF rules. Managing IP sets effectively allows security teams to rapidly respond to threats, integrate automated threat feeds, and maintain consistent access control policies across applications.', '**Best Practices:**
• Automate updates from vetted threat intelligence sources.
• Apply least privilege by blocking only confirmed malicious IPs.
• Monitor WAF logs to validate IP set effectiveness.

**Key Insight:**
- IP sets centralize IP-based access control for reuse across rules.
  - Automation ensures timely updates and reduces manual errors.
  - Version tracking supports compliance and incident investigations.

**Use Case:**
- "**Threat Blocking** – Block malicious IPs from threat intelligence feeds."
  - "**Geo-Restriction** – Allow or block traffic from specific countries."
  - "**Partner Whitelisting** – Permit only known partner IP ranges."

**Results:**
- Faster response to emerging threats.
  - Consistent IP-based access control across applications.
  - Reduced attack surface at the edge.

**AWS Services:**
- "**IP Set** – A named collection of IP addresses or CIDR ranges."
• "**Scope** – Regional or CloudFront distribution scope."
• "**Association** – Linking IP sets to WAF rules in WebACLs."
• "**Update Mechanism** – Manual updates or automated pipelines."
• "**Integration** – Feeds from GuardDuty, threat intel, or custom sources."
• "**Version Control** – Tracking changes to IP sets for auditability."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.696676', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('73bb5ac0-54a8-437d-ba22-e1a20ed2425b', 'fc_aws_security_aws_security_data_and_monitoring_threat_intelligence_automation_waf_rule_automation_md', 'fc_aws_security_aws_security_data_and_monitoring_threat_intelligence_automation_waf_rule_automation_md', '**Waf Rule Automation**

AWS WAF Rule Automation leverages services like Lambda, EventBridge, and API Gateway to dynamically adjust WAF rules based on real-time threat data, compliance requirements, or operational triggers. It reduces manual intervention, accelerates response to emerging threats, and ensures consistent security posture.', '**Best Practices:**
• Test automated rules in count mode before enforcing blocks.
• Use tagging to track automated vs. manual rules.
• Implement rollback procedures for faulty rules.

**Key Insight:**
- Automation reduces MTTR for web application threats.
  - Integration with threat intel feeds enables proactive defense.
  - Rule versioning and logging support auditability.

**Use Case:**
- "**Threat Feed Integration** – Automatically block IPs from GuardDuty or external feeds."
  - "**Compliance Enforcement** – Enforce geo-blocking or rate limits based on policy."
  - "**Incident Response** – Deploy temporary block rules during active attacks."

**Results:**
- Faster deployment of protective controls.
  - Reduced manual workload for SOC teams.
  - Consistent enforcement of security policies.

**AWS Services:**
- "**WebACL** – The container for WAF rules applied to resources."
• "**Rule Groups** – Collections of rules that can be reused across WebACLs."
• "**Managed Rules** – AWS or partner-provided rule sets for common threats."
• "**Custom Rules** – Organization-specific rules for tailored protection."
• "**Automation Triggers** – EventBridge events, Lambda functions, CI/CD pipelines."
• "**Integration Points** – Threat intelligence feeds, GuardDuty findings, SIEM alerts."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.706025', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('23dce14b-240e-4c7a-897e-f14ce94d55d0', 'fc_resources_security_aws_security_aws_security_md', 'fc_resources_security_aws_security_aws_security_md', '**Aws Security**

AWS Security provides a comprehensive set of services and features to help organizations protect their cloud environments. This includes identity and access control (IAM, IAM Identity Center), data encryption (KMS, CloudHSM), network protection (VPC Security, WAF, Shield), threat detection (GuardDuty, Inspector, Macie), compliance monitoring (Config, Audit Manager), and centralized visibility (Security Hub, Security Lake). AWS also offers guidance, automation, and integrations to embed security into every stage of the cloud lifecycle.', '**Best Practices:**
• Enable multi-region GuardDuty, Security Hub, and Config.
• Apply least privilege and enforce MFA for all identities.
• Encrypt all sensitive data at rest and in transit.
• Automate remediation for high-confidence findings.

**Key Insight:**
- AWS Security is a layered approach combining people, processes, and technology.
  - Centralized visibility improves detection and response times.
  - Security should be embedded into every stage of the cloud lifecycle.

**Use Case:**
- "**Regulatory Compliance** – Implement controls to meet PCI DSS, HIPAA, ISO 27001, FedRAMP."
  - "**Threat Detection and Response** – Use GuardDuty and Security Hub for continuous monitoring and remediation."
  - "**Data Protection** – Encrypt sensitive data at rest and in transit using KMS and ACM."
  - "**Identity Governance** – Enforce least privilege and MFA for all accounts."

**Results:**
- Strong, compliant, and resilient AWS security posture.
  - Reduced risk of breaches and compliance violations.
  - Faster incident detection and remediation.

**AWS Services:**
- "**Shared Responsibility Model** – Defines AWS vs. customer security responsibilities."
• "**Identity and Access Management** – IAM, IAM Identity Center, Access Analyzer."
• "**Data Protection** – AWS KMS, CloudHSM, Secrets Manager, Macie."
• "**Network Protection** – VPC Security Groups, AWS WAF, AWS Shield, AWS Firewall Manager."
• "**Threat Detection** – GuardDuty, Inspector, Detective."
• "**Compliance and Audit** – AWS Config, Audit Manager, Artifact."
• "**Centralized Security Visibility** – Security Hub, Security Lake."
• "**Incident Response** – EventBridge, Systems Manager, Lambda automation."
• "**Security Automation** – Infrastructure as Code with security guardrails, automated remediation."
• "**Security Training and Guidance** – AWS Well-Architected Security Pillar, Security Essentials."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.716048', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('74f60c99-c07d-4a76-b26a-b71ea1b1f09a', 'fc_resources_security_aws_security_aws_shared_responsibility_model_md', 'fc_resources_security_aws_security_aws_shared_responsibility_model_md', '**Aws Shared Responsibility Model**

In the AWS Shared Responsibility Model, AWS is responsible for protecting the infrastructure that runs all AWS services, including hardware, software, networking, and facilities. Customers are responsible for securing their data, managing identity and access, configuring services securely, and meeting compliance requirements for their workloads. The model provides flexibility and control to customers while ensuring AWS maintains a secure and compliant cloud infrastructure.', '**Best Practices:**
• Review AWS’s Shared Responsibility Model for each service used.
• Implement strong IAM, encryption, and monitoring for customer-managed areas.
• Use AWS compliance documentation to map responsibilities to frameworks.

**Key Insight:**
- AWS secures the infrastructure; customers secure their workloads.
  - Responsibilities vary by service type and configuration.
  - Misunderstanding the model can lead to security gaps.

**Use Case:**
- "**IaaS Workload** – Customer manages OS, applications, and network security; AWS manages physical and virtualization layers."
  - "**PaaS Database** – AWS manages OS and database engine; customer manages data encryption, access control, and query security."
  - "**SaaS Email Service** – AWS manages the entire stack; customer manages data classification and access permissions."

**Results:**
- Clear understanding of security responsibilities.
  - Reduced risk of misconfigurations and compliance failures.
  - Improved alignment between AWS and customer security controls.

**AWS Services:**
- "**Security of the Cloud** – AWS responsibilities: physical security, infrastructure, networking, hypervisor, and managed service layers."
• "**Security in the Cloud** – Customer responsibilities: data protection, identity and access management, OS and application patching, network configuration."
• "**Service Model Impact** – Responsibility shifts depending on whether the service is IaaS (e.g., EC2), PaaS (e.g., RDS), or SaaS (e.g., WorkMail)."
• "**Compliance Alignment** – Shared responsibility extends to IT controls; some are fully AWS-managed, some are customer-managed, and some are shared."
• "**Customization** – Customers decide how to configure and secure their workloads within AWS’s secure infrastructure."
• "**Control Mapping** – AWS provides documentation mapping responsibilities to compliance frameworks."', 'Security', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.725801', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('2f358aff-d980-43cb-aafe-18b67548f8f8', 'fc_aws_exam_resources_cicd_ci_cd_toolchain_md', 'fc_aws_exam_resources_cicd_ci_cd_toolchain_md', '**CI/CD toolchain**

A CI/CD pipeline is the automated assembly line for your software. The AWS Code* suite of tools provides all the stations for this assembly line, from source control to build, test, and deploy. Think of CodePipeline as the conveyor belt, CodeCommit as the parts warehouse, CodeBuild as the robotic assembly arm, and CodeDeploy as the final delivery truck. Mastering this toolchain allows you to build, test, and release software with speed, consistency, and reliability.', '**Best Practices:**
• Version your pipeline definitions as code (using CloudFormation or Terraform) and store them in the same repository as your application. This ensures your pipeline evolves with your app.
• Use separate pipelines for different environments (e.g., a `dev` pipeline, a `prod` pipeline) or use a single pipeline with manual approval gates for promoting builds between environments.

**Key Insight:**
The power of the AWS Code* suite lies in its deep integration. The services are designed to work together seamlessly, providing a smooth, end-to-end automation experience.

**Use Case:**
A development team is building a new web application and needs to establish a fully automated continuous integration and continuous delivery (CI/CD) pipeline. Their current process involves manual builds and deployments, which is slow and error-prone. The goal is to create a pipeline that automatically builds and tests the application on every code change and deploys it to a staging environment.

**Results:**
The development team dramatically increased their release velocity and reduced deployment errors. They can now release new features with confidence, knowing that every change has passed through a consistent, automated quality gate.

**AWS Services:**
- "AWS CodeCommit - A fully-managed source control service that hosts secure and private Git repositories."
• "AWS CodeBuild - A fully-managed continuous integration service that compiles source code, runs tests, and produces software packages that are ready to deploy."
• "AWS CodeDeploy - A fully-managed deployment service that automates software deployments to a variety of compute services such as Amazon EC2, AWS Fargate, AWS Lambda, and your on-premises servers."
• "AWS CodePipeline - A fully-managed continuous delivery service that helps you automate your release pipelines for fast and reliable application and infrastructure updates."', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.75799', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('90351d98-f015-4ded-b099-4c7b5211ba48', 'fc_aws_exam_resources_cicd_codeguru_review_md', 'fc_aws_exam_resources_cicd_codeguru_review_md', '**CodeGuru review**

summary:: What if you could have a seasoned AWS expert review every line of your code, pointing out subtle bugs, security vulnerabilities, and performance pitfalls before they ever reach production? That''s Amazon CodeGuru. It''s an AI-powered developer tool that acts as an automated code reviewer and application profiler, helping you catch issues early, improve your code quality, and learn AWS best practices along the way.', 'summary:: What if you could have a seasoned AWS expert review every line of your code, pointing out subtle bugs, security vulnerabilities, and performance pitfalls before they ever reach production? That''s Amazon CodeGuru. It''s an AI-powered developer tool that acts as an automated code reviewer and application profiler, helping you catch issues early, improve your code quality, and learn AWS best practices along the way.', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.768547', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('b406cf6b-7663-43fb-8aa9-07636e630102', 'fc_resources_observability_eventbridge_amazon_eventbridge_scheduling_md', 'fc_resources_observability_eventbridge_amazon_eventbridge_scheduling_md', '**Amazon Eventbridge Scheduling**

- step-name:: Select target - step-description:: Choose AWS service, Lambda, Step Functions, or API. - step-importance:: Defines the action taken on schedule. - step-result:: Target invoked at scheduled time. - step-pitfalls:: Missing permissions to invoke target. - step-traceability:: Target configuration logs. - step-example:: Lambda function for daily data aggregation.', '- step-name:: Select target - step-description:: Choose AWS service, Lambda, Step Functions, or API. - step-importance:: Defines the action taken on schedule. - step-result:: Target invoked at scheduled time. - step-pitfalls:: Missing permissions to invoke target. - step-traceability:: Target configuration logs. - step-example:: Lambda function for daily data aggregation.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.870365', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('9afc135b-a9d9-4568-8534-ab4e5323ab56', 'fc_aws_exam_resources_cicd_continuous_delivery_md', 'fc_aws_exam_resources_cicd_continuous_delivery_md', '**Continuous delivery**

Continuous Delivery is not about deploying to production 100 times a day. It''s the discipline of ensuring that *every* change—every commit—is a potential production release. It''s the practice of keeping your software in a constant state of readiness. Imagine a world where the decision to release is a business decision, not a technical one, because the technical hurdles have been automated away. That is the promise and the power of Continuous Delivery.', '**Best Practices:**
• ''Your pipeline should be able to answer the question: "What version of our application is running in each environment?" This requires robust versioning and tagging of your build artifacts.''
• Ensure your deployment process is fully automated and repeatable. A human should only be involved to make the approval decision, not to perform manual steps in the deployment itself.

**Key Insight:**
Continuous Integration is about building and testing your code. Continuous Delivery is about ensuring that code is always in a releasable state.

**Use Case:**
A company has a mature CI/CD pipeline that automatically builds, tests, and deploys their application to a staging environment. However, the final deployment to production is a manual, stressful, all-hands-on-deck event that happens once every two weeks. This process is slow and risky. The goal is to evolve their process from simple CI/CD to true Continuous Delivery, where any validated build can be released to production at any time.

**Results:**
The company is now able to release new features and bug fixes to customers on demand. Release anxiety is eliminated, and the team''s DORA metrics (Deployment Frequency, Lead Time for Changes) have improved dramatically.

**AWS Services:**
- "Continuous Delivery (CD) - A software development discipline where you build software in such a way that the software can be released to production at any time."
• "Release Candidate - A build artifact that has passed all automated quality gates and is considered ready for release to production."
• "Feature Flags (or Toggles) - A technique that allows you to turn features of your application on or off without deploying new code. It decouples deployment from release."
• "DORA Metrics - A set of four key metrics for measuring the performance of a software development team: Deployment Frequency, Lead Time for Changes, Mean Time to Recovery (MTTR), and Change Failure Rate."', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.778285', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c80338ac-b583-4489-8c94-8716117935d1', 'fc_resources_cicd_deployment_patterns_appspec_hooks_md', 'fc_resources_cicd_deployment_patterns_appspec_hooks_md', '**AppSpec hooks**

summary:: A deployment is not a single event; it''s a carefully choreographed dance with many steps. The AppSpec file is your choreography sheet, and its lifecycle hooks are the specific dance moves. These hooks give you precise control over the deployment process, allowing you to run custom scripts at critical moments—to stop your service, run integration tests, warm up your application, or perform a final health check—transforming your deployment from a blunt instrument into a precision tool.', 'summary:: A deployment is not a single event; it''s a carefully choreographed dance with many steps. The AppSpec file is your choreography sheet, and its lifecycle hooks are the specific dance moves. These hooks give you precise control over the deployment process, allowing you to run custom scripts at critical moments—to stop your service, run integration tests, warm up your application, or perform a final health check—transforming your deployment from a blunt instrument into a precision tool.', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.791234', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('2d0be95d-f686-40aa-b5de-dbb480d10135', 'fc_resources_cicd_deployment_patterns_codedeploy_types_md', 'fc_resources_cicd_deployment_patterns_codedeploy_types_md', '**CodeDeploy types**

summary:: AWS CodeDeploy is your deployment Swiss Army knife, offering different tools for different jobs. It''s not just one service, but a flexible engine that can perform fundamentally different types of deployments. Do you need to update a fleet of existing servers (In-Place), or do you want to perform a seamless, zero-downtime traffic shift for your Lambda, ECS, or EC2 applications (Blue/Green)? Understanding these two core deployment types is key to leveraging the full power of CodeDeploy.', 'summary:: AWS CodeDeploy is your deployment Swiss Army knife, offering different tools for different jobs. It''s not just one service, but a flexible engine that can perform fundamentally different types of deployments. Do you need to update a fleet of existing servers (In-Place), or do you want to perform a seamless, zero-downtime traffic shift for your Lambda, ECS, or EC2 applications (Blue/Green)? Understanding these two core deployment types is key to leveraging the full power of CodeDeploy.', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.802591', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d74f8397-ed2c-42f5-9363-519b1716fa4d', 'fc_resources_containers_eks_operations_eks_storage_csi_md', 'fc_resources_containers_eks_operations_eks_storage_csi_md', '**EKS storage CSI**

Containers are ephemeral, but your data is not. How do you run a database or a stateful application in Kubernetes? The answer lies in the Container Storage Interface (CSI), a standard that decouples storage systems from Kubernetes itself. In EKS, this means you can seamlessly connect your pods to the robust, scalable storage you already know—like Amazon EBS and EFS—using familiar Kubernetes concepts like Persistent Volumes and Storage Classes.', '**Best Practices:**
• Always use a `StorageClass` for dynamic provisioning rather than manually creating `PersistentVolumes`. This provides a self-service experience for developers.
• Be mindful of Availability Zone (AZ) affinity. EBS volumes are zonal. If you are using EBS, ensure your pods are scheduled in the same AZ as their volume. The EBS CSI driver handles this for you, but it''s a critical concept to understand.

**Key Insight:**
The CSI standard provides a clean, vendor-neutral abstraction for storage, allowing Kubernetes to integrate with a vast ecosystem of storage providers.

**Use Case:**
A development team wants to deploy a stateful application (a PostgreSQL database) and a stateless application that needs a shared file system (a WordPress site) on an EKS cluster. They need a way to provide persistent, reliable storage for both applications. The goal is to allow developers to request storage dynamically without needing to interact with the AWS storage APIs directly.

**Results:**
The development team can now deploy both stateful and stateless applications on EKS with confidence, using simple, declarative Kubernetes APIs to manage persistent storage.

**AWS Services:**
- "CSI (Container Storage Interface) - A standard for exposing arbitrary block and file storage systems to containerized workloads on Kubernetes."
• "PersistentVolume (PV) - A piece of storage in the cluster that has been provisioned by an administrator or dynamically provisioned using a `StorageClass`."
• "PersistentVolumeClaim (PVC) - A request for storage by a user. It is similar to a pod. Pods consume node resources, and PVCs consume PV resources."
• ''StorageClass - Provides a way for administrators to describe the "classes" of storage they offer. Different classes might map to different quality-of-service levels, backup policies, or arbitrary policies determined by the cluster administrators.''
• "AWS EBS & EFS CSI Drivers - The specific controllers that allow EKS to manage the lifecyc', 'Development', '{}', 2.36, 1, 1, '2026-01-14 03:52:09.15168', '2026-01-15 03:52:09.15168', '2026-01-14 00:06:21.960096', 1);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('a7bfac29-e78e-4fbb-ba95-5070f6f7852d', 'fc_resources_observability_eventbridge_amazon_eventbridge_schema_code_bindings_md', 'fc_resources_observability_eventbridge_amazon_eventbridge_schema_code_bindings_md', '**Amazon Eventbridge Schema Code Bindings**

context:: EventBridge Schema Code Bindings allow developers to generate strongly-typed classes or types from event schemas stored in the Schema Registry, enabling safer, faster, and more consistent event handling in applications.', 'context:: EventBridge Schema Code Bindings allow developers to generate strongly-typed classes or types from event schemas stored in the Schema Registry, enabling safer, faster, and more consistent event handling in applications.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.8822', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('11d8716e-e576-466d-80ce-2e3c61e8d166', 'fc_aws_exam_resources_observability_aws_maintenance_windows_md', 'fc_aws_exam_resources_observability_aws_maintenance_windows_md', '**Aws Maintenance Windows**

- step-name:: Select targets - step-description:: Choose instances by ID, tag, or resource group. - step-importance:: Ensures correct scope for tasks. - step-result:: Accurate targeting of maintenance operations. - step-pitfalls:: Incorrect targeting causing unintended changes. - step-traceability:: Target selection logs. - step-example:: Tag `Environment=Prod`.', '- step-name:: Select targets - step-description:: Choose instances by ID, tag, or resource group. - step-importance:: Ensures correct scope for tasks. - step-result:: Accurate targeting of maintenance operations. - step-pitfalls:: Incorrect targeting causing unintended changes. - step-traceability:: Target selection logs. - step-example:: Tag `Environment=Prod`.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.641337', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ea1d0bb1-f338-4a5c-98b8-b511aa1e82ab', 'fc_aws_exam_resources_observability_aws_patch_manager_md', 'fc_aws_exam_resources_observability_aws_patch_manager_md', '**Aws Patch Manager**

- step-name:: Assign patch groups - step-description:: Tag instances to associate them with a patch baseline. - step-importance:: Enables targeted patching. - step-result:: Instances grouped for patch operations. - step-pitfalls:: Missing tags causing unpatched systems. - step-traceability:: Tagging audit logs. - step-example:: Tagging prod instances with `PatchGroup=Prod`.', '- step-name:: Assign patch groups - step-description:: Tag instances to associate them with a patch baseline. - step-importance:: Enables targeted patching. - step-result:: Instances grouped for patch operations. - step-pitfalls:: Missing tags causing unpatched systems. - step-traceability:: Tagging audit logs. - step-example:: Tagging prod instances with `PatchGroup=Prod`.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.653769', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('bf8ff23d-b900-49ed-937e-87a75d88d45b', 'fc_resources_networking_network_security_services_nacl_best_practices_md', 'fc_resources_networking_network_security_services_nacl_best_practices_md', '**Nacl Best Practices**

A NACL is like a security gate at the entrance of a subnet. It checks every packet going in or out and decides whether to let it pass, based on a list of rules.', '**Best Practices:**
• Use NACLs for coarse-grained subnet protection, not detailed rules.
• Deny all by default for sensitive subnets.
• Document and version-control all NACL changes.
• Place deny rules before allow rules for efficiency.

**Key Insight:**
- NACLs are stateless—return traffic must be explicitly allowed.
  - Keep NACL rules simple to avoid troubleshooting complexity.

**Use Case:**
- Enforcing subnet-level deny rules for compliance.
  - Blocking known malicious IP ranges before they reach instances.

**Results:**
- Additional security layer at the subnet boundary.
  - Reduced exposure to malicious traffic.
  - Compliance with regulatory requirements.

**AWS Services:**
- "Inbound Rules – Define allowed or denied traffic entering the subnet."
• "Outbound Rules – Define allowed or denied traffic leaving the subnet."
• "Rule Numbering – Determines the order in which rules are evaluated."
• "Default NACL – Initially allows all inbound and outbound traffic."
• "Custom NACLs – User-defined for specific subnet security needs."
• "Stateless Behavior – Return traffic must be explicitly allowed."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.115649', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('47fb9ee1-add3-4c78-863f-a4456d200dcd', 'fc_resources_observability_aws_messaging_amazon_sns_architecture_md', 'fc_resources_observability_aws_messaging_amazon_sns_architecture_md', '**Amazon SNS Architecture**

summary:: Amazon SNS is the heartbeat of event-driven systems—broadcasting messages to multiple subscribers in real time. It decouples producers from consumers, enabling scalable, fault-tolerant communication. Like a radio tower, SNS transmits signals to all tuned-in receivers. Are your systems tightly coupled or ready to fan out?', 'summary:: Amazon SNS is the heartbeat of event-driven systems—broadcasting messages to multiple subscribers in real time. It decouples producers from consumers, enabling scalable, fault-tolerant communication. Like a radio tower, SNS transmits signals to all tuned-in receivers. Are your systems tightly coupled or ready to fan out?', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.665466', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0c9015bc-004b-443a-acb8-a8c66463b858', 'fc_resources_observability_aws_messaging_sns_pricing_and_patterns_md', 'fc_resources_observability_aws_messaging_sns_pricing_and_patterns_md', '**SNS Pricing and Patterns**

summary:: SNS pricing and integration patterns shape how you scale messaging across apps, users, and systems. Like choosing between broadcast and direct mail, each pattern has cost and delivery implications. Are your SNS workflows optimized for reach, reliability, and budget?', 'summary:: SNS pricing and integration patterns shape how you scale messaging across apps, users, and systems. Like choosing between broadcast and direct mail, each pattern has cost and delivery implications. Are your SNS workflows optimized for reach, reliability, and budget?', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.677494', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6dbb4c08-69cb-4851-a0d6-1d58dc8aad8f', 'fc_aws_exam_resources_observability_event_bus_permission_models_md', 'fc_aws_exam_resources_observability_event_bus_permission_models_md', '**Event Bus Permission Models**

summary:: Event Bus permission models determine who can send and receive events across accounts. Like configuring access to a secure radio channel, these models balance openness with control. Are your event buses locked down, scalable, and ready for multi-account automation?', 'summary:: Event Bus permission models determine who can send and receive events across accounts. Like configuring access to a secure radio channel, these models balance openness with control. Are your event buses locked down, scalable, and ready for multi-account automation?', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.761783', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('1995a949-a398-4bf1-9d14-923e601c1807', 'fc_resources_observability_eventbridge_amazon_eventbridge_api_destinations_md', 'fc_resources_observability_eventbridge_amazon_eventbridge_api_destinations_md', '**Amazon Eventbridge Api Destinations**

- step-name:: Create API destination - step-description:: Specify endpoint URL, HTTP method, and rate limit. - step-importance:: Defines how EventBridge interacts with the API. - step-result:: API destination ready for use in rules. - step-pitfalls:: Incorrect endpoint or method causing failures. - step-traceability:: API destination configuration logs. - step-example:: POST to `https://api.example.com/orders`.', '- step-name:: Create API destination - step-description:: Specify endpoint URL, HTTP method, and rate limit. - step-importance:: Defines how EventBridge interacts with the API. - step-result:: API destination ready for use in rules. - step-pitfalls:: Incorrect endpoint or method causing failures. - step-traceability:: API destination configuration logs. - step-example:: POST to `https://api.example.com/orders`.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.773366', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('3dac2f1c-35db-49c5-9988-592d19f3d3c6', 'fc_aws_exam_resources_observability_aws_automation_scheduling_md', 'fc_aws_exam_resources_observability_aws_automation_scheduling_md', '**Aws Automation Scheduling**

- step-name:: Select scheduling mechanism - step-description:: Choose Maintenance Windows, EventBridge, or State Manager. - step-importance:: Matches scheduling type to task requirements. - step-result:: Appropriate scheduling method selected. - step-pitfalls:: Using time-based scheduling for event-driven needs. - step-traceability:: Scheduling configuration logs. - step-example:: Using EventBridge for real-time remediation triggers.', '- step-name:: Select scheduling mechanism - step-description:: Choose Maintenance Windows, EventBridge, or State Manager. - step-importance:: Matches scheduling type to task requirements. - step-result:: Appropriate scheduling method selected. - step-pitfalls:: Using time-based scheduling for event-driven needs. - step-traceability:: Scheduling configuration logs. - step-example:: Using EventBridge for real-time remediation triggers.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.624233', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ad9bab21-c98e-456a-ab8a-a318c41f7ecb', 'fc_resources_observability_aws_messaging_sns_pub_sub_md', 'fc_resources_observability_aws_messaging_sns_pub_sub_md', '**SNS pub/sub**

Imagine you could shout a message from a rooftop and have only the people who need to hear it react, without you ever knowing who they are. That''s Amazon SNS. It''s a fully managed publish-subscribe (pub/sub) messaging service that decouples producers of messages from their consumers. This simple pattern is the key to building highly scalable, resilient, and extensible systems where components can evolve independently.', '**Best Practices:**
• Subscribe an SQS queue to an SNS topic to provide a durable, persistent buffer for consumers that need extra reliability or can''t keep up with the message volume.
• Use message attributes to add metadata to your messages for filtering and routing, rather than putting it in the message body.

**Key Insight:**
Pub/sub messaging is one of the most powerful patterns for building decoupled, event-driven architectures.

**Use Case:**
A social media application wants to implement a notification system. When a user posts a new photo, their followers should be notified via push notification, email, and an in-app notification feed. The number of followers can range from ten to ten million, and the system must deliver notifications in near real-time. The goal is to build a system that can handle this massive fan-out without the photo-posting service being burdened by the notification logic.

**Results:**
The social media app can reliably deliver notifications to millions of users in real-time. The architecture is now simple, scalable, and easy to extend.

**AWS Services:**
- "Amazon SNS (Simple Notification Service) - A fully managed pub/sub messaging service for A2A (application-to-application) and A2P (application-to-person) communication."
• "SNS Topic - A logical access point and communication channel that messages are published to."
• "SNS Subscription - An endpoint (e.g., a Lambda function, SQS queue, or email address) that is subscribed to a topic and receives messages published to it."
• "Message Filtering - SNS subscriptions can have a filter policy, so they only receive a subset of messages from a topic based on message attributes."', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.687916', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('382667e3-7891-4545-bbfd-8490dae62aa8', 'fc_aws_exam_resources_observability_account_compromise_detection_md', 'fc_aws_exam_resources_observability_account_compromise_detection_md', '**Account Compromise Detection**

Account compromise detection is the immune system of your cloud—scanning for exposed credentials and triggering automated quarantine. Like a fire alarm that activates suppression systems, AWS uses public repo scanning and anomaly detection to initiate mitigation. Are your credentials exposed or protected by automation?', '**Best Practices:**
• Use EventBridge to centralize detection across accounts.
• Automate IAM actions to disable keys and apply quarantine.
• Notify stakeholders and log all mitigation steps.

**Key Insight:**
- Automated detection and quarantine reduce exposure time and manual effort.
  - Centralized event routing enables scalable multi-account security.
  - IAM quarantine policies isolate threats without deleting identities.

**Use Case:**
A developer accidentally commits AWS access keys to a public GitHub repo. Within minutes, AWS detects the exposure and triggers a support case. How can the organization automate detection, quarantine, and notification to minimize risk and response time?

**Results:**
- result 1 Rapid detection and containment of credential exposure.
  - result 2 Scalable, auditable security automation across AWS accounts.
  - result 3 Reduced manual effort and improved incident response.

**AWS Services:**
- "AWS_RISK_CREDENTIALS_EXPOSED - Event triggered by AWS when credentials are exposed."
• "EventBridge Rule - Routes events to centralized bus for processing."
• "IAM Quarantine Policy - Restrictive policy that isolates compromised identity."
• "Lambda Function - Automates key extraction, IAM actions, and notifications."
• "SNS Topic - Sends alerts to security teams and logs response."', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.698955', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ca6bec1a-ea7c-46fe-bdff-6754369d93d4', 'fc_aws_exam_resources_observability_amazon_eventbridge_overview_md', 'fc_aws_exam_resources_observability_amazon_eventbridge_overview_md', '**Amazon EventBridge Overview**

summary:: EventBridge is the switchboard of modern cloud systems—routing events from AWS services, SaaS apps, and custom sources to the right targets. It replaces manual polling and brittle integrations with scalable, reactive automation. Are your systems listening for change or stuck in request-response mode?', 'summary:: EventBridge is the switchboard of modern cloud systems—routing events from AWS services, SaaS apps, and custom sources to the right targets. It replaces manual polling and brittle integrations with scalable, reactive automation. Are your systems listening for change or stuck in request-response mode?', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.710386', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6b277da3-9007-4ca2-a1eb-0f26a90fc91c', 'fc_aws_exam_resources_observability_cloudwatch_observability_overview_md', 'fc_aws_exam_resources_observability_cloudwatch_observability_overview_md', '**CloudWatch Observability Overview**

summary:: CloudWatch is the central nervous system of AWS observability—collecting metrics, logs, traces, and synthetic tests across services. It enables both inside-out and outside-in monitoring, helping teams validate performance, detect anomalies, and optimize user experience. Are you watching your systems from every angle or just hoping for the best?', 'summary:: CloudWatch is the central nervous system of AWS observability—collecting metrics, logs, traces, and synthetic tests across services. It enables both inside-out and outside-in monitoring, helping teams validate performance, detect anomalies, and optimize user experience. Are you watching your systems from every angle or just hoping for the best?', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.722344', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0f29d3e3-6a61-42f0-8a0b-95feb923f8a6', 'fc_aws_exam_resources_observability_cloudwatch_usage_best_practices_md', 'fc_aws_exam_resources_observability_cloudwatch_usage_best_practices_md', '**CloudWatch Usage Best Practices**

summary:: CloudWatch is powerful—but only if used with discipline. Without clear goals, alarms become noise, dashboards become clutter, and logs become liabilities. Like tuning a surveillance system, best practices ensure signal clarity, cost control, and actionable insights. Are your observability tools helping or overwhelming?', 'summary:: CloudWatch is powerful—but only if used with discipline. Without clear goals, alarms become noise, dashboards become clutter, and logs become liabilities. Like tuning a surveillance system, best practices ensure signal clarity, cost control, and actionable insights. Are your observability tools helping or overwhelming?', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.734467', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('69220b6b-1d8d-46a4-924f-62896e721545', 'fc_aws_exam_resources_observability_cloudwatch_observability_md', 'fc_aws_exam_resources_observability_cloudwatch_observability_md', '**CloudWatch observability**

In the cloud, you can''t fix what you can''t see. Observability is the art of making your system understandable from the outside, and Amazon CloudWatch is your all-in-one toolkit. It''s not just a collection of logs and metrics; it''s a centralized nervous system for your application that lets you see, understand, and react to its behavior in real-time. It transforms you from a reactive firefighter into a proactive systems scientist.', '**Best Practices:**
• Enrich your logs with as much context as possible at write time (e.g., trace IDs, user IDs, application version). This makes them exponentially more valuable for debugging later.
• Set alarms on high-percentile metrics (e.g., p95, p99) rather than averages. Averages can hide significant outlier latency that is affecting a subset of your users.

**Key Insight:**
Observability is more than just monitoring; it''s about having the data and tools to ask arbitrary questions about your system without having to know ahead of time what you wanted to ask.

**Use Case:**
An SRE team is responsible for a critical microservice that has been experiencing intermittent performance degradation. When an issue occurs, the team has to manually SSH into servers, sift through disorganized log files, and try to correlate metrics from different tools. This process is slow and inefficient. The goal is to build a comprehensive observability solution using CloudWatch to enable proactive monitoring and rapid troubleshooting.

**Results:**
The SRE team reduced their mean time to resolution (MTTR) for incidents by 75%. They now catch most issues proactively via automated alarms before they impact customers.

**AWS Services:**
- "CloudWatch Logs - A centralized service to collect, monitor, and analyze log files from all your AWS resources, applications, and on-premises servers."
• "CloudWatch Metrics - A time-series database that stores performance data. AWS services publish metrics here, and you can publish your own custom metrics."
• "CloudWatch Alarms - A feature that watches a single metric over a time period you specify and performs one or more actions based on the value of the metric relative to a given threshold."
• "CloudWatch Dashboards - Customizable home pages in the CloudWatch console that you can use to monitor your resources in a single view."
• "CloudWatch Logs Insights - A powerful, interactive query language for searching and analyzing your log data in CloudW', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.748047', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4f23747c-aaac-4a74-884d-442936966cee', 'fc_resources_observability_eventbridge_amazon_eventbridge_event_routing_architectures_md', 'fc_resources_observability_eventbridge_amazon_eventbridge_event_routing_architectures_md', '**Amazon Eventbridge Event Routing Architectures**

Event routing architectures in EventBridge use event buses, rules, and targets to direct events based on patterns, filters, and transformations. They can be designed for single-account, multi-account, or cross-region scenarios, supporting fan-out, point-to-point, and hybrid routing models.', '**Key Insight:**
- Routing design impacts scalability, latency, and cost.
  - Decoupling producers and consumers increases flexibility.
  - Cross-account routing enables centralized governance.
  - Combining filtering and transformation optimizes downstream processing.

**Use Case:**
- Implement a centralized event bus for multiple microservices to publish and consume events.
  - Route security events from multiple AWS accounts to a central SOC account for analysis.
  - Use fan-out routing to send the same event to multiple processing pipelines.

**AWS Services:**
- Event Bus – Logical channel for receiving and routing events.
• Rule – Defines matching criteria and target destinations.
• Target – AWS service, SaaS app, or API destination receiving events.
• Event Pattern – JSON structure for matching events.
• Event Transformation – Modifies event payload before delivery.
• Cross-Account Permissions – Resource policies enabling event sharing.
• Dead Letter Queue (DLQ) – Captures failed event deliveries.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.833334', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6b71552c-de0e-4063-9faa-0bb9ee61b693', 'fc_resources_observability_eventbridge_amazon_eventbridge_schema_discovery_md', 'fc_resources_observability_eventbridge_amazon_eventbridge_schema_discovery_md', '**Amazon Eventbridge Schema Discovery**

- step-name:: Capture events - step-description:: Allow events to flow through the bus during the session. - step-importance:: Provides data for schema inference. - step-result:: Schema candidates generated. - step-pitfalls:: Low event volume leading to incomplete schemas. - step-traceability:: Event capture logs. - step-example:: Sending test events from multiple microservices.', '- step-name:: Capture events - step-description:: Allow events to flow through the bus during the session. - step-importance:: Provides data for schema inference. - step-result:: Schema candidates generated. - step-pitfalls:: Low event volume leading to incomplete schemas. - step-traceability:: Event capture logs. - step-example:: Sending test events from multiple microservices.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.894864', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('70385c89-5bc6-4371-9aab-3e87183d212d', 'fc_resources_observability_ssm_aws_ssm_state_manager_md', 'fc_resources_observability_ssm_aws_ssm_state_manager_md', '**Aws Ssm State Manager**

- step-name:: Select or create SSM document - step-description:: Use AWS-managed or custom document defining the desired state. - step-importance:: Provides the instructions for enforcement. - step-result:: Document ready for association. - step-pitfalls:: Using outdated or incompatible documents. - step-traceability:: Document version control logs. - step-example:: Using `AWS-ConfigureAWSPackage` to install CloudWatch Agent.', '- step-name:: Select or create SSM document - step-description:: Use AWS-managed or custom document defining the desired state. - step-importance:: Provides the instructions for enforcement. - step-result:: Document ready for association. - step-pitfalls:: Using outdated or incompatible documents. - step-traceability:: Document version control logs. - step-example:: Using `AWS-ConfigureAWSPackage` to install CloudWatch Agent.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.996518', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('609a363d-4e06-47ff-8449-27f95d3cb443', 'fc_resources_observability_eventbridge_amazon_eventbridge_schema_registry_md', 'fc_resources_observability_eventbridge_amazon_eventbridge_schema_registry_md', '**Amazon Eventbridge Schema Registry**

The Schema Registry provides a central repository for event definitions, supports automatic schema discovery from event buses, and generates code bindings for multiple programming languages, reducing integration complexity and improving developer productivity.', '**Best Practices:**
• Use separate registries for different domains.
• Enable schema discovery in non-production first.
• Version schemas for backward compatibility.
• Regenerate code bindings after schema updates.

**Key Insight:**
- Centralizes event schema management for consistency.
  - Supports schema discovery from live event traffic.
  - Generates strongly-typed code bindings for faster development.
  - Works with AWS services, SaaS partners, and custom events.

**Use Case:**
- Maintain a shared library of event definitions for microservices.
  - Automatically generate code bindings for event consumers.

**AWS Services:**
- Schema Registry – Repository for event schemas.
• Schema – JSON-based definition of event structure.
• Schema Version – Tracks changes to event definitions.
• Code Bindings – Generated classes or types for supported languages.
• Registry Types – AWS Event Schema Registry, Partner Schema Registry, Custom Schema Registry.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.904353', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('1c636368-7036-4fa5-bab5-ef1cea53a4be', 'fc_resources_observability_eventbridge_eventbridge_patterns_md', 'fc_resources_observability_eventbridge_eventbridge_patterns_md', '**EventBridge patterns**

Amazon EventBridge is more than just a message bus; it''s the central nervous system for your cloud environment. Imagine a universal translator that listens to events from your own applications, from AWS services, and even from third-party SaaS partners. It then intelligently routes these events to the right place, allowing you to build powerful, decoupled, and event-driven architectures that react to the world in real-time. It''s the glue that connects everything.', '**Best Practices:**
• For every rule, configure a Dead-Letter Queue (DLQ) using an SQS queue. This ensures that if a target is unavailable or fails to process an event, the event is not lost and can be reprocessed later.
• Use the Input Transformer feature to modify the event payload before it is sent to a target. This allows you to decouple the event schema from the specific format that a target expects.

**Key Insight:**
An event bus is a powerful tool for decoupling not just your own microservices, but your entire application from the broader ecosystem of SaaS tools you depend on.

**Use Case:**
"An e-commerce company wants to build a reactive, event-driven system. When a new customer signs up, they want to trigger three separate actions: add the customer to a marketing campaign in Mailchimp, create a new customer record in their Salesforce CRM, and send the customer a welcome email. The goal is to orchestrate this workflow without creating tight couplings between the services."

**Results:**
The company built a fully automated and decoupled customer onboarding workflow in a fraction of the time it would have taken to build custom integrations. The system is reliable, scalable, and easy to extend.

**AWS Services:**
- "Event Bus - A router that receives events and delivers them to zero or more destinations, or targets. You can have a default bus, custom buses, and partner event buses."
• "Rule - A rule matches incoming events and routes them to targets for processing. A single rule can route to multiple targets."
• "Target - A resource or endpoint that EventBridge sends an event to when the event matches the event pattern defined in a rule. Examples include Lambda functions, SQS queues, and API Destinations."
• "API Destination - A target type that allows you to send events to any HTTP endpoint, with EventBridge handling the authentication."
• "Schema Registry - A repository of event schemas that allows you to discover, create, and manage schemas for events on yo', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.915303', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('020aa0ae-3c4f-4a5e-b442-f1730f565133', 'fc_aws_exam_resources_observability_eventbridge_use_cases_and_pricing_md', 'fc_aws_exam_resources_observability_eventbridge_use_cases_and_pricing_md', '**EventBridge Use Cases and Pricing**

summary:: EventBridge powers automation across AWS and SaaS ecosystems—but every event has a cost. From infrastructure triggers to security workflows, use cases must balance responsiveness with budget. Like a smart traffic system, EventBridge routes signals efficiently. Are your workflows reactive, scalable, and cost-aware?', 'summary:: EventBridge powers automation across AWS and SaaS ecosystems—but every event has a cost. From infrastructure triggers to security workflows, use cases must balance responsiveness with budget. Like a smart traffic system, EventBridge routes signals efficiently. Are your workflows reactive, scalable, and cost-aware?', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.926692', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c80d1300-ff54-4c1d-8f6b-a34b662222f9', 'fc_aws_exam_resources_observability_health_advisor_md', 'fc_aws_exam_resources_observability_health_advisor_md', '**Health & Advisor**

What if you had a team of AWS experts working for you 24/7, monitoring your environment for risks and opportunities? That''s the power of AWS Health and Trusted Advisor. AWS Health is your personal informant, alerting you to service events or planned changes that could impact your resources. Trusted Advisor is your personal consultant, proactively scanning your environment and providing best-practice recommendations to improve cost, performance, and security. Together, they provide a vital layer of automated governance.', '**Best Practices:**
• In a multi-account setup, always aggregate Health and Trusted Advisor findings into a central security or operations account. This is a foundational pattern for centralized governance.
• Don''t just alert on findings; annotate them with risk levels and track the remediation progress. Use tags or a simple database to maintain the state and ownership of each finding.

**Key Insight:**
Proactive governance is not about manual checklists; it''s about building an automated, event-driven system that detects and responds to risks at machine speed.

**Use Case:**
A cloud operations team is responsible for the governance and security of a large, multi-account AWS organization. They are concerned about missing critical AWS service health events and want to ensure that all development teams are adhering to best practices for security and cost optimization. The goal is to create an automated system to ingest, route, and act upon findings from AWS Health and Trusted Advisor.

**Results:**
The cloud operations team gained real-time visibility into the health and security posture of their entire AWS Organization. Critical issues are now alerted and remediated automatically, and they have a rich data source for compliance and trend analysis.

**AWS Services:**
- "AWS Health - Provides ongoing visibility into your resource performance and the availability of your AWS services and accounts. It reports on service events and planned changes."
• "AWS Trusted Advisor - An online tool that provides you real-time guidance to help you provision your resources following AWS best practices across five categories: cost optimization, performance, security, fault tolerance, and service limits."
• "EventBridge Integration - Both AWS Health and Trusted Advisor can send their findings as events to Amazon EventBridge, allowing you to build automated workflows in response to them."
• "Automated Remediation - The practice of using services like Lambda or AWS Systems Manager to auto', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.937647', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0e720110-caa0-4d00-a8a1-f34240a302a7', 'fc_aws_exam_resources_observability_lambda_quarantine_actions_md', 'fc_aws_exam_resources_observability_lambda_quarantine_actions_md', '**Lambda Quarantine Actions**

summary:: Lambda quarantine actions are the reflexes of your cloud security system—automatically disabling exposed credentials and notifying stakeholders. Like a containment protocol triggered by a breach, these functions isolate threats before they spread. Are your Lambda reflexes fast, precise, and auditable?', 'summary:: Lambda quarantine actions are the reflexes of your cloud security system—automatically disabling exposed credentials and notifying stakeholders. Like a containment protocol triggered by a breach, these functions isolate threats before they spread. Are your Lambda reflexes fast, precise, and auditable?', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.949215', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('b3f78b85-6ff5-4778-8b54-b77c9e256a23', 'fc_aws_exam_resources_observability_multi_account_security_automation_md', 'fc_aws_exam_resources_observability_multi_account_security_automation_md', '**Multi-Account Security Automation**

summary:: Multi-account security automation is the nervous system of AWS Organizations—detecting threats in member accounts and triggering centralized mitigation. Like a fire suppression system that spans buildings, it routes alerts to a management hub for coordinated response. Are your accounts isolated or orchestrated for security at scale?', 'summary:: Multi-account security automation is the nervous system of AWS Organizations—detecting threats in member accounts and triggering centralized mitigation. Like a fire suppression system that spans buildings, it routes alerts to a management hub for coordinated response. Are your accounts isolated or orchestrated for security at scale?', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.960202', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d5fe0736-b06b-4603-a59e-fb3bc43ad873', 'fc_resources_observability_ssm_aws_ssm_documents_md', 'fc_resources_observability_ssm_aws_ssm_documents_md', '**Aws Ssm Documents**

- step-name:: Define schema and parameters - step-description:: Specify schema version and required inputs. - step-importance:: Ensures compatibility and flexibility. - step-result:: Document ready for execution with dynamic inputs. - step-pitfalls:: Missing parameters causing execution failure. - step-traceability:: Document definition logs. - step-example:: Parameter for target instance IDs.', '- step-name:: Define schema and parameters - step-description:: Specify schema version and required inputs. - step-importance:: Ensures compatibility and flexibility. - step-result:: Document ready for execution with dynamic inputs. - step-pitfalls:: Missing parameters causing execution failure. - step-traceability:: Document definition logs. - step-example:: Parameter for target instance IDs.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.97101', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('2047c71e-0221-4f79-9fb0-891300f5060b', 'fc_resources_observability_ssm_aws_ssm_run_command_md', 'fc_resources_observability_ssm_aws_ssm_run_command_md', '**Aws Ssm Run Command**

- step-name:: Choose or create SSM document - step-description:: Select AWS-managed or custom document defining the command. - step-importance:: Provides the execution blueprint. - step-result:: Document ready for execution. - step-pitfalls:: Using outdated or incorrect document. - step-traceability:: Document version logs. - step-example:: Using `AWS-RunShellScript` to execute a bash script.', '- step-name:: Choose or create SSM document - step-description:: Select AWS-managed or custom document defining the command. - step-importance:: Provides the execution blueprint. - step-result:: Document ready for execution. - step-pitfalls:: Using outdated or incorrect document. - step-traceability:: Document version logs. - step-example:: Using `AWS-RunShellScript` to execute a bash script.', 'Troubleshooting and Optimization', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:20.982944', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('03ac5a34-28fc-422f-91c6-ee099c04836c', 'fc_resources_compute_aws_compute_best_practices_compute_fleet_operational_excellence_best_practices_md', 'fc_resources_compute_aws_compute_best_practices_compute_fleet_operational_excellence_best_practices_md', '**Compute Fleet Operational Excellence Best Practices**

These best practices are like a playbook for keeping your compute fleet healthy, efficient, and ready for anything—covering monitoring, automation, scaling, and security.', '**Best Practices:**
• Implement multi-layer monitoring (instance, application, business metrics).
• Use Infrastructure as Code for repeatable deployments.
• Regularly review and update scaling policies.
• Enforce security baselines across all compute resources.
• Integrate cost and performance dashboards for decision-making.
• Test disaster recovery and failover procedures quarterly.

**Key Insight:**
Operational excellence is a continuous process, not a one-time setup.

**Use Case:**
- Maintain SLA compliance for customer-facing services.
  - Reduce operational toil through automation.
  - Optimize cost while preserving performance.

**Results:**
- Higher fleet availability and resilience.
  - Reduced mean time to recovery (MTTR).
  - Lower operational costs through efficiency gains.

**AWS Services:**
- Fleet Health Monitoring – CloudWatch metrics, alarms, and dashboards.
• Automated Remediation – Lambda or SSM Automation for common incidents.
• Scaling Policies – Predictive and reactive scaling tuned to workload patterns.
• Patch Management – Automated OS and application patching.
• Security Baselines – IAM least privilege, IMDSv2, encryption.
• Cost Controls – Rightsizing, Spot integration, commitment management.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.082093', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('838b5477-43e3-48fa-8cf3-204a243388bd', 'fc_resources_compute_aws_compute_best_practices_resilience_patterns_md', 'fc_resources_compute_aws_compute_best_practices_resilience_patterns_md', '**Resilience Patterns**

Resilience patterns are design choices that keep your systems running even when parts fail. They use backups, health checks, and automation to recover quickly and avoid losing data.', '**Best Practices:**
• Test failover and recovery procedures regularly.
• Use Infrastructure as Code to replicate resilient architectures.
• Monitor recovery metrics to improve response times.

**Key Insight:**
Resilience patterns reduce downtime and data loss during failures.

**Use Case:**
- Deploy web applications across multiple AZs with load balancing.
  - Schedule daily EBS snapshots for disaster recovery.
  - Use Route 53 health checks for DNS failover.

**Results:**
- Workloads remain available during component failures.
  - Recovery meets or exceeds defined RTO/RPO.
  - Reduced operational impact from outages.

**AWS Services:**
- Multi-AZ Deployment – Distribute resources across Availability Zones for fault tolerance.
• Snapshots – Regular backups of EBS volumes, RDS databases, and other stateful resources.
• Health Checks – Automated monitoring to detect and replace unhealthy resources.
• Termination Protection – Prevents accidental deletion of critical instances.
• Auto Recovery – Automatically restarts impaired EC2 instances.
• Externalize State – Store application state in durable services like S3, DynamoDB, or RDS.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.092939', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('5e28ba8b-2f9a-4288-bcc5-aca85cf7651b', 'fc_resources_compute_aws_compute_best_practices_rightsizing_strategy_md', 'fc_resources_compute_aws_compute_best_practices_rightsizing_strategy_md', '**Rightsizing Strategy**

Rightsizing means making sure your cloud resources are the right size for the job—big enough to handle the load, but not so big that you waste money.', '**Best Practices:**
• Collect at least 30 days of utilization data before resizing.
• Consider seasonal or cyclical workload patterns.
• Test resized instances in staging before production changes.

**Key Insight:**
Continuous rightsizing prevents both overprovisioning and performance bottlenecks.

**Use Case:**
- Reduce costs by downsizing underutilized EC2 instances.
  - Improve performance by upsizing overloaded resources.
  - Optimize storage tiers based on access patterns.

**Results:**
- Lower AWS bills without sacrificing performance.
  - Improved resource utilization efficiency.
  - Predictable capacity planning.

**AWS Services:**
- Utilization Metrics – CPU, memory, network, and disk usage.
• Observation Period – At least four weeks of data for accurate trends.
• Thresholds – Resize if utilization is consistently under 40% or over 80%.
• Instance Types – Choose the right family and size for workload patterns.
• Automation – Use AWS Compute Optimizer or custom scripts for recommendations.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.104742', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('edc087fa-eb92-4c8b-98c4-f5b457757978', 'fc_resources_compute_aws_compute_best_practices_service_quotas_planning_md', 'fc_resources_compute_aws_compute_best_practices_service_quotas_planning_md', '**Service Quotas Planning**

Service quotas are AWS’s guardrails on how much you can use. Planning for them means making sure you won’t hit a wall when scaling up.', '**Best Practices:**
• Review quotas during architecture design and before major launches.
• Automate quota usage checks with CloudWatch and Service Quotas API.
• Request increases well in advance of expected demand.

**Key Insight:**
Quota planning is as important as cost and performance planning for production readiness.

**Use Case:**
- Ensure EC2 capacity for seasonal traffic spikes.
  - Plan VPC CIDR allocations without exceeding limits.
  - Avoid hitting API request rate limits during batch jobs.

**Results:**
- Smooth scaling without service interruptions.
  - Predictable capacity for planned events.
  - Reduced risk of last-minute operational escalations.

**AWS Services:**
- Soft Quotas – Adjustable limits (e.g., EC2 instance count per region).
• Hard Quotas – Fixed limits that cannot be increased (e.g., S3 bucket count).
• Regional Scope – Quotas often apply per region, not globally.
• Request Process – Use Service Quotas console or API to request increases.
• Monitoring – Track usage against quotas to avoid disruptions.
• Automation – Integrate quota checks into CI/CD and scaling workflows.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.116797', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('643bed16-4f58-46cc-81c4-b331c47bbb8b', 'fc_resources_compute_aws_compute_domain_aws_batch_md', 'fc_resources_compute_aws_compute_domain_aws_batch_md', '**Aws Batch**

AWS Batch helps you run lots of jobs in the cloud, one after another or at the same time. It picks the right amount of computer power and keeps track of which jobs depend on others.', '**Best Practices:**
• Use Spot Instances for cost-effective batch processing.
• Define retry strategies and timeouts in job definitions.
• Monitor job metrics and queue health via CloudWatch.

**Key Insight:**
AWS Batch simplifies job scheduling and scaling for compute-heavy workloads.

**Use Case:**
- Run thousands of simulations for financial risk modeling.
  - Process genomic data with job dependencies and retries.
  - Automate nightly ETL pipelines with dynamic scaling.

**Results:**
- Jobs run efficiently with automatic scaling and dependency handling.
  - Reduced operational overhead for batch workloads.
  - Improved throughput and resource utilization.

**AWS Services:**
- Job Definition – Specifies container image, vCPU, memory, and environment variables.
• Job Queue – Organizes jobs by priority and resource requirements.
• Compute Environment – Defines EC2, Fargate, or Spot resources for job execution.
• Job Dependencies – Allows jobs to wait for others to finish before starting.
• Array Jobs – Runs multiple jobs with similar configuration in parallel.
• Scheduling – Supports manual, event-driven, or scheduled job submission.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.129031', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0619534f-41c2-4a7c-97b3-9391b90722ea', 'fc_resources_compute_aws_compute_domain_compute_primitives_md', 'fc_resources_compute_aws_compute_domain_compute_primitives_md', '**Compute Primitives**

Compute primitives are the basic ways to run applications in the cloud. You can choose virtual machines, containers, or serverless functions depending on how your app works and what it needs.', '**Best Practices:**
• Use EC2 for full control and complex networking.
• Use containers for portability and modularity.
• Use serverless for rapid deployment and event-driven logic.

**Key Insight:**
Each primitive has trade-offs in control, cost, and scalability.

**Use Case:**
- EC2 for legacy applications requiring OS-level access and persistent storage.
  - Containers for scalable microservices with shared host OS.
  - Serverless for real-time data processing triggered by events.

**Results:**
- Workload runs on optimal infrastructure with aligned scaling and cost.
  - Simplified operations and improved resource utilization.

**AWS Services:**
- EC2 – Virtual machines with full OS control, ideal for stateful and long-running workloads.
• Containers – Lightweight, fast-starting units of code with dependencies, suited for microservices and stateless apps.
• Serverless – Event-driven functions that scale automatically and run for short durations.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.144463', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('dd395f1d-9221-4611-9f86-512e6818f29b', 'fc_resources_compute_aws_compute_domain_ec2_hibernate_patterns_md', 'fc_resources_compute_aws_compute_domain_ec2_hibernate_patterns_md', '**Ec2 Hibernate Patterns**

Hibernate is like putting your laptop to sleep—when you start it again, everything is just as you left it.', '**Best Practices:**
• Encrypt root volume for security.
• Test hibernate/resume cycle before production.
• Monitor resume times for SLA compliance.

**Key Insight:**
Hibernate reduces downtime for stateful workloads.

**Use Case:**
- Pause dev/test environments overnight to save cost.
  - Preserve in-memory datasets for analytics workloads.
  - Maintain application state across maintenance windows.

**Results:**
- Faster resume with preserved state.
  - Reduced reinitialization costs.
  - Improved developer productivity.

**AWS Services:**
- Hibernate-enabled AMI – Amazon Linux 2, Ubuntu, Windows Server supported.
• Root Volume – Must be EBS, encrypted, and large enough to store RAM snapshot.
• Instance Types – Supported on select families (e.g., C5, M5, R5).
• Stop vs Hibernate – Hibernate saves RAM; Stop does not.
• Resume Time – Faster than full boot, slower than resume from running.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.157152', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('672dac07-6c7b-4676-a2c8-380f835bf29c', 'fc_resources_compute_aws_compute_domain_ec2_spot_interruption_handling_md', 'fc_resources_compute_aws_compute_domain_ec2_spot_interruption_handling_md', '**Ec2 Spot Interruption Handling**

Spot interruption handling is like getting a two-minute warning before your server is taken away—you use that time to save your work and move somewhere else.', '**Best Practices:**
• Monitor interruption notices via IMDSv2 and EventBridge.
• Use Auto Scaling with mixed instances policy for resilience.
• Test interruption handling in staging.

**Key Insight:**
Interruption handling is essential for reliable Spot usage.

**Use Case:**
- Batch processing jobs that can resume from checkpoints.
  - Stateless web servers behind load balancers.
  - CI/CD runners that can restart builds.

**Results:**
- Reduced downtime from Spot interruptions.
  - Preserved application state.
  - Higher Spot utilization without SLA breaches.

**AWS Services:**
- Interruption Notice – Two-minute warning via instance metadata and CloudWatch Events.
• Checkpointing – Saving application state for restart.
• Load Balancer Draining – Removing instance from service before termination.
• Diversified Pools – Multiple instance types/AZs to reduce interruptions.
• Fallback Capacity – On-Demand or reserved capacity for critical workloads.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.169664', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('9ff0937f-3fed-4cd5-bf8f-59785975e5ff', 'fc_resources_compute_aws_compute_domain_ec2_fundamentals_md', 'fc_resources_compute_aws_compute_domain_ec2_fundamentals_md', '**Ec2 Fundamentals**

EC2 lets you run virtual computers in the cloud. You can choose how powerful they are, what operating system they use, and how they connect to other services. It’s great for apps that need to run all the time and store data.', '**Best Practices:**
• Use EBS-backed AMIs for faster launch and snapshot support.
• Assign Elastic IPs to preserve public access across restarts.
• Monitor instance health and set recovery actions.

**Key Insight:**
EC2 offers deep control and flexibility for compute workloads.

**Use Case:**
- Host a web server with full OS control and persistent storage.
  - Run a database with custom configurations and backup strategies.
  - Deploy legacy enterprise applications requiring specific drivers or licensing.

**Results:**
- Instance runs with expected performance and connectivity.
  - Data persists across reboots using EBS.
  - Network and access controls enforce security posture.

**AWS Services:**
- Instance – A virtual machine with configurable CPU, memory, storage, and networking.
• AMI – Amazon Machine Image, a template for launching EC2 instances.
• EBS – Elastic Block Store, persistent storage volumes attached to instances.
• Security Groups – Virtual firewalls controlling inbound/outbound traffic.
• Elastic IP – Static public IP address for consistent access.
• ENI – Elastic Network Interface, network identity for EC2.
• Boot Mode – UEFI or Legacy BIOS, defined in AMI metadata.
• Lifecycle – Start, stop, hibernate, terminate, recover.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.181782', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('78a2c78b-e2fd-460f-a6d7-0817adecf26c', 'fc_resources_compute_aws_compute_domain_launch_templates_best_practices_md', 'fc_resources_compute_aws_compute_domain_launch_templates_best_practices_md', '**Launch Templates Best Practices**

A launch template is like a saved blueprint for creating servers in AWS. It stores all the settings—like machine size, software image, and network—so you can launch them the same way every time, and update them without starting from scratch.', '**Best Practices:**
• Always enable template versioning for traceability.
• Use descriptive version descriptions for auditability.
• Store bootstrap scripts in S3 or Systems Manager for reuse.

**Key Insight:**
Versioning enables safe, reversible changes.

**Use Case:**
- Standardize EC2 provisioning across multiple environments.
  - Enable blue/green deployments by switching template versions.
  - Integrate with ASG mixed instances policies for cost optimization.

**Results:**
- Consistent, repeatable EC2 provisioning.
  - Faster rollouts with reduced risk.
  - Improved audit and rollback capabilities.

**AWS Services:**
- AMI ID – The machine image to boot from.
• Instance Type – Defines CPU, memory, and network capacity.
• Key Pair – SSH access credentials.
• Security Groups – Firewall rules for the instance.
• Network Interfaces – Subnet, IP, and EIP settings.
• Storage Mappings – EBS volumes and configurations.
• User Data – Bootstrapping scripts.
• IAM Instance Profile – Permissions for the instance.
• Template Versioning – Immutable versions for controlled rollouts.
• Parameter Overrides – Modify specific settings without creating a new template.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.193148', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('9e116953-57f1-451d-9a4e-8592f04cdb4b', 'fc_resources_compute_aws_compute_domain_outposts_servers_md', 'fc_resources_compute_aws_compute_domain_outposts_servers_md', '**Outposts Servers**

Outposts servers bring AWS hardware to your site so you can run AWS services locally with the same tools and APIs you use in the cloud.', '**Best Practices:**
• Plan for power, cooling, and network requirements before installation.
• Integrate with AWS services for centralized monitoring and management.
• Use Outposts for workloads that benefit from both local and cloud resources.

**Key Insight:**
Outposts servers deliver AWS capabilities to edge and on-premises environments.

**Use Case:**
- Run latency-sensitive applications close to end users or equipment.
  - Meet data residency requirements by processing data locally.
  - Provide local compute for disconnected or intermittently connected sites.

**Results:**
- Consistent AWS experience across cloud and on-premises.
  - Reduced latency for local workloads.
  - Simplified hybrid operations with unified tooling.

**AWS Services:**
- Form Factors – 1U and 2U rack-mountable servers.
• Managed Service – AWS handles monitoring, patching, and updates.
• Nitro Security Key – Hardware-based security and isolation.
• Consistent APIs – Same AWS APIs and tools as in the cloud.
• Local Processing – Run workloads with sub-millisecond latency to on-prem systems.
• Hybrid Integration – Connects to AWS Region for management and services.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.203007', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ac28f763-101d-4475-9fc4-de4ea0fdac9c', 'fc_resources_compute_aws_compute_domain_placement_groups_md', 'fc_resources_compute_aws_compute_domain_placement_groups_md', '**Placement Groups**

Placement groups control where your servers run inside AWS data centers. You can group them close together for speed or spread them out for resilience.', '**Best Practices:**
• Plan placement groups early to avoid capacity allocation issues.
• Use enhanced networking (ENA/SR-IOV) with Cluster placement for maximum throughput.
• Monitor instance health and replace failed nodes promptly.

**Key Insight:**
Placement groups can significantly impact network performance and fault tolerance.

**Use Case:**
- Use Cluster placement for HPC or tightly coupled workloads.
  - Use Spread placement for small numbers of critical instances needing isolation.
  - Use Partition placement for big data frameworks like Hadoop or Cassandra.

**Results:**
- Improved performance for tightly coupled workloads.
  - Reduced risk of simultaneous hardware failures.
  - Predictable network characteristics.

**AWS Services:**
- Cluster – Packs instances close together in a single AZ for low-latency, high-throughput networking.
• Spread – Distributes instances across distinct hardware to reduce correlated failures.
• Partition – Segments instances into logical partitions across racks for large distributed workloads.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.213473', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('1a20b682-5a6c-425f-bf8f-022bfd0c18d8', 'fc_resources_compute_aws_compute_domain_resizing_procedure_md', 'fc_resources_compute_aws_compute_domain_resizing_procedure_md', '**Resizing Procedure**

Resizing is the process of changing your server’s size or type in AWS. Done right, it keeps your data safe, your IPs intact, and your service running smoothly.', '**Best Practices:**
• Test new instance type in staging before production change.
• Backup data and take EBS snapshots before resizing.
• Update launch templates for ASG-managed fleets.

**Key Insight:**
A well-planned resize avoids downtime surprises and preserves configurations.

**Use Case:**
- Upsize instances to handle increased workload.
  - Downsize to reduce costs after rightsizing analysis.
  - Change instance family for better performance or architecture fit.

**Results:**
- Instance resized with minimal downtime.
  - Preserved IP addresses and configurations.
  - Improved performance or cost efficiency.

**AWS Services:**
- EBS-Backed Stop/Change/Start – Safest method for changing instance type.
• Driver Compatibility – Ensure OS and drivers support new instance type.
• Elastic IP (EIP) – Preserve public IP addresses across instance changes.
• Auto Scaling Group (ASG) Refresh – Update launch templates and roll out changes.
• Maintenance Window – Schedule changes to minimize impact.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.22278', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0f05fe34-7d88-48af-ad6d-46895eb4b669', 'fc_resources_compute_aws_compute_economics_aws_budgets_md', 'fc_resources_compute_aws_compute_economics_aws_budgets_md', '**Aws Budgets**

AWS Budgets lets you set spending limits and get alerts before you overshoot. It’s like a financial guardrail for your AWS account.', '**Best Practices:**
• Set multiple thresholds (e.g., 50%, 80%, 100%) for progressive action.
• Use SNS integration to trigger automated cost-control actions.
• Align budgets with business units or projects using tags.

**Key Insight:**
Budgets provide early warning before overspending occurs.

**Use Case:**
- Set a monthly EC2 cost budget and get alerts at 80% and 100% spend.
  - Monitor Savings Plans utilization and trigger optimization workflows.
  - Enforce cost guardrails for development accounts.

**Results:**
- Reduced risk of unexpected AWS bills.
  - Improved cost governance and accountability.
  - Faster response to budget overruns.

**AWS Services:**
- Budget Types – Cost, usage, RI/Savings Plans coverage, and utilization.
• Alerts – Up to five per budget, sent via email or SNS.
• Frequency – Monthly, quarterly, or annual budgets.
• Data Refresh – Up to three updates per day.
• Recipients – Email subscribers or SNS topics for automation.
• Integration – Works with AWS Budgets Actions to automate responses.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.235074', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('7a142128-bef2-4aea-8f3f-cf0ce25c65df', 'fc_resources_compute_aws_compute_economics_cur_reports_md', 'fc_resources_compute_aws_compute_economics_cur_reports_md', '**Cur Reports**

CUR is AWS’s most detailed cost report. It logs every penny and every resource so you can slice, dice, and analyze your spending any way you want.', '**Best Practices:**
• Enable resource-level tagging before generating CUR.
• Partition CUR data in S3 for efficient Athena queries.
• Automate CUR ingestion into analytics pipelines.

**Key Insight:**
CUR is the foundation for deep cost analysis and automation.

**Use Case:**
- Build custom dashboards for cost and usage trends.
  - Feed ML models for cost forecasting.
  - Perform chargeback/showback reporting for business units.

**Results:**
- Granular visibility into AWS costs and usage.
  - Automated, repeatable cost analysis workflows.
  - Improved accuracy in chargeback and optimization efforts.

**AWS Services:**
- Storage – Delivered to an S3 bucket you control.
• Refresh Frequency – Up to three times daily.
• Granularity – Hourly, daily, or monthly data.
• Schema – Includes cost, usage, tags, and pricing details.
• Access – Query via Athena, Redshift Spectrum, QuickSight, or APIs.
• Integration – Supports pipelines for automated cost analytics.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.245599', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('534f61e6-9b6b-4239-a13c-167bf6817848', 'fc_resources_compute_aws_compute_economics_capacity_reservations_vs_zonal_reservations_md', 'fc_resources_compute_aws_compute_economics_capacity_reservations_vs_zonal_reservations_md', '**Capacity Reservations Vs Zonal Reservations**

Capacity Reservations are like holding a seat without buying a long-term ticket, while Zonal Reservations are like buying a season pass for that seat—guaranteeing it’s yours and at a discount.', '**Best Practices:**
• Pair Capacity Reservations with RIs to get both guarantee and discount.
• Regularly review reservation utilization.
• Align reservations with DR and HA strategies.

**Key Insight:**
Capacity Reservations provide flexibility; Zonal RIs maximize savings.

**Use Case:**
- Ensure capacity for disaster recovery failover.
  - Guarantee compute for scheduled high-demand events.
  - Lock in discounts for predictable, steady workloads in a specific AZ.

**Results:**
- Guaranteed EC2 availability when needed.
  - Optimized cost for predictable workloads.
  - Reduced risk of capacity shortages during peak demand.

**AWS Services:**
- Capacity Reservation – Immediate capacity guarantee, no term commitment.
• Zonal Reservation – Reserved Instance scoped to an AZ, includes capacity guarantee and discount.
• Regional RI – Discount only, no capacity guarantee.
• Instance Attributes – Type, size, platform, tenancy, and AZ.
• Modification – Capacity Reservations can be canceled anytime; Zonal RIs are fixed for the term.
• Billing – Capacity Reservations billed at On-Demand unless matched with an RI.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.255056', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('fecdd7fb-6f06-41fd-8af2-1617b192763e', 'fc_resources_compute_aws_compute_economics_compute_optimizer_md', 'fc_resources_compute_aws_compute_economics_compute_optimizer_md', '**Compute Optimizer**

Compute Optimizer is AWS’s smart advisor for picking the right size and type of resources. It studies how you use them and suggests changes to save money or boost performance.', '**Best Practices:**
• Enable Compute Optimizer across all accounts in AWS Organizations.
• Review recommendations regularly and track savings.
• Validate changes in staging before production rollout.

**Key Insight:**
Compute Optimizer turns raw metrics into actionable optimization steps.

**Use Case:**
- Identify overprovisioned EC2 instances to reduce costs.
  - Detect underpowered instances causing performance bottlenecks.
  - Optimize EBS volumes for throughput or IOPS.

**Results:**
- Reduced AWS costs through rightsizing.
  - Improved workload performance and efficiency.
  - Clear, prioritized optimization actions.

**AWS Services:**
- Data Requirements – Needs at least 30 hours of utilization data.
• Analysis Window – Uses up to 14 days of historical metrics.
• Supported Metrics – CPU, memory, network, and I/O.
• Recommendations – Rightsizing, instance family changes, and volume type adjustments.
• Integration – Works with AWS Organizations for multi-account analysis.
• Confidence Levels – Indicates certainty of each recommendation.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.265819', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('1fb378de-5a3c-4e5f-bddf-8f24f674d1f9', 'fc_resources_compute_aws_compute_economics_cost_explorer_md', 'fc_resources_compute_aws_compute_economics_cost_explorer_md', '**Cost Explorer**

Cost Explorer is AWS’s built-in dashboard for seeing where your money goes. It shows trends, breaks down costs, and helps you spot unusual spending.', '**Best Practices:**
• Enable and configure Cost Explorer early in the account lifecycle.
• Apply consistent tagging for accurate cost allocation.
• Review costs weekly to catch anomalies quickly.

**Key Insight:**
Cost Explorer provides quick, visual insights into AWS spending.

**Use Case:**
- Track monthly spend by service to identify top cost drivers.
  - Compare cost vs usage to find underutilized resources.
  - Detect anomalies in daily spend patterns.

**Results:**
- Clear understanding of AWS cost trends.
  - Faster detection of anomalies and optimization opportunities.
  - Improved budget forecasting accuracy.

**AWS Services:**
- Data Delay – Usage and cost data updated with an 8–12 hour lag.
• Filters – Narrow results by service, account, tag, or usage type.
• Granularity – View data daily, monthly, or hourly (for some services).
• Forecasting – Predict future spend based on historical trends.
• Grouping – Organize data by linked account, service, or tag.
• Activation – Must be enabled before use.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.276388', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('369f1584-683f-4cee-ac7d-6adce1af9e6a', 'fc_resources_compute_aws_compute_economics_cost_anomaly_detection_md', 'fc_resources_compute_aws_compute_economics_cost_anomaly_detection_md', '**Cost Anomaly Detection**

Cost anomaly detection is like having a watchdog for your AWS bill. It learns what “normal” spending looks like and alerts you when something unusual happens.', '**Best Practices:**
• Start with broad monitors, then refine scope.
• Integrate alerts into incident response workflows.
• Review anomalies regularly to improve detection accuracy.

**Key Insight:**
Early detection prevents budget overruns and operational surprises.

**Use Case:**
- Detect sudden cost increases from misconfigured Auto Scaling.
  - Identify unplanned Spot-to-On-Demand fallbacks.
  - Catch resource leaks after failed cleanup scripts.

**Results:**
- Faster detection of cost-impacting events.
  - Reduced unplanned spend.
  - Improved accountability for cost drivers.

**AWS Services:**
- Anomaly Detection Models – ML-based baselines for expected spend.
• Monitors – Define scope (linked accounts, services, tags).
• Subscriptions – Configure alert recipients and channels.
• Evaluation Frequency – Daily or hourly analysis.
• Integration – Works with AWS Budgets, Cost Explorer, and SNS.
• Historical Data – Uses past spend to train detection models.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.286329', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('08015c79-e3ce-4be1-9094-355eb47f00a9', 'fc_resources_compute_aws_compute_economics_graviton_migration_playbook_md', 'fc_resources_compute_aws_compute_economics_graviton_migration_playbook_md', '**Graviton Migration Playbook**

Moving to Graviton is like switching to a more efficient engine for your servers. You check if your software works on ARM, test how fast it runs, adjust your build process, and then roll it out step by step.', '**Best Practices:**
• Start with non-critical workloads to build migration confidence.
• Use AWS Graviton Ready Partners for tooling and support.
• Maintain multi-arch builds for rollback flexibility.

**Key Insight:**
Many open-source stacks already support ARM64, reducing migration friction.

**Use Case:**
- Reduce compute costs for web services by moving to Graviton.
  - Improve performance for CPU-bound workloads.
  - Standardize on ARM64 for containerized microservices.

**Results:**
- Lower EC2 costs for migrated workloads.
  - Equal or better performance compared to x86.
  - Increased architectural flexibility with multi-arch support.

**AWS Services:**
- Compatibility Assessment – Identify architecture dependencies and unsupported libraries.
• Benchmarking – Compare performance and cost between x86 and ARM64.
• Build Pipeline Updates – Enable ARM64 builds in CI/CD.
• Multi-Arch Images – Create container images supporting both x86 and ARM64.
• Phased Rollout – Gradually migrate workloads to reduce risk.
• Monitoring – Track performance, errors, and cost savings post-migration.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.297092', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0065c2c6-aa01-4f13-bc0c-4ae41ccf4bfe', 'fc_resources_compute_aws_compute_economics_placement_group_capacity_planning_md', 'fc_resources_compute_aws_compute_economics_placement_group_capacity_planning_md', '**Placement Group Capacity Planning**

Placement group capacity planning is about making sure AWS can place your servers close together—or far apart—depending on your needs, and that there’s enough room to launch them when you need to.', '**Best Practices:**
• Test placement group performance before production rollout.
• Use capacity reservations for large cluster groups.
• Align placement strategy with application architecture.

**Key Insight:**
Placement groups can dramatically affect network performance and fault tolerance.

**Use Case:**
- HPC workloads needing microsecond latency between nodes.
  - Critical services requiring isolation across hardware.
  - Big data clusters needing fault isolation and predictable performance.

**Results:**
- Predictable network performance.
  - Reduced risk of correlated failures.
  - Successful large-scale instance launches.

**AWS Services:**
- Cluster Placement Group – Packs instances close together for low-latency, high-throughput networking.
• Spread Placement Group – Distributes instances across distinct hardware to reduce correlated failures.
• Partition Placement Group – Segments instances into partitions, each on separate racks, for large distributed workloads.
• Capacity Reservation – Optional pre-reservation to ensure launch success.
• Instance Type Availability – Certain types may have limited capacity in a given AZ.
• Network Performance – Enhanced networking (ENA/SR-IOV) for optimal throughput.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.306945', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('1675243f-8f1e-465f-b914-74862f6056c1', 'fc_resources_compute_aws_compute_economics_savings_plans_vs_ris_md', 'fc_resources_compute_aws_compute_economics_savings_plans_vs_ris_md', '**Savings Plans Vs Ris**

Savings Plans and Reserved Instances are like subscription deals for AWS servers. You commit to using a certain amount or type of compute for 1–3 years, and AWS gives you a big discount.', '**Best Practices:**
• Analyze historical usage before committing.
• Mix Savings Plans and RIs to balance flexibility and savings.
• Use AWS Cost Explorer to model commitment scenarios.

**Key Insight:**
Savings Plans offer broader flexibility than RIs.

**Use Case:**
- Use Compute Savings Plans for dynamic workloads across multiple services.
  - Use EC2 Instance Savings Plans or Convertible RIs for predictable workloads with some flexibility.
  - Use Standard RIs for highly predictable, stable workloads.

**Results:**
- Reduced compute costs by up to 72% compared to On-Demand.
  - Predictable billing for committed workloads.
  - Optimized balance between flexibility and savings.

**AWS Services:**
- Savings Plans – Flexible pricing model applying to EC2, Fargate, and Lambda usage.
• Compute Savings Plans – Apply to any instance family, size, region, OS, or tenancy.
• EC2 Instance Savings Plans – Apply to a specific instance family in a region.
• Reserved Instances – Apply to specific instance type, region, OS, and tenancy.
• Convertible RIs – Allow changing instance attributes during the term.
• Standard RIs – Highest discount, least flexibility.
• Payment Options – All upfront, partial upfront, or no upfront.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.317031', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c38605c1-f2e0-43d3-9a11-121aeb4169f7', 'fc_resources_compute_aws_compute_economics_spot_fleet_orchestration_md', 'fc_resources_compute_aws_compute_economics_spot_fleet_orchestration_md', '**Spot Fleet Orchestration**

Spot Fleet orchestration is like hiring extra workers only when they’re cheap and available. AWS automatically finds and launches the best mix of spare servers for your job, replacing them if they go away.', '**Best Practices:**
• Use at least three instance types per AZ.
• Monitor interruption notices and handle gracefully.
• Tag fleet resources for cost tracking and automation.

**Key Insight:**
Diversifying instance pools reduces interruption risk.

**Use Case:**
- Run large-scale data processing jobs at reduced cost.
  - Scale CI/CD build farms dynamically.
  - Support HPC workloads tolerant to interruptions.

**Results:**
- Significant compute cost savings.
  - Flexible scaling for bursty workloads.
  - Improved resilience through diversification.

**AWS Services:**
- Spot Fleet Request – Defines target capacity, instance pools, and allocation strategy.
• Allocation Strategies – Lowest-price, capacity-optimized, diversified.
• Instance Pools – Multiple types and sizes to improve availability.
• Target Capacity – Total compute units (instances or vCPUs) to maintain.
• On-Demand Integration – Combine with On-Demand for baseline stability.
• Fleet Scaling – Adjust capacity dynamically via API or scheduled actions.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.327283', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('3e444bbf-36a3-4454-82a2-e8efa51d3234', 'fc_resources_compute_aws_compute_economics_spot_instances_md', 'fc_resources_compute_aws_compute_economics_spot_instances_md', '**Spot Instances**

Spot Instances are cheaper virtual machines that can be stopped at any time. They’re great for jobs that don’t need to run all the time or can restart easily.', '**Best Practices:**
• Use Spot Fleet with diversified allocation strategy.
• Monitor interruption rates and adjust pool selection.
• Store state externally (e.g., S3, EFS) to survive termination.

**Key Insight:**
Spot Instances offer massive cost savings for flexible workloads.

**Use Case:**
- Run large-scale data processing jobs with checkpointing.
  - Deploy stateless web crawlers or batch analytics.
  - Train ML models with distributed retry logic.

**Results:**
- Reduced compute cost with acceptable reliability trade-offs.
  - Scalable architecture using mixed instance types.
  - Improved resource utilization in batch or stateless systems.

**AWS Services:**
- Spot Price – Dynamic market-driven cost based on supply and demand.
• Interruption Notice – Two-minute warning before instance termination.
• Spot Fleet – Collection of spot instances managed with allocation strategies.
• Spot Request – Manual or automated request for spot capacity.
• Spot Capacity Pools – Groups of instances with similar characteristics.
• Interruption Handling – Strategies to checkpoint, retry, or migrate workloads.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.33626', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e2236a02-3632-42df-b78e-04430cb29d02', 'fc_resources_compute_aws_compute_store_fsx_for_lustre_integration_with_hpc_md', 'fc_resources_compute_aws_compute_store_fsx_for_lustre_integration_with_hpc_md', '**Fsx For Lustre Integration With Hpc**

FSx for Lustre is like a super-fast shared hard drive for many servers working together, especially when they need to read and write huge amounts of data at the same time.', '**Best Practices:**
• Preload data from S3 before job start to avoid runtime delays.
• Align Lustre stripe count with workload I/O patterns.
• Use placement groups for HPC nodes mounting FSx.

**Key Insight:**
FSx for Lustre bridges HPC performance with S3 durability.

**Use Case:**
- HPC simulations requiring high-throughput shared storage.
  - Machine learning training with large datasets.
  - Media rendering farms needing parallel file access.

**Results:**
- High-speed shared storage for HPC workloads.
  - Seamless integration with S3 for data staging.
  - Reduced job runtime due to faster I/O.

**AWS Services:**
- File System Deployment – Scratch (temporary) or Persistent (durable) modes.
• S3 Integration – Link to S3 bucket for data import/export.
• Throughput Capacity – Configurable in MB/s per TB of storage.
• Data Repositories – Mappings between Lustre and S3 paths.
• Mount Targets – Endpoints for EC2/HPC nodes.
• Security – VPC, security groups, IAM policies.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.466735', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('cb91ed57-8f44-48d9-aaae-418fd4ecc8c1', 'fc_resources_compute_aws_compute_network_eni_attributes_md', 'fc_resources_compute_aws_compute_network_eni_attributes_md', '**Eni Attributes**

ENIs are like network cards for your cloud computers. They decide what IP addresses and security rules your machine uses to talk to other systems.', '**Best Practices:**
• Use descriptive tags and metadata for ENI tracking.
• Assign Elastic IPs to preserve public access across lifecycle events.
• Audit security group associations regularly.

**Key Insight:**
ENIs control how EC2 instances connect and are reached.

**Use Case:**
- Assign multiple IPs to a single EC2 for hosting multiple services.
  - Use Elastic IP for consistent public access across instance stops.
  - Disable source/destination check for NAT or routing instances.

**Results:**
- EC2 instances have predictable and secure network behavior.
  - IP addressing aligns with architecture and access policies.
  - Easier troubleshooting and documentation via metadata.

**AWS Services:**
- Primary IPv4 – Main IP address assigned at launch.
• Secondary IPv4 – Additional IPs for multi-IP configurations.
• Elastic IP – Static public IP mapped to ENI.
• IPv6 – Optional address for dual-stack networking.
• MAC Address – Unique hardware identifier for ENI.
• Security Groups – Firewall rules attached to ENI.
• Source/Destination Check – Flag that controls routing behavior.
• Description – Metadata field for tagging and documentation.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.346337', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('7b1e6a9e-5f80-47b9-a7aa-23e2913ca5c9', 'fc_resources_compute_aws_compute_network_elastic_fabric_adapter_tuning_md', 'fc_resources_compute_aws_compute_network_elastic_fabric_adapter_tuning_md', '**Elastic Fabric Adapter Tuning**

EFA tuning is like fine-tuning a race car’s engine for maximum speed on a specific track—adjusting drivers, libraries, and network settings so your HPC jobs run as fast and efficiently as possible.', '**Best Practices:**
• Use AWS-provided EFA installer to ensure driver compatibility.
• Align IRQ affinity with NUMA topology.
• Benchmark with representative workloads before production.

**Key Insight:**
EFA performance gains depend heavily on MPI and OS tuning.

**Use Case:**
- Large-scale CFD simulations requiring microsecond latency.
  - Distributed AI training across multiple GPU nodes.
  - Seismic modeling with thousands of tightly coupled cores.

**Results:**
- Lower inter-node latency and higher throughput.
  - Improved scaling efficiency for HPC workloads.
  - Stable performance across large cluster sizes.

**AWS Services:**
- EFA Driver – AWS-provided software enabling EFA functionality.
• MPI Libraries – EFA-optimized versions of OpenMPI, Intel MPI, or MVAPICH2.
• OS-Bypass Mode – Direct application-to-network communication bypassing kernel.
• Placement Groups – Cluster strategy for optimal network locality.
• IRQ Affinity – Assigning interrupts to specific CPU cores for performance.
• Jumbo Frames – MTU set to 9001 for reduced packet overhead.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.356491', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('9fa6a2e6-e609-48ff-83dc-64c8e7596ea8', 'fc_resources_compute_aws_compute_network_elastic_fabric_adapter_md', 'fc_resources_compute_aws_compute_network_elastic_fabric_adapter_md', '**Elastic Fabric Adapter**

EFA is a special network card for EC2 that makes supercomputers in the cloud possible. It lets servers talk to each other very fast, with minimal delay, for scientific and AI workloads.', '**Best Practices:**
• Use supported MPI libraries (e.g., OpenMPI, Intel MPI) with EFA integration.
• Benchmark workloads with and without EFA to validate benefits.
• Deploy in placement groups for optimal network locality.

**Key Insight:**
EFA unlocks HPC-class networking in the AWS cloud.

**Use Case:**
- Run tightly coupled HPC simulations like computational fluid dynamics.
  - Train large-scale deep learning models across multiple GPU instances.
  - Perform seismic analysis with massive parallel processing.

**Results:**
- Reduced inter-node latency and improved scaling efficiency.
  - Ability to run HPC workloads at cloud scale.
  - Comparable performance to on-premises HPC clusters.

**AWS Services:**
- OS-Bypass – Allows applications to communicate directly with the network interface, reducing latency.
• High Throughput – Supports large-scale data transfer between nodes.
• MPI Support – Optimized for HPC applications using MPI libraries.
• Scalability – Enables scaling to thousands of EC2 instances.
• Instance Compatibility – Available on specific instance families (e.g., c5n, p4d, hpc6a).
• EFA Driver – Requires installation of EFA software package.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.36766', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('f64f8830-c07b-4f1f-986f-e4f92203e4bc', 'fc_resources_compute_aws_compute_network_elastic_ip_strategies_md', 'fc_resources_compute_aws_compute_network_elastic_ip_strategies_md', '**Elastic Ip Strategies**

An Elastic IP is a fixed public address you can move between servers in AWS. It helps keep services online even if you replace or move the server.', '**Best Practices:**
• Release unused EIPs to avoid charges.
• Use ENIs for faster EIP reassociation.
• Document EIP-to-service mappings for quick recovery.

**Key Insight:**
EIPs decouple IP identity from physical infrastructure.

**Use Case:**
- Maintain a consistent public endpoint during instance replacement.
  - Enable rapid failover between AZs.
  - Preserve IP reputation for email services.

**Results:**
- Reduced downtime during failover or migration.
  - Consistent public endpoints for clients.
  - Simplified IP management in dynamic environments.

**AWS Services:**
- Elastic IP – Static IPv4 address allocated to your AWS account.
• Association – Binding an EIP to an EC2 instance or ENI.
• Reassociation – Moving an EIP to another resource instantly.
• BYOIP – Importing your own IP address range into AWS.
• Reverse DNS – Configuring PTR records for email or compliance.
• Allocation Limits – Default quota per region, adjustable via request.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.378998', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4c6b0e61-9573-4bfe-a4f9-485926ae5e07', 'fc_resources_compute_aws_compute_network_sr_iov_and_ena_tuning_md', 'fc_resources_compute_aws_compute_network_sr_iov_and_ena_tuning_md', '**Sr Iov And Ena Tuning**

SR-IOV and ENA tuning are ways to squeeze the most speed out of AWS networking. They reduce delays, boost throughput, and make sure your instance’s network card works at full potential.', '**Best Practices:**
• Enable enhanced networking (ENA or Intel VF) in the AMI.
• Match IRQ affinity to NUMA topology for large instances.
• Test jumbo frames end-to-end before enabling in production.

**Key Insight:**
Proper tuning can significantly increase network throughput and reduce latency.

**Use Case:**
- Optimize HPC workloads with high East-West traffic.
  - Improve packet processing for network appliances.
  - Reduce latency for real-time trading platforms.

**Results:**
- Higher packets-per-second capacity.
  - Lower network latency and jitter.
  - Improved CPU efficiency for network processing.

**AWS Services:**
- SR-IOV – Hardware virtualization for network interfaces, reducing hypervisor overhead.
• ENA – AWS high-performance network interface supporting up to 400 Gbps on select instances.
• IRQ Affinity – Binding interrupts to specific CPU cores to reduce contention.
• Queue Configuration – Adjusting number of receive/transmit queues for parallelism.
• Jumbo Frames – Increasing MTU to 9001 bytes for reduced packet overhead.
• Driver Tuning – Adjusting ENA driver parameters for workload patterns.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.38931', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('5e67283e-5989-412d-af2e-640c8e0a42eb', 'fc_resources_compute_aws_compute_security_ec2_metadata_md', 'fc_resources_compute_aws_compute_security_ec2_metadata_md', '**Ec2 Metadata**

EC2 metadata is a way for your cloud computer to learn about itself. It includes things like its IP address, ID, and startup instructions, which help it run properly and connect to other services.', '**Best Practices:**
• Always use IMDSv2 to prevent SSRF attacks.
• Limit metadata access to trusted scripts and processes.
• Validate metadata before using it in automation.

**Key Insight:**
Metadata enables dynamic configuration and secure identity verification.

**Use Case:**
- Retrieve instance ID and region for dynamic configuration.
  - Use user data to install packages or configure services at boot.
  - Validate instance identity using signed metadata for secure access.

**Results:**
- Instance retrieves metadata securely and uses it for configuration.
  - Bootstrapping and automation workflows execute reliably.
  - Identity and environment context available for monitoring and tagging.

**AWS Services:**
- Instance Metadata Service (IMDS) – HTTP endpoint for retrieving metadata.
• Static Metadata – Includes instance ID, AMI ID, launch index, and region.
• Dynamic Metadata – Includes identity documents, PKCS7 signature, and monitoring status.
• User Data – Custom script or configuration passed at launch.
• IMDSv2 – Secure version requiring session token for access.
• Metadata Categories – Network, storage, identity, tags, and autoscaling state.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.400774', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('83a293dc-10c1-4360-bf16-23d143fa32d0', 'fc_resources_compute_aws_compute_security_nitro_enclaves_md', 'fc_resources_compute_aws_compute_security_nitro_enclaves_md', '**Nitro Enclaves**

Nitro Enclaves are secure spaces inside your cloud computer where sensitive data can be processed without being exposed to the rest of the system. They don’t have internet access or storage, making them very hard to attack.', '**Best Practices:**
• Use vsock for controlled communication between instance and enclave.
• Minimize enclave size and dependencies.
• Validate EIF integrity before deployment.

**Key Insight:**
Nitro Enclaves isolate sensitive workloads with hardware-enforced boundaries.

**Use Case:**
- Securely process personally identifiable information (PII) in regulated industries.
  - Perform cryptographic operations using KMS keys without exposing them to the OS.
  - Run confidential ML inference on sensitive datasets.

**Results:**
- Sensitive data processed securely within enclave.
  - No exposure to host OS or external network.
  - Compliance with data protection regulations strengthened.

**AWS Services:**
- Enclave-enabled EC2 – Instance types that support Nitro Enclaves (e.g., M6i, C6i).
• Nitro CLI – Tool to build, run, and manage enclaves.
• Enclave Image File (EIF) – Packaged application and dependencies.
• vsock – Communication channel between instance and enclave.
• KMS Proxy – Enables secure key usage inside enclave.
• No Network – Enclaves have no external connectivity.
• No Persistent Storage – Data must be passed in or stored externally.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.414632', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('48182570-4ce4-403b-be81-f3c1ebb09eab', 'fc_resources_compute_aws_compute_security_session_manager_md', 'fc_resources_compute_aws_compute_security_session_manager_md', '**Session Manager**

Session Manager lets you connect to your cloud computers without opening any doors to the internet. It’s safer and easier than using SSH, and it keeps track of everything you do.', '**Best Practices:**
• Enable session logging for all administrative access.
• Use IAM policies with least privilege for session initiation.
• Validate SSM Agent installation and version regularly.

**Key Insight:**
Session Manager simplifies access while improving security posture.

**Use Case:**
- Connect to EC2 instances in private subnets without exposing SSH.
  - Audit administrator activity for compliance and security.
  - Forward ports securely to access internal web apps.

**Results:**
- Secure, centralized access to EC2 instances.
  - Full auditability of user actions.
  - Reduced operational complexity and improved compliance.

**AWS Services:**
- SSM Agent – Installed on EC2 instances to enable Session Manager.
• IAM Role – Grants permission to start sessions and access resources.
• Session Logging – Records session activity to CloudWatch or S3.
• Port Forwarding – Enables access to internal services via secure tunnel.
• Cross-Platform Support – Works with Linux and Windows instances.
• No Inbound Ports – Eliminates need for port 22 or bastion hosts.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.428454', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('be01e886-bed4-42f0-97a2-bbfb5f63af57', 'fc_resources_compute_aws_compute_security_systems_manager_md', 'fc_resources_compute_aws_compute_security_systems_manager_md', '**Systems Manager**

Systems Manager is a control center for your cloud computers. It helps you update, fix, and organize them all from one place, even if they’re in different regions or on-premises.', '**Best Practices:**
• Tag managed nodes for environment and role classification.
• Use Parameter Store with encryption for sensitive values.
• Schedule patching during maintenance windows.

**Key Insight:**
Systems Manager simplifies fleet operations and improves security posture.

**Use Case:**
- Apply patches to hundreds of EC2 instances across multiple regions.
  - Enforce consistent configuration using State Manager associations.
  - Store secrets and environment variables in Parameter Store.

**Results:**
- EC2 fleet managed securely and consistently.
  - Reduced manual effort through automation.
  - Improved compliance and operational visibility.

**AWS Services:**
- Managed Nodes – EC2 instances or hybrid machines registered with Systems Manager.
• SSM Agent – Software installed on nodes to enable management features.
• State Manager – Maintains desired configuration through associations.
• Patch Manager – Automates OS and software patching.
• Automation – Runs predefined workflows and scripts.
• OpsCenter – Centralized dashboard for operational issues.
• Parameter Store – Secure storage for configuration values.
• Session Manager – Secure shell access without open ports.
• Inventory – Collects metadata and software details.
• Compliance – Tracks configuration and patch status.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.440678', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('3de97d46-1b1b-4744-b0f1-837b789c53d7', 'fc_resources_compute_aws_compute_store_ebs_multi_attach_patterns_md', 'fc_resources_compute_aws_compute_store_ebs_multi_attach_patterns_md', '**Ebs Multi Attach Patterns**

Multi-Attach is like having one hard drive plugged into several servers at once, so they can all read and write to it—if the software is designed for it.', '**Best Practices:**
• Use fencing to prevent split-brain scenarios.
• Monitor IOPS and throughput.
• Test failover procedures.

**Key Insight:**
Multi-Attach enables HA without data replication.

**Use Case:**
- Shared storage for HA clusters.
  - Parallel processing with shared datasets.
  - Failover between active/standby nodes.

**Results:**
- Reduced failover time.
  - Simplified shared storage architecture.
  - High availability without complex replication.

**AWS Services:**
- io1/io2 Volumes – Only these support Multi-Attach.
• Same AZ – All attached instances must be in same AZ.
• File System – Must be cluster-aware (e.g., GFS2, OCFS2).
• Attachment Limit – Up to 16 instances per volume.
• Access Control – IAM and OS-level permissions.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.453946', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0cf2b2cc-360d-42f9-9822-3f043f2c495d', 'fc_resources_compute_aws_compute_store_instance_store_md', 'fc_resources_compute_aws_compute_store_instance_store_md', '**Instance Store**

Instance store is like a super-fast scratch disk for your cloud server. It’s great for temporary files but everything disappears if the server stops or is deleted.', '**Best Practices:**
• Use RAID 0 for maximum throughput if multiple instance store volumes are available.
• Regularly flush important data to persistent storage.
• Monitor disk health and usage via CloudWatch.

**Key Insight:**
Instance store delivers unmatched speed but zero durability.

**Use Case:**
- Store temporary computation results for big data processing.
  - Use as cache layer for high-performance applications.
  - Buffer streaming data before sending to persistent storage.

**Results:**
- Ultra-fast temporary storage for workloads.
  - Reduced latency for ephemeral data operations.
  - Lower cost for short-lived high-I/O needs.

**AWS Services:**
- Ephemeral Nature – Data persists only during the life of the instance.
• High Performance – Directly attached NVMe or SSD for low latency.
• No Additional Cost – Included in the instance price.
• Size & Type – Varies by instance family and size.
• Locality – Storage is physically attached to the host hardware.
• No Snapshots – Cannot be backed up directly like EBS.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.478319', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e0c4ab8c-d3a4-4536-8403-4214e905ca51', 'fc_resources_compute_aws_compute_taxonomy_arm_and_accelerators_md', 'fc_resources_compute_aws_compute_taxonomy_arm_and_accelerators_md', '**Arm And Accelerators**

AWS has special chips that make your apps run faster or cheaper. Some are great for machine learning, others save energy, and some help with big calculations.', '**Best Practices:**
• Benchmark workloads on Graviton before migrating from x86.
• Use AWS Deep Learning AMIs for Inferentia and Trainium compatibility.
• Monitor accelerator utilization to avoid overprovisioning.

**Key Insight:**
Specialized processors improve performance and reduce cost for targeted workloads.

**Use Case:**
- Use Graviton3 for web servers and containerized workloads with up to 25% better performance.
  - Use Inferentia for real-time ML inference at lower cost.
  - Use Trainium for training deep learning models with high throughput.

**Results:**
- Improved workload performance and reduced compute cost.
  - Faster ML training and inference cycles.
  - Lower energy consumption with ARM-based instances.

**AWS Services:**
- Graviton – ARM-based processor designed by AWS for general-purpose and compute-optimized workloads.
• Inferentia – Custom chip for high-performance machine learning inference.
• Trainium – Specialized chip for deep learning model training.
• GPU (P/G families) – Graphics processors for ML, rendering, and scientific computing.
• FPGA (F family) – Field-programmable gate arrays for custom hardware logic.
• VT – Video transcoding optimized instances.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.492078', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('92cf45f8-eda5-4209-b84b-1b4254637e94', 'fc_resources_compute_aws_compute_taxonomy_attribute_suffixes_md', 'fc_resources_compute_aws_compute_taxonomy_attribute_suffixes_md', '**Attribute Suffixes**

Attribute suffixes are short codes added to EC2 instance names that tell you what special features they have, like faster storage or better networking.', '**Best Practices:**
• Use suffix-aware filters when selecting instance types.
• Benchmark suffix variants before production deployment.
• Document suffix rationale in architecture decisions.

**Key Insight:**
Suffixes encode valuable performance and hardware traits.

**Use Case:**
- Use `c6gn` for compute-intensive workloads with enhanced networking.
  - Use `r6id` for memory-heavy applications with instance store.
  - Use `m7g` for general-purpose workloads on Graviton3.

**Results:**
- Instance selected with optimal traits for workload.
  - Improved performance and cost alignment.
  - Faster provisioning and clearer documentation.

**AWS Services:**
- a – AMD-based processors for cost-effective compute.
• g – AWS Graviton processors (ARM-based) for energy efficiency.
• i – Intel processors for legacy compatibility and high performance.
• d – Instance store volumes for ephemeral high-speed storage.
• n – Network optimization for high throughput and low latency.
• b – Block storage optimization for EBS performance tuning.
• e – Extra memory or storage beyond base configuration.
• z – High frequency CPUs for latency-sensitive workloads.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.504612', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('07e8211c-86f0-42b2-9323-cd848a4c8dd2', 'fc_resources_compute_aws_compute_taxonomy_instance_families_md', 'fc_resources_compute_aws_compute_taxonomy_instance_families_md', '**Instance Families**

Instance families are groups of virtual machines that are built for different types of jobs. Some are better for fast computing, others for storing lots of data, and some for memory-heavy tasks.', '**Best Practices:**
• Benchmark workload before selecting instance family.
• Use latest generation for Nitro benefits and efficiency.
• Tag instances by family for cost tracking and governance.

**Key Insight:**
Instance families simplify workload alignment and performance tuning.

**Use Case:**
- Use C family for scientific simulations or batch processing.
  - Use R family for SAP HANA or Redis in-memory databases.
  - Use P family for machine learning training with GPU acceleration.

**Results:**
- Workload runs on optimized infrastructure with predictable performance.
  - Cost aligned with resource utilization.
  - Easier scaling and automation using consistent family traits.

**AWS Services:**
- "M/T – General purpose: balanced CPU, memory, and networking."
• "C – Compute optimized: high-performance processors for compute-intensive tasks."
• "R/X/Z – Memory optimized: large RAM for in-memory databases and analytics."
• "I/D/H – Storage optimized: high IOPS and throughput for large datasets."
• "P/G/F/VT – Accelerated computing: GPUs, FPGAs, and specialized processors."
• Size – Defines resource allocation (e.g., large, xlarge, 2xlarge).
• Generation – Indicates hardware version (e.g., C6i, M7g).', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.517702', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('66155b54-a9ff-4a96-bc13-35e8f8a4980b', 'fc_resources_compute_aws_compute_taxonomy_nitro_system_deep_dive_md', 'fc_resources_compute_aws_compute_taxonomy_nitro_system_deep_dive_md', '**Nitro System Deep Dive**

The Nitro System is like giving each server its own dedicated control hardware, so the main CPU can focus entirely on running your workloads faster and more securely.', '**Best Practices:**
• Prefer Nitro-based instances for new deployments.
• Leverage enhanced networking (ENA/SR-IOV) for maximum throughput.
• Use bare-metal Nitro instances for specialized workloads.

**Key Insight:**
Nitro offloads management tasks to hardware, freeing CPU for workloads.

**Use Case:**
- Run high-performance workloads with minimal virtualization overhead.
  - Improve security isolation for multi-tenant environments.
  - Enable bare-metal instances for licensing or performance needs.

**Results:**
- Higher performance and lower latency.
  - Stronger security isolation.
  - Access to latest EC2 features.

**AWS Services:**
- Nitro Cards – Dedicated hardware for VPC networking, EBS storage, and management.
• Nitro Hypervisor – Lightweight KVM-based hypervisor with near bare-metal performance.
• Nitro Security Chip – Monitors hardware integrity and enforces secure boot.
• Hardware Offload – Moves I/O processing from CPU to Nitro Cards.
• Bare Metal Support – Enables direct access to hardware for certain workloads.
• Encrypted Instance Storage – Automatic encryption of EBS and ephemeral storage.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.529868', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4907ebfb-e3d7-452f-ba59-a054ad9040f0', 'fc_resources_compute_aws_compute_taxonomy_nitro_system_md', 'fc_resources_compute_aws_compute_taxonomy_nitro_system_md', '**Nitro System**

Nitro is the system AWS uses to run virtual machines faster and more securely. It separates tasks like networking and storage into special hardware so your computer can focus on your app.', '**Best Practices:**
• Prefer Nitro-based instances for new deployments.
• Use Nitro Enclaves for sensitive data workflows.
• Monitor Nitro metrics via CloudWatch for performance tuning.

**Key Insight:**
Nitro architecture improves performance and security by offloading system functions.

**Use Case:**
- Deploy EC2 instances with high-performance networking and storage.
  - Use Nitro Enclaves for secure data processing.
  - Run bare-metal workloads requiring hardware-level access.

**Results:**
- EC2 instances run with improved performance and isolation.
  - Secure boot and encrypted storage enabled by Nitro chip.
  - Workloads benefit from dedicated I/O hardware.

**AWS Services:**
- Nitro Hypervisor – Lightweight hypervisor with minimal resource overhead.
• Nitro Cards – Dedicated hardware for storage, networking, and management.
• Nitro Security Chip – Hardware root of trust for secure boot and encryption.
• Nitro Enclaves – Isolated memory regions for confidential computing.
• Bare Metal Support – Enables direct access to physical hardware.
• Enhanced Networking – High throughput and low latency via ENA and EFA.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.539399', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0d72f009-5099-451f-9de7-877a5eb995f1', 'fc_resources_compute_aws_compute_taxonomy_security_groups_md', 'fc_resources_compute_aws_compute_taxonomy_security_groups_md', '**Security Groups**

Security groups are rules that decide what kind of internet traffic can go in and out of your cloud computers. They help keep your apps safe by only allowing the connections you want.', '**Best Practices:**
• Use least privilege—only open required ports and sources.
• Group instances by function and assign shared security groups.
• Document rule changes and review regularly.

**Key Insight:**
Security groups enforce stateful, instance-level traffic control.

**Use Case:**
- Restrict SSH access to EC2 from specific IP ranges.
  - Allow HTTPS traffic to a web server while blocking other ports.
  - Enable internal communication between instances in a private subnet.

**Results:**
- EC2 instances are reachable only through approved paths.
  - Reduced attack surface and improved compliance.
  - Easier troubleshooting via clear rule definitions.

**AWS Services:**
- Inbound Rules – Define allowed incoming traffic by protocol, port, and source.
• Outbound Rules – Define allowed outgoing traffic by protocol, port, and destination.
• ENI Association – Security groups are attached to network interfaces.
• Stateful – Automatically allows return traffic for allowed requests.
• Elastic IP – Public IPs can be controlled via security groups.
• Source/Destination Check – Optional flag affecting routing behavior.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.551196', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e40bd2c9-1c40-4bb3-b309-32c69d7492e5', 'fc_resources_compute_aws_container_domains_fargate_basics_md', 'fc_resources_compute_aws_container_domains_fargate_basics_md', '**Fargate Basics**

Fargate runs your containers without needing to set up servers. You just tell it what to run, and it handles the rest—scaling, security, and updates.', '**Best Practices:**
• Use IAM roles for task-level permissions.
• Monitor task metrics via CloudWatch for scaling decisions.
• Keep container images lightweight for faster startup.

**Key Insight:**
Fargate simplifies container execution by removing server management.

**Use Case:**
- Run microservices that scale independently without managing infrastructure.
  - Deploy bursty workloads that need fast startup and shutdown.
  - Execute short-lived jobs with predictable resource needs.

**Results:**
- Containers run securely and scalably without infrastructure overhead.
  - Reduced operational burden and faster deployment cycles.
  - Cost aligned with actual resource usage.

**AWS Services:**
- Task Definition – Blueprint for container configuration and runtime.
• ECS/EKS Integration – Fargate supports both orchestration platforms.
• Serverless Execution – No need to manage EC2 instances.
• Auto Scaling – Automatically adjusts capacity based on demand.
• Isolation – Each task runs in its own kernel-namespace isolated environment.
• Pricing – Pay per vCPU and memory used per second.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.6193', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('977e703d-5da0-4045-ad9d-f71b02a95d14', 'fc_resources_compute_aws_compute_tenancy_bare_metal_vs_host_md', 'fc_resources_compute_aws_compute_tenancy_bare_metal_vs_host_md', '**Bare Metal Vs Host**

Bare metal and dedicated hosts are ways to run cloud computers without sharing them. Bare metal gives you full access to the hardware, while dedicated hosts let you control how virtual machines are placed.', '**Best Practices:**
• Use bare metal for hypervisor or container host deployments.
• Track host usage and placement with AWS Config and CloudTrail.
• Document tenancy decisions for audit and cost tracking.

**Key Insight:**
Bare metal offers full control; dedicated host offers placement and licensing flexibility.

**Use Case:**
- Use bare metal for workloads requiring direct access to hardware (e.g., hypervisors, custom drivers).
  - Use dedicated host for compliance with licensing or placement policies.
  - Use shared tenancy for general-purpose workloads without isolation requirements.

**Results:**
- Workload runs with required isolation and licensing compliance.
  - Improved performance for hardware-sensitive applications.
  - Clear audit trail for tenancy and placement decisions.

**AWS Services:**
- Bare Metal – EC2 instance with no virtualization layer; full hardware access.
• Dedicated Host – Physical server reserved for your account; control over instance placement.
• Dedicated Instance – Instance running on hardware reserved for one account, but without placement control.
• Shared Tenancy – Default model where multiple accounts share physical hosts.
• Licensing Control – Dedicated hosts allow BYOL (bring your own license) for software.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.563046', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('7b41cbb8-782d-4c03-a92b-bb9ebcf6ba4c', 'fc_resources_compute_aws_container_domains_bottlerocket_os_adoption_md', 'fc_resources_compute_aws_container_domains_bottlerocket_os_adoption_md', '**Bottlerocket Os Adoption**

Bottlerocket is like a stripped-down, security-hardened OS built just to run containers—nothing extra, nothing to patch unnecessarily.', '**Best Practices:**
• Use SSM for centralized update orchestration.
• Test updates in staging before production rollout.
• Monitor OS metrics via CloudWatch.

**Key Insight:**
Immutable OS design improves security and consistency.

**Use Case:**
- Secure container hosting for regulated workloads.
  - Reduce OS patching overhead in large container fleets.
  - Standardize container host configuration across environments.

**Results:**
- Reduced OS maintenance effort.
  - Improved container host security.
  - Consistent, reproducible environments.

**AWS Services:**
- Immutable Root Filesystem – Prevents drift and unauthorized changes.
• API-Controlled Updates – Managed via Bottlerocket API or SSM.
• Minimal Package Set – Reduces attack surface.
• Orchestration Integration – ECS/EKS-optimized variants.
• Data Volume – Separate partition for container storage.
• Update Waves – Staged rollouts for fleet safety.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.572692', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c833eb6d-7652-4e44-9349-4056e4d7e127', 'fc_resources_compute_aws_container_domains_containers_scope_md', 'fc_resources_compute_aws_container_domains_containers_scope_md', '**Containers Scope**

Containers are small packages that hold your app and everything it needs to run. They start fast, scale easily, and work well for apps that don’t need to save data or have complex network setups.', '**Best Practices:**
• Keep containers small and focused on a single responsibility.
• Use orchestration tools for scaling and health management.
• Externalize state to services like S3 or RDS.

**Key Insight:**
Containers offer speed, portability, and modularity.

**Use Case:**
- Deploy microservices that scale independently and restart quickly.
  - Run compute-intensive tasks like image processing or data transformation.
  - Migrate monoliths by breaking them into containerized components.

**Results:**
- Fast deployment and scaling of containerized workloads.
  - Improved modularity and CI/CD integration.
  - Reduced infrastructure overhead compared to VMs.

**AWS Services:**
- Container Image – Packaged code, libraries, and runtime dependencies.
• Host OS – Shared operating system across containers on a node.
• Container Runtime – Software that runs containers (e.g., Docker, containerd).
• Orchestration – Tools like ECS or EKS to manage container lifecycle.
• Stateless Design – Containers don’t retain data after shutdown.
• Microservices – Architectural style where each service runs in its own container.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.584116', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('737e18b9-2ce1-440c-b603-0252299e414a', 'fc_resources_compute_aws_container_domains_ecs_anywhere_md', 'fc_resources_compute_aws_container_domains_ecs_anywhere_md', '**Ecs Anywhere**

ECS Anywhere lets you run AWS-managed containers outside AWS data centers—on your own servers or edge devices—while still controlling them from the ECS console.', '**Best Practices:**
• Standardize task definitions for portability between AWS and on-prem.
• Secure agent communication with AWS using IAM roles and TLS.
• Monitor hybrid workloads with unified CloudWatch dashboards.

**Key Insight:**
ECS Anywhere unifies container management across cloud and on-premises.

**Use Case:**
- Run containers on edge devices with intermittent connectivity.
  - Manage on-prem workloads with the same ECS tooling as in AWS.
  - Migrate workloads gradually from on-prem to AWS.

**Results:**
- Centralized management of all container workloads.
  - Consistent deployment pipelines across environments.
  - Simplified hybrid application lifecycle.

**AWS Services:**
- ECS Control Plane – Centralized orchestration from AWS.
• Anywhere Agent – Installed on external hosts to register them with ECS.
• Task Definitions – Same JSON format as ECS in AWS Regions.
• Networking – Uses existing on-prem or edge network; integrates with AWS VPC endpoints if available.
• IAM Integration – Apply AWS IAM roles and policies to external workloads.
• Monitoring – CloudWatch and ECS service metrics for hybrid workloads.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.596248', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('502034ca-1868-4d93-bc0b-f7def78eaf39', 'fc_resources_compute_aws_container_domains_eks_anywhere_md', 'fc_resources_compute_aws_container_domains_eks_anywhere_md', '**Eks Anywhere**

EKS Anywhere lets you run Kubernetes outside AWS but still manage it with AWS tools, giving you the same experience as EKS in the cloud.', '**Best Practices:**
• Standardize manifests and Helm charts for portability.
• Integrate with AWS services for monitoring, logging, and registry.
• Plan upgrade cycles in line with Kubernetes release cadence.

**Key Insight:**
EKS Anywhere delivers Kubernetes consistency across environments.

**Use Case:**
- Maintain consistent Kubernetes operations across cloud and on-prem.
  - Run regulated workloads requiring on-prem deployment.
  - Deploy edge clusters with centralized management.

**Results:**
- Unified Kubernetes management across on-prem and cloud.
  - Reduced drift between environments.
  - Improved developer productivity with consistent tooling.

**AWS Services:**
- Kubernetes Distribution – Based on open-source Kubernetes, optimized for AWS integration.
• Cluster Management – Use `eksctl` and AWS tooling for lifecycle operations.
• On-Prem Deployment – Supports VMware vSphere and bare metal (with roadmap for others).
• AWS Integration – Optional connection to AWS for CloudWatch, IAM, and ECR.
• Support Model – AWS enterprise support available for on-prem clusters.
• Upgrade Path – Versioned updates aligned with upstream Kubernetes releases.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.608432', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('b1a18f86-0fa0-4155-8874-8ee88160a815', 'fc_resources_compute_aws_container_domains_numa_awareness_md', 'fc_resources_compute_aws_container_domains_numa_awareness_md', '**Numa Awareness**

NUMA awareness means making sure your app’s CPU and memory are close together inside the server, so it runs faster and wastes less time waiting for data.', '**Best Practices:**
• Profile workloads to identify NUMA-related bottlenecks.
• Use `numactl` to bind processes and memory allocations.
• Align container CPU pinning with NUMA topology in ECS/EKS.

**Key Insight:**
NUMA-aware scheduling can significantly improve performance for memory-intensive workloads.

**Use Case:**
- Optimize in-memory databases on large-memory instances.
  - Improve HPC simulation performance by reducing remote memory access.
  - Tune JVM heap allocation for NUMA-aware garbage collection.

**Results:**
- Lower memory access latency.
  - More predictable performance for memory-bound workloads.
  - Better scaling efficiency on large instances.

**AWS Services:**
- NUMA Node – Group of CPU cores and directly attached memory.
• Local vs Remote Memory – Local memory has lower latency; remote memory access is slower.
• CPU Affinity – Binding threads to specific CPU cores or NUMA nodes.
• Memory Binding – Allocating memory from the same NUMA node as the executing CPU.
• Instance Types – Large EC2 instances (e.g., x2idn, u-24tb1) have multiple NUMA nodes.
• OS Tools – `numactl`, `lscpu`, and `/sys/devices/system/node/` for inspection and control.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.629841', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ab41da73-9a41-49f6-a239-1eee80664e63', 'fc_resources_compute_aws_elastic_auto_scaling_modes_md', 'fc_resources_compute_aws_elastic_auto_scaling_modes_md', '**Auto Scaling Modes**

Auto scaling modes let your system grow or shrink automatically. You can add more servers, make them bigger, or both—depending on what your workload needs.', '**Best Practices:**
• Use target tracking policies for predictable scaling behavior.
• Enable cooldown periods to prevent rapid oscillations.
• Test scaling policies under simulated load.

**Key Insight:**
Combining scale-out with mixed instances improves both performance and cost efficiency.

**Use Case:**
- Handle traffic spikes by adding more instances (scale-out).
  - Reduce costs during off-peak hours by removing instances (scale-in).
  - Upgrade instance size for memory-intensive workloads (scale-up).

**Results:**
- Capacity matches demand in near real-time.
  - Optimized cost-performance balance.
  - Improved application availability during load changes.

**AWS Services:**
- Scale-Up – Increase instance size for more CPU, memory, or network capacity.
• Scale-Down – Decrease instance size to save costs when demand drops.
• Scale-Out – Add more instances to handle increased load.
• Scale-In – Remove instances when demand decreases.
• Mixed Instances – Combine different instance types and sizes in one ASG.
• Scaling Policies – Target tracking, step scaling, or scheduled scaling.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.642262', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('1fa793b7-b3b9-4468-86df-a5d272794165', 'fc_resources_compute_aws_elastic_mixed_instances_policy_md', 'fc_resources_compute_aws_elastic_mixed_instances_policy_md', '**Mixed Instances Policy**

A mixed instances policy is like having a backup plan for your servers. Instead of relying on one type or price, you mix different sizes and payment models so your system can keep running even if one option runs out or gets too expensive.', '**Best Practices:**
• Use at least three instance types per AZ for Spot resilience.
• Monitor interruption rates and adjust allocation strategy.
• Keep baseline On-Demand capacity for critical workloads.

**Key Insight:**
Diversification reduces the risk of capacity shortages.

**Use Case:**
- Maintain capacity during Spot interruptions by falling back to On-Demand.
  - Reduce costs for stateless workloads by using Spot for most capacity.
  - Increase availability by spreading across multiple instance families.

**Results:**
- Lower EC2 costs without sacrificing availability.
  - Improved scaling flexibility.
  - Reduced impact from Spot interruptions.

**AWS Services:**
- Instance Types – Multiple sizes and families for flexibility.
• Purchase Options – On-Demand for stability, Spot for cost savings.
• Allocation Strategies – Prioritize lowest price or capacity-optimized pools.
• Launch Template – Defines base configuration for all instances.
• Overrides – Specify different instance types and weights.
• Capacity Distribution – Percentage split between On-Demand and Spot.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.654491', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c2c5109a-0fc9-457a-bb60-4f7a6bb92e20', 'fc_resources_compute_aws_elastic_scale_out_kit_md', 'fc_resources_compute_aws_elastic_scale_out_kit_md', '**Scale Out Kit**

The Scale-Out kit is a ready-made setup for running big, complex computing jobs in the cloud. It comes with tools for security, software licensing, and easy access, so you can focus on your work instead of building the system from scratch.', '**Best Practices:**
• Use the Development Kit for production-grade, reusable HPC setups.
• Integrate with AWS Batch or ParallelCluster for job scheduling.
• Secure license servers and monitor usage.

**Key Insight:**
The Scale-Out kit accelerates HPC adoption in AWS by providing a tested architecture.

**Use Case:**
- Run financial risk simulations with large compute clusters.
  - Perform genomics analysis with scalable resources.
  - Support computer-aided engineering (CAE) and electronic design automation (EDA) workflows.

**Results:**
- HPC workloads run efficiently in a secure, scalable AWS environment.
  - Reduced setup time compared to building from scratch.
  - Improved collaboration via web portal and visualization tools.

**AWS Services:**
- Secure Environment – Preconfigured security controls for HPC workloads.
• Web Portal – User-friendly interface for job submission and monitoring.
• License Management – Handles commercial software licensing.
• Customization – Supports open-source and proprietary software.
• Deployment Options – Development Kit for reuse, CloudFormation for quick setup.
• Virtual Desktop – 2D/3D visualization for HPC results.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.666602', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('b7d88362-1da7-43fe-a50e-78fd79cb0ce4', 'fc_resources_compute_aws_elastic_warm_pools_md', 'fc_resources_compute_aws_elastic_warm_pools_md', '**Warm Pools**

A warm pool is like having spare servers already built and waiting on the bench. When traffic spikes, they can jump in immediately instead of starting from scratch.', '**Best Practices:**
• Keep warm pool size aligned with peak demand forecasts.
• Use stopped state to balance readiness and cost.
• Combine with lifecycle hooks for final configuration before serving traffic.

**Key Insight:**
Warm pools trade cost for faster response times.

**Use Case:**
- Reduce scale-out latency for workloads with long boot times.
  - Maintain readiness for predictable traffic surges.
  - Support compliance by pre-loading security agents before serving traffic.

**Results:**
- Reduced time-to-serve for new capacity.
  - Improved user experience during sudden load increases.
  - Predictable scaling performance.

**AWS Services:**
- Pre-initialized Instances – EC2 instances already launched and configured.
• Pool Size – Number of instances kept ready.
• State Options – Stopped, running, or hibernated.
• Lifecycle State – Warmed instances are not yet in service until needed.
• Integration – Works with ASG scaling policies and lifecycle hooks.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.679393', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('b3dd6b8f-139d-4df6-af43-3e3cd417e30e', 'fc_resources_compute_aws_event_architectures_advanced_serverless_orchestration_md', 'fc_resources_compute_aws_event_architectures_advanced_serverless_orchestration_md', '**Advanced Serverless Orchestration**

Advanced serverless orchestration is about wiring AWS’s serverless building blocks together so they act like a single, smart system that reacts to events and runs workflows automatically.', '**Best Practices:**
• Use EventBridge for decoupling and routing events between services.
• Implement DLQs (Dead Letter Queues) for failed events.
• Keep Lambda functions small and focused for maintainability.

**Key Insight:**
Combining serverless services creates scalable, resilient workflows without infrastructure overhead.

**Use Case:**
- Automate order processing with multiple validation and fulfillment steps.
  - Orchestrate data ingestion, transformation, and storage pipelines.
  - Coordinate microservices in a loosely coupled architecture.

**Results:**
- Automated, resilient workflows that scale with demand.
  - Reduced operational complexity compared to server-based orchestration.
  - Faster iteration on business processes.

**AWS Services:**
- Lambda – Stateless compute triggered by events.
• Step Functions – Managed state machines for workflow coordination.
• EventBridge – Event bus for routing between services and decoupling producers/consumers.
• SQS/SNS – Messaging layers for buffering and fan-out.
• API Gateway – Entry point for synchronous or asynchronous invocations.
• State Management – Built-in retries, error handling, and branching logic.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.69186', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('14076dc6-a76f-446b-b32b-29bfcd28ac01', 'fc_resources_compute_aws_event_architectures_compute_data_integration_md', 'fc_resources_compute_aws_event_architectures_compute_data_integration_md', '**Compute Data Integration**

Compute-data integration is about making sure your processing power and your storage work in sync—so data flows fast enough to keep CPUs and GPUs busy without bottlenecks.', '**Best Practices:**
• Benchmark storage throughput before scaling compute.
• Use FSx for Lustre for HPC workloads needing POSIX compliance and high IOPS.
• Optimize S3 access with multipart uploads and Transfer Acceleration for large objects.

**Key Insight:**
Aligning compute and storage performance prevents idle compute resources and accelerates time-to-results.

**Use Case:**
- Run HPC simulations with FSx for Lustre as the scratch file system.
  - Process large datasets in parallel using ECS tasks reading from S3.
  - Train ML models with EFS for shared dataset access across GPU nodes.

**Results:**
- Balanced compute and storage performance.
  - Reduced job runtimes and improved cost efficiency.
  - Scalable architecture for data-intensive workloads.

**AWS Services:**
- EC2/ECS/EKS – Compute platforms for batch, streaming, or interactive processing.
• FSx – High-performance file systems (Lustre, NetApp ONTAP) for HPC and analytics.
• EFS – Managed NFS for shared, scalable storage.
• S3 – Object storage for large datasets, staging, and archival.
• Data Locality – Placing compute close to data to reduce latency.
• Throughput Tuning – Matching network and storage performance to workload needs.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.703054', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e177439a-6c06-45c0-8054-81065d91bb20', 'fc_resources_compute_aws_event_architectures_serverless_patterns_md', 'fc_resources_compute_aws_event_architectures_serverless_patterns_md', '**Serverless Patterns**

Serverless patterns are ways to build apps that run only when needed. You don’t manage servers—they scale automatically and stop when done, saving time and money.', '**Best Practices:**
• Keep functions small and focused on single tasks.
• Use environment variables and Parameter Store for configuration.
• Monitor with CloudWatch and enable structured logging.

**Key Insight:**
Serverless patterns reduce operational overhead and accelerate delivery.

**Use Case:**
- Build a REST API using API Gateway and Lambda.
  - Trigger image processing when a file is uploaded to S3.
  - Automate business workflows using Step Functions and Lambda.

**Results:**
- Applications scale automatically and respond to events in real time.
  - Reduced infrastructure management and faster deployment cycles.
  - Cost aligned with actual usage and value delivered.

**AWS Services:**
- Lambda Functions – Stateless compute triggered by events.
• EventBridge – Event bus for routing and filtering events.
• API Gateway – Frontend for serverless APIs.
• DynamoDB – Scalable NoSQL database for serverless apps.
• S3 – Object storage for static assets and triggers.
• Step Functions – Orchestration of serverless workflows.
• IAM Roles – Permissions for serverless components.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.714432', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('16b37fa4-ab4c-44b0-8f54-afe7d6f46288', 'fc_resources_compute_aws_event_architectures_step_functions_md', 'fc_resources_compute_aws_event_architectures_step_functions_md', '**Step Functions**

Step Functions are like flowcharts for your cloud app. They help you run tasks in order, retry if something fails, and keep track of everything that happens.', '**Best Practices:**
• Use descriptive state names and comments for clarity.
• Implement retries with exponential backoff.
• Monitor execution metrics and failure rates.

**Key Insight:**
Step Functions simplify orchestration and improve reliability.

**Use Case:**
- Automate order processing with validation, payment, and notification steps.
  - Coordinate data pipeline stages like ingestion, transformation, and storage.
  - Replace complex application logic with modular, visual workflows.

**Results:**
- Modular, resilient workflows with built-in error handling.
  - Improved visibility and traceability of application logic.
  - Faster development and easier debugging.

**AWS Services:**
- State Machine – Defines the workflow logic and transitions.
• Task State – Executes Lambda, ECS, or other supported services.
• Choice State – Adds conditional branching to workflows.
• Retry/Timeout – Built-in error handling and execution limits.
• Parallel State – Runs multiple branches simultaneously.
• Wait State – Adds delays or waits for specific times.
• Execution History – Logs each step for audit and debugging.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.725779', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('beeb5a5a-f26a-4901-a792-d36ebb7a832f', 'fc_resources_compute_aws_image_managment_ami_lifecycle_md', 'fc_resources_compute_aws_image_managment_ami_lifecycle_md', '**Ami Lifecycle**

The AMI lifecycle is the process of making, updating, sharing, and eventually removing your server images so they stay secure and useful without wasting storage.', '**Best Practices:**
• Automate AMI creation and patching with Systems Manager Automation.
• Tag AMIs with version, creation date, and purpose.
• Regularly audit AMIs for unused or outdated images.

**Key Insight:**
Proactive AMI lifecycle management improves security and reduces cost.

**Use Case:**
- Maintain golden images for consistent environment deployment.
  - Distribute AMIs across multiple regions for global workloads.
  - Retire outdated AMIs to reduce attack surface and costs.

**Results:**
- Secure, up-to-date AMIs available for deployment.
  - Reduced storage costs from retired images.
  - Clear version history for audit and rollback.

**AWS Services:**
- Create – Build AMI from running instance or snapshot.
• Copy – Duplicate AMI to other regions for disaster recovery or latency optimization.
• Share – Grant access to specific AWS accounts or make public.
• Deprecate – Mark AMI as outdated to prevent new launches.
• Disable – Remove launch permissions without deleting the AMI.
• Deregister – Remove AMI from use; associated snapshots can be deleted.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.737439', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('100fb46c-cb5d-43a6-b7c7-509cb509d343', 'fc_resources_compute_aws_image_managment_ami_storage_model_md', 'fc_resources_compute_aws_image_managment_ami_storage_model_md', '**Ami Storage Model**

The AMI storage model decides where your server’s main disk comes from. EBS-backed AMIs start faster and keep data when stopped, while instance store–backed AMIs are faster at raw I/O but lose data when stopped.', '**Best Practices:**
• Use EBS-backed AMIs for most workloads to enable stop/start and snapshot backups.
• Tag AMIs with creation date and purpose for lifecycle management.
• Regularly update AMIs to include latest patches and configurations.

**Key Insight:**
AMI storage model impacts durability, launch speed, and operational flexibility.

**Use Case:**
- Use EBS-backed AMIs for general-purpose workloads needing persistence.
  - Use instance store–backed AMIs for high-performance, ephemeral workloads.
  - Create golden images for rapid deployment across regions.

**Results:**
- Predictable boot behavior aligned with workload needs.
  - Simplified backup and replication for EBS-backed AMIs.
  - Optimized performance for ephemeral workloads.

**AWS Services:**
- EBS-Backed AMI – Root volume stored in EBS; supports stop/start; persistent.
• Instance Store–Backed AMI – Root volume stored on ephemeral storage; data lost on stop/terminate.
• Root Device Volume – Primary boot volume defined in AMI.
• Snapshots – Used to create EBS-backed AMIs and replicate them.
• Launch Time – EBS-backed AMIs launch quickly; instance store requires full copy at launch.
• Storage Lifecycle – EBS persists beyond instance lifecycle; instance store does not.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.748948', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e8c9d825-4c0b-46cb-9368-7f1bb0351e3c', 'fc_resources_compute_aws_image_managment_ec2_image_builder_pipelines_md', 'fc_resources_compute_aws_image_managment_ec2_image_builder_pipelines_md', '**Ec2 Image Builder Pipelines**

EC2 Image Builder pipelines are like an assembly line for server images. They automatically build, test, and deliver ready-to-use images so every server starts with the right setup.', '**Best Practices:**
• Version recipes and components for traceability.
• Integrate vulnerability scanning into build steps.
• Use parameterized components for reusability.

**Key Insight:**
Automating image creation reduces drift and improves security posture.

**Use Case:**
- Maintain patched, compliant AMIs for production workloads.
  - Create golden images for regulated environments.
  - Build multi-arch container images for hybrid deployments.

**Results:**
- Consistent, secure images across environments.
  - Reduced manual effort in image maintenance.
  - Faster provisioning with pre-configured images.

**AWS Services:**
- Image Pipeline – Defines the build, test, and distribution workflow.
• Recipe – Specifies base image, components, and configuration steps.
• Components – Scripts or actions for installing software, applying patches, or hardening.
• Infrastructure Configuration – Defines instance type, subnet, security groups for build/test.
• Distribution Settings – Determines where and how images are shared.
• Scheduling – Automates builds on a recurring basis.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.760595', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('a21024ff-9e32-4f40-b919-6a9724cb26c5', 'fc_resources_compute_aws_load_balancing_alb_overview_md', 'fc_resources_compute_aws_load_balancing_alb_overview_md', '**Alb Overview**

ALB routes web traffic based on content, not just IP and port. It can send different requests to different services, handle secure connections, and work with modern web protocols.', '**Best Practices:**
• Use host and path-based routing to simplify service endpoints.
• Enable HTTPS with managed ACM certificates.
• Monitor target health and adjust scaling policies accordingly.

**Key Insight:**
ALB enables flexible, application-aware routing for modern architectures.

**Use Case:**
- Route API requests to different microservices based on path.
  - Terminate TLS at the load balancer to simplify backend configuration.
  - Serve both HTTP and WebSocket traffic from the same endpoint.

**Results:**
- Efficient distribution of HTTP/HTTPS traffic to healthy targets.
  - Simplified backend services with centralized TLS management.
  - Improved application scalability and maintainability.

**AWS Services:**
- Layer 7 Routing – Routes requests based on URL path, host, headers, or query strings.
• Target Groups – Logical grouping of EC2, ECS, Lambda, or IP targets.
• TLS Termination – Offloads SSL/TLS encryption from backend services.
• WebSocket & gRPC Support – Enables real-time and streaming communication.
• WAF Integration – Protects applications from common web exploits.
• Sticky Sessions – Maintains client-to-target affinity.
• Health Checks – Monitors target availability and performance.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.771995', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('09cdd65f-1ec6-4d2b-82cb-7de8b2784027', 'fc_resources_compute_aws_load_balancing_ebs_portfolio_md', 'fc_resources_compute_aws_load_balancing_ebs_portfolio_md', '**Ebs Portfolio**

EBS is like a hard drive for your cloud server that keeps data even when the server is turned off. You can choose faster or cheaper types depending on your needs.', '**Best Practices:**
• Use gp3 instead of gp2 for cost savings and performance tuning.
• Enable encryption by default for compliance.
• Take regular snapshots for backup and disaster recovery.

**Key Insight:**
EBS offers flexibility in performance and cost with persistent storage.

**Use Case:**
- Use gp3 for general workloads with configurable IOPS and throughput.
  - Use io2 for mission-critical databases requiring high IOPS.
  - Use st1 for big data analytics with large sequential reads/writes.

**Results:**
- Persistent, reliable storage for EC2 workloads.
  - Optimized cost/performance balance.
  - Simplified backup and restore processes.

**AWS Services:**
- gp2/gp3 – General Purpose SSD volumes for balanced price/performance.
• io1/io2 – Provisioned IOPS SSD volumes for high-performance workloads.
• st1 – Throughput-optimized HDD for large, sequential workloads.
• sc1 – Cold HDD for infrequently accessed data.
• Snapshots – Point-in-time backups stored in S3.
• Encryption – AES-256 encryption at rest, integrated with KMS.
• AZ Scope – Volumes are tied to a single Availability Zone.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.784013', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('f04f99eb-dd8f-41ea-9eeb-6e723ebf7bdc', 'fc_aws_exam_resources_containers_amazon_ecs_overview_md', 'fc_aws_exam_resources_containers_amazon_ecs_overview_md', '**Amazon Ecs Overview**

summary:: Amazon ECS is the backbone of scalable container orchestration in AWS, abstracting infrastructure complexity while enabling fine-grained control over task placement, networking, and lifecycle management. It empowers teams to deploy microservices, batch jobs, and ML workflows with high availability and security. Like a conductor guiding an orchestra, ECS harmonizes compute, networking, and storage to deliver resilient applications. Have you ever deployed containers without knowing how t', 'summary:: Amazon ECS is the backbone of scalable container orchestration in AWS, abstracting infrastructure complexity while enabling fine-grained control over task placement, networking, and lifecycle management. It empowers teams to deploy microservices, batch jobs, and ML workflows with high availability and security. Like a conductor guiding an orchestra, ECS harmonizes compute, networking, and storage to deliver resilient applications. Have you ever deployed containers without knowing how t', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.857532', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('553c7c21-7def-4a77-9e1e-81c7636e7bec', 'fc_resources_compute_aws_load_balancing_gwlb_overview_md', 'fc_resources_compute_aws_load_balancing_gwlb_overview_md', '**Gwlb Overview**

GWLB acts like a traffic checkpoint in the cloud. It sends network traffic through security or monitoring tools before letting it reach its destination, without changing how the network is set up.', '**Best Practices:**
• Use multiple AZs for appliance redundancy.
• Monitor GLCU usage to right-size appliance fleets.
• Integrate with AWS Firewall Manager for centralized policy control.

**Key Insight:**
GWLB enables transparent, scalable insertion of network appliances into traffic flows.

**Use Case:**
- Deploy virtual firewalls for centralized security inspection.
  - Insert IDS/IPS appliances into multi-VPC architectures.
  - Perform deep packet inspection for compliance or monitoring.

**Results:**
- Centralized, scalable network inspection.
  - Improved security posture without complex network changes.
  - Transparent integration with existing VPC architectures.

**AWS Services:**
- GENEVE Encapsulation – Wraps traffic for transport to appliances without altering headers.
• Target Groups – Contain virtual appliances (EC2 instances) for inspection or processing.
• Elasticity – Scales appliances automatically based on demand.
• Health Checks – Monitors appliance availability.
• Integration with VPC Endpoints – Uses AWS PrivateLink for cross-VPC traffic inspection.
• GLCU – Gateway Load Balancer Capacity Units measure throughput and processing.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.796945', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('bb3cfcce-bb72-4bf6-b558-5812d42afb86', 'fc_resources_compute_aws_load_balancing_nlb_overview_md', 'fc_resources_compute_aws_load_balancing_nlb_overview_md', '**Nlb Overview**

NLB routes traffic based on IP and port, not content. It’s built for speed, stability, and handling huge amounts of connections with minimal delay.', '**Best Practices:**
• Use cross-zone load balancing for even traffic distribution.
• Enable access logs for auditing and troubleshooting.
• Monitor connection metrics to adjust scaling policies.

**Key Insight:**
NLB delivers predictable performance for high-volume, low-latency workloads.

**Use Case:**
- Distribute gaming traffic requiring low latency and high throughput.
  - Load balance IoT device connections over TCP/UDP.
  - Provide static IP endpoints for whitelisted client access.

**Results:**
- Stable, low-latency traffic distribution at scale.
  - Predictable endpoints with static IPs.
  - High availability through zonal isolation and failover.

**AWS Services:**
- Layer 4 Routing – Routes based on TCP/UDP protocol and port.
• Static IPs – Assign fixed IP addresses for predictable endpoints.
• TLS Termination – Offloads encryption at the transport layer.
• Multi-Protocol Support – Handles TCP, UDP, and TLS.
• Long-Lived Connections – Supports persistent TCP sessions.
• Zonal Isolation – Each AZ has its own load balancer node.
• DNS Failover – Automatic failover between healthy nodes.', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.809302', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('93013db1-7183-4f07-8fb9-be6c71e0566b', 'fc_aws_exam_resources_containers_aws_fargate_architecture_md', 'fc_aws_exam_resources_containers_aws_fargate_architecture_md', '**Aws Fargate Architecture**

summary:: AWS Fargate redefines container deployment by eliminating the need to manage servers, offering secure, isolated, and scalable compute for ECS and EKS. It empowers teams to focus on application logic while AWS handles infrastructure, networking, and scaling. Like a valet for your containers, Fargate picks up, secures, and runs your workloads without asking for keys. Are you still provisioning EC2 instances for every container?', 'summary:: AWS Fargate redefines container deployment by eliminating the need to manage servers, offering secure, isolated, and scalable compute for ECS and EKS. It empowers teams to focus on application logic while AWS handles infrastructure, networking, and scaling. Like a valet for your containers, Fargate picks up, secures, and runs your workloads without asking for keys. Are you still provisioning EC2 instances for every container?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.820825', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('91205960-c19a-4ecf-aa27-b15748eb4ce1', 'fc_aws_exam_resources_containers_aws_containers_md', 'fc_aws_exam_resources_containers_aws_containers_md', '**AWS containers**

Choosing a container orchestrator on AWS is like picking a vehicle. Do you need the simplicity of a sedan (ECS), the universal power of a commercial truck (EKS), or the effortless convenience of a self-driving car (Fargate)? Each service offers a different balance of control, flexibility, and automation. Understanding this landscape is the first step to building scalable, efficient, and maintainable containerized applications in the cloud.', '**Best Practices:**
• Standardize on a secure base image for all your containers and use a tool like Amazon Inspector or Trivy to scan your images for vulnerabilities before deployment.
• Implement a Software Bill of Materials (SBOM) for your container images to have a clear inventory of all your software dependencies for security and license compliance.

**Key Insight:**
The best container orchestrator is the one that best fits the use case, the team''s skills, and the business requirements.

**Use Case:**
A company wants to migrate its existing portfolio of applications to containers on AWS. The portfolio includes a simple monolithic web application, a complex set of microservices that already use Kubernetes, and a series of nightly batch processing jobs. They need to select the right container service for each workload within the next quarter to minimize costs and operational burden.

**Results:**
The company successfully migrated its diverse application portfolio to the cloud by choosing the right tool for each job, resulting in lower costs, increased agility, and reduced operational burden.

**AWS Services:**
- "Amazon ECS (Elastic Container Service) - A fully managed container orchestration service that is simple to use and deeply integrated with the AWS ecosystem."
• "Amazon EKS (Elastic Kubernetes Service) - A managed Kubernetes service that provides a certified, upstream-compliant Kubernetes control plane."
• "AWS Fargate - A serverless compute engine for containers that works with both ECS and EKS, removing the need to manage servers."
• "AWS Batch - A managed service for running large-scale batch computing jobs, which orchestrates the provisioning of compute resources based on job queues."
• "Amazon ECR (Elastic Container Registry) - A fully managed Docker container registry that makes it easy to store, manage, and deploy container images."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.831462', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('08c871bb-4de4-4af9-bfd9-cac9e99d42c7', 'fc_aws_exam_resources_containers_amazon_ecr_fundamentals_md', 'fc_aws_exam_resources_containers_amazon_ecr_fundamentals_md', '**Amazon Ecr Fundamentals**

summary:: Amazon ECR is the secure vault for your container images, enabling fast, scalable, and policy-driven image management across ECS and EKS. It supports lifecycle automation, encryption, and access control, making it the backbone of secure container delivery. Think of it as the pantry for your container kitchen—organized, protected, and always ready to serve. Are your container images versioned, replicated, and governed?', 'summary:: Amazon ECR is the secure vault for your container images, enabling fast, scalable, and policy-driven image management across ECS and EKS. It supports lifecycle automation, encryption, and access control, making it the backbone of secure container delivery. Think of it as the pantry for your container kitchen—organized, protected, and always ready to serve. Are your container images versioned, replicated, and governed?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.845323', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('7c6866c2-47ec-405c-9913-9178dc2a4737', 'fc_resources_containers_eks_operations_fargate_profiles_md', 'fc_resources_containers_eks_operations_fargate_profiles_md', '**Fargate profiles**

What if you could run Kubernetes pods without thinking about servers at all? That''s the promise of Fargate on EKS. A Fargate Profile is a simple yet powerful tool that acts as a set of rules, telling your EKS cluster, "Any pod that looks like *this* should run on serverless compute." It''s the bridge that connects the rich ecosystem of Kubernetes with the operational simplicity of a serverless world.', '**Best Practices:**
• Create specific Fargate Profiles for specific environments or teams (e.g., one for `dev`, one for `prod`) to provide better isolation and cost tracking.
• When running on Fargate, prefer to use Amazon EFS for persistent storage. The EFS CSI driver works seamlessly with Fargate and provides the `ReadWriteMany` access mode needed for multi-pod deployments.

**Key Insight:**
Fargate Profiles provide a powerful, declarative way to mix and match serverless and EC2-based compute within a single EKS cluster.

**Use Case:**
A company has an EKS cluster with EC2-based worker nodes. They want to onboard a new development team that needs to run a set of stateless microservices. The company wants to provide this team with a completely hands-off, serverless experience to minimize their operational responsibilities and ensure strong isolation. The goal is to have pods from this team run on Fargate, while all other pods continue to run on the existing EC2 nodes.

**Results:**
The company successfully onboarded the new team, providing them with a zero-overhead, serverless Kubernetes experience. This improved the team''s agility and reduced the operational burden on the central platform team.

**AWS Services:**
- "Fargate Profile - An EKS resource that specifies which pods should run on Fargate. It uses selectors for namespaces and labels to determine its scope."
• "Pod Execution Role - An IAM role that the EKS Fargate infrastructure assumes to perform actions on your behalf, like pulling images from ECR."
• "Serverless Compute - An execution model where the cloud provider is responsible for managing the underlying servers, and you are only concerned with your application code and configuration."
• "IAM Roles for Service Accounts (IRSA) - While the Pod Execution Role is for the Fargate infrastructure, IRSA is for the application *inside* the pod. It allows you to map an IAM role to a Kubernetes service account, so your application code can securely access other ', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.970506', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('de1900a2-abd0-4b41-a5d5-1e94ccc98ebc', 'fc_resources_containers_eks_operations_eks_addons_upgrades_md', 'fc_resources_containers_eks_operations_eks_addons_upgrades_md', '**EKS addons & upgrades**

"A Kubernetes cluster is a living system, constantly evolving. Upgrading it can feel like performing open-heart surgery on a running athlete. EKS simplifies this dramatically by separating the process into two distinct parts: the control plane and the data plane. AWS manages the complex control plane upgrade, while providing you with the tools and best practices to gracefully upgrade your add-ons and worker nodes, turning a once-dreaded task into a routine, low-risk procedure."', '**Best Practices:**
• Always perform upgrades in a staging or test environment that mirrors production before attempting to upgrade your production cluster.
• Pin the versions of your EKS add-ons and other components. Avoid using `latest` tags, as this can lead to unexpected and untested automatic updates. Update versions deliberately as part of the upgrade process.

**Key Insight:**
A successful Kubernetes upgrade is a non-event. It is the result of careful planning, staged execution, and robust automation.

**Use Case:**
A platform team manages a production EKS cluster running version 1.25. A new version, 1.26, has been released, and the team needs to upgrade the cluster to stay within the support window and take advantage of new features. They also need to update the core add-ons like the VPC CNI and CoreDNS. The goal is to perform the upgrade with zero downtime for the applications running on the cluster.

**Results:**
The team successfully upgraded their production EKS cluster to a new minor version in the middle of the business day with no impact on users. The process is now documented and repeatable for future upgrades.

**AWS Services:**
- "EKS Control Plane Upgrade - The AWS-managed, in-place upgrade process for the Kubernetes API server and other control plane components."
• "EKS Add-ons - A feature to install and manage the lifecycle of operational software (like VPC CNI, CoreDNS) for your EKS cluster."
• "Managed Node Group Upgrade - The automated rolling replacement of worker nodes in a managed node group to a new AMI or Kubernetes version."
• "Cordon and Drain - The graceful process of marking a node as unschedulable (`cordon`) and then safely evicting all the pods running on it (`drain`) so it can be terminated."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.916168', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e0bc083c-7c7c-42e9-bd9f-be7c610de8a2', 'fc_resources_containers_eks_operations_eks_architecture_md', 'fc_resources_containers_eks_operations_eks_architecture_md', '**EKS architecture**

''Amazon EKS offers the best of both worlds: the power of industry-standard Kubernetes and the reliability of a managed AWS service. Think of it as a joint venture. AWS manages the complex, mission-critical "control plane"—the brain of your cluster—making it highly available and resilient across multiple Availability Zones. You, in turn, manage the "data plane"—the worker nodes where your applications actually run. This shared responsibility model gives you the power of Kubernetes without the operational headache of running it.''', '**Best Practices:**
• Separate your infrastructure provisioning (the EKS cluster and nodes) from your workload deployment (your applications). Use a different Git repository and pipeline for each to reflect the different lifecycles.
• Model your access control using the principle of least privilege. Grant permissions at the namespace level where possible and avoid giving developers broad cluster-wide access.

**Key Insight:**
"The core value of EKS is the shared responsibility model: AWS manages the undifferentiated heavy lifting of the control plane, so you can focus on your applications."

**Use Case:**
A platform engineering team is tasked with building a centralized, multi-tenant container platform to serve dozens of internal development teams. The platform must be secure, scalable, and conform to the open standards of the Cloud Native Computing Foundation (CNCF) to avoid vendor lock-in. The goal is to have a production-ready Kubernetes cluster in one month.

**Results:**
The platform team delivered a secure, scalable, and production-ready Kubernetes platform in under a month. Development teams can now self-serve and deploy their containerized applications with agility.

**AWS Services:**
- "EKS Control Plane - The AWS-managed brain of the cluster. It includes the Kubernetes API server, scheduler, controller manager, and `etcd` database, all running in a highly available, multi-AZ configuration."
• "EKS Data Plane - The worker nodes where your application containers (pods) run. This can consist of EC2 instances you manage (in Self-Managed Node Groups or Managed Node Groups) or serverless compute through AWS Fargate."
• "Managed Node Groups - An automated way to provision and manage worker nodes for an EKS cluster. It handles node updates, draining, and termination gracefully."
• "aws-auth ConfigMap - A core Kubernetes `ConfigMap` used by EKS to map AWS IAM principals (users and roles) to Kubernetes RBAC users and groups."
• "RBAC (Role-Based Access Control) - Th', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.926581', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('31d71cab-43b0-4cfd-8bb7-bd1614837a69', 'fc_resources_containers_eks_operations_eks_autoscaling_md', 'fc_resources_containers_eks_operations_eks_autoscaling_md', '**EKS autoscaling**

In the cloud, elasticity is king. Kubernetes autoscaling is a dynamic symphony with two main instruments. The Horizontal Pod Autoscaler (HPA) is like a responsive manager, adding or removing team members (pods) based on the current workload. The Cluster Autoscaler is the facility manager, adding or removing entire office floors (nodes) to accommodate the teams. Mastering this duo allows your application to gracefully handle fluctuating demand while optimizing for cost.', '**Best Practices:**
• Always create a `PodDisruptionBudget` for your critical applications. This ensures that a certain number of replicas are always running, even when the Cluster Autoscaler is draining a node, preventing an outage.
• Fine-tune the Cluster Autoscaler''s configuration to use different Auto Scaling Groups with different instance types (e.g., some with GPUs, some memory-optimized) to efficiently schedule diverse workloads.

**Key Insight:**
Pod scaling (HPA) and node scaling (Cluster Autoscaler) are two separate but complementary control loops that work together to achieve true cluster elasticity.

**Use Case:**
An e-commerce site running on EKS experiences huge traffic spikes during flash sales. During these sales, the application slows down, and users get errors because the existing pods and nodes are overwhelmed. After the sale, the cluster is over-provisioned and expensive. The goal is to automatically scale the application pods and the underlying worker nodes in response to traffic, without manual intervention.

**Results:**
The e-commerce site now handles flash sales gracefully, maintaining a smooth user experience. The company only pays for the extra capacity when it''s needed, significantly reducing their AWS bill.

**AWS Services:**
- "Horizontal Pod Autoscaler (HPA) - A Kubernetes controller that automatically scales the number of pods in a replication controller, deployment, or stateful set based on observed CPU utilization or other select metrics."
• "Cluster Autoscaler - A Kubernetes tool that automatically adjusts the size of the Kubernetes cluster when one of the following conditions is true: there are pods that failed to run in the cluster due to insufficient resources, or there are nodes in the cluster that have been underutilized for an extended period of time."
• "Metrics Server - A cluster-wide aggregator of resource usage data; a prerequisite for HPA."
• "Pod Disruption Budget (PDB) - A Kubernetes resource that limits the number of ', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.936564', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('75fc388b-4a87-4a8c-afbe-640dbfa7fdb6', 'fc_resources_containers_eks_operations_eks_networking_md', 'fc_resources_containers_eks_operations_eks_networking_md', '**EKS networking**

Kubernetes networking can seem like a tangled web of virtual IPs, ports, and proxies. But in EKS, it''s deeply and elegantly integrated with the AWS VPC, the networking fabric you already know. Imagine every pod getting its own real IP address, just like an EC2 instance, allowing it to be a first-class citizen in your network. This simplifies everything from security to service discovery, making your container network transparent and highly performant.', '**Best Practices:**
• Dedicate specific, non-overlapping CIDR blocks in your VPC for your EKS cluster to avoid IP exhaustion and simplify firewall rules.
• Use `NetworkPolicy` to establish a "deny-by-default" security posture for your cluster, where you explicitly whitelist the traffic flows that are allowed between your services.

**Key Insight:**
EKS networking is not a black box; it''s a powerful abstraction layer on top of the AWS VPC constructs you already use.

**Use Case:**
A networking team needs to design a secure and scalable networking model for a new EKS cluster. They need to expose some services to the internet, allow other services to communicate internally, and enforce strict security rules to isolate workloads from each other. The goal is to create a networking design that is both secure and easy for developers to use.

**Results:**
The team designed a secure, performant, and easy-to-understand networking model for their EKS cluster, enabling developers to safely expose and connect their services with self-service Kubernetes APIs.

**AWS Services:**
- "AWS VPC CNI Plugin - The networking plugin for Kubernetes that enables pods to receive a native IP address from the VPC."
• "Service (ClusterIP, NodePort, LoadBalancer) - A Kubernetes resource that provides a stable endpoint (IP and DNS name) for a set of pods. `ClusterIP` is for internal traffic, while `LoadBalancer` provisions a cloud load balancer for external traffic."
• "Ingress - A Kubernetes resource that manages external access to services in a cluster, typically HTTP/S. It can provide load balancing, SSL termination, and name-based virtual hosting."
• "AWS Load Balancer Controller - A controller that satisfies Kubernetes `Ingress` resources by provisioning Application Load Balancers (ALBs) or Network Load Balancers (NLBs)."
• "NetworkPolicy - A Kubernetes resource that specifies how groups of pods are allowed to communicate with each other and with other network endpoints."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.947895', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('f4c3be7d-8bc3-4a02-9404-014ec7c08a04', 'fc_aws_exam_resources_serverless_api_gateway_design_md', 'fc_aws_exam_resources_serverless_api_gateway_design_md', '**API Gateway design**

"API Gateway acts as the front door to serverless applications, providing throttling, caching, and security. Imagine it as the security guard and traffic controller at a busy building entrance. Reflect: are your APIs designed with robust controls, or are they exposed without proper safeguards?"', '**Best Practices:**
• Enforce throttling and caching for resilience.
• Apply layered security with IAM, Cognito, and authorizers.
• Monitor APIs with detailed metrics and logs.

**Key Insight:**
- API Gateway provides throttling, caching, and security as first-class features.
  - Security controls must be layered for robust protection.
  - Monitoring ensures transparency and audit readiness.

**Use Case:**
A fintech startup needs to expose APIs for mobile clients while ensuring security, scalability, and monitoring. How can API Gateway design balance performance and protection?

**Results:**
- Secure, scalable, and observable APIs.
  - Improved client experience with caching and throttling.
  - Audit-ready operations with detailed logs.

**AWS Services:**
- "Throttling - Rate limits to protect backends."
• "Caching - Response caching for performance."
• "IAM - Identity-based access control."
• "Cognito - Identity federation for mobile/web clients."
• "Lambda authorizer - Custom authentication logic."
• "Resource policy - Fine-grained access control."
• "CloudWatch metrics/logs - Observability for APIs."
• "Stages - Multiple environments for deployment."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:21.992677', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0d7e2b7b-5726-40d6-932c-f42aa784cb17', 'fc_resources_serverless_aws_apis_api_gateway_deployment_model_md', 'fc_resources_serverless_aws_apis_api_gateway_deployment_model_md', '**API Gateway Deployment Model**

summary:: API Gateway deployment models define how APIs evolve across environments—dev, staging, and production—while maintaining control, traceability, and rollback. Like a train switching tracks, each stage routes traffic with precision. Are your APIs versioned, staged, and ready for controlled rollout?', 'summary:: API Gateway deployment models define how APIs evolve across environments—dev, staging, and production—while maintaining control, traceability, and rollback. Like a train switching tracks, each stage routes traffic with precision. Are your APIs versioned, staged, and ready for controlled rollout?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.01351', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('64a58dde-eb51-429c-9b31-ac8c54ac76ab', 'fc_resources_serverless_aws_apis_api_gateway_fundamentals_md', 'fc_resources_serverless_aws_apis_api_gateway_fundamentals_md', '**Api Gateway Fundamentals**

summary:: API Gateway is the front door to your cloud applications—managing traffic, security, and scalability. It transforms how services are exposed, authenticated, and throttled. Like a concierge at a secure building, it decides who gets in, how fast, and with what permissions. Are your APIs protected, optimized, and ready to scale?', 'summary:: API Gateway is the front door to your cloud applications—managing traffic, security, and scalability. It transforms how services are exposed, authenticated, and throttled. Like a concierge at a secure building, it decides who gets in, how fast, and with what permissions. Are your APIs protected, optimized, and ready to scale?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.02492', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d02c85b3-cdad-43db-9762-40c529e95709', 'fc_resources_serverless_aws_apis_api_gateway_observability_md', 'fc_resources_serverless_aws_apis_api_gateway_observability_md', '**API Gateway Observability**

summary:: API Gateway observability is the radar system of your cloud perimeter—tracking every request, error, and latency spike. Without it, you''re flying blind. With it, you can detect anomalies, debug faster, and enforce SLAs. Are your APIs emitting the right signals or hiding critical failures?', 'summary:: API Gateway observability is the radar system of your cloud perimeter—tracking every request, error, and latency spike. Without it, you''re flying blind. With it, you can detect anomalies, debug faster, and enforce SLAs. Are your APIs emitting the right signals or hiding critical failures?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.035385', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('866c2a9b-c21d-4e13-a879-f20093dbad9b', 'fc_resources_serverless_aws_apis_api_gateway_security_patterns_md', 'fc_resources_serverless_aws_apis_api_gateway_security_patterns_md', '**API Gateway Security Patterns**

summary:: API Gateway security patterns are the defensive architecture of cloud APIs—guarding against abuse, unauthorized access, and data leakage. Like a fortress with layered defenses, they combine authentication, throttling, and validation to protect backend services. Are your APIs exposed or fortified?', 'summary:: API Gateway security patterns are the defensive architecture of cloud APIs—guarding against abuse, unauthorized access, and data leakage. Like a fortress with layered defenses, they combine authentication, throttling, and validation to protect backend services. Are your APIs exposed or fortified?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.04579', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('34914939-5d5b-4efe-ac4c-9daf52d4eeb1', 'fc_aws_exam_resources_serverless_hybrid_integration_patterns_md', 'fc_aws_exam_resources_serverless_hybrid_integration_patterns_md', '**Hybrid integration patterns**

summary:: Hybrid integration patterns connect cloud-native serverless systems with legacy or on-premise environments. Think of it like a bridge between two cities: one modern and fast, the other older but still vital. Reflect: are your workflows designed to integrate seamlessly across environments, or do they rely on fragile, ad-hoc connections?', 'summary:: Hybrid integration patterns connect cloud-native serverless systems with legacy or on-premise environments. Think of it like a bridge between two cities: one modern and fast, the other older but still vital. Reflect: are your workflows designed to integrate seamlessly across environments, or do they rely on fragile, ad-hoc connections?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.154798', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('5d331ab2-e942-4371-b8bf-2260a5c93ab7', 'fc_aws_exam_resources_serverless_iam_and_access_security_md', 'fc_aws_exam_resources_serverless_iam_and_access_security_md', '**SQS integration patterns**

"SQS integration patterns ensure reliable, scalable message processing in serverless systems. Think of it like a post office: FIFO queues guarantee strict ordering, while standard queues handle massive throughput. Reflect: are your queues tuned for reliability and efficiency, or do they risk duplicates and bottlenecks?"', '**Best Practices:**
• Use FIFO for ordered, sensitive workloads.
• Tune visibility timeout beyond Lambda execution time.
• Implement idempotency in all consumers.

**Key Insight:**
- FIFO queues guarantee strict ordering and exactly-once processing.
  - Visibility timeout tuning prevents duplicates.
  - Idempotency ensures reliable retries.
  - DLQs capture failures for remediation.

**Use Case:**
An e-commerce platform must process orders reliably while handling millions of customer notifications. How can SQS integration patterns ensure both strict ordering and scalable throughput?

**Results:**
- Reliable, scalable message processing.
  - Reduced duplicates and improved resilience.
  - Durable error handling with DLQs.

**AWS Services:**
- "FIFO queue - Strict ordering and exactly-once processing."
• "Visibility timeout - Prevents duplicate processing."
• "Idempotency - Reliable retries without side effects."
• "DLQ - Durable error capture and redrive."
• "CloudWatch metrics - Monitor queue depth and errors."
• "Lambda poller concurrency - Scales with backoff behavior."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.16648', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('bf3f8f21-02c4-4296-8ead-44ffce13a0b0', 'fc_resources_serverless_aws_apis_api_gateway_types_md', 'fc_resources_serverless_aws_apis_api_gateway_types_md', '**API Gateway types**

Not all APIs are created equal. Amazon API Gateway isn''t just one service; it''s a toolkit for building the right "front door" for your application. Choosing the right API type—HTTP API, REST API, or WebSocket API—is a critical architectural decision. It''s the difference between a sleek, high-performance speedboat and a powerful cargo ship with all the bells and whistles. Knowing which one to choose, and when, is key to building cost-effective, scalable, and maintainable APIs.', '**Best Practices:**
• Prefer HTTP APIs for all new serverless workloads unless you have a specific, documented need for a feature only available in REST APIs.
• Use the built-in logging and tracing capabilities (integration with CloudWatch and X-Ray) to monitor and debug your APIs.

**Key Insight:**
The choice of API Gateway type is a foundational architectural decision with long-term implications for cost, performance, and features.

**Use Case:**
A company is building a new set of microservices. One service needs to be a simple, high-performance proxy that passes requests directly to a Lambda function. Another service requires complex features like request validation, custom authorizers, and direct integration with other AWS services. A third service needs to support real-time, bidirectional communication for a live chat application. The goal is to choose the right API Gateway type for each use case.

**Results:**
The company successfully launched three distinct microservices, each with a cost-effective and feature-appropriate API front door. The architecture is optimized for each specific use case.

**AWS Services:**
- "HTTP API - A lightweight, low-latency, and cost-effective API type ideal for proxying requests to Lambda or HTTP backends and for building modern, OIDC/JWT-secured APIs."
• "REST API - A powerful, feature-rich API type that supports advanced functionality like request validation, transformation, custom authorizers, and direct service integrations."
• "WebSocket API - A stateful API type that enables real-time, bidirectional communication between clients and a backend, ideal for chat applications, live dashboards, and streaming data."
• "Lambda Authorizer - A Lambda function that you provide to control access to your API. It can implement custom authorization logic (e.g., checking a token against a database) and is supported by both REST and HTTP APIs."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.056437', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('069d0f04-70bc-45e9-ae0e-7d75c33ce93f', 'fc_resources_serverless_aws_apis_websocket_api_design_md', 'fc_resources_serverless_aws_apis_websocket_api_design_md', '**WebSocket API Design**

summary:: WebSocket APIs enable persistent, bidirectional communication between clients and backend services—ideal for chat, dashboards, and IoT. Unlike REST, which speaks in requests and responses, WebSockets hold a conversation. Are your APIs ready to listen as well as speak?', 'summary:: WebSocket APIs enable persistent, bidirectional communication between clients and backend services—ideal for chat, dashboards, and IoT. Unlike REST, which speaks in requests and responses, WebSockets hold a conversation. Are your APIs ready to listen as well as speak?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.067528', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('9a198ecb-2986-40ed-ac56-7a04fd4525e3', 'fc_aws_exam_resources_serverless_client_update_patterns_md', 'fc_aws_exam_resources_serverless_client_update_patterns_md', '**Client update patterns**

"Client update patterns define how systems communicate progress or results back to users. Imagine waiting for a package: you can check the tracking site (polling), receive a text when it ships (webhook), or watch its location live (WebSocket). Reflect: are your applications designed to keep clients informed in the most efficient way?"', '**Best Practices:**
• Use polling only for simple, low-frequency updates.
• Implement webhooks for efficient push notifications.
• Deploy WebSockets for real-time, interactive applications.

**Key Insight:**
- Polling is simple but inefficient for frequent updates.
  - Webhooks provide efficient push notifications.
  - WebSockets enable real-time, bidirectional communication.

**Use Case:**
A healthcare app needs to notify patients when lab results are ready, but results can take minutes to hours. How can the app keep patients updated without wasting resources or leaving them uninformed?

**Results:**
- Improved client communication and user experience.
  - Reduced backend load and cost.
  - Real-time visibility for latency-sensitive workloads.

**AWS Services:**
- "Polling - Clients request status periodically."
• "Webhook - Server pushes updates via SNS/API Gateway."
• "WebSocket API - Persistent bidirectional communication."
• "Trust model - Determines which pattern suits internal vs external clients."
• "Latency sensitivity - Guides choice of update mechanism."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.078512', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4e57ed26-35b7-491c-96c4-de60111b5775', 'fc_aws_exam_resources_serverless_configuration_management_md', 'fc_aws_exam_resources_serverless_configuration_management_md', '**Configuration management**

"Configuration management secures secrets and application settings across serverless systems. Think of it like a vault: you wouldn’t leave keys lying around, so why hardcode secrets in code? Reflect: are your workloads managing secrets securely, or are they exposed in environment variables without encryption?"', '**Best Practices:**
• Never hardcode secrets in code.
• Use KMS-encrypted environment variables.
• Centralize configs in managed stores.

**Key Insight:**
- Hardcoding secrets is a critical security risk.
  - Centralized stores simplify management and compliance.
  - Caching reduces latency without compromising security.

**Use Case:**
A healthcare app must store API keys and patient-related configurations securely. How can configuration management ensure both security and performance?

**Results:**
- Secure, compliant configuration management.
  - Reduced latency with cached configs.
  - Simplified audits and governance.

**AWS Services:**
- "Environment variables - Per-function configs with KMS encryption."
• "Parameter Store - Centralized, managed configuration storage."
• "Secrets Manager - Secure, auditable secret storage."
• "AppConfig - Managed configuration deployment."
• "IAM least privilege - Restricts access to only necessary configs."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.088421', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('3bd7ccda-5da0-4640-9ada-2dd0f733aee0', 'fc_aws_exam_resources_serverless_cost_optimization_levers_md', 'fc_aws_exam_resources_serverless_cost_optimization_levers_md', '**Cost optimization levers**

summary:: Cost optimization levers in serverless systems are the dials that balance efficiency and expense. Imagine adjusting the thermostat in a smart home: small changes can save energy without sacrificing comfort. Reflect: are your workloads tuned to minimize waste, or are hidden costs silently draining your budget?', 'summary:: Cost optimization levers in serverless systems are the dials that balance efficiency and expense. Imagine adjusting the thermostat in a smart home: small changes can save energy without sacrificing comfort. Reflect: are your workloads tuned to minimize waste, or are hidden costs silently draining your budget?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.099521', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('489ab671-a104-4097-8bb2-c1a266f02ea2', 'fc_aws_exam_resources_serverless_database_choices_cqrs_md', 'fc_aws_exam_resources_serverless_database_choices_cqrs_md', '**Database choices CQRS**

summary:: Database choices in CQRS (Command Query Responsibility Segregation) separate write models from read models. Think of it like a restaurant: the kitchen (write model) prepares meals, while the waitstaff (read model) serves them quickly. Reflect: are your databases optimized for both fast writes and efficient reads, or are they overloaded trying to do both?', 'summary:: Database choices in CQRS (Command Query Responsibility Segregation) separate write models from read models. Think of it like a restaurant: the kitchen (write model) prepares meals, while the waitstaff (read model) serves them quickly. Reflect: are your databases optimized for both fast writes and efficient reads, or are they overloaded trying to do both?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.110024', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('9312b384-5cd0-4de5-befe-f68e85af8e9c', 'fc_aws_exam_resources_serverless_iam_permissions_model_serverless_md', 'fc_aws_exam_resources_serverless_iam_permissions_model_serverless_md', '**IAM permissions mode Serverlessl**

summary:: The IAM permissions model in AWS Lambda separates **who can invoke** a function from **what the function can do**. This duality ensures layered security and minimizes risk. Think of it like a theater: the ticket grants you entry (resource policy), but backstage access requires a special badge (execution role). Reflect: are your current permissions designed with least privilege in mind?', 'summary:: The IAM permissions model in AWS Lambda separates **who can invoke** a function from **what the function can do**. This duality ensures layered security and minimizes risk. Think of it like a theater: the ticket grants you entry (resource policy), but backstage access requires a special badge (execution role). Reflect: are your current permissions designed with least privilege in mind?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.178007', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6f66be28-c5d5-447c-a4bc-50e85613b11c', 'fc_resources_serverless_iac_tooling_sam_framework_md', 'fc_resources_serverless_iac_tooling_sam_framework_md', '**SAM framework**

Infrastructure as Code can feel complex, but it doesn''t have to be. The AWS Serverless Application Model (SAM) is your friendly guide to the world of serverless IaC. It''s a simple, open-source framework that transforms a few lines of YAML into a complete, production-ready serverless application. SAM handles the heavy lifting of defining resources and wiring up permissions, so you can focus on writing code and delivering features faster.', '**Best Practices:**
• Use `sam build --use-container` to ensure your build environment is as close as possible to the actual Lambda execution environment.
• Leverage SAM connectors to manage permissions between resources. For example, to grant a Lambda function read access to a DynamoDB table, you can define a simple connector in your template, and SAM will write the correct IAM policy for you.

**Key Insight:**
Abstractions like SAM are powerful because they reduce cognitive load, allowing developers to work at a higher level of intent.

**Use Case:**
A developer wants to build a simple serverless API that takes a name in a GET request and returns "Hello, {name}". They want to define the required resources (API Gateway, Lambda function) as code, test it locally, and deploy it to AWS. The goal is to go from an empty directory to a deployed API in under an hour, using best practices for IaC.

**Results:**
The developer successfully built, tested, and deployed a serverless API from scratch in minutes, all while following Infrastructure as Code best practices.

**AWS Services:**
- "template.yaml - The core file of a SAM application, where you define your serverless resources using CloudFormation and SAM syntax."
• "sam init - A SAM CLI command to initialize a new, production-ready serverless application from a template."
• "sam deploy - A SAM CLI command that packages and deploys your serverless application to the AWS cloud."
• "SAM Connectors - A feature that lets you define connections between serverless resources in your template, and SAM will automatically author the required IAM permissions."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.188253', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('33e670de-d29e-42d6-9a00-51e0ae9d6fa2', 'fc_aws_exam_resources_serverless_kinesis_services_md', 'fc_aws_exam_resources_serverless_kinesis_services_md', '**Kinesis services**

summary:: Kinesis services provide scalable, real-time data streaming for ingestion, transformation, and delivery. Think of them as highways for data: Streams are the lanes, Firehose is the delivery truck, and Analytics is the traffic control center. Reflect: is your data pipeline designed for continuous flow or stuck in batch mode?', 'summary:: Kinesis services provide scalable, real-time data streaming for ingestion, transformation, and delivery. Think of them as highways for data: Streams are the lanes, Firehose is the delivery truck, and Analytics is the traffic control center. Reflect: is your data pipeline designed for continuous flow or stuck in batch mode?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.199708', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('fc77851d-0cbd-42e0-b8ba-9411ba48dc56', 'fc_aws_exam_resources_serverless_lambda_coding_practices_md', 'fc_aws_exam_resources_serverless_lambda_coding_practices_md', '**Lambda coding practices**

summary:: Lambda coding practices emphasize modularity, statelessness, and separation of business logic from handlers. This ensures portability, maintainability, and performance. Think of it like building Lego blocks: each function is a piece with a single responsibility, easily tested and reused. Reflect: are your current functions designed as independent, stateless modules or do they carry hidden dependencies?', 'summary:: Lambda coding practices emphasize modularity, statelessness, and separation of business logic from handlers. This ensures portability, maintainability, and performance. Think of it like building Lego blocks: each function is a piece with a single responsibility, easily tested and reused. Reflect: are your current functions designed as independent, stateless modules or do they carry hidden dependencies?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.211532', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('64f56c7b-8969-4587-ac75-a9d5c0070b5f', 'fc_aws_exam_resources_serverless_lambda_vs_fargate_md', 'fc_aws_exam_resources_serverless_lambda_vs_fargate_md', '**Lambda vs Fargate**

summary:: Lambda and Fargate are complementary compute platforms. Lambda excels at short-lived, spiky, stateless functions, while Fargate is better for longer-running, predictable container workloads. Reflect: are your workloads matched to the right compute model, or are you forcing one tool to fit all?', 'summary:: Lambda and Fargate are complementary compute platforms. Lambda excels at short-lived, spiky, stateless functions, while Fargate is better for longer-running, predictable container workloads. Reflect: are your workloads matched to the right compute model, or are you forcing one tool to fit all?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.223163', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('66365dcd-760e-490f-bed7-bc97978814b6', 'fc_aws_exam_resources_serverless_sam_drive_cicd_md', 'fc_aws_exam_resources_serverless_sam_drive_cicd_md', '**SAM-driven CI/CD**

"SAM-driven CI/CD pipelines automate deployment of serverless applications using Infrastructure as Code. Think of it like a factory assembly line: each stage builds, tests, and delivers code with precision. Reflect: are your deployments automated end-to-end, or do manual steps still slow you down?"', '**Best Practices:**
• Define infrastructure with SAM templates.
• Test locally with SAM CLI.
• Automate rollouts with CodePipeline.

**Key Insight:**
- SAM templates ensure consistent infrastructure as code.
  - Local testing accelerates feedback loops.
  - Deployment preferences reduce rollout risk.

**Use Case:**
A retail company wants to deploy serverless APIs across multiple regions with minimal downtime. How can SAM-driven CI/CD pipelines ensure reliable, automated deployments?

**Results:**
- Reliable, automated serverless deployments.
  - Reduced downtime with safe rollout strategies.
  - Scalable pipelines across accounts and regions.

**AWS Services:**
- "SAM template - Defines infrastructure as code."
• "SAM CLI - Local testing for Lambda and API Gateway."
• "CodeCommit - Stores templates and code."
• "CodeBuild - Compiles and tests."
• "CodeDeploy - Manages rollouts."
• "CodePipeline - Orchestrates CI/CD stages."
• "Deployment preference - Canary, linear, or all-at-once strategies."
• "SAM Pipelines - Multi-account, multi-region bootstrap."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.288041', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('5d543c11-70a3-4775-95da-04fcc9fba43d', 'fc_aws_exam_resources_serverless_serverless_anti_patterns_md', 'fc_aws_exam_resources_serverless_serverless_anti_patterns_md', '**Serverless anti-patterns**

"Serverless anti-patterns are the traps that undermine scalability, cost efficiency, and resilience. Think of them as potholes on a highway: easy to overlook until they cause damage. Reflect: are your architectures free of hidden anti-patterns, or are they silently eroding performance and reliability?"', '**Best Practices:**
• Modularize Lambdas for clarity and scalability.
• Use async queues or Step Functions for orchestration.
• Enforce idempotency in all critical workflows.
• Deploy with versions and aliases, not `$LATEST`.

**Key Insight:**
- Monolithic Lambdas undermine scalability and maintainability.
  - Synchronous chaining amplifies latency and fragility.
  - Idempotency is essential for reliable retries.
  - Versioning prevents rollback failures.

**Use Case:**
A startup migrates to serverless but faces ballooning costs and unpredictable latency. How can identifying anti-patterns prevent these issues?

**Results:**
- Sustainable, scalable serverless adoption.
  - Reduced latency and error propagation.
  - Predictable, optimized costs.

**AWS Services:**
- "Monolithic Lambda - Large, multi-purpose functions."
• "Synchronous chaining - Direct Lambda-to-Lambda calls."
• "Idempotency - Prevents duplicate side effects."
• "Versioning and aliases - Safer deployments and rollbacks."
• "Cost monitoring - CloudWatch and Cost Explorer for visibility."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.330379', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('2bcbb868-06f4-4321-9189-e804d68da72e', 'fc_aws_exam_resources_serverless_serverless_core_concepts_md', 'fc_aws_exam_resources_serverless_serverless_core_concepts_md', '**Serverless core concepts**

summary:: Serverless core concepts emphasize infrastructure abstraction, event-driven execution, and tight AWS ecosystem integration. The principle guiding thought is simplicity: focus on business logic, not servers. Imagine renting a taxi instead of owning a car—you pay only when you ride, not for idle time. Reflect: how often do you spend time managing infrastructure instead of delivering value?', 'summary:: Serverless core concepts emphasize infrastructure abstraction, event-driven execution, and tight AWS ecosystem integration. The principle guiding thought is simplicity: focus on business logic, not servers. Imagine renting a taxi instead of owning a car—you pay only when you ride, not for idle time. Reflect: how often do you spend time managing infrastructure instead of delivering value?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.340323', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('b7f9fc09-6638-44ee-b9a8-a38615436999', 'fc_resources_serverless_serverless_patterns_automation_essentials_md', 'fc_resources_serverless_serverless_patterns_automation_essentials_md', '**Automation essentials**

Automation is the heartbeat of modern software delivery. It''s the invisible engine that takes your code from a commit, through a gauntlet of tests, and into production safely and reliably. For serverless, where you manage functions instead of servers, automation isn''t just a nice-to-have; it''s essential. It''s what enables you to deploy changes ten times a day with confidence, freeing you from manual, error-prone tasks and letting you focus on creating value.', '**Best Practices:**
• Use the `sam pipeline init` command to bootstrap a CI/CD pipeline for your serverless application with pre-configured best practices.
• Implement a manual approval step in your pipeline before deploying to production to ensure a human is in the loop for critical releases.

**Key Insight:**
A CI/CD pipeline is not just a tool; it''s a codified representation of your team''s best practices for software delivery.

**Use Case:**
A development team is building a new serverless application, but their deployment process is entirely manual. To deploy a change, a developer has to manually run tests, package the code, upload it to Lambda, and configure API Gateway. This process is slow, prone to human error, and creates a significant bottleneck for releasing new features. The goal is to create a fully automated CI/CD pipeline to deploy changes to production upon a merge to the main branch.

**Results:**
The team now deploys changes to production multiple times a day. Releases are fast, reliable, and boring (in a good way).

**AWS Services:**
- "AWS CodePipeline - A fully managed continuous delivery service that automates your release pipelines."
• "AWS CodeBuild - A fully managed continuous integration service that compiles source code, runs tests, and produces software packages."
• "buildspec.yml - A collection of build commands and related settings, in YAML format, that CodeBuild uses to run a build."
• "SAM CLI - The command-line interface for AWS SAM, which provides commands like `sam build`, `sam package`, and `sam deploy` to streamline serverless development."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.351395', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('cfd472f7-3ddb-4001-bb32-f3cc4969e1d3', 'fc_resources_serverless_serverless_patterns_environment_agility_md', 'fc_resources_serverless_serverless_patterns_environment_agility_md', '**Environment agility**

''What if every developer on your team could have their own production-like environment, for every feature they build? Serverless makes this a reality. Because you only pay for what you use, you can spin up and tear down entire application environments on-demand, cheaply and quickly. This is "environment agility": the power to create disposable, high-fidelity environments that accelerate development, eliminate "it works on my machine" issues, and enable true continuous integration.''', '**Best Practices:**
• Parameterize your IaC templates heavily to allow for easy configuration of unique environment names, resource sizes, and feature flags.
• Use resource tagging to track the cost and ownership of each ephemeral environment, attributing costs back to the feature or developer.

**Key Insight:**
Serverless pricing models make ephemeral, on-demand environments economically feasible for the first time.

**Use Case:**
A software development team is struggling with a shared, monolithic "dev" environment. Developers constantly overwrite each other''s changes, tests are flaky, and the environment is rarely in a state that mirrors production. This leads to long integration cycles and bugs that are only discovered late in the process. The goal is to enable each developer to work in an isolated, production-like environment for every new feature branch.

**Results:**
The development team eliminated their bottlenecked "dev" environment. Developers now merge features faster, with higher confidence, and fewer integration bugs.

**AWS Services:**
- "Infrastructure as Code (IaC) - The practice of managing and provisioning infrastructure through machine-readable definition files, rather than physical hardware configuration or interactive configuration tools."
• "AWS SAM (Serverless Application Model) - An open-source framework for building serverless applications that provides a simplified syntax for defining resources."
• "Ephemeral Environments - Temporary, on-demand environments that are created for a specific purpose (like testing a feature branch) and destroyed afterward."
• "Least-Privilege IAM - The security best practice of granting only the minimum permissions necessary for a user or service to perform its function."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.362206', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('5a9a09c1-62c2-4bbb-9a70-a1411a2c8b21', 'fc_resources_serverless_serverless_patterns_event_thinking_md', 'fc_resources_serverless_serverless_patterns_event_thinking_md', '**Event thinking**

Your systems are already event-driven; you just might not be seeing it. Every action—a user signing up, an order being placed, a sensor reading changing—is an event. Event thinking is about making these events first-class citizens in your architecture. Instead of asking for data, you react to it as it happens. This shift from a passive, state-based view to an active, event-based one unlocks immense scalability and real-time responsiveness.', '**Best Practices:**
• Publish events that represent meaningful facts about what happened in the past. Name them in the past tense (e.g., `OrderShipped`).
• Use a standardized event envelope (e.g., CloudEvents) to add metadata like a trace ID, source, and version to every event for better observability.

**Key Insight:**
Business processes are fundamentally event-driven. Modeling them as such in your software leads to a more natural and resilient architecture.

**Use Case:**
An e-commerce platform wants to improve its customer experience by sending real-time order status notifications (e.g., "Order Confirmed," "Order Shipped," "Order Delivered"). The current system relies on a nightly batch job that queries the orders database, which is slow and provides a poor user experience. The goal is to deliver notifications within seconds of a status change.

**Results:**
The e-commerce platform now delivers real-time notifications, significantly improving customer satisfaction. The new architecture allows the business to add new reactive features faster than ever before.

**AWS Services:**
- "Amazon EventBridge - A serverless event bus that makes it easy to connect applications together using data from your own apps, SaaS apps, and AWS services."
• "Event Storming - A collaborative workshop technique to discover and model domain events and business processes."
• "Publish-Subscribe Pattern - A messaging pattern where publishers categorize messages into topics, and subscribers receive only the messages they are interested in, without direct coupling."
• "Schema Registry - A central repository for event schemas that helps enforce contracts and ensure data quality between services."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.374683', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c571f067-5940-4c91-9f3e-99e28d6dd01a', 'fc_resources_serverless_serverless_patterns_lambda_billing_and_concurrency_md', 'fc_resources_serverless_serverless_patterns_lambda_billing_and_concurrency_md', '** "Lambda Billing and Concurrency" **

summary:: Lambda billing and concurrency are the invisible levers behind serverless performance and cost. Every millisecond and invocation counts—shaping your architecture’s scalability and budget. Like a toll booth on a highway, each request pays its way, and traffic flow must be managed. Are you measuring what matters or just watching the meter run?', 'summary:: Lambda billing and concurrency are the invisible levers behind serverless performance and cost. Every millisecond and invocation counts—shaping your architecture’s scalability and budget. Like a toll booth on a highway, each request pays its way, and traffic flow must be managed. Are you measuring what matters or just watching the meter run?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.387757', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ad87582b-d07f-4f3e-9f7c-8c8ac0109680', 'fc_resources_serverless_serverless_patterns_lambda_deployment_strategies_md', 'fc_resources_serverless_serverless_patterns_lambda_deployment_strategies_md', '** "Lambda Deployment Strategies" **

summary:: Lambda deployment strategies define how serverless code moves from development to production—safely, repeatably, and with minimal disruption. Whether you’re pushing a hotfix or rolling out a new feature, the right strategy ensures confidence and control. Think of it like launching a spacecraft: you need precision, rollback plans, and telemetry. Are your Lambda deployments safe to launch?', 'summary:: Lambda deployment strategies define how serverless code moves from development to production—safely, repeatably, and with minimal disruption. Whether you’re pushing a hotfix or rolling out a new feature, the right strategy ensures confidence and control. Think of it like launching a spacecraft: you need precision, rollback plans, and telemetry. Are your Lambda deployments safe to launch?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.402008', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('84fcdcf6-3204-439f-977c-298533f87ee4', 'fc_resources_serverless_serverless_patterns_lambda_execution_lifecycle_md', 'fc_resources_serverless_serverless_patterns_lambda_execution_lifecycle_md', '**Lambda execution lifecycle**

summary:: The Lambda execution lifecycle defines how functions start, run, and shut down. Cold starts require new environments, while warm starts reuse existing ones, impacting latency. Think of it like entering a hotel room: sometimes you get a freshly prepared room (cold start), other times you return to one already set up (warm start). Reflect: how does your workload handle unpredictable startup delays?', 'summary:: The Lambda execution lifecycle defines how functions start, run, and shut down. Cold starts require new environments, while warm starts reuse existing ones, impacting latency. Think of it like entering a hotel room: sometimes you get a freshly prepared room (cold start), other times you return to one already set up (warm start). Reflect: how does your workload handle unpredictable startup delays?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.41441', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('601a5079-9d53-43a3-a510-273031549515', 'fc_resources_serverless_serverless_patterns_lambda_programming_best_practices_md', 'fc_resources_serverless_serverless_patterns_lambda_programming_best_practices_md', '** "Lambda Programming Best Practices" **

summary:: Lambda programming best practices are the difference between brittle functions and resilient, scalable microservices. They guide how you write, structure, and configure your code to maximize performance, testability, and security. Like tuning an instrument before a concert, these practices ensure your functions hit the right notes under pressure. Are your Lambdas stateless, modular, and ready for scale?', 'summary:: Lambda programming best practices are the difference between brittle functions and resilient, scalable microservices. They guide how you write, structure, and configure your code to maximize performance, testability, and security. Like tuning an instrument before a concert, these practices ensure your functions hit the right notes under pressure. Are your Lambdas stateless, modular, and ready for scale?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.436242', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('f71a3269-355f-46e6-970c-2507402af54c', 'fc_resources_serverless_serverless_patterns_parallelization_md', 'fc_resources_serverless_serverless_patterns_parallelization_md', '**Parallelization**

Why wait when you can conquer? Parallelization is the strategy of breaking a massive task into hundreds or thousands of smaller pieces and executing them all at once. With serverless, you can spin up a temporary army of functions to process data at incredible speeds, paying only for the seconds you use. It transforms hours of waiting into minutes of execution, making large-scale data processing accessible to everyone.', '**Best Practices:**
• Choose a partition key that distributes the workload evenly across your parallel functions.
• Monitor your Lambda concurrency metrics and configure reserved concurrency to protect other critical functions in your account.

**Key Insight:**
Serverless turns the map-reduce pattern from a complex, framework-heavy task into a simple, scalable workflow.

**Use Case:**
A financial analytics company needs to process a 100 GB CSV file containing millions of stock trades every night. The process involves reading the file, performing complex calculations on each trade, and aggregating the results. The current single-server process takes over 8 hours, missing the deadline for the morning market report. The goal is to reduce the processing time to under 30 minutes.

**Results:**
The 8-hour data processing job was reduced to just 25 minutes, enabling the company to deliver its market report on time, every time.

**AWS Services:**
- "AWS Step Functions Distributed Map - A feature designed to orchestrate large-scale parallel workloads by iterating over datasets in S3 and launching thousands of concurrent child workflows."
• "S3 as a Shuffle Layer - Using Amazon S3 as the intermediate storage for inputs, outputs, and partial results in a distributed computing job."
• "Partitioning Strategy - The method used to split a large dataset into smaller chunks. The strategy (e.g., by size, by key range) can significantly impact performance."
• "Concurrency Controls - Mechanisms to limit the number of concurrent Lambda executions to avoid hitting account limits or overwhelming downstream systems."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.446861', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('cf72a371-305f-4ddf-83be-f6c9cbb20c80', 'fc_resources_serverless_serverless_patterns_serverless_essentials_md', 'fc_resources_serverless_serverless_patterns_serverless_essentials_md', '**Serverless essentials**

Serverless reframes application development around events, functions, and managed services, liberating you from server management and aligning costs directly with execution.', '**Best Practices:**
• Design handlers to be stateless and idempotent to ensure resilience and predictable behavior.
• Embrace loose coupling between components using asynchronous messaging patterns.

**Key Insight:**
- Serverless is not about "no servers," but "no server management."
  - The core principle is to build systems that react to events, enabling elastic scaling and a pay-for-value cost model.

**Use Case:**
An e-commerce platform needs to generate a thumbnail for every product image uploaded. How can this be done efficiently and cost-effectively without a dedicated, always-on image-processing server?

**Results:**
A highly scalable, resilient, and cost-effective image processing workflow. Zero operational overhead for managing servers. Faster time-to-market for new features.

**AWS Services:**
- "AWS Lambda - The core compute service for running event-triggered code."
• "Amazon S3 - Serves as a durable backend for storage and a source of events."
• "Amazon SQS / Amazon SNS - Messaging services used to decouple components and build resilient pipelines."
• "AWS Step Functions - An orchestrator for coordinating multi-step serverless workflows."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.456376', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('05abe4b2-1ec0-4155-a53d-1b891a41433c', 'fc_resources_serverless_serverless_patterns_serverless_vs_server_based_models_md', 'fc_resources_serverless_serverless_patterns_serverless_vs_server_based_models_md', '** "Serverless vs Server-Based Models" **

summary:: Serverless and server-based models represent two distinct philosophies in cloud architecture—one favors abstraction and agility, the other control and predictability. Choosing between them is like choosing between renting and owning: serverless offers flexibility and scale, while server-based offers customization and permanence. Are you architecting for speed or control?', 'summary:: Serverless and server-based models represent two distinct philosophies in cloud architecture—one favors abstraction and agility, the other control and predictability. Choosing between them is like choosing between renting and owning: serverless offers flexibility and scale, while server-based offers customization and permanence. Are you architecting for speed or control?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.466639', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0779fed4-db87-4ed1-bddf-c17511b8b098', 'fc_resources_databases_aws_databases_migration_db_object_conversion_md', 'fc_resources_databases_aws_databases_migration_db_object_conversion_md', '**DB object conversion**

DB object conversion with AWS SCT translates schema objects from source to target engines, flags incompatibilities, and provides alternatives for unsupported features.', '**Best Practices:**
• Use SCT to identify unsupported features early.
• Redesign critical objects for long-term performance.
• Document conversion decisions for governance.

**Key Insight:**
- Conversion is not one-to-one—design choices matter.
  - Unsupported features are opportunities to modernize.
  - Extension packs are bridges, not destinations.

**Use Case:**
A retail company is migrating from Oracle to Amazon Redshift.

**Results:**
- Success looks like a performant, maintainable target schema.
  - Failure looks like brittle emulations and technical debt.

**AWS Services:**
- "AWS SCT - Schema Conversion Tool."
• "Extension Packs - Emulate source DB features."
• "Amazon Redshift - Target for analytical workloads."
• "Aurora PostgreSQL - Target for transactional workloads."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.616291', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('b9e8b02e-4538-4485-aa69-4dde3fbb4433', 'fc_resources_serverless_serverless_patterns_service_composition_md', 'fc_resources_serverless_serverless_patterns_service_composition_md', '**Service composition**

Stop building what you can borrow. Service composition is the art of assembling powerful applications by connecting pre-built, managed services like Lego blocks. Instead of managing databases, message queues, and workflows, you "glue" them together with minimal code, letting you build faster and focus on what makes your application unique. It''s about standing on the shoulders of giants to reach new heights.', '**Best Practices:**
• Use Step Functions for orchestration (the "what") and Lambda for choreography (the "how").
• Apply the "strangler fig" pattern to gradually migrate parts of a monolithic application to a service-composed, serverless architecture.

**Key Insight:**
Managed services are not just tools; they are architectural patterns you can compose.

**Use Case:**
A fintech startup needs to build a loan application workflow. The process involves a user submitting an application, running a credit check, performing fraud analysis, and sending the application to a human reviewer. The entire process must be reliable, auditable, and easy to modify as business rules change. The goal is to implement this workflow in six weeks without a dedicated operations team.

**Results:**
A robust, auditable loan application workflow was built in six weeks by a small team, with near-zero operational burden.

**AWS Services:**
- "AWS Step Functions - A serverless orchestrator that lets you define workflows as state machines."
• ''AWS Lambda - Provides the serverless compute (the "glue") to execute business logic within the workflow.''
• "Hexagonal Architecture - An architectural pattern to keep business logic pure and isolated from infrastructure concerns, making functions portable."
• "Twelve-Factor App - A set of principles for building robust and scalable applications, highly applicable to serverless composition."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.477163', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('9d422cc9-8b2f-44d9-84b8-b1546d79fd6b', 'fc_aws_exam_resources_serverless_step_functions_orchestration_md', 'fc_aws_exam_resources_serverless_step_functions_orchestration_md', '**Step Functions orchestration**

summary:: Step Functions orchestration moves state and coordination out of code into managed workflows. Imagine a conductor leading an orchestra: each instrument (service) plays its part at the right time, with retries and error handling built in. Reflect: are your workflows orchestrated with clarity, or tangled in custom code?', 'summary:: Step Functions orchestration moves state and coordination out of code into managed workflows. Imagine a conductor leading an orchestra: each instrument (service) plays its part at the right time, with retries and error handling built in. Reflect: are your workflows orchestrated with clarity, or tangled in custom code?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.487692', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('2de29d2c-617b-493a-9ebe-98c535db7145', 'fc_aws_exam_resources_serverless_versioning_and_aliases_md', 'fc_aws_exam_resources_serverless_versioning_and_aliases_md', '**Versioning and aliases**

summary:: Versioning and aliases in Lambda enable controlled rollouts and safe deployments. Think of it like traffic lights at an intersection: versions are the lanes, aliases are the signals directing flow. Reflect: do your deployments allow gradual traffic shifting or do they expose all users to risk at once?', 'summary:: Versioning and aliases in Lambda enable controlled rollouts and safe deployments. Think of it like traffic lights at an intersection: versions are the lanes, aliases are the signals directing flow. Reflect: do your deployments allow gradual traffic shifting or do they expose all users to risk at once?', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.499203', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e483ed12-f75a-4b89-8b9c-4251d3fb6497', 'fc_aws_exam_resources_serverless_websocket_apis_md', 'fc_aws_exam_resources_serverless_websocket_apis_md', '**WebSocket APIs**

"WebSocket APIs enable real-time, bidirectional communication between clients and servers. Imagine a walkie-talkie: both sides can talk and listen instantly. Reflect: are your applications designed for real-time collaboration, or do they rely on delayed, one-way communication?"', '**Best Practices:**
• Define lifecycle routes for predictable communication.
• Use @connections API for targeted updates.
• Monitor metrics to optimize cost and scalability.

**Key Insight:**
- WebSocket APIs enable real-time, bidirectional communication.
  - Routes manage connection lifecycle and backend integration.
  - "@connections API supports targeted updates."

**Use Case:**
A trading platform needs to update dashboards instantly as market prices change. How can WebSocket APIs deliver real-time updates to thousands of connected clients?

**Results:**
- Real-time dashboards and collaboration features.
  - Scalable, bidirectional communication.
  - Improved user experience with instant updates.

**AWS Services:**
- "WebSocket route - `$connect`, `$disconnect`, `$default`, and custom routes."
• "Lambda integration - Serverless backend logic for routes."
• "@connections API - Push messages to clients."
• "CloudWatch metrics - Monitor connections, messages, and costs."
• "Pricing model - Based on messages and connection minutes."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.512373', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6b73f3a8-3516-487c-b3c5-06d9459fb792', 'fc_resources_databases_aws_databases_architecture_pattern_aurora_log_insights_md', 'fc_resources_databases_aws_databases_architecture_pattern_aurora_log_insights_md', '**Aurora log insights**

Aurora log insights provide observability by capturing logs, exporting them to monitoring tools, and enabling analytics for performance, auditing, and diagnostics.', '**Best Practices:**
• Export logs to multiple destinations for flexibility.
• Use lifecycle policies to manage storage costs.
• Build dashboards for proactive monitoring.

**Key Insight:**
- Observability is essential for performance tuning and compliance.
  - Combining CloudWatch, S3, and Athena provides both real-time and historical insights.
  - Visualization empowers teams to act on data, not just collect it.

**Use Case:**
A SaaS provider needs to monitor Aurora performance and detect anomalies in query execution.

**Results:**
- Success looks like proactive detection of issues and optimized performance.
  - Failure looks like blind troubleshooting and compliance risks.

**AWS Services:**
- "Amazon Aurora - Managed relational database."
• "Amazon CloudWatch - Centralized log collection."
• "Amazon OpenSearch - Log search and anomaly detection."
• "Amazon S3 - Long-term log storage."
• "Amazon Athena - Query logs with SQL."
• "Amazon QuickSight - Visualization and dashboards."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.525009', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d2deb754-f864-44f3-b1f0-9bac87192015', 'fc_resources_databases_aws_databases_architecture_pattern_iot_data_lake_md', 'fc_resources_databases_aws_databases_architecture_pattern_iot_data_lake_md', '**IoT data lake**

An IoT data lake architecture combines real-time processing with batch analytics, balancing operational responsiveness and long-term insights.', '**Best Practices:**
• Separate hot and cold data paths.
• Use S3 as the central data lake.
• Monitor pipelines with CloudWatch.

**Key Insight:**
- IoT workloads require both hot (real-time) and cold (historical) data strategies.
  - Data lakes unify raw and processed data for flexible analytics.
  - Event-driven design ensures scalability and resilience.

**Use Case:**
A smart factory needs to monitor equipment in real time while also analyzing historical performance trends.

**Results:**
- Success looks like real-time monitoring with historical trend analysis.
  - Failure looks like blind spots in operations or missed long-term insights.

**AWS Services:**
- "Amazon SQS - Queue for IoT events."
• "Amazon SNS - Notification and fan-out."
• "AWS Lambda - Real-time processing."
• "Amazon DynamoDB - Hot data store."
• "Amazon EMR - Batch processing and transformations."
• "Amazon S3 - Data lake storage."
• "Amazon Athena - Query engine for S3."
• "Amazon QuickSight - Visualization and BI."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.536961', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('a3698ef6-3a88-4f29-9541-40473c1ffc37', 'fc_resources_databases_aws_databases_architecture_pattern_mobile_backend_dynamodb_md', 'fc_resources_databases_aws_databases_architecture_pattern_mobile_backend_dynamodb_md', '**Mobile backend DynamoDB**

A mobile backend powered by DynamoDB with serverless integrations provides scalable, event-driven architecture for real-time apps.', '**Best Practices:**
• Use DynamoDB for low-latency persistence.
• Secure APIs with IAM and throttling.
• Use SNS for scalable notifications.

**Key Insight:**
- Serverless backends reduce operational overhead and scale automatically.
  - DynamoDB provides predictable, low-latency performance for mobile workloads.
  - Fine-grained IAM ensures secure, multi-tenant environments.

**Use Case:**
A social networking app needs to support real-time notifications, user profile updates, and low-latency persistence.

**Results:**
- Success looks like responsive apps with seamless scaling.
  - Failure looks like slow responses, outages, or insecure data.

**AWS Services:**
- "Amazon API Gateway - Managed API endpoints."
• "AWS Lambda - Event-driven compute."
• "Amazon SNS - Push notifications."
• "Amazon DynamoDB - Low-latency persistence."
• "AWS IAM - Fine-grained access control."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.548779', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ab31f510-661a-4aff-96e4-ae63a14569be', 'fc_resources_databases_aws_databases_architecture_pattern_public_data_ingestion_md', 'fc_resources_databases_aws_databases_architecture_pattern_public_data_ingestion_md', '**Public data ingestion**

Public data ingestion pipelines in AWS use streaming, transformation, and staging layers to ensure reliable, governed, and analytics-ready data flows.', '**Best Practices:**
• Always separate raw and curated data zones.
• Use Lambda for lightweight, scalable transformations.
• Govern ingestion pipelines with monitoring and logging.

**Key Insight:**
- Staging raw data in S3 ensures governance and auditability.
  - Lambda transformations decouple ingestion from processing.
  - DMS bridges raw ingestion with structured analytics.

**Use Case:**
A financial analytics firm needs to ingest public market data feeds and prepare them for real-time dashboards and historical analysis.

**Results:**
- Success looks like reliable, analytics-ready data pipelines.
  - Failure looks like corrupted data, unreliable dashboards, or compliance issues.

**AWS Services:**
- "Amazon Kinesis Data Firehose - Real-time ingestion."
• "AWS Lambda - Transformation and normalization."
• "Amazon S3 - Raw and curated data zones."
• "AWS DMS - Migration into Aurora."
• "Amazon Aurora - Analytics-ready relational store."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.560964', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('300f9aa8-66ba-49d6-811f-25d567855557', 'fc_resources_databases_aws_databases_architecture_pattern_rds_disaster_recovery_md', 'fc_resources_databases_aws_databases_architecture_pattern_rds_disaster_recovery_md', '**RDS disaster recovery**

RDS disaster recovery relies on automated snapshots, multi-AZ failover, and cross-region replication to ensure business continuity.', '**Best Practices:**
• Automate snapshots and test recovery regularly.
• Use Multi-AZ for production workloads.
• Replicate snapshots across regions for DR.

**Key Insight:**
- Disaster recovery must be automated and tested, not theoretical.
  - Multi-AZ and cross-region replication are essential for mission-critical workloads.
  - Rollback rehearsals build confidence and resilience.

**Use Case:**
A financial services company must guarantee database availability even during regional outages.

**Results:**
- Success looks like seamless failover and rapid recovery.
  - Failure looks like extended downtime and data loss.

**AWS Services:**
- "Amazon RDS - Managed relational database."
• "AWS Lambda - Automates snapshot scheduling."
• "Amazon S3 - Cross-region snapshot storage."
• "Amazon SNS - Event-driven replication triggers."
• "Multi-AZ Deployment - Automatic failover."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.571943', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('36adc6c5-b8b9-4b9e-88e6-49f885967bea', 'fc_resources_databases_aws_databases_architecture_pattern_real_time_analytics_md', 'fc_resources_databases_aws_databases_architecture_pattern_real_time_analytics_md', '**Real-time analytics**

Real-time analytics pipelines in AWS transform transactional data streams into actionable insights using serverless, decoupled services.', '**Best Practices:**
• Use hybrid real-time + batch pipelines.
• Optimize S3 data with partitioning and columnar formats.
• Monitor costs and query efficiency.

**Key Insight:**
- Not all data needs real-time processing—prioritize critical streams.
  - Decoupling storage and compute improves scalability and flexibility.
  - Pay-per-query models like Athena optimize cost efficiency.

**Use Case:**
A logistics company needs to track shipments in real time and provide dashboards for operations teams.

**Results:**
- Success looks like responsive dashboards and timely alerts.
  - Failure looks like high costs from over-processing or blind spots from under-processing.

**AWS Services:**
- "Amazon Kinesis - Real-time data streaming."
• "AWS Lambda - Event-driven processing."
• "Amazon S3 - Scalable data lake storage."
• "Amazon Athena - Serverless SQL queries."
• "Amazon QuickSight - Visualization and BI."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.582977', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ad9185ae-12b5-4a8f-a577-8ad62d5f7334', 'fc_resources_databases_aws_databases_migration_app_code_conversion_md', 'fc_resources_databases_aws_databases_migration_app_code_conversion_md', '**App code conversion**

Application code conversion extracts embedded SQL from source code, modernizes it for the target engine, and rebuilds applications to preserve functionality and performance.', '**Best Practices:**
• Inventory all embedded SQL before migration.
• Use SCT for conversion, then manually optimize critical queries.
• Test applications end-to-end before cutover.

**Key Insight:**
- Application code is often the hidden complexity in migrations.
  - Automated tools accelerate discovery but cannot replace human judgment.
  - Testing is the safeguard against subtle regressions.

**Use Case:**
A financial services firm has Java and C applications with thousands of embedded Oracle SQL statements.

**Results:**
- Success looks like applications running seamlessly on the new engine.
  - Failure looks like runtime errors, degraded performance, or missed queries.

**AWS Services:**
- "AWS SCT - Extracts and converts embedded SQL."
• "Aurora PostgreSQL - Common migration target."
• "Java/C Applications - Typical sources of embedded SQL."
• "Testing Frameworks - Validate functional equivalence."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.593495', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('2f106d65-e9b3-4e34-9711-f6513ab507f6', 'fc_resources_databases_aws_databases_migration_cutover_rollback_md', 'fc_resources_databases_aws_databases_migration_cutover_rollback_md', '**Cutover rollback**

Cutover and rollback strategies minimize downtime by combining full-load + CDC replication, phased switchovers, and rehearsed rollback procedures.', '**Best Practices:**
• Always rehearse rollback in preproduction.
• Use phased cutover for mission-critical workloads.
• Monitor replication lag and application behavior.

**Key Insight:**
- Cutover is the riskiest step—rollback rehearsals are essential.
  - Phased cutovers reduce risk but require orchestration.
  - Monitoring ensures issues are caught early.

**Use Case:**
A global bank must migrate its core transaction system with near-zero downtime.

**Results:**
- Success looks like seamless switchover with no disruption.
  - Failure looks like extended downtime and failed rollback.

**AWS Services:**
- "AWS DMS - Full-load + CDC replication."
• "Rollback Scripts - Predefined recovery procedures."
• "CloudWatch - Monitoring replication and performance."
• "Aurora PostgreSQL - Common migration target."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.603928', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('bb405f1b-33dd-498d-98b2-013b750de8f2', 'fc_resources_databases_aws_databases_migration_dms_modes_cdc_md', 'fc_resources_databases_aws_databases_migration_dms_modes_cdc_md', '**DMS modes CDC**

AWS Database Migration Service (DMS) supports full-load, ongoing replication (CDC), or both, enabling near-zero downtime migrations with monitoring and validation.', '**Best Practices:**
• Use full-load + CDC for minimal downtime.
• Continuously monitor replication lag.
• Validate data integrity before cutover.

**Key Insight:**
- CDC is essential for near-zero downtime migrations.
  - Validation ensures confidence in cutover.
  - Monitoring replication health is critical for success.

**Use Case:**
A global e-commerce platform must migrate from on-premises Oracle to Aurora PostgreSQL with minimal downtime.

**Results:**
- Success looks like seamless cutover with no data loss.
  - Failure looks like missed changes, data drift, or extended downtime.

**AWS Services:**
- "AWS DMS - Database Migration Service."
• "CDC - Change Data Capture for ongoing replication."
• "DMS Console - Monitoring and validation."
• "Aurora PostgreSQL - Common migration target."
• "Oracle - Common source system."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.627567', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('2d79ab5d-d2b7-4da8-93f3-ea9dbae5981c', 'fc_resources_databases_aws_databases_migration_documentation_iac_md', 'fc_resources_databases_aws_databases_migration_documentation_iac_md', '**Documentation IaC**

Documentation as Infrastructure as Code (IaC) ensures governance, repeatability, and compliance by treating infrastructure and schema artifacts like software.', '**Best Practices:**
• Store all IaC in version control.
• Automate deployments with CI/CD.
• Maintain change logs for audit readiness.

**Key Insight:**
- Treating infrastructure as code enforces discipline and repeatability.
  - Version control provides traceability for audits.
  - CI/CD pipelines reduce human error.

**Use Case:**
A healthcare provider migrating to Aurora PostgreSQL must maintain HIPAA compliance with auditable infrastructure.

**Results:**
- Success looks like reproducible, compliant environments.
  - Failure looks like undocumented changes and compliance gaps.

**AWS Services:**
- "AWS CloudFormation - Declarative IaC."
• "AWS CDK - Programmatic IaC."
• "AWS OpsWorks - Managed servers."
• "Git - Version control."
• "CI/CD Pipelines - Automated deployments."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.639214', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('083d3abc-82f8-4c4e-95b4-187504aa16be', 'fc_resources_databases_aws_databases_migration_migration_playbook_md', 'fc_resources_databases_aws_databases_migration_migration_playbook_md', '**Migration Playbook**

The AWS Migration Playbook provides a structured 12-step process for modernizing, migrating, and securing databases with minimal downtime and maximum resilience.', '**Best Practices:**
• Always assess schema complexity with SCT before migration.
• Use DMS with CDC for minimal downtime.
• Train teams and document all changes as IaC.

**Key Insight:**
- Migration is as much about people and processes as technology.
  - Continuous replication minimizes downtime and risk.
  - Documentation and rollback rehearsals are essential safeguards.

**Use Case:**
A healthcare provider must migrate from Oracle on-premises to Aurora PostgreSQL to reduce costs and improve scalability while meeting compliance.

**Results:**
- Success looks like seamless cutover, validated data integrity, and trained teams.
  - Failure looks like outages, data loss, or unprepared staff.

**AWS Services:**
- "AWS SCT - Schema Conversion Tool."
• "AWS DMS - Database Migration Service."
• "CloudWatch - Monitoring and validation."
• "Rollback Plan - Predefined recovery strategy."
• "CloudFormation/CDK - Infrastructure as Code for documentation."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.652005', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('018346df-4625-430f-b585-d3b83aa1b8b1', 'fc_resources_databases_aws_databases_migration_migration_drivers_md', 'fc_resources_databases_aws_databases_migration_migration_drivers_md', '**Migration drivers**

Migration drivers define the motivations and goals behind database modernization, platform shifts, and replication strategies, shaping the scope and success of the migration journey.', '**Best Practices:**
• Define and prioritize migration drivers before planning.
• Align technical execution with business outcomes.
• Use metrics (cost, agility, downtime) to measure success.

**Key Insight:**
- Migration is not just technical—it’s strategic.
  - Drivers must be explicit, prioritized, and communicated.
  - Aligning drivers with execution ensures measurable outcomes.

**Use Case:**
A retail enterprise wants to migrate from Oracle on-premises to Aurora PostgreSQL.

**Results:**
- Success looks like reduced costs, improved agility, and resilient systems.
  - Failure looks like migrations that meet technical goals but miss business value.

**AWS Services:**
- "AWS DMS - Enables replication and migration."
• "Aurora PostgreSQL - Open-source compatible modernization target."
• "AWS SCT - Assesses schema convertibility."
• "Multi-AZ & Cross-Region - Availability and resilience enablers."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.663656', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('46d62e2e-4234-4c64-9eee-9dd47103ea5a', 'fc_resources_databases_aws_databases_migration_post_production_support_md', 'fc_resources_databases_aws_databases_migration_post_production_support_md', '**Post-production support**

Post-production support establishes monitoring, runbooks, cultural adaptation, and continuous improvement practices to ensure long-term operational excellence.', '**Best Practices:**
• Automate monitoring and backups.
• Maintain runbooks for incident response.
• Train teams and manage cultural shifts.

**Key Insight:**
- Post-production is about culture as much as technology.
  - Monitoring and runbooks reduce firefighting.
  - Continuous improvement sustains migration value.

**Use Case:**
A healthcare provider has migrated to Aurora PostgreSQL and must maintain HIPAA compliance while ensuring uptime.

**Results:**
- Success looks like stable, compliant, and continuously improving systems.
  - Failure looks like outages, compliance gaps, and team burnout.

**AWS Services:**
- "Amazon CloudWatch - Monitoring and alerting."
• "Aurora Backups & PITR - Automated recovery."
• "Runbooks - Operational response guides."
• "Training Programs - Upskilling teams."
• "Continuous Review - Governance and optimization."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.675633', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c6d297f0-c658-41a5-b94e-bb9e362ff620', 'fc_resources_databases_aws_databases_migration_sct_assessment_md', 'fc_resources_databases_aws_databases_migration_sct_assessment_md', '**SCT assessment**

The AWS Schema Conversion Tool (SCT) assessment evaluates schema convertibility, highlights effort levels, and provides detailed recommendations for remediation.', '**Best Practices:**
• Always run SCT assessment before migration.
• Use reports to plan remediation and resource allocation.
• Prioritize red-coded objects early.

**Key Insight:**
- SCT assessment is the foundation of migration planning.
  - Color-coded effort levels guide prioritization.
  - Exportable reports align technical and business stakeholders.

**Use Case:**
A telecom company wants to migrate from Oracle to Aurora PostgreSQL.

**Results:**
- Success looks like accurate effort estimation and smooth remediation.
  - Failure looks like underestimated complexity and migration delays.

**AWS Services:**
- "AWS SCT - Schema Conversion Tool."
• "Aurora PostgreSQL - Common migration target."
• "Tracking Sheets - Exportable effort reports."
• "Extension Packs - Emulate source DB functions."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.686773', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0a189941-50c6-4877-8d19-d37aaeffbca7', 'fc_resources_databases_aws_databases_migration_script_conversion_md', 'fc_resources_databases_aws_databases_migration_script_conversion_md', '**Script conversion**

Script conversion adapts operational scripts to target engines, ensuring continuity of ETL, maintenance, and recovery processes during migration.', '**Best Practices:**
• Inventory all scripts before migration.
• Use SCT for conversion, then manually review.
• Test thoroughly in staging environments.

**Key Insight:**
- Scripts are often the hidden dependencies in migrations.
  - Automated tools accelerate conversion but cannot replace validation.
  - Testing in preproduction is essential for confidence.

**Use Case:**
A telecom provider migrating from Oracle to Aurora PostgreSQL needs to adapt nightly ETL and backup scripts.

**Results:**
- Success looks like seamless ETL, maintenance, and DR operations post-migration.
  - Failure looks like broken pipelines and operational outages.

**AWS Services:**
- "AWS SCT - Script conversion support."
• "Aurora PostgreSQL - Common migration target."
• "ETL Scripts - Batch data processing."
• "DR Scripts - Disaster recovery automation."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.697192', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6102e553-d1c7-46d5-84a5-94aa71517a79', 'fc_resources_databases_aws_databases_migration_testing_performance_md', 'fc_resources_databases_aws_databases_migration_testing_performance_md', '**Testing performance**

Performance testing validates end-to-end functionality, data integrity, and workload efficiency, ensuring the migrated system meets business and technical expectations.', '**Best Practices:**
• Validate functionality and integrity before cutover.
• Benchmark workloads under realistic load.
• Use Aurora Performance Insights for tuning.

**Key Insight:**
- Testing is not optional—it’s the safety net for migration.
  - Performance tuning is iterative and workload-specific.
  - SLAs must guide optimization priorities.

**Use Case:**
A fintech company migrates from SQL Server to Aurora PostgreSQL and must ensure transaction latency remains under 50ms.

**Results:**
- Success looks like workloads meeting or exceeding SLAs.
  - Failure looks like degraded performance, outages, or cost overruns.

**AWS Services:**
- "AWS DMS Validation - Ensures source-target parity."
• "Aurora Performance Insights - Query-level diagnostics."
• "CloudWatch - Monitoring and metrics."
• "Load Testing Tools - Simulate production workloads."
• "Query Optimization - Indexing, caching, and tuning."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.708635', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('f74aa7d2-86fe-40fa-aab2-809f8a9ba64d', 'fc_resources_databases_aws_databases_migration_third_party_validation_md', 'fc_resources_databases_aws_databases_migration_third_party_validation_md', '**Third-party validation**

Third-party validation inventories dependent tools, tests compatibility, and ensures continued operations post-migration.', '**Best Practices:**
• Inventory and test all integrations before cutover.
• Upgrade drivers and connectors proactively.
• Consider temporary coexistence for high-risk apps.

**Key Insight:**
- Third-party validation is critical for business continuity.
  - Compatibility testing prevents post-cutover surprises.
  - Legacy coexistence can be a temporary safety net.

**Use Case:**
A retail company migrating from Oracle to Aurora PostgreSQL must ensure Tableau dashboards and Informatica ETL jobs continue to function.

**Results:**
- Success looks like uninterrupted dashboards, ETL jobs, and reports.
  - Failure looks like broken integrations and operational downtime.

**AWS Services:**
- "Tableau - BI dashboards."
• "Informatica - ETL pipelines."
• "AWS SCT - Conversion tool for schema compatibility."
• "AWS DMS - Migration and replication."
• "Aurora PostgreSQL - Target database."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.719438', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('b9e640c4-6b52-46fe-8916-3cea2fdf6cb7', 'fc_resources_databases_aws_databases_migration_twelve_step_overview_md', 'fc_resources_databases_aws_databases_migration_twelve_step_overview_md', '**Twelve-step overview**

The twelve-step overview provides a structured, iterative framework for database migration, from envisioning to post-production support.', '**Best Practices:**
• Follow the twelve steps as a baseline.
• Adapt based on workload complexity and risk.
• Document every step for governance.

**Key Insight:**
- Migration is iterative—experience refines the process.
  - The twelve steps provide a safety net against oversight.
  - Adaptation ensures relevance to unique workloads.

**Use Case:**
A global bank must migrate mission-critical databases with zero tolerance for data loss.

**Results:**
- Success looks like predictable, low-risk migrations.
  - Failure looks like skipped steps leading to outages or data loss.

**AWS Services:**
- "AWS SCT - Schema conversion."
• "AWS DMS - Data migration and replication."
• "CloudFormation/CDK - Infrastructure as Code."
• "CloudWatch - Monitoring and validation."
• "Runbooks - Operational continuity."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.730816', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('34ba0e06-7bb8-42e9-b9f2-20591d8325a1', 'fc_resources_databases_aws_databases_services_athena_querying_md', 'fc_resources_databases_aws_databases_services_athena_querying_md', '**Athena querying**

Amazon Athena is a serverless, interactive query service that analyzes data directly in S3 using SQL, enabling fast, cost-efficient analytics without infrastructure management.', '**Best Practices:**
• Partition and compress data to reduce scan costs.
• Use columnar formats like Parquet or ORC.
• Integrate with Glue for schema management.

**Key Insight:**
- Athena democratizes analytics by removing infrastructure barriers.
  - Cost efficiency depends on data optimization, not just query design.
  - Federated queries extend Athena beyond S3.

**Use Case:**
A media company needs to analyze clickstream logs stored in S3 to understand user behavior.

**Results:**
- Success looks like fast, low-cost queries across diverse data sources.
  - Failure looks like high bills from scanning unoptimized data.

**AWS Services:**
- "Amazon Athena - Serverless query service."
• "AWS Glue Data Catalog - Schema management."
• "Presto Engine - SQL query execution."
• "AWS Lambda Connectors - Federated query integration."
• "Amazon S3 - Data lake storage."
• "Amazon QuickSight - Visualization and BI."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.742225', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6cc712a5-3293-456d-9a9e-5f027099f59e', 'fc_resources_databases_aws_databases_services_aurora_performance_md', 'fc_resources_databases_aws_databases_services_aurora_performance_md', '**Aurora performance**

Amazon Aurora is a cloud-native relational database delivering enterprise-level performance, scalability, and resilience at a fraction of the cost.', '**Best Practices:**
• Use replicas for read-heavy workloads.
• Enable Global Database for mission-critical, multi-region apps.
• Encrypt data in transit and at rest.

**Key Insight:**
- Aurora delivers enterprise-grade performance without enterprise-grade costs.
  - Global replication ensures resilience and user experience across continents.
  - Security and compliance are built-in, not optional.

**Use Case:**
A global e-commerce platform needs a relational database that can handle millions of transactions per second while ensuring high availability across regions.

**Results:**
- Success looks like a high-performance, globally available database that scales seamlessly.
  - Failure looks like regional outages, slow queries, or runaway costs.

**AWS Services:**
- "Amazon Aurora - Cloud-native relational database."
• "Aurora Global Database - Multi-region replication with sub-second latency."
• "Aurora Replicas - Up to 15 read replicas for scaling."
• "AWS KMS - Encryption key management."
• "CloudWatch - Monitoring and performance insights."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.753428', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('dbd86ba6-5946-4248-82e7-90ff6e7b3633', 'fc_resources_databases_aws_databases_services_aurora_serverless_md', 'fc_resources_databases_aws_databases_services_aurora_serverless_md', '**Aurora serverless**

Amazon Aurora Serverless is an on-demand, auto-scaling relational database option that eliminates manual capacity management while maintaining Aurora’s performance, security, and resilience.', '**Best Practices:**
• Use Aurora Serverless for dev/test, new apps, and unpredictable workloads.
• Monitor scaling behavior with CloudWatch.
• Secure with IAM, SSL, and encryption at rest.

**Key Insight:**
- Serverless is ideal for unpredictable or intermittent workloads.
  - Integration with AWS services extends Aurora’s value beyond storage.
  - Security and resilience remain consistent with provisioned Aurora.

**Use Case:**
A startup launches a new mobile app with unpredictable traffic patterns. They need a relational database that scales automatically without constant tuning.

**Results:**
- Success looks like seamless scaling, reduced costs, and simplified operations.
  - Failure looks like unexpected latency during cold starts or misaligned workload patterns.

**AWS Services:**
- "Aurora Serverless - Auto-scaling relational database."
• "AWS IAM - Access control and authentication."
• "AWS KMS - Encryption key management."
• "Amazon CloudWatch - Monitoring and scaling insights."
• "Amazon Kinesis - Data ingestion for real-time workloads."
• "Amazon QuickSight - Visualization and BI."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.765527', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('f917b85a-d134-49a0-89f7-1ba8a1d8fef3', 'fc_resources_databases_aws_databases_services_documentdb_overview_md', 'fc_resources_databases_aws_databases_services_documentdb_overview_md', '**DocumentDB overview**

Amazon DocumentDB is a fully managed, MongoDB-compatible document database designed for JSON workloads, offering flexible schemas, high performance, and seamless integration with AWS services.', '**Best Practices:**
• Validate MongoDB feature compatibility before migration.
• Use IAM and encryption for layered security.
• Integrate with AWS services for cloud-native design.

**Key Insight:**
- DocumentDB enables MongoDB workloads to run in AWS with minimal friction.
  - Security and compliance are built-in, not optional.
  - Integration with AWS services accelerates cloud-native adoption.

**Use Case:**
An e-commerce platform needs to migrate its MongoDB cluster to the cloud to reduce operational overhead and scale with demand.

**Results:**
- Success looks like simplified operations, scalable workloads, and secure applications.
  - Failure looks like feature gaps blocking migration or misaligned expectations.

**AWS Services:**
- "Amazon DocumentDB - Managed MongoDB-compatible database."
• "IAM Roles - Fine-grained access control."
• "TLS Encryption - Secure data in transit."
• "AES-256 Encryption - Secure data at rest."
• "Elastic Beanstalk - Application deployment integration."
• "API Gateway - API management."
• "Amazon ECS - Container orchestration."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.77808', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e12b165a-688f-45f9-a15f-6434d4e51fe2', 'fc_resources_databases_aws_databases_services_dynamodb_model_md', 'fc_resources_databases_aws_databases_services_dynamodb_model_md', '**DynamoDB model**

Amazon DynamoDB is a fully managed, serverless NoSQL database that delivers single-digit millisecond latency at any scale, supporting both key-value and document data models.', '**Best Practices:**
• Design tables around access patterns.
• Use On-Demand for unpredictable workloads.
• Monitor and adjust indexes for performance.

**Key Insight:**
- DynamoDB requires designing for access patterns, not normalization.
  - Indexes extend query flexibility but must be planned carefully.
  - Serverless scaling removes infrastructure concerns but not data modeling challenges.

**Use Case:**
A gaming company needs to store player profiles, inventory, and real-time session data for millions of users.

**Results:**
- Success looks like millisecond responses at any scale with predictable costs.
  - Failure looks like hot partitions, throttled requests, or runaway costs.

**AWS Services:**
- "Amazon DynamoDB - Serverless NoSQL database."
• "Partition Key - Unique identifier for items."
• "Sort Key - Enables composite primary keys."
• "Local Secondary Index - Alternate sort key for same partition."
• "Global Secondary Index - Alternate partition/sort key for flexible queries."
• "AWS IAM - Access control."
• "AWS KMS - Encryption."
• "Amazon CloudWatch - Monitoring and metrics."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.790182', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d4572b62-56be-4f31-afde-19cab37a30b2', 'fc_resources_databases_aws_databases_services_elasticache_patterns_md', 'fc_resources_databases_aws_databases_services_elasticache_patterns_md', '**ElastiCache patterns**

Amazon ElastiCache provides managed Redis and Memcached services for microsecond latency, reducing database load and enabling real-time responsiveness.', '**Best Practices:**
• Use Redis for advanced caching and session management.
• Monitor hit ratios and latency with CloudWatch.
• Secure clusters with VPC, IAM, and Redis AUTH.

**Key Insight:**
- Caching reduces database load and improves user experience dramatically.
  - Redis offers advanced features beyond caching, like pub/sub and persistence.
  - Security and monitoring are essential for production workloads.

**Use Case:**
A high-traffic e-commerce site needs to accelerate product catalog queries and session management.

**Results:**
- Success looks like sub-millisecond responses and reduced database costs.
  - Failure looks like cache misses, stale data, or unprotected access.

**AWS Services:**
- "Amazon ElastiCache - Managed Redis/Memcached service."
• "Redis AUTH - Authentication for Redis clusters."
• "VPC Security Groups - Network isolation."
• "AWS IAM - Access control."
• "Amazon CloudWatch - Monitoring and metrics."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.803059', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('2e1fa38e-2cc1-4574-9194-a7698eea7489', 'fc_resources_databases_aws_databases_services_keyspaces_cql_md', 'fc_resources_databases_aws_databases_services_keyspaces_cql_md', '**Keyspaces CQL**

Amazon Keyspaces is a fully managed, serverless Cassandra-compatible database that scales automatically, supports CQL, and provides enterprise-grade security and durability.', '**Best Practices:**
• Use On-Demand for new or unpredictable workloads.
• Use Provisioned with auto scaling for predictable workloads.
• Monitor with CloudWatch and enable PITR.

**Key Insight:**
- Keyspaces eliminates the need to manage Cassandra clusters.
  - Capacity modes allow balancing flexibility and cost.
  - Security and durability are built-in, not optional.

**Use Case:**
A social media platform needs to store and query massive volumes of user activity logs with high availability and low latency.

**Results:**
- Success looks like seamless scaling, predictable performance, and reduced operational overhead.
  - Failure looks like misaligned capacity mode leading to runaway costs or throttling.

**AWS Services:**
- "Amazon Keyspaces - Managed Cassandra-compatible service."
• "CQL - Query language for Cassandra workloads."
• "On-Demand Capacity Mode - Flexible scaling option."
• "Provisioned Capacity Mode - Predictable scaling with auto scaling."
• "CloudWatch - Monitoring and metrics."
• "PITR - Point-in-time recovery up to 35 days."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.813783', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6996e831-efb1-4cc8-82f6-9785943828d3', 'fc_resources_databases_aws_databases_services_neptune_graphs_md', 'fc_resources_databases_aws_databases_services_neptune_graphs_md', '**Neptune graphs**

Amazon Neptune is a fully managed graph database optimized for storing and navigating relationships with low latency, supporting fraud detection, recommendation engines, and knowledge graphs.', '**Best Practices:**
• Choose query language based on workload needs.
• Use S3 backups for durability.
• Secure with IAM, VPC, and encryption.

**Key Insight:**
- Graph databases excel where relationships are first-class citizens.
  - Neptune supports both Gremlin and SPARQL, offering flexibility.
  - High availability and encryption are built-in for enterprise workloads.

**Use Case:**
A financial institution needs to detect fraudulent activity by analyzing relationships between accounts, devices, and transactions.

**Results:**
- Success looks like real-time fraud detection and personalized recommendations.
  - Failure looks like slow queries and missed relationship insights.

**AWS Services:**
- "Amazon Neptune - Managed graph database."
• "Gremlin - Property graph traversal language."
• "SPARQL - RDF query language."
• "Amazon S3 - Backup storage."
• "AWS IAM - Access control."
• "VPC Security Groups - Network isolation."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.825523', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('345807f0-c206-4492-88db-40cf09b6e4df', 'fc_resources_databases_aws_databases_services_qldb_ledger_md', 'fc_resources_databases_aws_databases_services_qldb_ledger_md', '**QLDB ledger**

Amazon QLDB is a fully managed, serverless ledger database that provides an immutable, cryptographically verifiable transaction log with ACID guarantees.', '**Best Practices:**
• Use QLDB for centralized, verifiable audit trails.
• Leverage PartiQL for historical queries.
• Secure with IAM and encryption per transaction.

**Key Insight:**
- QLDB provides immutability and verifiability without blockchain complexity.
  - PartiQL makes querying historical data straightforward.
  - Security and compliance are embedded in every transaction.

**Use Case:**
A manufacturing company needs to track supply chain events with a complete, verifiable history for compliance.

**Results:**
- Success looks like transparent, auditable records for compliance and trust.
  - Failure looks like unverifiable histories and regulatory penalties.

**AWS Services:**
- "Amazon QLDB - Serverless ledger database."
• "PartiQL - SQL-compatible query language."
• "Journal Tables - Immutable transaction log."
• "AWS IAM - Access control."
• "AWS CloudWatch - Monitoring and metrics."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.836413', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('1f820f10-da32-4ca0-acf1-5b0831484e5d', 'fc_resources_databases_aws_databases_services_rds_essentials_md', 'fc_resources_databases_aws_databases_services_rds_essentials_md', '**RDS essentials**

Amazon RDS simplifies relational database management by automating administration tasks, ensuring high availability, and integrating with AWS migration and monitoring tools.', '**Best Practices:**
• Always deploy Multi-AZ for production workloads.
• Encrypt data in transit (SSL) and at rest (AES-256).
• Use IAM for fine-grained access control.

**Key Insight:**
- Automation reduces human error and operational burden.
  - Multi-AZ deployments are essential for mission-critical workloads.
  - Security must be layered—VPC, IAM, SSL, and encryption at rest.

**Use Case:**
A financial services company needs to migrate its on-premises Oracle database to a managed cloud solution with minimal downtime.

**Results:**
- Success looks like a resilient, secure, and cost-optimized relational database.
  - Failure looks like downtime, compliance breaches, or runaway costs.

**AWS Services:**
- "Amazon RDS - Managed relational database service."
• "AWS DMS - Migration tool for moving data into RDS."
• "AWS SCT - Schema conversion for heterogeneous migrations."
• "Amazon CloudWatch - Monitoring and alerting."
• "VPC Security Groups - Network isolation and access control."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.848117', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('7db73194-6823-4fcf-89e4-bb41f85c78c9', 'fc_resources_databases_aws_databases_services_redshift_olap_md', 'fc_resources_databases_aws_databases_services_redshift_olap_md', '**Redshift OLAP**

Amazon Redshift is a petabyte-scale, fully managed OLAP data warehouse designed for fast, secure, and scalable analytics across diverse data sources.', '**Best Practices:**
• Use Spectrum for cost-effective queries on S3 data.
• Enable Concurrency Scaling for unpredictable workloads.
• Apply IAM and VPC for secure access.

**Key Insight:**
- Redshift unifies data warehouse and data lake analytics.
  - Elastic scaling avoids overprovisioning costs.
  - Security and compliance are built into the architecture.

**Use Case:**
A global retail company needs to unify transactional, clickstream, and IoT data for real-time analytics and BI reporting.

**Results:**
- Success looks like fast, cost-efficient analytics at scale.
  - Failure looks like slow queries, runaway costs, or compliance gaps.

**AWS Services:**
- "Amazon Redshift - Managed OLAP data warehouse."
• "Redshift Spectrum - Query S3 data directly."
• "Concurrency Scaling - Elastic scaling for peak workloads."
• "Amazon QuickSight - Visualization and BI."
• "AWS Glue - ETL integration."
• "Amazon Kinesis - Real-time ingestion."
• "AWS KMS - Encryption key management."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.859677', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('664d4489-0f23-4691-ba3b-bd489956411d', 'fc_resources_databases_aws_databases_services_timestream_time_series_md', 'fc_resources_databases_aws_databases_services_timestream_time_series_md', '**Timestream time-series**

Amazon Timestream is a fast, scalable, serverless time-series database optimized for IoT and operational analytics, with built-in lifecycle management and SQL-based queries.', '**Best Practices:**
• Use lifecycle policies to optimize cost.
• Query recent data in memory for speed, historical in magnetic storage for cost efficiency.
• Secure with IAM and encryption.

**Key Insight:**
- Time-series workloads require specialized databases for scale and efficiency.
  - Lifecycle management is key to balancing cost and performance.
  - SQL extensions make Timestream accessible to existing teams.

**Use Case:**
A smart city project needs to collect and analyze sensor data from traffic lights, energy meters, and weather stations.

**Results:**
- Success looks like real-time dashboards and historical trend analysis at low cost.
  - Failure looks like runaway storage costs or slow queries.

**AWS Services:**
- "Amazon Timestream - Serverless time-series database."
• "AWS IoT Core - IoT data ingestion."
• "Amazon Kinesis - Real-time streaming ingestion."
• "SQL Time-series Functions - Querying and analytics."
• "Lifecycle Policies - Data tiering between memory and magnetic storage."
• "AWS CloudWatch - Monitoring and integration."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.870829', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('01730da8-06c6-4500-b5db-217718108537', 'fc_resources_databases_aws_databeses_well_architected_cost_optimization_databases_md', 'fc_resources_databases_aws_databeses_well_architected_cost_optimization_databases_md', '**Cost optimization databases**

Cost optimization in databases is about rightsizing, scaling, and aligning pricing models with usage patterns to reduce waste while sustaining performance.', '**Best Practices:**
• Use serverless for variable workloads.
• Partition and compress data to reduce scan costs.
• Monitor utilization and align pricing models.

**Key Insight:**
- Cost optimization is continuous, not one-time.
  - Serverless and auto scaling reduce waste for variable workloads.
  - Monitoring is the compass for optimization.

**Use Case:**
"A media company must manage unpredictable streaming workloads without runaway costs. Reflection: How do we scale efficiently? How do we avoid overprovisioning? How do we monitor usage?"

**Results:**
- Success looks like predictable bills and efficient workloads.
  - Failure looks like runaway costs or underperforming systems.

**AWS Services:**
- "Aurora Auto Scaling - Elastic relational scaling."
• "DynamoDB On-Demand - Pay-per-request model."
• "Athena/Redshift Spectrum - Query compressed, partitioned data."
• "AWS Cost Explorer - Cost visibility."
• "Reserved Instances - Predictable pricing for steady workloads."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.88183', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d9888147-b1f1-4326-aab6-2fc7a52d1d11', 'fc_resources_databases_aws_databeses_well_architected_operational_excellence_databases_md', 'fc_resources_databases_aws_databeses_well_architected_operational_excellence_databases_md', '**Operational excellence databases**

Operational excellence in databases means embedding observability, automation, and iterative learning into daily operations to sustain resilience and agility.', '**Best Practices:**
• Automate alarms and responses for predictable issues.
• Conduct blameless post-incident reviews.
• Continuously refine monitoring thresholds.

**Key Insight:**
- Observability is the foundation of operational excellence.
  - Automation reduces toil but must be balanced with oversight.
  - Post-incident reviews transform failures into growth.

**Use Case:**
"A SaaS provider must guarantee uptime while scaling globally. Reflection: How do we monitor effectively? How do we respond to incidents? How do we improve after failures?"

**Results:**
- Success looks like resilient systems, fast recovery, and continuous improvement.
  - Failure looks like recurring outages, blind troubleshooting, and cultural stagnation.

**AWS Services:**
- "Amazon CloudWatch - Metrics and alarms."
• "RDS Performance Insights - Query-level diagnostics."
• "DynamoDB Contributor Insights - Hot key detection."
• "Runbooks - Documented incident responses."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.891737', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e36cf81b-7faf-438b-ba8d-2af53a9400e8', 'fc_resources_databases_aws_databeses_well_architected_performance_efficiency_databases_md', 'fc_resources_databases_aws_databeses_well_architected_performance_efficiency_databases_md', '**Performance efficiency databases**

Performance efficiency in databases is about aligning engines, schemas, and resources with workload demands, ensuring systems scale smoothly while delivering consistent low-latency results.', '**Best Practices:**
• Match workloads to purpose-built engines.
• Continuously monitor and right-size resources.
• Use caching and replicas to offload primary DBs.

**Key Insight:**
- Purpose-built engines are the foundation of efficiency.
  - Right-sizing is a continuous process, not a one-time decision.
  - Caching and parallelism amplify performance without linear cost.

**Use Case:**
"An e-commerce platform must handle Black Friday traffic spikes without degrading user experience. Reflection: How do we right-size resources? How do we optimize queries? How do we ensure elasticity?"

**Results:**
- Success looks like responsive systems under peak load.
  - Failure looks like slow queries, timeouts, and abandoned carts.

**AWS Services:**
- "Amazon DynamoDB - Key-value and document workloads."
• "Amazon Aurora - Relational workloads with elasticity."
• "Amazon Redshift - Analytics at scale."
• "Amazon ElastiCache - In-memory caching."
• "Read Replicas - Scale read-heavy workloads."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.901208', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('90c94b50-0dcc-477f-b4cd-84d07668da9a', 'fc_resources_databases_aws_databeses_well_architected_security_controls_databases_md', 'fc_resources_databases_aws_databeses_well_architected_security_controls_databases_md', '**Security controls databases**

Security controls in databases enforce least privilege, encryption, isolation, and monitoring to safeguard data integrity and confidentiality.', '**Best Practices:**
• Enforce IAM least privilege.
• Encrypt all data in transit and at rest.
• Monitor and audit continuously.

**Key Insight:**
- Least privilege is the cornerstone of database security.
  - Encryption protects data even if infrastructure is compromised.
  - Auditing ensures accountability and compliance.

**Use Case:**
"A healthcare provider must secure patient data under HIPAA regulations. Reflection: How do we enforce least privilege? How do we protect data in transit and at rest? How do we monitor access?"

**Results:**
- Success looks like secure, compliant, and resilient databases.
  - Failure looks like breaches, fines, and reputational damage.

**AWS Services:**
- "IAM Roles - Fine-grained access control."
• "VPC Security Groups - Network isolation."
• "AWS KMS - Key management and encryption."
• "CloudTrail - Auditing and logging."
• "SSL/TLS - Encryption in transit."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.911712', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('b019f7dd-8a75-445f-84a5-bae25f2e7f90', 'fc_resources_databases_aws_databeses_well_architected_sustainability_practices_databases_md', 'fc_resources_databases_aws_databeses_well_architected_sustainability_practices_databases_md', '**Sustainability practices databases**

Sustainability practices in databases focus on minimizing waste, reducing energy consumption, and designing for locality—ensuring systems are efficient, resilient, and environmentally responsible.', '**Best Practices:**
• Minimize cross-Region traffic.
• Use pooling to reduce idle connections.
• Select efficient compute and storage options.

**Key Insight:**
- Sustainability is not just ethical—it improves efficiency.
  - Locality reduces both latency and energy use.
  - Connection pooling and efficient utilization reduce waste.

**Use Case:**
"A global logistics company wants to reduce its carbon footprint while scaling its data operations. Reflection: How do we minimize data movement? How do we improve utilization? How do we design for locality?"

**Results:**
- Success looks like efficient, eco-conscious systems with predictable performance.
  - Failure looks like bloated, wasteful architectures that harm both budgets and the planet.

**AWS Services:**
- "RDS Proxy - Connection pooling for RDS."
• "PgBouncer - Lightweight pooling for PostgreSQL."
• "Aurora Global Database - Locality-aware replication."
• "Partitioning and Indexing - Efficient access patterns."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.921495', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('da31db53-855c-4360-8603-0b8ae58791d5', 'fc_resources_databases_aws_databeses_well_architected_waf_tool_lenses_databases_md', 'fc_resources_databases_aws_databeses_well_architected_waf_tool_lenses_databases_md', '**WAF tool lenses databases**

WAF tool lenses for databases provide guided reviews, improvement tracking, and drift detection, ensuring workloads remain aligned with governance, compliance, and evolving technology stacks.', '**Best Practices:**
• Run WAF reviews regularly.
• Track and document remediation actions.
• Create custom lenses for governance alignment.

**Key Insight:**
- Reviews are not one-time—they are continuous checkpoints.
  - Drift detection prevents silent misalignments.
  - Custom lenses embed organizational governance into reviews.

**Use Case:**
"A financial institution must prove compliance and architectural alignment during audits. Reflection: How do we track improvements? How do we detect drift? How do we standardize reviews?"

**Results:**
- Success looks like predictable, auditable, and continuously improving workloads.
  - Failure looks like unmanaged drift, compliance gaps, and reactive firefighting.

**AWS Services:**
- "AWS Well-Architected Tool - Guided reviews and assessments."
• "Custom Lenses - Tailored governance frameworks."
• "Improvement Plans - Track remediation actions."
• "Drift Detection - Identify misalignments."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.932485', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c09bce41-5606-4f19-a17c-bcda7252e241', 'fc_resources_storage_aws_data_transfer_and_migration_aws_datasync_md', 'fc_resources_storage_aws_data_transfer_and_migration_aws_datasync_md', '**AWS DataSync**

DataSync is like a high-speed conveyor belt that automatically moves your data from local systems into AWS without manual effort.', '**Best Practices:**
• Deploy multiple agents for parallel transfers at scale
• Use task scheduling to optimize transfer windows
• Monitor CloudWatch metrics to detect bottlenecks
• Encrypt data in transit and at rest for compliance

**Key Insight:**
- DataSync reduces manual effort in large-scale migrations
  - Supports hybrid and multi-protocol environments
  - Provides observability and auditability for compliance

**Use Case:**
- Migrating large datasets from on-premises NAS to S3
  - Synchronizing file shares with EFS for hybrid workloads
  - Automating backups from SMB/NFS servers to AWS
  - Moving data from edge devices into AWS for analytics

**Results:**
- Automated, reliable, and secure data transfers
  - Reduced migration time compared to manual methods
  - Auditable transfer history for compliance
t_step-name:
  - Deploy DataSync agent
  - Configure task and endpoints
  - Execute and monitor transfer
t_step-description:
  - Install agent on-premises or in a VM to connect to local storage
  - Define source (NFS/SMB/object) and destination (S3/EFS/FSx)
  - Run task, monitor via CloudWatch, validate via CloudTrail
t_step-importance:
  - Establishes secure link between source and AWS
  - Ensures correct mapping of data flow
  - Ensures successful and auditable migration
t_step-traceability:
  - Documented in migration plan
  - Logged in task configuration records
  - Linked to compliance documentation
t_step-result:
  - Agent ready to initiate transfers
  - Task ready for execution
  - Data securely transferred into AWS
t_step-example:
  - How do I deploy an agent to connect my NAS to AWS?
  - Should I sync my SMB share to S3 or EFS?
  - How do I confirm all files were successfully migrated?

**AWS Services:**
- Agents – deployed on-premises or in VMs to connect to local storage
• Protocols – NFS, SMB, object storage endpoints
• Destinations – S3, EFS, FSx, and other AWS services
• Security – IAM roles, encryption in transit and at rest
• Monitoring – CloudWa', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.943275', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('1e1e2778-c6c1-4b1e-b180-a8f3e2c803a6', 'fc_resources_storage_aws_data_transfer_and_migration_aws_mgn_md', 'fc_resources_storage_aws_data_transfer_and_migration_aws_mgn_md', '**AWS MGN**

MGN is like a moving service for your servers—it continuously copies them into AWS so you can switch over with minimal downtime.', '**Best Practices:**
• Test cutover in staging before production migration
• Use IAM roles and encryption for secure replication
• Document application dependencies before migration

**Key Insight:**
- MGN simplifies large-scale lift-and-shift migrations
  - Continuous replication reduces downtime risk
  - Orchestration automates server launch in AWS

**Use Case:**
- Migrating enterprise applications from on-premises to AWS
  - Consolidating VMware or Hyper-V workloads into AWS
  - Disaster recovery setup with continuous replication

**Results:**
- Seamless migration of workloads into AWS
  - Reduced downtime during cutover
  - Documented, auditable migration process
t_step-name:
  - Install replication agents
  - Configure staging area
  - Perform test cutover
  - Execute production cutover
t_step-description:
  - Deploy agents on source servers to enable continuous replication
  - Define EC2 instance types and networking for replicated workloads
  - Launch replicated servers in AWS for validation
  - Final switchover from on-premises to AWS
t_step-importance:
  - Establishes migration pipeline
  - Ensures workloads are ready for cutover
  - Identifies issues before production cutover
  - Completes migration with minimal downtime
t_step-traceability:
  - Logged in migration documentation
  - Documented in migration templates
  - Logged in test migration reports
  - Documented in final migration report
t_step-result:
  - Data continuously replicated to AWS
  - Staging environment operational
  - Validated workloads in AWS
  - Workloads running in AWS
t_step-example:
  - How do I install the MGN agent on a Windows Server?
  - Which EC2 instance type should I use for staging my VMware workloads?
  - How do I test my application in AWS before final cutover?
  - What steps ensure minimal downtime during cutover?

**AWS Services:**
- Replication Agents – installed on source servers for continuous sync
• Staging Area – temporary EC2 instances for replicated data
• Cutover ', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.953959', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e46a8874-56f8-4f37-b86b-5902ef9f3022', 'fc_resources_storage_aws_data_transfer_and_migration_aws_transfer_family_md', 'fc_resources_storage_aws_data_transfer_and_migration_aws_transfer_family_md', '**AWS Transfer Family**

Transfer Family is like a secure front door that lets traditional file transfer protocols deliver data straight into AWS storage.', '**Best Practices:**
• Use SFTP for secure transfers over public networks
• Integrate with enterprise identity providers for centralized access control
• Monitor transfers with CloudWatch and CloudTrail

**Key Insight:**
- Transfer Family modernizes legacy FTP workflows into AWS
  - Supports enterprise-grade authentication and compliance
  - Direct integration with S3/EFS simplifies architecture

**Use Case:**
- Migrating legacy FTP workloads into AWS
  - Partner file exchange with secure authentication
  - Enterprise integration with AD/LDAP for user management

**Results:**
- Secure, managed file transfer into AWS storage
  - Simplified integration for legacy systems
  - Auditable, compliant transfer workflows
t_step-name:
  - Create Transfer Family server
  - Configure authentication
  - Map storage backend
t_step-description:
  - Select protocol and configure endpoint
  - Integrate with AD/LDAP, IAM, or custom provider
  - Connect endpoint to S3 or EFS
t_step-importance:
  - Establishes secure entry point
  - Ensures secure user management
  - Defines storage destination
t_step-traceability:
  - Documented in integration plan
  - Linked to IAM policies
  - Logged in architecture documentation
t_step-result:
  - Transfer endpoint available
  - Users authenticated securely
  - Files stored in AWS storage
t_step-example:
  - Should I use SFTP or FTPS for partner file exchange?
  - Can I use my corporate Active Directory for SFTP logins?
  - Should I map incoming files to S3 or EFS?

**AWS Services:**
- Protocols – SFTP, FTPS, FTP
• Authentication – AD/LDAP, IAM, custom identity providers
• Storage Integration – native S3 and EFS targets
• DNS Routing – custom domain support
• Security – encryption in transit and at rest', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.964885', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('b84bce92-e585-4b23-ac84-234c5b8eba67', 'fc_resources_storage_aws_data_transfer_and_migration_migration_process_md', 'fc_resources_storage_aws_data_transfer_and_migration_migration_process_md', '**Migration Process**

The migration process is like planning a big move—you sort your belongings, decide what to take, pack carefully, transport, and then check everything arrived safely.', '**Best Practices:**
• Perform detailed discovery and dependency mapping
• Run pilot migrations before full cutover
• Document every step for audit and reproducibility
• Validate workloads post-migration with monitoring

**Key Insight:**
- Migration is a phased, structured process, not a single event
  - Validation and testing are as important as execution
  - Documentation ensures repeatability and compliance

**Use Case:**
- Enterprise-wide migration of applications and databases
  - Disaster recovery setup with replication and cutover
  - Hybrid migration with phased workload movement

**Results:**
- Successful migration with minimal downtime
  - Documented, auditable process for compliance
  - Workloads validated and optimized in AWS
t_step-name:
  - Assess workloads
  - Plan migration strategy
  - Execute replication and cutover
  - Validate and optimize
t_step-description:
  - Inventory applications, dependencies, and requirements
  - Define goals, timelines, and migration method (lift-and-shift, re-platform, re-architect)
  - Use tools like MGN, DataSync, or Transfer Family to move workloads
  - Test workloads, monitor performance, and optimize resources
t_step-importance:
  - Prevents surprises during migration
  - Ensures alignment with business objectives
  - Core migration execution step
  - Ensures workloads meet SLAs in AWS
t_step-traceability:
  - Logged in assessment reports
  - Documented in migration plan
  - Logged in migration execution records
  - Documented in validation reports
t_step-result:
  - Clear migration scope defined
  - Strategy approved and ready
  - Workloads running in AWS
  - Stable, optimized workloads in AWS
t_step-example:
  - Which applications depend on this database?
  - Should I rehost or re-platform this workload?
  - How do I minimize downtime during cutover?
  - How do I confirm my migrated app meets performance requirements?

**AWS Services:**
- Assessment – inventory workloads, dependencies, and requirements
• Planning ', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.975123', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('e4b43fc0-cdc0-43ca-99fd-53e90dd0213f', 'fc_resources_storage_aws_edge_services_aws_outposts_md', 'fc_resources_storage_aws_edge_services_aws_outposts_md', '**AWS Outposts Overview**

Outposts delivers AWS infrastructure and services on-premises, enabling low-latency workloads, data residency compliance, and hybrid cloud strategies with centralized management.', '**Best Practices:**
• Use Outposts for workloads requiring local processing and compliance
• Plan hybrid architecture with clear workload placement strategy
• Monitor Outposts health via AWS tools to ensure uptime and performance

**Key Insight:**
- Outposts bridges the gap between cloud agility and on-premises control
  - Hybrid strategies require clear workload placement and compliance mapping
  - AWS-managed hardware reduces operational complexity

**Use Case:**
A healthcare provider needs to process patient data locally to meet strict data residency laws while maintaining cloud integration.

**Results:**
- Success means compliant, low-latency workloads with seamless cloud integration
  - Failure means misaligned infrastructure, compliance risks, and operational overhead

**AWS Services:**
- "42U Rack – Preconfigured with EC2, EBS, S3, and networking"
• "Managed Services – AWS handles hardware lifecycle and updates"
• "Connectivity – Seamless integration with AWS Region"
• "Low Latency – Supports millisecond-sensitive workloads"
• "Compliance – Enables data residency and regulatory adherence"', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.986336', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d130c908-40d3-4dbb-a0b3-2e70308344a4', 'fc_resources_storage_aws_edge_services_aws_snowball_edge_md', 'fc_resources_storage_aws_edge_services_aws_snowball_edge_md', '**AWS Snowball Edge**

Snowball Edge is like a rugged shipping container full of servers and storage that you can roll into your data center to move or process huge amounts of data.', '**Best Practices:**
• Use OpsHub for simplified device management
• Encrypt all data with KMS before transfer
• Document chain of custody for compliance audits

**Key Insight:**
- Snowball Edge bridges offline migration and edge compute
  - Clustering extends capacity and compute at the edge
  - OpsHub simplifies management for non-CLI users

**Use Case:**
- Large-scale data migration to AWS (hundreds of TBs to PBs)
  - Edge compute for analytics in disconnected environments
  - Disaster recovery and temporary on-premises workloads

**Results:**
- Secure, large-scale data migration to AWS
  - Edge compute capability in disconnected or hybrid environments
  - Auditable, compliant transfer process
t_step-name:
  - Order and receive Snowball Edge device
  - Configure and load data
  - Ship back and ingest into AWS
t_step-description:
  - Request device via AWS console, shipped to site
  - Use OpsHub or CLI to configure storage/compute and load data
  - Return device to AWS for ingestion into S3 or other services
t_step-importance:
  - Ensures physical availability for migration
  - Ensures correct setup for workload or migration
  - Completes migration workflow
t_step-traceability:
  - Logged in AWS order history
  - Documented in migration plan
  - Chain of custody documented
t_step-result:
  - Device arrives at customer site
  - Data securely stored on device
  - Data available in AWS cloud
t_step-example:
  - How long does it take to receive a Snowball Edge device?
  - How do I encrypt data before loading onto Snowball Edge?
  - When will my data appear in S3 after AWS receives the device?

**AWS Services:**
- Storage-Optimized Model – up to petabytes of storage
• Compute-Optimized Model – includes GPU/EC2-like compute power
• Clustering – multiple devices combined for scale-out workloads
• OpsHub – GUI for managing Snow devices
• Encryption – integrated with AWS KMS for secure transfers', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:22.997422', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('feab80f8-a4bb-44e9-8cc1-e4aed797f11a', 'fc_resources_storage_aws_edge_services_aws_snowcone_md', 'fc_resources_storage_aws_edge_services_aws_snowcone_md', '**AWS Snowcone**

Snowcone is like a tough, portable hard drive with built-in compute power that works even when the internet doesn’t.', '**Best Practices:**
• Use DataSync to automate cloud sync when connectivity returns
• Encrypt data locally before transfer
• Document workflows for offline-first operations

**Key Insight:**
- Snowcone is optimized for portability, not scale
  - Ideal for edge scenarios with rugged requirements
  - Sync automation reduces human error in disconnected workflows

**Use Case:**
- Remote field research with intermittent connectivity
  - Military or disaster recovery operations
  - Preprocessing IoT data before cloud sync

**Results:**
- Reliable, portable edge compute and storage
  - Secure data transfer to AWS when connectivity is restored
  - Reduced operational friction in remote environments
t_step-name:
  - Deploy Snowcone in the field
  - Configure storage and compute
  - Sync with AWS
t_step-description:
  - Place device in remote site with power source
  - Set up NFS shares, EBS volumes, and lightweight compute tasks
  - Use DataSync to transfer data when connectivity is available
t_step-importance:
  - Ensures rugged, portable compute/storage availability
  - Provides local storage and processing
  - Ensures cloud integration and durability
t_step-traceability:
  - Logged in deployment checklist
  - Documented in edge deployment notes
  - Policies linked to sync documentation
t_step-result:
  - Device operational in disconnected environment
  - Workloads run locally
  - Data securely transferred to AWS
t_step-example:
  - How do I power Snowcone in a field site without AC?
  - Can I preprocess IoT sensor data before syncing?
  - How do I automate sync when satellite internet is available?

**AWS Services:**
- Rugged Device – small, portable, and durable
• Storage – supports NFS shares and EBS volumes
• DataSync – syncs data when connectivity is available
• Compute – lightweight edge compute for preprocessing
• Power Options – can run on AC or battery', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.007017', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('60fc8d42-1f51-42d3-bc98-f6c47d519601', 'fc_resources_storage_aws_edge_services_aws_snowmobile_md', 'fc_resources_storage_aws_edge_services_aws_snowmobile_md', '**AWS Snowmobile**

Snowmobile is like a massive data-moving truck—literally a container on wheels—that carries entire data centers’ worth of information into AWS.', '**Best Practices:**
• Plan migration timeline months in advance
• Document chain of custody for compliance audits
• Encrypt all data before loading into Snowmobile

**Key Insight:**
- Snowmobile is designed for exabyte-scale, not everyday workloads
  - Security and compliance are as critical as capacity
  - Offline migration avoids bandwidth bottlenecks

**Use Case:**
- Migrating entire data centers to AWS
  - Government or enterprise compliance-driven migrations
  - Disaster recovery for large-scale archives

**Results:**
- Secure, large-scale migration of entire data centers
  - Compliance-ready documentation of transfer process
  - Data available in AWS S3 at exabyte scale
t_step-name:
  - Schedule Snowmobile with AWS
  - Load data into Snowmobile
  - Transport and ingest into AWS
t_step-description:
  - Request service and define migration scope
  - Transfer data securely into container storage systems
  - Snowmobile delivered to AWS data center for ingestion
t_step-importance:
  - Ensures availability and planning
  - Core step for migration execution
  - Completes offline migration workflow
t_step-traceability:
  - Logged in AWS migration plan
  - Documented in chain of custody logs
  - Chain of custody and compliance reports generated
t_step-result:
  - Migration timeline confirmed
  - Data securely stored in Snowmobile
  - Data available in AWS S3
t_step-example:
  - How far in advance should I schedule a Snowmobile migration?
  - What encryption should I use before loading data?
  - When will my 50 PB archive appear in S3 after delivery?

**AWS Services:**
- 45-foot Rugged Container – physically secure, tamper-resistant
• Capacity – up to 100 PB per Snowmobile
• Security – GPS tracking, escort vehicles, 24/7 monitoring
• Transfer – offline bulk migration into AWS S3
• Compliance – chain of custody and audit documentation', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.017401', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d68f13e8-0dd5-48c7-a005-8630817b715e', 'fc_resources_storage_aws_edge_services_aws_storage_gateway_md', 'fc_resources_storage_aws_edge_services_aws_storage_gateway_md', '**AWS Storage Gateway**

Storage Gateway is like a translator that lets your on-premises storage systems speak directly to the AWS cloud for backup and recovery.', '**Best Practices:**
• Use File Gateway for SMB/NFS workloads needing S3 integration
• Automate tape backup migration with Tape Gateway
• Monitor cache hit ratios to optimize performance

**Key Insight:**
- Storage Gateway enables hybrid storage without re-architecting apps
  - Different gateway types map to different legacy workloads
  - Local caching balances performance with cloud durability

**Use Case:**
- Extending on-premises storage to AWS for backup and archiving
  - Disaster recovery with cloud-based replicas
  - Hybrid workloads needing local performance with cloud durability

**Results:**
- Seamless integration of on-premises storage with AWS
  - Reduced backup infrastructure costs
  - Improved disaster recovery readiness
t_step-name:
  - Deploy Storage Gateway appliance
  - Configure gateway type
  - Connect to AWS and enable caching
t_step-description:
  - Install as VM or hardware appliance on-premises
  - Select file, volume, or tape mode based on workload
  - Configure secure connectivity and cache policies
t_step-importance:
  - Establishes hybrid connectivity
  - Ensures correct integration with applications
  - Balances performance and cloud durability
t_step-traceability:
  - Logged in deployment records
  - Documented in hybrid architecture plan
  - Policies linked to workload documentation
t_step-result:
  - Gateway operational in local environment
  - Gateway aligned with workload requirements
  - Hybrid storage integration complete
t_step-example:
  - Should I deploy Storage Gateway as a VM or hardware appliance?
  - Do I need File Gateway for my SMB-based backup system?
  - How do I size cache for a 10 TB backup workload?

**AWS Services:**
- File Gateway – presents NFS/SMB shares backed by S3
• Volume Gateway – block storage volumes with local caching and cloud backup
• Tape Gateway – virtual tape library for backup software integration
• Caching – local cache for frequently accessed data
• Security – encryption in transit and at rest', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.0277', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('29b879ff-4387-40fe-82ce-3771bff31b75', 'fc_resources_storage_aws_storage_automation_automation_infrastructure_as_code_md', 'fc_resources_storage_aws_storage_automation_automation_infrastructure_as_code_md', '**Automation & Infrastructure as Code**

By using CloudFormation or Terraform, teams ensure consistent, secure, and scalable AWS storage deployments that are reproducible and traceable.', '**Best Practices:**
• Modularize templates for reusability and clarity.
• Integrate compliance checks into deployment pipelines.
• Use version control for traceability and rollback.

**Key Insight:**
- IaC ensures repeatability, auditability, and scalability.
  - Automation reduces human error and accelerates delivery.
  - Compliance must be embedded into pipelines, not added later.

**Use Case:**
A financial services company needs to deploy identical, compliant storage environments across multiple regions.

**Results:**
- Faster, consistent deployments across environments.
  - Reduced risk of misconfigurations.
  - Audit-ready infrastructure with version history.

**AWS Services:**
- "AWS CloudFormation - Native IaC service for AWS."
• "Terraform - Multi-cloud IaC tool with modular design."
• "CI/CD Pipelines - Automate deployments and validations."
• "AWS Config - Continuous compliance validation."
• "Git Repositories - Version control for IaC templates."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.037307', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('21fff38f-d348-40ad-8aef-ba2ae6aaeb79', 'fc_resources_storage_aws_storage_automation_continuous_audit_compliance_md', 'fc_resources_storage_aws_storage_automation_continuous_audit_compliance_md', '**Continuous Audit & Compliance**

By leveraging AWS Config and Backup Audit Manager, organizations can maintain ongoing adherence to policies and regulations, reducing compliance risk and audit fatigue.', '**Best Practices:**
• Automate compliance checks instead of relying on manual reviews.
• Align Config rules with industry frameworks (HIPAA, PCI DSS, GDPR).
• Integrate compliance dashboards into executive reporting.

**Key Insight:**
- Continuous compliance reduces audit fatigue and builds trust.
  - Automation ensures real-time detection of drift.
  - Backup validation is as critical as encryption and access control.

**Use Case:**
A financial institution must prove compliance with data retention and encryption policies at all times.

**Results:**
- Faster audits with automated evidence.
  - Reduced compliance risk and penalties.
  - Increased stakeholder confidence in governance.

**AWS Services:**
- "AWS Config - Monitors and evaluates resource configurations."
• "Conformance Packs - Bundled compliance rules for specific frameworks."
• "Backup Audit Manager - Validates backup compliance and retention."
• "CloudTrail - Provides audit logs of API activity."
• "Security Hub - Aggregates compliance findings across services."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.047325', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('44193db2-b55b-44d9-a044-c3b3b8e1b197', 'fc_resources_storage_aws_storage_best_practices_data_locality_compliance_md', 'fc_resources_storage_aws_storage_best_practices_data_locality_compliance_md', '**Data Locality & Compliance**

By leveraging AWS Outposts or S3 on Outposts, organizations ensure data residency and sovereignty requirements are met, aligning with strict compliance regulations.', '**Best Practices:**
• Start with legal and compliance requirements before architecture design.
• Use Outposts for workloads requiring strict residency.
• Continuously audit with Config and CloudTrail.

**Key Insight:**
- Compliance must be designed into architecture, not added later.
  - Outposts and S3 on Outposts provide sovereignty without losing AWS integration.
  - Continuous auditing ensures compliance remains valid over time.

**Use Case:**
A government agency must store citizen data within national borders to comply with data sovereignty laws.

**Results:**
- Verified compliance with residency laws.
  - Reduced regulatory risk and penalties.
  - Hybrid scalability with local sovereignty.

**AWS Services:**
- "AWS Outposts - On-premises AWS infrastructure for data residency."
• "S3 on Outposts - Local object storage with AWS APIs."
• "AWS Config - Continuous compliance monitoring."
• "CloudTrail - Tracks API activity for audit."
• "Compliance Frameworks - GDPR, HIPAA, local sovereignty laws."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.05703', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('944e36b4-70f2-4c56-996e-236c06c7bf35', 'fc_resources_storage_aws_storage_best_practices_hybrid_architecture_patterns_md', 'fc_resources_storage_aws_storage_best_practices_hybrid_architecture_patterns_md', '**Hybrid Architecture Patterns**

By leveraging Snow Family, Outposts, and Storage Gateways, organizations can design hybrid and edge storage solutions that meet compliance, performance, and cost goals.', '**Best Practices:**
• Start with compliance and latency requirements before tool selection.
• Use Storage Gateway for seamless integration with S3.
• Pilot hybrid solutions in limited scope before scaling.

**Key Insight:**
- Hybrid is not a stopgap—it’s a strategic architecture pattern.
  - Edge devices and Outposts enable compliance without sacrificing cloud benefits.
  - Integration with S3 ensures scalability and cost optimization.

**Use Case:**
A multinational company must process sensitive data locally for compliance while still leveraging AWS scalability for analytics.

**Results:**
- Compliance with data residency laws.
  - Improved performance through local processing.
  - Scalable analytics with centralized cloud storage.

**AWS Services:**
- "AWS Outposts - Extends AWS infrastructure on-premises."
• "AWS Snow Family - Edge devices for data transfer and local compute."
• "AWS Storage Gateway - Hybrid cloud storage integration."
• "Direct Connect - Dedicated network link for hybrid workloads."
• "S3 Lifecycle Policies - Automates cost optimization."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.067222', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ae877bf9-e7f4-4153-acb1-1abe05eb0125', 'fc_resources_storage_aws_storage_best_practices_multi_tier_storage_design_md', 'fc_resources_storage_aws_storage_best_practices_multi_tier_storage_design_md', '**Multi-Tier Storage Design**

Automating data movement across S3 tiers with lifecycle policies optimizes cost and ensures performance by aligning storage class with data access patterns.', '**Best Practices:**
• Start with Intelligent-Tiering for unpredictable workloads.
• Regularly review lifecycle policies against business needs.
• Use metrics to validate cost savings.

**Key Insight:**
- Multi-tier storage aligns cost with data value.
  - Lifecycle automation reduces operational burden.
  - Monitoring ensures policies adapt to changing patterns.

**Use Case:**
A media company stores petabytes of video content, but only a fraction is accessed regularly.

**Results:**
- Reduced storage costs without impacting user experience.
  - Predictable retrieval times aligned with business SLAs.
  - Scalable storage strategy for growing datasets.

**AWS Services:**
- "Amazon S3 Storage Classes - Standard, IA, One Zone-IA, Glacier, Glacier Deep Archive."
• "S3 Lifecycle Policies - Automates data transitions."
• "S3 Intelligent-Tiering - Automatically optimizes storage class."
• "CloudWatch Metrics - Tracks access and cost."
• "S3 Storage Lens - Provides visibility into usage and trends."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.07826', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('dd1619e2-126a-400c-aec4-e08e8a48299c', 'fc_resources_storage_aws_storage_best_practices_staying_current_with_aws_storage_updates_md', 'fc_resources_storage_aws_storage_best_practices_staying_current_with_aws_storage_updates_md', '**Staying Current with AWS Storage Updates**

Tracking new volume types, S3 classes, and feature releases ensures storage solutions remain cost-effective, resilient, and aligned with evolving AWS best practices.', '**Best Practices:**
• Subscribe to multiple AWS communication channels.
• Regularly review storage design against new offerings.
• Document and share updates across teams.

**Key Insight:**
- Staying current prevents technical debt and unlocks cost savings.
  - Piloting new features reduces adoption risk.
  - Documentation ensures updates benefit the entire team.

**Use Case:**
A SaaS company wants to reduce costs and improve performance but realizes its storage design is based on outdated AWS services.

**Results:**
- Reduced costs through adoption of new storage classes.
  - Improved performance with updated volume types.
  - Future-proofed architecture aligned with AWS evolution.

**AWS Services:**
- "AWS Blogs - Official announcements and best practices."
• "AWS re:Invent - Annual event for major service updates."
• "AWS Release Notes - Detailed service change logs."
• "AWS Well-Architected Tool - Updated with new best practices."
• "AWS Training & Certification - Keeps teams aligned with evolving services."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.088856', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('bb2dac93-613f-4065-b7bd-d1fcfb24ce24', 'fc_resources_storage_aws_storage_best_practices_well_architected_storage_framework_md', 'fc_resources_storage_aws_storage_best_practices_well_architected_storage_framework_md', '**Well-Architected Storage Framework**

Applying the framework helps teams design storage solutions that are resilient, efficient, and compliant, reducing risks while maximizing value.', '**Best Practices:**
• Regularly run Well-Architected reviews for storage workloads.
• Align storage design with business KPIs, not just technical metrics.
• Document remediation actions and track improvements.

**Key Insight:**
- The framework ensures storage aligns with AWS best practices across all pillars.
  - Continuous reviews prevent drift and inefficiencies.
  - Trade-offs must be explicitly documented and justified.

**Use Case:**
A global enterprise needs to standardize its AWS storage practices across multiple business units.

**Results:**
- Standardized, resilient, and cost-optimized storage design.
  - Reduced audit and compliance risks.
  - Improved trust between engineering and business stakeholders.

**AWS Services:**
- "AWS Well-Architected Tool - Provides structured reviews and recommendations."
• "S3 Lifecycle Policies - Automates data movement across tiers."
• "EBS Snapshots - Ensures data durability and recovery."
• "AWS Config - Validates compliance continuously."
• "CloudWatch Metrics - Tracks performance and cost indicators."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.09951', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('a4ccc6d0-609c-489f-8a0b-d22afba11bb3', 'fc_resources_storage_aws_storage_optimization_observability_metrics_mastery_md', 'fc_resources_storage_aws_storage_optimization_observability_metrics_mastery_md', '**Observability & Metrics Mastery**

Mastering observability in AWS means using CloudWatch and related tools to proactively monitor latency, IOPS, throughput, and burst balance, enabling cost optimization and performance resilience.', '**Best Practices:**
• Always correlate metrics with business KPIs, not just technical thresholds.
• Use anomaly detection in CloudWatch for proactive alerts.
• Continuously refine dashboards to reflect evolving workloads.

**Key Insight:**
- Observability is about connecting metrics to decisions, not just collecting data.
  - Proactive monitoring prevents both cost overruns and downtime.
  - Automation transforms observability into resilience.

**Use Case:**
A company experiences unpredictable storage costs and performance degradation without clear visibility.

**Results:**
- Reduced mean time to resolution (MTTR).
  - Predictable cost management aligned with workload cycles.
  - Increased trust in system reliability.

**AWS Services:**
- "CloudWatch Dashboards - Visualize and correlate metrics."
• "CloudWatch Alarms - Trigger alerts and automated actions."
• "CloudTrail - Track API calls for audit and compliance."
• "Burst Balance Metric - Key for gp2/gp3 EBS performance."
• "Lambda Functions - Automate responses to metric thresholds."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.111224', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('7378afdb-3d5e-4004-97a7-51780909d713', 'fc_resources_storage_aws_storage_optimization_performance_metrics_md', 'fc_resources_storage_aws_storage_optimization_performance_metrics_md', '**Performance Metrics**

By tracking latency, throughput, IOPS, queue length, and bandwidth, engineers can detect inefficiencies early, optimize workloads, and ensure cost-effective, reliable performance.', '**Best Practices:**
• Always establish a baseline before tuning.
• Correlate multiple metrics (latency + queue length) for accurate diagnosis.
• Automate alarms for thresholds to enable proactive response.

**Key Insight:**
- Metrics provide objective evidence for tuning decisions.
  - Correlation across multiple metrics prevents false conclusions.
  - Balancing cost and performance requires continuous monitoring.

**Use Case:**
A team notices inconsistent response times in their application and needs to identify the root cause.

**Results:**
- Stable application performance under peak load.
  - Reduced troubleshooting time due to clear metric baselines.
  - Cost savings by aligning resources with actual demand.

**AWS Services:**
- "CloudWatch - Native AWS monitoring service for metrics collection."
• "EBS Volume Types - Different performance profiles (gp3, io2, st1, sc1)."
• "Provisioned IOPS - Configurable performance for critical workloads."
• "Queue Length - Indicator of pending I/O operations."
• "Throughput - Data transfer rate measurement."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.121218', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('43b0c475-cc6f-4e39-a881-11ad14d929bd', 'fc_resources_storage_aws_storage_optimization_trusted_advisor_cost_explorer_mastery_md', 'fc_resources_storage_aws_storage_optimization_trusted_advisor_cost_explorer_mastery_md', '**Trusted Advisor & Cost Explorer Mastery**

By combining Trusted Advisor checks with Cost Explorer insights, teams can identify misconfigurations, optimize resources, and achieve actionable cost savings while maintaining compliance and performance.', '**Best Practices:**
• Schedule regular Trusted Advisor reviews to catch drift.
• Use Cost Explorer reports to align costs with business units.
• Combine rightsizing with Savings Plans for maximum savings.

**Key Insight:**
- Cost optimization is continuous, not a one-time event.
  - Trusted Advisor highlights inefficiencies, but Cost Explorer quantifies their impact.
  - Combining both tools creates a closed loop of detection, analysis, and action.

**Use Case:**
A company’s AWS bill has grown unpredictably, and leadership demands immediate cost control without sacrificing performance.

**Results:**
- Predictable AWS bills aligned with business goals.
  - Reduced waste from idle or oversized resources.
  - Improved trust with leadership through transparent cost reporting.

**AWS Services:**
- "Trusted Advisor - Provides best practice checks for cost, performance, security, and fault tolerance."
• "Cost Explorer - Visualizes and analyzes AWS spending patterns."
• "Savings Plans - Flexible pricing model for predictable workloads."
• "Reserved Instances - Discounted pricing for long-term commitments."
• "Rightsizing Recommendations - Automated suggestions for optimal instance sizing."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.13293', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ac11e007-ea03-4891-a8f1-bfc0916fb198', 'fc_resources_storage_data_protection_and_recovery_aws_backup_md', 'fc_resources_storage_data_protection_and_recovery_aws_backup_md', '**AWS Backup**

AWS Backup is like a safety net that automatically catches and protects your data so you can restore it when needed.', '**Best Practices:**
• Use backup policies to enforce organization-wide standards
• Enable cross-region backups for disaster recovery
• Monitor compliance with AWS Backup Audit Manager
• Encrypt all backups with KMS

**Key Insight:**
- AWS Backup unifies backup across multiple services
  - Compliance and auditability are built-in features
  - Lifecycle rules optimize cost and retention

**Use Case:**
- Centralized backup management for multi-service workloads
  - Compliance-driven retention policies (HIPAA, GDPR, SOX)
  - Disaster recovery readiness with cross-region backups

**Results:**
- Centralized, automated backup management
  - Compliance-ready audit trails
  - Reliable recovery of workloads across AWS services
t_step-name:
  - Define backup plan
  - Assign resources
  - Monitor and audit
t_step-description:
  - Create schedules, retention, and lifecycle rules
  - Link AWS resources (EBS, RDS, DynamoDB, etc.) to backup plan
  - Use CloudWatch and Backup Audit Manager to track compliance
t_step-importance:
  - Ensures consistent and compliant backups
  - Ensures workloads are protected
  - Ensures adherence to policies and regulations
t_step-traceability:
  - Documented in backup governance plan
  - Logged in backup configuration records
  - Linked to compliance documentation
t_step-result:
  - Backup plan ready for execution
  - Resources included in automated backups
  - Auditable, compliant backup environment
t_step-example:
  - How often should I back up my production database?
  - Which resources should be included in my compliance backup plan?
  - How do I prove my backups meet GDPR retention rules?

**AWS Services:**
- Backup Plans – define schedules, retention, and lifecycle rules
• Vaults – encrypted storage for backups
• Supported Services – EC2, EBS, RDS, DynamoDB, EFS, FSx, Storage Gateway
• Policies – IAM-based access control and compliance enforcement
• Monitoring – CloudWatch metrics and AWS Backup Audit Manager', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.144844', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6b768c40-7b6a-4345-98bd-ed33b670e56b', 'fc_resources_storage_data_protection_and_recovery_cloudendure_dr_md', 'fc_resources_storage_data_protection_and_recovery_cloudendure_dr_md', '**CloudEndure DR**

CloudEndure DR is like a live mirror of your systems in AWS—always up to date and ready to take over if disaster strikes.', '**Best Practices:**
• Test failover regularly to validate recovery readiness
• Define recovery checkpoints aligned with business SLAs
• Encrypt replication traffic and data at rest
• Document failover/failback procedures for audits

**Key Insight:**
- CloudEndure DR provides continuous replication with point-in-time recovery
  - Automated conversion reduces manual intervention during failover
  - Testing is essential to ensure recovery success

**Use Case:**
- Enterprise disaster recovery with minimal downtime
  - Regulatory compliance requiring rapid recovery
  - Hybrid environments needing automated failover

**Results:**
- Reliable disaster recovery with minimal downtime
  - Documented, auditable recovery process
  - Business continuity maintained during outages
t_step-name:
  - Deploy replication agents
  - Configure staging area
  - Test failover
  - Execute failover/failback
t_step-description:
  - Install agents on source servers for continuous replication
  - Define EC2 instance types and networking for replicated workloads
  - Launch workloads in AWS to validate recovery checkpoints
  - Switch workloads to AWS during disaster, return after resolution
t_step-importance:
  - Establishes replication pipeline
  - Ensures readiness for failover
  - Identifies issues before real disaster
  - Maintains business continuity
t_step-traceability:
  - Logged in DR documentation
  - Documented in DR plan
  - Logged in test reports
  - Documented in DR execution logs
t_step-result:
  - Workloads continuously replicated to AWS
  - Staging environment operational
  - Validated recovery process
  - Workloads operational with minimal downtime
t_step-example:
  - How do I install the CloudEndure agent on a Windows server?
  - Which EC2 instance type should I use for staging my SAP workloads?
  - How do I test point-in-time recovery without disrupting production?
  - What steps ensure data consistency when failing back?

**AWS Services:**
- Continuous Replication – near real-t', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.155582', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('3d2d2a24-28ba-4fda-b99b-29a78af415f4', 'fc_resources_storage_data_protection_and_recovery_disaster_recovery_game_days_md', 'fc_resources_storage_data_protection_and_recovery_disaster_recovery_game_days_md', '**Disaster Recovery Game Days**

By simulating failover and failback scenarios, teams validate RTO (Recovery Time Objective) and RPO (Recovery Point Objective) targets, ensuring resilience under real-world conditions.', '**Best Practices:**
• Run Game Days regularly, not just once.
• Involve cross-functional teams (ops, dev, compliance).
• Automate failover where possible to reduce human error.

**Key Insight:**
- Game Days reveal weaknesses that monitoring alone cannot.
  - Recovery objectives must be tested, not assumed.
  - Documentation and iteration are key to resilience.

**Use Case:**
A fintech company must guarantee service continuity during regional outages to maintain customer trust.

**Results:**
- Validated RTO/RPO targets under real-world conditions.
  - Improved confidence in disaster recovery capabilities.
  - Stronger cross-team collaboration during crises.

**AWS Services:**
- "AWS Elastic Disaster Recovery - Automates failover and failback."
• "Route 53 Health Checks - Redirects traffic during outages."
• "CloudEndure - Provides replication and recovery orchestration."
• "AWS Backup - Ensures data durability and recovery validation."
• "Runbooks - Step-by-step guides for recovery execution."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.166626', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('d7fe001c-0adb-40ac-8b26-58ac99523f58', 'fc_resources_storage_data_protection_and_recovery_load_testing_benchmarking_md', 'fc_resources_storage_data_protection_and_recovery_load_testing_benchmarking_md', '**Load Testing & Benchmarking**

By simulating realistic access patterns, teams can validate storage design, choose the right volume types, and ensure applications remain resilient under peak demand.', '**Best Practices:**
• Always test in production-like environments.
• Correlate load test results with CloudWatch metrics for accuracy.
• Automate load tests as part of CI/CD pipelines.

**Key Insight:**
- Load testing validates assumptions and prevents costly surprises.
  - Benchmarking provides measurable targets for optimization.
  - Iteration is key—test, optimize, and retest continuously.

**Use Case:**
An e-commerce platform needs to ensure its storage and compute layers can handle Black Friday traffic without downtime.

**Results:**
- Predictable performance under peak demand.
  - Reduced downtime risk during critical business events.
  - Data-driven decisions for storage and compute provisioning.

**AWS Services:**
- "AWS Fault Injection Simulator - Chaos engineering for resilience validation."
• "Apache JMeter - Open-source load testing tool."
• "Locust - Python-based load testing framework."
• "CloudWatch Metrics - Monitor latency, IOPS, and throughput during tests."
• "EBS Volume Types - Different performance profiles for benchmarking."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.177359', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('497a5b37-5668-4ae7-ae92-8d4e7290ea3f', 'fc_resources_storage_data_protection_and_recovery_security_by_design_md', 'fc_resources_storage_data_protection_and_recovery_security_by_design_md', '**Security by Design**

Embedding encryption, IAM least privilege, and access analysis from the start ensures AWS storage solutions are resilient, compliant, and trustworthy.', '**Best Practices:**
• Apply encryption by default across all storage services.
• Regularly audit IAM roles and policies.
• Automate compliance checks with Config rules.

**Key Insight:**
- Security is most effective when embedded from the start, not bolted on later.
  - Least privilege and encryption are foundational, not optional.
  - Continuous validation ensures compliance is sustained, not assumed.

**Use Case:**
A healthcare provider must store sensitive patient data in AWS while meeting HIPAA compliance.

**Results:**
- Reduced risk of breaches and compliance violations.
  - Faster audits with automated evidence of controls.
  - Increased trust from stakeholders and customers.

**AWS Services:**
- "IAM Policies - Define least privilege access."
• "AWS KMS - Manage encryption keys."
• "S3 Server-Side Encryption - Protect stored data."
• "IAM Access Analyzer - Detect unintended access."
• "AWS Config - Continuous compliance monitoring."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.187607', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('8ad1f4fd-ceb6-4064-b093-4d3dd575610a', 'fc_resources_storage_data_protection_and_recovery_service_snapshots_md', 'fc_resources_storage_data_protection_and_recovery_service_snapshots_md', '**Service Snapshots**

Snapshots are like taking a quick photo of your data at a specific moment—you can always go back to that picture if something goes wrong.', '**Best Practices:**
• Automate snapshots with DLM policies
• Use tags for traceability and cost allocation
• Replicate snapshots across regions for DR readiness

**Key Insight:**
- Snapshots are incremental, reducing storage costs
  - They provide fast, low-impact backups for AWS services
  - Lifecycle automation prevents cost overruns

**Use Case:**
- Protecting EC2 workloads with EBS snapshots
  - Creating restore points before system upgrades
  - Replicating snapshots across regions for disaster recovery

**Results:**
- Reliable point-in-time recovery for AWS workloads
  - Cost-optimized backup strategy with automation
  - Audit-ready snapshot management
t_step-name:
  - Create snapshot
  - Automate lifecycle
  - Replicate for DR
t_step-description:
  - Initiate snapshot of EBS or FSx volume
  - Use DLM to schedule and expire snapshots
  - Copy snapshots to another region or account
t_step-importance:
  - Captures point-in-time state
  - Prevents manual overhead and cost growth
  - Ensures disaster recovery readiness
t_step-traceability:
  - Logged in backup records
  - Documented in lifecycle policies
  - Linked to DR documentation
t_step-result:
  - Snapshot stored in S3
  - Automated snapshot management
  - Redundant, secure backups
t_step-example:
  - How do I snapshot my production EBS volume before an upgrade?
  - How do I set daily snapshots with 30-day retention?
  - How do I copy snapshots to another AWS region?

**AWS Services:**
- EBS Snapshots – incremental backups stored in S3
• FSx Snapshots – file system-level point-in-time copies
• Automation – Data Lifecycle Manager (DLM) for scheduling
• Cross-Region Copy – replicate snapshots for DR
• Encryption – integrated with AWS KMS', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.198565', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('9f26d88f-3e95-4e55-a4c8-e361486a997f', 'fc_resources_storage_s3_classes_s3_glacier_md', 'fc_resources_storage_s3_classes_s3_glacier_md', '**S3 Glacier**

Glacier is like a deep-freezer for your data—cheap to store, but it takes time to thaw when you need it.', '**Best Practices:**
• Use lifecycle policies to transition cold data automatically
• Choose retrieval class based on SLA requirements
• Encrypt all archived data for compliance
• Document retention policies for audits

**Key Insight:**
- Glacier offers the lowest-cost storage for long-term data
  - Retrieval times vary by class, from milliseconds to hours
  - Lifecycle automation ensures cost efficiency

**Use Case:**
- Long-term compliance archives (financial, healthcare, legal)
  - Backup of infrequently accessed datasets
  - Media archives and digital preservation

**Results:**
- Cost-effective archival storage with high durability
  - Automated lifecycle transitions for cold data
  - Compliance-ready archival strategy
t_step-name:
  - Define lifecycle policy
  - Store and secure data
  - Retrieve data when needed
t_step-description:
  - Configure rules to transition objects to Glacier
  - Encrypt and archive data in Glacier storage class
  - Select retrieval option (instant, standard, bulk)
t_step-importance:
  - Automates archival process
  - Ensures compliance and durability
  - Balances cost and recovery time
t_step-traceability:
  - Documented in storage governance plan
  - Logged in compliance documentation
  - Logged in retrieval audit logs
t_step-result:
  - Objects moved to Glacier automatically
  - Data securely archived
  - Data restored from Glacier
t_step-example:
  - When should I transition logs older than 90 days to Glacier?
  - How do I encrypt data before archiving to Glacier?
  - How long will it take to retrieve from Deep Archive?

**AWS Services:**
- Storage Classes – Glacier Instant Retrieval, Flexible Retrieval, Deep Archive
• Retrieval Options – milliseconds, minutes, or hours depending on class
• Durability – 11 nines across multiple AZs
• Lifecycle Policies – automatic transitions from S3 Standard or Intelligent-Tiering
• Security – encryption with KMS, IAM policies, and audit logs', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.209405', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('30e2774e-f18c-49e0-ab7e-d97dba8ed31c', 'fc_resources_storage_s3_classes_s3_governance_tools_md', 'fc_resources_storage_s3_classes_s3_governance_tools_md', '**S3 Governance Tools**

S3 Governance Tools are like security guards and auditors for your storage—they control who gets in, track what happens, and ensure rules are followed.', '**Best Practices:**
• Apply least-privilege IAM and bucket policies
• Enable Access Analyzer to detect misconfigurations
• Use AWS Config rules to enforce compliance automatically
• Monitor CloudTrail and server access logs for anomalies

**Key Insight:**
- Governance tools provide layered security and compliance for S3
  - Continuous monitoring prevents misconfigurations from becoming breaches
  - Auditability is built into S3 governance ecosystem

**Use Case:**
- Enforcing least-privilege access to sensitive data
  - Auditing access for compliance frameworks (HIPAA, GDPR, SOX)
  - Detecting and remediating public bucket exposures

**Results:**
- Secure, compliant, and auditable S3 environment
  - Reduced risk of data exposure
  - Automated enforcement of compliance standards
t_step-name:
  - Define access policies
  - Enable monitoring and analysis
  - Enforce compliance with Config
t_step-description:
  - Configure IAM and bucket policies for least privilege
  - Activate Access Analyzer, CloudTrail, and server access logs
  - Apply AWS Config rules to enforce organizational standards
t_step-importance:
  - Prevents unauthorized access
  - Provides visibility and auditability
  - Ensures continuous compliance
t_step-traceability:
  - Documented in security governance plan
  - Linked to compliance documentation
  - Logged in compliance reports
t_step-result:
  - Access restricted to intended users
  - Continuous monitoring of access and activity
  - Automated remediation of non-compliant resources
t_step-example:
  - How do I restrict access to a bucket for a single application role?
  - How do I detect if a bucket becomes public?
  - How do I enforce encryption on all S3 buckets?

**AWS Services:**
- IAM Policies – fine-grained access control for users and roles
• Bucket Policies – resource-level access rules
• Access Analyzer – detects overly permissive access
• AWS Config Rules – enforce compliance with organizational standards
• CloudTrail – logs all API activi', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.219054', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('29e3d54b-b7fd-435c-9a04-2a09e47c6802', 'fc_resources_storage_s3_classes_s3_intelligent_tiering_md', 'fc_resources_storage_s3_classes_s3_intelligent_tiering_md', '**S3 Intelligent-Tiering**

Intelligent-Tiering is like a smart warehouse that automatically shifts boxes between shelves, back rooms, and deep storage depending on how often you need them.', '**Best Practices:**
• Use Intelligent-Tiering for datasets with unpredictable access
• Exclude very small objects (<128 KB) to avoid monitoring overhead
• Combine with lifecycle rules for compliance-driven retention
• Monitor cost savings with S3 Storage Lens

**Key Insight:**
- Intelligent-Tiering automates cost optimization without performance trade-offs
  - Archive tiers extend savings for rarely accessed data
  - Monitoring fees must be considered in cost analysis

**Use Case:**
- Workloads with unpredictable or changing access patterns
  - Data lakes where usage varies over time
  - Long-term datasets where some objects remain hot, others cold

**Results:**
- Reduced storage costs without manual lifecycle management
  - Seamless access to frequently used data
  - Compliance-ready storage with automated tiering
t_step-name:
  - Enable Intelligent-Tiering on bucket or object
  - Monitor access patterns
  - Retrieve archived data
t_step-description:
  - Apply storage class at upload or via lifecycle rule
  - AWS tracks object usage and moves data between tiers
  - Access objects from archive tiers with expected retrieval times
t_step-importance:
  - Activates automated tiering
  - Ensures cost optimization
  - Ensures availability when needed
t_step-traceability:
  - Logged in storage configuration records
  - Documented in cost monitoring reports
  - Logged in retrieval audit logs
t_step-result:
  - Objects monitored for access patterns
  - Objects automatically shifted to optimal tier
  - Data restored from archive
t_step-example:
  - How do I enable Intelligent-Tiering for my data lake bucket?
  - How do I confirm objects moved to the infrequent access tier?
  - How long will it take to retrieve from Deep Archive?

**AWS Services:**
- Frequent Access Tier – for hot data
• Infrequent Access Tier – for less-used data
• Archive Instant Access – millisecond retrieval at lower cost
• Archive Access & Deep Archive – lowest-cost tiers with retrieval delays
• Monitorin', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.229861', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6cf268c3-f5ed-4994-9524-23dee5e94862', 'fc_resources_storage_s3_classes_s3_standard_md', 'fc_resources_storage_s3_classes_s3_standard_md', '**S3 Standard**

S3 Standard is like a high-speed library shelf—your data is always available instantly, no matter how often you need it.', '**Best Practices:**
• Use S3 Standard for hot data requiring frequent access
• Apply lifecycle policies to transition older data to IA or Glacier
• Enable versioning and encryption for compliance and durability
• Monitor usage with S3 Storage Lens

**Key Insight:**
- S3 Standard is the default, high-performance storage class
  - Ideal for hot data and frequent access workloads
  - Lifecycle policies optimize costs over time

**Use Case:**
- Hosting static websites and web content
  - Storing frequently accessed application data
  - Data lakes and analytics pipelines
  - Backup and restore for active datasets

**Results:**
- Reliable, low-latency access to frequently used data
  - Optimized storage costs with lifecycle management
  - Compliance-ready storage with encryption and versioning
t_step-name:
  - Create S3 bucket
  - Store objects in S3 Standard
  - Apply lifecycle policies
t_step-description:
  - Define bucket name, region, and access policies
  - Upload files directly or via API/SDK
  - Transition older data to IA or Glacier
t_step-importance:
  - Establishes storage container
  - Provides frequent access storage
  - Optimizes cost without losing durability
t_step-traceability:
  - Documented in architecture plan
  - Logged in application deployment scripts
  - Linked to compliance documentation
t_step-result:
  - Bucket ready for object storage
  - Objects available with millisecond latency
  - Cost-efficient storage management
t_step-example:
  - Should I enable versioning when creating a new bucket?
  - How do I upload application logs to S3 Standard?
  - When should I move data from Standard to Glacier?

**AWS Services:**
- Durability – 11 nines (99.999999999%) across multiple AZs
• Availability – 99.99% SLA for frequent access
• Latency – millisecond retrieval times
• Storage Model – no minimum size or duration requirements
• Integration – native with AWS services (EC2, Lambda, Athena, etc.)', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.240641', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('9c342999-467e-41bf-8f1e-47d86db903f9', 'fc_resources_storage_storage_fundamentals_aws_storage_models_md', 'fc_resources_storage_storage_fundamentals_aws_storage_models_md', '**AWS Storage Models**

"Think of AWS storage models like different types of containers: a hard drive (block), a shared folder (file), and a giant warehouse with labeled boxes (object)."', '**Best Practices:**
• Match storage model to workload type (transactional, shared, archival)
• Use lifecycle policies to optimize cost in object storage
• Monitor performance and adjust capacity proactively

**Key Insight:**
- Block = performance, File = collaboration, Object = scale
  - Consumption vs. allocation defines billing and efficiency
  - Metadata in object storage enables advanced search and compliance

**Use Case:**
- Block storage for databases and transactional workloads
  - File storage for shared Linux applications and content repositories
  - Object storage for backups, media, analytics, and compliance archives

**Results:**
- Clear mapping of workloads to storage models
  - Optimized cost-performance balance
  - Audit-ready documentation of storage decisions
t_step-name:
  - Identify workload requirements
  - Select storage model
  - Apply cost and lifecycle policies
t_step-description:
  - Define performance, durability, and access needs
  - Choose block, file, or object based on workload
  - Configure lifecycle rules, monitoring, and scaling
t_step-importance:
  - Prevents misalignment of storage type
  - Ensures efficiency and compliance
  - Reduces waste and ensures compliance
t_step-traceability:
  - Links workload to storage model
  - Decision documented in architecture notes
  - Policies linked to workload documentation
t_step-result:
  - Clear workload-to-storage mapping
  - Storage model assigned
  - Optimized and auditable storage usage
t_step-example:
  - Should I use EBS or S3 for a database backup?
  - Do I need shared file access for multiple EC2 instances?
  - When should I transition S3 data to Glacier?

**AWS Services:**
- Block Storage – fixed-size volumes attached to compute, low-latency
• File Storage – hierarchical directories, shared access, POSIX compliance
• Object Storage – flat namespace, metadata-rich, scalable to exabytes
• Consumption Model – pay for what you use (consumed)
• Allocation Model – reserve or provision capa', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.251284', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('502cb04d-d050-43cf-a9b5-3d8edcea0e78', 'fc_resources_storage_storage_fundamentals_block_storage_ebs_md', 'fc_resources_storage_storage_fundamentals_block_storage_ebs_md', '**Block Storage EBS**

EBS is like a virtual hard drive you can attach to your cloud server—fast, reliable, and resizable.', '**Best Practices:**
• Use gp3 for general workloads, io2 for mission-critical databases
• Automate snapshot policies with Data Lifecycle Manager (DLM)
• Enable encryption by default for compliance

**Key Insight:**
- EBS is persistent, unlike ephemeral instance store
  - Snapshots are incremental, reducing backup costs
  - Elastic Volumes allow scaling without downtime

**Use Case:**
- Running relational or NoSQL databases
  - Hosting enterprise applications with predictable I/O
  - Storing logs or transactional data requiring persistence

**Results:**
- Reliable, persistent storage for EC2 workloads
  - Optimized cost-performance balance with correct volume type
  - Automated, auditable backup and recovery strategy
t_step-name:
  - Create an EBS volume
  - Attach volume to EC2 instance
  - Configure snapshots and lifecycle policies
t_step-description:
  - Define size, type, and availability zone
  - Mount volume at OS level
  - Automate backups with DLM
t_step-importance:
  - Ensures correct provisioning for workload
  - Provides persistent storage to workload
  - Ensures compliance and recovery readiness
t_step-traceability:
  - Documented in infrastructure templates
  - Logged in deployment scripts
  - Policies linked to workload documentation
t_step-result:
  - Volume ready for attachment
  - Application can read/write to EBS
  - Incremental, cost-efficient backups
t_step-example:
  - Do I need gp3 or io2 for my production database?
  - How do I mount an additional volume for logs?
  - When should I schedule daily vs. hourly snapshots?

**AWS Services:**
- Volume Types – SSD (gp3, io2) and HDD (st1, sc1)
• Provisioned IOPS – consistent performance for critical workloads
• Snapshots – incremental backups stored in S3
• Encryption – integrated with AWS KMS for data security
• Elastic Volumes – resize and change type without downtime', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.263487', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4a33beb1-5784-42bb-86c0-82cf6e23ebc9', 'fc_resources_storage_storage_fundamentals_file_storage_efs_md', 'fc_resources_storage_storage_fundamentals_file_storage_efs_md', '**File Storage EFS**

EFS is like a shared network drive that automatically grows as you add more files, without needing to resize it.', '**Best Practices:**
• Use lifecycle management to move infrequently accessed files to IA class
• Mount EFS across multiple AZs for high availability
• Monitor throughput and adjust provisioned mode when needed

**Key Insight:**
- EFS scales automatically, no need to pre-provision
  - Supports concurrent access from thousands of EC2 instances
  - Lifecycle policies reduce costs for cold data

**Use Case:**
- Shared content repositories for web applications
  - Development environments requiring concurrent access
  - Big data and analytics pipelines with distributed processing

**Results:**
- Seamless, shared file system for Linux workloads
  - Scalable storage that grows with application demand
  - Cost-optimized storage with lifecycle management
t_step-name:
  - Create EFS file system
  - Configure mount targets and security groups
  - Enable lifecycle management
t_step-description:
  - Define performance, throughput, and availability settings
  - Enable NFS access across subnets and AZs
  - Transition infrequently accessed files to IA class
t_step-importance:
  - Ensures correct configuration for workload
  - Ensures secure and reliable connectivity
  - Optimizes cost without losing durability
t_step-traceability:
  - Documented in infrastructure templates
  - Logged in deployment scripts
  - Policies linked to workload documentation
t_step-result:
  - File system ready for mounting
  - EC2 instances can mount EFS
  - Reduced storage costs
t_step-example:
  - Should I use General Purpose or Max I/O mode for my analytics cluster?
  - Why can’t my EC2 instances connect to EFS?
  - When should I move files to Infrequent Access?

**AWS Services:**
- NFSv4 Protocol – standard file system access for Linux workloads
• Performance Modes – General Purpose vs. Max I/O
• Throughput Modes – Bursting vs. Provisioned
• Storage Classes – Standard and Infrequent Access (IA)
• Regional Availability – Multi-AZ replication for durability', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.274938', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0bb379d4-e197-4318-821b-c88a0790309b', 'fc_resources_storage_storage_fundamentals_object_storage_s3_md', 'fc_resources_storage_storage_fundamentals_object_storage_s3_md', '**Object Storage S3**

S3 is like a massive online warehouse where every item (object) is stored in a labeled box (bucket) and can be retrieved anytime, anywhere.', '**Best Practices:**
• Enable versioning to protect against accidental deletions
• Apply lifecycle policies to optimize storage costs
• Use encryption (SSE-S3, SSE-KMS) for compliance
• Monitor with CloudWatch and S3 Storage Lens

**Key Insight:**
- S3 is the backbone of AWS storage, scalable and durable
  - Storage classes allow fine-grained cost optimization
  - Lifecycle policies automate data management

**Use Case:**
- Backup and archival storage with lifecycle transitions
  - Hosting static websites and content delivery
  - Data lakes for analytics and machine learning
  - Compliance storage with WORM (write once, read many)

**Results:**
- Secure, scalable, and cost-optimized object storage
  - Automated lifecycle transitions for compliance and efficiency
  - Reliable data lake foundation for analytics
t_step-name:
  - Create an S3 bucket
  - Upload and manage objects
  - Apply lifecycle and security policies
t_step-description:
  - Define bucket name, region, and access settings
  - Store files with metadata and unique keys
  - Configure transitions, expirations, and encryption
t_step-importance:
  - Establishes logical container for objects
  - Core storage action for workloads
  - Ensures compliance, cost optimization, and security
t_step-traceability:
  - Documented in infrastructure templates
  - Logged in deployment or migration scripts
  - Policies linked to workload documentation
t_step-result:
  - Bucket ready for object storage
  - Objects accessible via API or console
  - Automated, auditable storage management
t_step-example:
  - Should I enable versioning when creating a new bucket?
  - How do I upload large datasets efficiently?
  - When should I transition data to Glacier Deep Archive?

**AWS Services:**
- Buckets – logical containers for objects
• Objects – data files with metadata and unique keys
• Storage Classes – Standard, IA, One Zone-IA, Glacier, Glacier Deep Archive
• Lifecycle Policies – automate transitions and expirations
• Replicatio', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.285804', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('f678d909-6116-46ac-87c0-d29ce39f8ab6', 'fc_aws_exam_resources_provisioning_catalog_lifecycle_management_md', 'fc_aws_exam_resources_provisioning_catalog_lifecycle_management_md', '**Catalog Lifecycle Management**

Managing the lifecycle of Service Catalog products ensures compliance, discoverability, and consistent deployment of approved infrastructure across the organization. Catalog lifecycle management is like a library system, where books (templates) are versioned, cataloged, and retired in an orderly way.', '**Best Practices:**
• 1. Align product versioning with organizational release cycles.
• 2. Use change sets for every update to ensure traceability.
• 3. Retire outdated products systematically to prevent drift.

**Key Insight:**
- 1. Lifecycle management ensures catalogs remain relevant and compliant.
  - 2. Versioning and retirement prevent outdated infrastructure from being deployed.
  - 3. Change sets provide audit-ready traceability.

**Use Case:**
A global enterprise needs to maintain a catalog of approved infrastructure templates that evolve with security and compliance requirements.

**Results:**
- 1. Success means catalogs evolve with compliance and business needs.
  - 2. Failure means outdated, insecure, or non-compliant infrastructure persists.

**AWS Services:**
- "Products - Packaged CloudFormation templates"
• "Portfolios - Collections of products grouped by compliance or business unit"
• "Change Sets - Previews of updates before execution"
• "update-stack - Command to apply template changes"
• "Constraints - Enforce IAM permissions and compliance rules"', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.297705', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ea1ad2dc-4683-416a-baed-0cdc50f44392', 'fc_aws_exam_resources_provisioning_cloudformation_template_anatomy_md', 'fc_aws_exam_resources_provisioning_cloudformation_template_anatomy_md', '**CloudFormation Template Anatomy**

Templates provide a structured, reusable, and auditable way to define AWS resources, ensuring consistency, compliance, and cost control across environments. A CloudFormation template is like a blueprint for a building, defining every wall, door, and system before construction begins.', '**Best Practices:**
• 1. Use version control (Git/S3) for template storage and auditing.
• 2. Validate templates with `cfn-lint` before deployment.
• 3. Modularize with nested stacks for maintainability.

**Key Insight:**
- 1. Templates are the foundation of consistent, auditable infrastructure.
  - 2. Modular design reduces risk and improves maintainability.
  - 3. Validation tools prevent costly deployment errors.

**Use Case:**
A company needs to deploy a secure, compliant VPC across multiple accounts without manual configuration.

**Results:**
- 1. Success means repeatable, compliant deployments across accounts.
  - 2. Failure means inconsistent environments, compliance risks, and wasted costs.

**AWS Services:**
- "Resources - Core AWS services defined in the template"
• "Parameters - Inputs for customization"
• "Outputs - Exported values for cross-stack use"
• "Mappings - Region or environment-specific values"
• "Conditions - Logic for conditional resource creation"
• "Intrinsic Functions;; - !Ref, !Sub, !GetAtt, !Join for dynamic references"
• "Nested Stacks;; - Modular sub-templates for reuse"', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.308834', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4598aae0-4e81-48c2-a039-5cd432604f07', 'fc_aws_exam_resources_provisioning_modular_stack_composition_md', 'fc_aws_exam_resources_provisioning_modular_stack_composition_md', '**Modular Stack Composition**

Breaking templates into modular components improves maintainability, scalability, and traceability, while enabling reuse across projects and accounts. Modular stack composition is like building with LEGO blocks, where each piece is reusable, interchangeable, and designed to fit into a larger structure.', '**Best Practices:**
• 1. Break large templates into nested stacks for clarity and reuse.
• 2. Store modules in version-controlled repositories for auditability.
• 3. Use outputs and imports for clean cross-stack communication.

**Key Insight:**
- 1. Modular composition enhances reuse, governance, and maintainability.
  - 2. Outputs and imports create semantic traceability across stacks.
  - 3. Version control ensures consistency and audit readiness.

**Use Case:**
A company wants to standardize infrastructure deployments across multiple teams while avoiding duplication.

**Results:**
- 1. Success means reusable, auditable, and scalable infrastructure modules.
  - 2. Failure means fragmented, inconsistent, and hard-to-maintain templates.

**AWS Services:**
- "Nested Stacks - Sub-templates for modular reuse"
• "Modules - Packaged reusable components stored in repositories"
• "Outputs - Exported values for cross-stack references"
• "!ImportValue - Intrinsic function for linking stacks"
• "Macros and Transforms - Extend template functionality"
• "S3 Repositories - Storage for versioned templates"', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.319813', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('23b4da4a-9bd3-4171-8de3-102e379627ee', 'fc_aws_exam_resources_provisioning_service_catalog_roles_md', 'fc_aws_exam_resources_provisioning_service_catalog_roles_md', '**Service Catalog Roles**

summary:: By separating administrator and end-user roles, Service Catalog enforces compliance, prevents unauthorized access, and enables secure, scalable infrastructure provisioning. Service Catalog roles are like traffic controllers, ensuring only authorized pilots can launch approved flights.', 'summary:: By separating administrator and end-user roles, Service Catalog enforces compliance, prevents unauthorized access, and enables secure, scalable infrastructure provisioning. Service Catalog roles are like traffic controllers, ensuring only authorized pilots can launch approved flights.', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.331004', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('58414dbc-ad9d-425c-a427-d689e3e4c57c', 'fc_aws_exam_resources_provisioning_stack_lifecycle_operations_md', 'fc_aws_exam_resources_provisioning_stack_lifecycle_operations_md', '**Stack Lifecycle Operations**

summary:: Stack lifecycle operations ensure that infrastructure changes are consistent, traceable, and reversible, reducing risk and enabling multi-account governance. A CloudFormation stack is like a living project plan, where each update, rollback, or deletion reflects the state of your infrastructure.', 'summary:: Stack lifecycle operations ensure that infrastructure changes are consistent, traceable, and reversible, reducing risk and enabling multi-account governance. A CloudFormation stack is like a living project plan, where each update, rollback, or deletion reflects the state of your infrastructure.', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.342285', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('dcafc02c-2fc0-408d-a045-332b71ad6a2c', 'fc_aws_exam_resources_provisioning_template_validation_issues_md', 'fc_aws_exam_resources_provisioning_template_validation_issues_md', '**Template Validation Issues**

summary:: Validation ensures CloudFormation templates are syntactically correct, logically consistent, and compliant with AWS standards, preventing costly deployment failures. Template validation is like a pre-flight checklist—if skipped, the infrastructure may crash before takeoff.', 'summary:: Validation ensures CloudFormation templates are syntactically correct, logically consistent, and compliant with AWS standards, preventing costly deployment failures. Template validation is like a pre-flight checklist—if skipped, the infrastructure may crash before takeoff.', 'Deployment', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:06:23.352784', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('05576538-6855-405d-b652-7dc3382bcbf9', 'fc_aws_exam_resources_serverless_scaling_constraints_md', 'fc_aws_exam_resources_serverless_scaling_constraints_md', '**Scaling constraints**

summary:: Scaling constraints define the boundaries of serverless elasticity. Think of them as the guardrails on a highway—without them, traffic (requests) could overwhelm downstream systems. Reflect: are your workloads tuned to respect concurrency limits and downstream capacity, or do they risk hitting invisible walls?', 'summary:: Scaling constraints define the boundaries of serverless elasticity. Think of them as the guardrails on a highway—without them, traffic (requests) could overwhelm downstream systems. Reflect: are your workloads tuned to respect concurrency limits and downstream capacity, or do they risk hitting invisible walls?', 'Development', '{}', 2.18, 1, 1, '2026-01-14 04:34:59.447754', '2026-01-15 04:34:59.447754', '2026-01-14 00:06:22.309123', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('5c88c54b-debe-41c8-b3d7-67353136a5ad', 'fc_aws_exam_resources_serverless_security_compliance_patterns_md', 'fc_aws_exam_resources_serverless_security_compliance_patterns_md', '**Security compliance patterns**

"Security compliance patterns ensure serverless systems meet regulatory and organizational standards. Think of them as the seatbelts of cloud architecture: invisible when everything works, but critical when risks arise. Reflect: are your workloads proactively aligned with compliance frameworks, or do you scramble to fix gaps after audits?"', '**Best Practices:**
• Enforce least privilege with IAM policies.
• Encrypt all sensitive data at rest and in transit.
• Enable logging and auditing for accountability.

**Key Insight:**
- Compliance must be proactive, not reactive.
  - Encryption and least privilege are foundational.
  - Logging and auditing ensure accountability.

**Use Case:**
A healthcare provider must process patient data under HIPAA regulations using serverless services. How can compliance patterns ensure both innovation and regulatory adherence?

**Results:**
- Audit-ready, compliant serverless workflows.
  - Reduced risk of breaches and fines.
  - Increased trust with regulators and customers.

**AWS Services:**
- "IAM - Enforces least privilege access."
• "KMS - Manages encryption keys."
• "CloudTrail - Records API calls for auditing."
• "Config ;; Tracks resource changes for compliance."
• "Shield/WAF ;; Protects against DDoS and web attacks."', 'Development', '{}', 1.96, 1, 1, '2026-01-14 05:16:40.195381', '2026-01-15 05:16:40.195381', '2026-01-14 00:06:22.318782', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('b6ebfcad-1067-4f69-b117-6d8a37e7e50d', 'fc_resources_observability_ssm_aws_systems_manager_automation_md', 'fc_resources_observability_ssm_aws_systems_manager_automation_md', '**Aws Systems Manager Automation**

- step-name:: Select or create SSM document - step-description:: Use AWS-managed runbooks or develop custom automation documents. - step-importance:: Provides the blueprint for automation. - step-result:: Document ready for execution. - step-pitfalls:: Syntax errors or unsupported actions. - step-traceability:: Document version control. - step-example:: Using `AWS-StopEC2Instance` managed document.', '- step-name:: Select or create SSM document - step-description:: Use AWS-managed runbooks or develop custom automation documents. - step-importance:: Provides the blueprint for automation. - step-result:: Document ready for execution. - step-pitfalls:: Syntax errors or unsupported actions. - step-traceability:: Document version control. - step-example:: Using `AWS-StopEC2Instance` managed document.', 'Troubleshooting and Optimization', '{}', 2.18, 1, 1, '2026-01-14 14:48:46.578451', '2026-01-15 14:48:46.578451', '2026-01-14 00:06:21.006202', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('8e272970-277c-4afa-838f-7c5d561bfecf', 'fc_resources_security_aws_governance_and_multi_account_aws_governance_and_multi_account_md', 'fc_resources_security_aws_governance_and_multi_account_aws_governance_and_multi_account_md', '**AWS Governance and Multi-Account**

summary:: AWS Organizations allows programmatic or console-based creation and management of AWS accounts, grouping them into Organizational Units (OUs), and applying organization-wide policies such as Service Control Policies AWS. It integrates with security, compliance, and cost governance services, and supports delegated administration for distributed operations.', 'summary:: AWS Organizations allows programmatic or console-based creation and management of AWS accounts, grouping them into Organizational Units (OUs), and applying organization-wide policies such as Service Control Policies AWS. It integrates with security, compliance, and cost governance services, and supports delegated administration for distributed operations.', 'Security', '{}', 1.96, 1, 1, '2026-01-14 05:16:43.567202', '2026-01-15 05:16:43.567202', '2026-01-14 00:05:53.518705', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6771336b-51cf-4b7a-beaf-f2a94b234e7d', 'fc_developer_associate_1_development_apps_api_gateway_integrations_md', 'fc_developer_associate_1_development_apps_api_gateway_integrations_md', '**API gateway integrations**

API Gateway integrations define how APIs connect to backends—whether directly, through Lambda, or via mock responses. Like a translator between two languages, it ensures requests and responses are understood correctly. Reflect: do your APIs use the right integration type for their workload?', '**Best Practices:**
• Use AWS_PROXY for Lambda flexibility.
• Apply stage variables for environment routing.
• Enforce validation with mapping templates.

**Key Insights:**
• Integration types define backend communication.
• Stage variables simplify environment management.

**Common Pitfalls:**
• Avoid hardcoding environment configs; use stage variables.
• Do not skip validation; invalid inputs cause failures.
• Avoid ignoring throttling; APIs risk overload.

**AWS Services/Tools:**
• "AWS_PROXY integration;; - Passes full event object to Lambda."
• "HTTP_PROXY integration;; - Direct backend forwarding."
• "Mock integration;; - Simulates responses for testing."
• "Stage variables - Route to environment-specific resources."
• "Mapping templates - Transform requests/responses."', 'Development', '{}', 2.36, 6, 2, '2026-01-14 15:08:24.700374', '2026-01-20 15:08:24.700374', '2026-01-13 22:44:51.632024', 2);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ad37f04c-7a6a-4c59-ada0-59752e1470de', 'fc_resources_networking_application_networking_aws_app_mesh_md', 'fc_resources_networking_application_networking_aws_app_mesh_md', '**Aws App Mesh**

AWS App Mesh helps microservices talk to each other reliably and securely. It gives you tools to control traffic, see what’s happening between services, and enforce security—without changing your application code.', '**Best Practices:**
• Use mTLS for all service-to-service communication.
• Define clear routing rules for canary and blue/green deployments.
• Integrate with CloudWatch, X-Ray, and Prometheus for observability.

**Key Insight:**
- App Mesh decouples service communication logic from application code.
  - It enables fine-grained traffic shaping and zero-trust networking.

**Use Case:**
- Implementing canary or blue/green deployments for microservices.
  - Enforcing mTLS encryption between services.
  - Gaining visibility into service-to-service latency and errors.

**Results:**
- Reliable, secure, and observable service-to-service communication.
  - Easier troubleshooting and controlled deployments.

**AWS Services:**
- "Virtual Service – Logical abstraction of a service."
• "Virtual Node – Represents a specific task group or service instance."
• "Virtual Router – Routes traffic between virtual services."
• "Routes – Define traffic matching and forwarding rules."
• "Envoy Proxy – Sidecar proxy that handles communication."
• "Observability – Metrics, logs, and traces for service interactions."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.846167', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('04a2ef26-780c-4f8c-9ce6-77b0d45f204e', 'fc_resources_networking_application_networking_aws_cloud_map_md', 'fc_resources_networking_application_networking_aws_cloud_map_md', '**Aws Cloud Map**

AWS Cloud Map keeps track of where your application’s resources are and how to reach them. It lets services find each other automatically, even if their locations change.', '**Best Practices:**
• Use meaningful namespace and service names for clarity.
• Leverage attributes for advanced routing logic.
• Integrate health checks to remove unhealthy instances automatically.

**Key Insight:**
- Cloud Map reduces operational overhead by automating service discovery.
  - It supports both DNS-based and API-based lookups.

**Use Case:**
- Service discovery for microservices in ECS or EKS.
  - Dynamic endpoint resolution for multi-region deployments.
  - Tracking metadata for resources to enable intelligent routing.

**Results:**
- Applications adapt automatically to infrastructure changes.
  - Reduced downtime from manual endpoint updates.

**AWS Services:**
- "Namespace – Logical grouping of service names."
• "Service – Logical representation of a resource or endpoint."
• "Service Instance – Specific resource registered under a service."
• "Attributes – Metadata describing service instances."
• "Health Checks – Monitor instance availability."
• "Integration – Works with ECS, EKS, EC2, and on-premises resources."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.858211', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('918aa213-93c8-4da3-a112-64d14bfd0e75', 'fc_resources_networking_application_networking_amazon_api_gateway_md', 'fc_resources_networking_application_networking_amazon_api_gateway_md', '**Amazon Api Gateway**

API Gateway acts as the front door for your applications to access data, business logic, or functionality from your backend services. It handles traffic management, authorization, and monitoring, letting you focus on your APIs instead of infrastructure.', '**Best Practices:**
• Use throttling and caching to improve performance and protect backends.
• Implement least-privilege access with IAM and authorizers.
• Use stages for dev, test, and prod with separate configurations.

**Key Insight:**
- API Gateway abstracts API management, scaling, and security.
  - It supports multiple protocols and integration patterns.

**Use Case:**
- Exposing microservices securely to external clients.
  - Providing a unified API layer for multiple backend systems.
  - Enabling real-time chat or IoT communication with WebSockets.

**Results:**
- Secure, scalable API endpoints with minimal operational overhead.
  - Improved developer productivity and API governance.

**AWS Services:**
- "REST API – Traditional request/response API model."
• "HTTP API – Lower-latency, cost-effective API option for HTTP workloads."
• "WebSocket API – Real-time, bidirectional communication."
• "Integration Types – AWS Lambda, HTTP endpoints, AWS services."
• "Stages and Deployments – Versioning and environment separation."
• "Security – IAM, Cognito, Lambda authorizers, API keys."
• "Monitoring – CloudWatch metrics, execution logs, X-Ray tracing."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.868998', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('77592a0d-5023-4dfb-b944-6f51cf9358aa', 'fc_resources_networking_application_networking_elastic_load_balancer_selection_md', 'fc_resources_networking_application_networking_elastic_load_balancer_selection_md', '**Elastic Load Balancer Selection**

ELB selection is about matching the right load balancer type to your application’s traffic patterns, protocols, and performance goals.', '**Best Practices:**
• Match ELB type to workload protocol and routing needs.
• Enable cross-zone load balancing for even traffic distribution.
• Monitor ELB metrics in CloudWatch.
• Use HTTPS listeners with TLS termination for security.

**Key Insight:**
- Each ELB type is optimized for specific traffic patterns and protocols.
  - Target group health checks are critical for availability.

**Use Case:**
- Using ALB for microservices with path-based routing.
  - Using NLB for high-throughput TCP workloads.
  - Using GLB to insert security appliances into traffic flow.

**Results:**
- Improved application availability and scalability.
  - Optimized routing and performance for each workload type.

**AWS Services:**
- "Application Load Balancer (ALB) – Layer 7, HTTP/HTTPS, advanced routing, WebSockets, HTTP/2."
• "Network Load Balancer (NLB) – Layer 4, TCP/UDP, ultra-low latency, static IPs."
• "Gateway Load Balancer (GLB) – Layer 3, deploys and scales virtual appliances inline."
• "Classic Load Balancer (CLB) – Legacy, supports Layer 4 and Layer 7, limited features."
• "Target Groups – Logical grouping of endpoints for routing."
• "Listeners – Define protocol and port for incoming traffic."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.87915', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('2397fcb7-fa44-4a17-ba0a-9cc521a90a78', 'fc_resources_networking_network_foundations_cidr_planning_md', 'fc_resources_networking_network_foundations_cidr_planning_md', '**Cidr Planning**

CIDR planning is the process of choosing non-overlapping IP ranges that allow for future growth, efficient routing, and integration with other networks.', '**Best Practices:**
• Reserve larger blocks for future expansion.
• Use IPAM for centralized tracking.
• Document CIDR allocations in a shared repository.
• Avoid using public IP ranges internally.

**Key Insight:**
- Overlapping CIDRs block VPC peering and complicate routing.
  - IPAM simplifies multi-account, multi-region IP management.

**Use Case:**
- Designing a multi-VPC architecture with Transit Gateway.
  - Integrating AWS VPCs with on-premises networks via Direct Connect or VPN.

**Results:**
- Conflict-free, scalable network addressing plan.
  - Simplified routing and integration.

**AWS Services:**
- "VPC CIDR Block – Primary IP range for a VPC."
• "Secondary CIDR Block – Additional IP ranges for expansion."
• "Subnet CIDR – Subdivisions of the VPC CIDR for workload segmentation."
• "IP Address Management (IPAM) – AWS service for centralized IP planning."
• "Overlapping CIDR Detection – Prevents peering and TGW conflicts."
• "Route Table Design – Aligns with CIDR segmentation."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.023821', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('634daba6-e65a-4a7e-ad21-c16ec69e693b', 'fc_resources_networking_application_networking_elastic_load_balancer_types_md', 'fc_resources_networking_application_networking_elastic_load_balancer_types_md', '**Elastic Load Balancer Types**

"AWS ELB spreads traffic across resources to improve availability and scalability. There are different types for different needs: ALB for HTTP/HTTPS, NLB for TCP/UDP, GLB for Layer 3, and CLB as a legacy option."', '**Best Practices:**
• Use the right ELB type for the protocol and performance needs.
• Enable cross-zone load balancing for even traffic distribution.
• Monitor ELB metrics in CloudWatch.

**Key Insight:**
- Each ELB type is optimized for specific OSI layers and use cases.
  - Target group health checks are critical for availability.

**Use Case:**
- Using ALB to route API requests based on URL paths.
  - Using NLB for ultra-low latency TCP traffic.
  - Using GLB to insert security appliances into traffic flow.

**Results:**
- Improved application availability and scalability.
  - Optimized routing and performance for specific workloads.

**AWS Services:**
- "Application Load Balancer (ALB) – Operates at Layer 7 (HTTP/HTTPS), supports advanced routing, WebSockets, and HTTP/2."
• "Network Load Balancer (NLB) – Operates at Layer 4 (TCP/UDP), optimized for high performance and static IPs."
• "Gateway Load Balancer (GLB) – Operates at Layer 3, designed for deploying, scaling, and managing virtual appliances."
• "Classic Load Balancer (CLB) – Legacy option supporting Layer 4 and Layer 7, limited features."
• "Target Groups – Logical groupings of targets for routing."
• "Listeners – Define protocol and port for incoming connections."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.889822', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4189496a-674b-4f35-97e3-8b9c83c68861', 'fc_resources_networking_application_networking_service_discovery_with_cloud_map_md', 'fc_resources_networking_application_networking_service_discovery_with_cloud_map_md', '**Service Discovery With Cloud Map**

Service Discovery with Cloud Map lets your applications find each other automatically, even when IPs or endpoints change, by using DNS or API lookups.', '**Best Practices:**
• Use meaningful namespace and service names.
• Leverage attributes for advanced routing logic.
• Integrate health checks to remove unhealthy instances automatically.
• Combine with App Mesh for service-to-service security and observability.

**Key Insight:**
- Cloud Map reduces operational overhead by automating endpoint updates.
  - It supports both DNS-based and API-based lookups for flexibility.

**Use Case:**
- Dynamic service discovery for ECS or EKS workloads.
  - Multi-region endpoint resolution for global applications.
  - Metadata-driven routing for microservices.

**Results:**
- Applications adapt automatically to infrastructure changes.
  - Reduced downtime from manual endpoint updates.

**AWS Services:**
- "Namespace – Logical grouping of service names."
• "Service – Logical representation of a resource or endpoint."
• "Service Instance – Specific resource registered under a service."
• "Attributes – Metadata describing service instances."
• "Health Checks – Monitor instance availability."
• "Integration – Works with ECS, EKS, EC2, and on-premises resources."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.900048', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('3f581c94-99c2-4bd8-8394-b7361e8b1c12', 'fc_resources_networking_edge_networking_services_aws_global_accelerator_md', 'fc_resources_networking_edge_networking_services_aws_global_accelerator_md', '**Aws Global Accelerator**

AWS Global Accelerator speeds up global application access by using AWS’s private network. It gives you fixed IPs, checks endpoint health, and routes users to the best-performing region.', '**Best Practices:**
• Deploy endpoints in multiple regions for resilience.
• Use health checks with low thresholds for quick failover.
• Adjust traffic dials gradually to shift load.

**Key Insight:**
- Global Accelerator is protocol-agnostic and works for both HTTP and non-HTTP workloads.
  - It improves availability by automatically routing around unhealthy endpoints.

**Use Case:**
- Improving latency for a multi-region web application.
  - Providing static IPs for clients while distributing traffic globally.
  - Failing over between regions during outages.

**Results:**
- Lower latency and higher availability for global users.
  - Simplified client configuration with static IPs.

**AWS Services:**
- "Static IP Addresses – Two fixed IPs for global entry points."
• "Accelerator – The resource that directs traffic to endpoint groups."
• "Endpoint Groups – Regional targets for traffic distribution."
• "Traffic Dials – Control percentage of traffic sent to each region."
• "Health Checks – Monitor endpoint availability and performance."
• "AWS Global Network – Private backbone for optimized routing."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.91072', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4d68c3e1-2b9a-46fb-b42d-c04af757168c', 'fc_resources_networking_edge_networking_services_amazon_route_53_md', 'fc_resources_networking_edge_networking_services_amazon_route_53_md', '**Amazon Route 53**

Route 53 translates human-friendly domain names into IP addresses and routes traffic based on rules you define. It can register domains, route traffic to AWS or external resources, and check endpoint health.', '**Best Practices:**
• Use health checks with failover routing for high availability.
• Leverage alias records to avoid hardcoding IPs.
• Combine latency-based routing with CloudFront for global performance.

**Key Insight:**
- Route 53 integrates tightly with AWS services like CloudFront, ELB, and S3.
  - It supports advanced routing strategies for performance and resilience.

**Use Case:**
- Directing users to the nearest AWS region for low latency.
  - Failing over to a backup site during outages.
  - Distributing traffic between multiple environments.

**Results:**
- Reliable, performant DNS resolution with intelligent routing.
  - Reduced downtime through automated failover.

**AWS Services:**
- "Hosted Zone – Container for DNS records for a domain."
• "Record Set – DNS entry mapping a name to an IP or resource."
• "Routing Policies – Latency-based, weighted, failover, geolocation, geoproximity, and multivalue answer."
• "Health Checks – Monitor endpoint health for routing decisions."
• "Domain Registration – Purchase and manage domain names."
• "Alias Records – AWS-specific DNS entries pointing to AWS resources."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.920612', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('9f1b1c71-b513-4079-af5e-ba45d7bd8c4a', 'fc_resources_networking_edge_networking_services_cloudfront_md', 'fc_resources_networking_edge_networking_services_cloudfront_md', '**Cloudfront**

CloudFront speeds up content delivery by storing copies closer to users. It works for websites, videos, APIs, and more, while adding security features like DDoS protection.', '**Best Practices:**
• Use origin failover for high availability.
• Configure cache policies to balance freshness and performance.
• Enable HTTPS with ACM certificates.

**Key Insight:**
- CloudFront reduces latency and offloads origin servers.
  - It supports both static and dynamic content with fine-grained caching control.

**Use Case:**
- Delivering a global website with low latency.
  - Streaming video content to worldwide audiences.
  - Accelerating API responses for mobile applications.

**Results:**
- Faster content delivery and improved user experience.
  - Reduced load on origin infrastructure.

**AWS Services:**
- "Edge Locations – Global network points for caching and delivery."
• "Origin – Source of content (e.g., S3 bucket, HTTP server, ALB)."
• "Distribution – Configuration that defines how CloudFront delivers content."
• "Cache Behavior – Rules for caching and request handling."
• "Invalidation – Process to remove cached objects before expiration."
• "Security Integrations – AWS WAF, Shield, and ACM for HTTPS."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.93037', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('47fe91a8-70ad-43c2-bc5d-2aea6d58ab55', 'fc_resources_networking_hybrid_connectivity_services_aws_cloud_wan_md', 'fc_resources_networking_hybrid_connectivity_services_aws_cloud_wan_md', '**Aws Cloud Wan**

AWS Cloud WAN links your cloud and on-premises networks into one global system. It uses software-defined networking to manage routing, apply security rules, and monitor performance from a single place.', '**Best Practices:**
• Use network segments to isolate workloads (e.g., dev, prod, compliance).
• Define routing policies based on business and security requirements.
• Monitor attachments and segment health via CloudWatch.

**Key Insight:**
- Cloud WAN simplifies global network operations with centralized control.
  - It supports segmentation, policy enforcement, and visibility across regions.

**Use Case:**
- Connecting multiple VPCs across regions with unified routing and security.
  - Integrating on-premises data centers into a global AWS network fabric.

**Results:**
- Unified global network with simplified routing and policy control.
  - Improved operational efficiency and security posture.

**AWS Services:**
- "Core Network – Logical container for global routing and policy control."
• "Network Segments – Isolated routing domains for separation of environments."
• "Attachments – Connections to VPCs, TGWs, or VPNs."
• "Routing Policies – Define allowed traffic flows between segments."
• "Cloud WAN Dashboard – Centralized management interface."
• "CloudWatch Metrics – Monitor performance and routing health."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.9401', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('725ec425-eef0-435e-8624-918dd9190221', 'fc_resources_networking_hybrid_connectivity_services_aws_direct_connect_md', 'fc_resources_networking_hybrid_connectivity_services_aws_direct_connect_md', '**Aws Direct Connect**

AWS Direct Connect is a private line between your data center and AWS. It avoids the internet, giving you faster, safer, and more reliable access to cloud resources. It’s great for big data, sensitive info, and hybrid systems.', '**Best Practices:**
• Use redundant connections or LAG for high availability.
• Monitor BGP sessions and CloudWatch metrics.
• Tag interfaces and connections for cost tracking.

**Key Insight:**
- Direct Connect improves performance and security for hybrid architectures.
  - It supports both public and private routing via virtual interfaces.

**Use Case:**
- Connecting a financial institution’s data center to AWS for secure transaction processing.
  - Supporting hybrid analytics workloads with high-volume data transfer.

**Results:**
- Reliable, low-latency connectivity to AWS.
  - Enhanced security posture and reduced internet exposure.

**AWS Services:**
- "Direct Connect Location – AWS facility where the connection terminates."
• "Customer Router – On-premises device initiating the connection."
• "Virtual Interface (VIF) – Logical interface for public or private routing."
• "Link Aggregation Group (LAG) – Combines multiple connections for higher bandwidth."
• "Border Gateway Protocol (BGP) – Routing protocol used for path selection."
• "CloudWatch Metrics – Monitor connection health and throughput."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.949746', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c5bcd691-e1f5-4c19-a320-cc842c3a1fae', 'fc_resources_networking_hybrid_connectivity_services_aws_site_to_site_vpn_md', 'fc_resources_networking_hybrid_connectivity_services_aws_site_to_site_vpn_md', '**Aws Site To Site Vpn**

AWS Site-to-Site VPN is a secure tunnel that connects your office or data center to AWS. It uses encryption to protect your data and works over the internet. It’s a fast way to set up hybrid cloud access.', '**Best Practices:**
• Use dual tunnels for high availability.
• Monitor tunnel status and latency with CloudWatch.
• Rotate pre-shared keys periodically.

**Key Insight:**
- VPN is cost-effective and fast to deploy for hybrid access.
  - AWS supports both static and dynamic routing for flexibility.

**Use Case:**
- Connecting a branch office to AWS for secure access to cloud-hosted applications.
  - Enabling encrypted communication between legacy systems and AWS services.

**Results:**
- Secure, encrypted communication between AWS and on-premises.
  - Flexible hybrid access without dedicated infrastructure.

**AWS Services:**
- "Virtual Private Gateway (VGW) – AWS endpoint for VPN termination."
• "Customer Gateway (CGW) – On-premises device initiating the VPN."
• "IPsec Tunnel – Encrypted communication channel."
• "Routing Options – Static or dynamic (BGP) routing."
• "CloudWatch Metrics – Monitor tunnel health and performance."
• "High Availability – Dual tunnels for redundancy."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.960069', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('51dcc65b-31e5-4f54-82e4-691a7d8cd9b2', 'fc_resources_networking_hybrid_connectivity_services_cloud_wan_architecture_md', 'fc_resources_networking_hybrid_connectivity_services_cloud_wan_architecture_md', '**Cloud Wan Architecture**

Cloud WAN lets you design and operate a global SD-WAN with AWS as the backbone, combining multiple connectivity types into a single, centrally managed network.', '**Best Practices:**
• Plan segments and routing policies before deployment.
• Use tags and naming conventions for attachments.
• Integrate with Direct Connect for predictable performance.
• Monitor traffic patterns to optimize routing.

**Key Insight:**
- Cloud WAN abstracts complex routing into a single policy-driven model.
  - Segmentation allows secure multi-tenant or multi-environment designs.

**Use Case:**
- Connecting multiple regional VPCs and on-premises sites into a unified network.
  - Enforcing consistent routing and security policies globally.
  - Simplifying hybrid connectivity for multinational enterprises.

**Results:**
- Simplified global network operations.
  - Consistent security and routing across all locations.

**AWS Services:**
- "Core Network – Logical representation of the global network."
• "Core Network Policy – Defines routing, segmentation, and security rules."
• "Attachments – Connections from VPCs, VPNs, or Direct Connect to the core network."
• "Segments – Isolated routing domains for separating environments or tenants."
• "Transit Gateway Integration – Connects existing TGWs into the Cloud WAN fabric."
• "Monitoring and Logging – CloudWatch and VPC Flow Logs for visibility."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.969287', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c1a6da4f-b847-4011-917f-24dc2a961d95', 'fc_resources_networking_network_foundations_cidr_and_subnetting_md', 'fc_resources_networking_network_foundations_cidr_and_subnetting_md', '**Cidr And Subnetting**

CIDR is a way to define IP ranges using a slash and number. It replaces old IP classes and lets you control how many addresses you use. Subnetting breaks a network into smaller parts to organize devices and improve routing.', '**Best Practices:**
• Use /24 subnets for clear segmentation and compatibility.
• Reserve IP ranges for future growth and peering.
• Document subnet purpose and routing rules.

**Key Insight:**
- CIDR enables flexible IP planning beyond legacy classes.
  - Subnetting improves routing efficiency and security isolation.

**Use Case:**
- Creating public and private subnets in a VPC for tiered architecture.
  - Allocating CIDR blocks across multiple VPCs to avoid overlap.

**Results:**
- Organized, scalable IP structure with clear routing paths.
  - Improved security and performance through subnet isolation.

**AWS Services:**
- "CIDR Notation – Format like 10.0.0.0/16 that defines IP block size."
• "Subnet – Logical division of a network for grouping hosts."
• "Subnet Mask – Determines which part of IP is network vs host."
• "Routing Table – Directs traffic between subnets and networks."
• "VPC – AWS container for subnets and CIDR blocks."
• "IP Address Manager (IPAM) – AWS service for tracking IP allocations."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.03243', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('12e7d26a-f700-4b2d-b2b5-feb1ffe23f69', 'fc_resources_networking_network_foundations_ip_addressing_models_md', 'fc_resources_networking_network_foundations_ip_addressing_models_md', '**Ip Addressing Models**

IP addressing is how devices get unique numbers to communicate. IPv4 uses 32-bit numbers, often in dotted format. IPv6 uses longer 128-bit hexadecimal numbers. AWS uses private IP ranges to keep traffic secure and organized.', '**Best Practices:**
• Use non-overlapping private ranges across VPCs.
• Document IP plans and CIDR blocks for auditability.
• Enable IPv6 only where needed to reduce complexity.

**Key Insight:**
- IP models affect routing, security, and scalability.
  - AWS supports dual-stack deployments with both IPv4 and IPv6.

**Use Case:**
- Assigning private IPs to EC2 instances in a VPC for internal communication.
  - Using IPv6 for scalable, internet-facing workloads with global reach.

**Results:**
- Clear, scalable IP plan supporting secure communication.
  - Reduced routing errors and improved audit traceability.

**AWS Services:**
- "IPv4 – 32-bit address format using dotted decimal notation."
• "IPv6 – 128-bit address format using hexadecimal and colons."
• "RFC 1918 Private Ranges – Reserved IPv4 blocks for internal use."
• "Public IP – Routable on the internet."
• "Private IP – Used within internal networks."
• "CIDR Notation – Format for defining IP blocks and subnet masks."
• "IP Classes – Legacy classification (A, B, C) based on range."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.041571', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('1c6ae936-354b-4ad7-9c4c-d0f77ec5299a', 'fc_resources_networking_hybrid_connectivity_services_hybrid_network_md', 'fc_resources_networking_hybrid_connectivity_services_hybrid_network_md', '**Hybrid Network**

A hybrid network links your local systems to the cloud. It lets you run some parts of your app on-premises and others in AWS. This setup helps with latency, security, and using existing infrastructure while expanding to the cloud.', '**Best Practices:**
• Use redundant VPN tunnels or Direct Connect links for failover.
• Monitor hybrid traffic with CloudWatch and Flow Logs.
• Encrypt data in transit using IPsec or TLS.

**Key Insight:**
- Hybrid networks allow gradual cloud adoption without full migration.
  - AWS offers multiple options to match bandwidth, security, and routing needs.

**Use Case:**
- Connecting a corporate data center to AWS for hybrid analytics workloads.
  - Providing secure remote access to AWS-hosted applications for field teams.

**Results:**
- Seamless integration between cloud and on-premises systems.
  - Improved flexibility and control over workload placement.

**AWS Services:**
- "AWS Direct Connect – Dedicated private link between on-premises and AWS."
• "Site-to-Site VPN – Encrypted IPsec tunnel for secure connectivity."
• "Client VPN – Secure remote access for users."
• "Transit Gateway – Central hub for hybrid and multi-VPC routing."
• "Cloud WAN – Global SD-WAN orchestration across AWS and data centers."
• "Route Tables – Define traffic paths between cloud and on-premises."
• "Virtual Private Gateway – VPN termination point in AWS."
• "Customer Gateway – On-premises VPN endpoint."
• "PrivateLink – Secure service access without internet exposure."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.982406', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('8fdd1ac5-2b1a-40fd-80a3-7449d50df384', 'fc_resources_networking_network_design_patterns_multi_tier_architecture_md', 'fc_resources_networking_network_design_patterns_multi_tier_architecture_md', '**Multi Tier Architecture**

Multi-Tier Architecture is a way of organizing an application into separate layers, each with its own role. The presentation layer handles user interaction, the logic layer processes data and rules, and the data layer stores information. This separation improves security and makes systems easier to manage.', '**Best Practices:**
• Use separate security groups for each tier with least privilege rules.
• Place data tier in private subnets with no direct internet access.
• Use NACLs to add an extra layer of subnet-level security.

**Key Insight:**
- Layer separation reduces attack surface and improves fault isolation.
  - AWS networking features map naturally to tier boundaries.

**Use Case:**
- Deploying a web application with a public-facing ALB in the presentation tier, EC2 instances in a private logic tier, and RDS in a private data tier.
  - Isolating sensitive data in a private subnet accessible only from the application tier.

**Results:**
- Improved security posture and easier scaling of individual tiers.
  - Clear separation of responsibilities for development and operations teams.

**AWS Services:**
- "Presentation Layer – User interface and client-facing components."
• "Logic Layer – Application servers, APIs, and business rules."
• "Data Layer – Databases and storage systems."
• "Security Groups – Control inbound/outbound traffic per tier."
• "Subnets – Network segmentation for each layer."
• "Load Balancers – Distribute traffic to presentation or logic tiers."
• "Routing Tables – Define allowed communication paths between tiers."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:54.994611', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('17f041cd-eb75-4935-bc63-75a00491075e', 'fc_resources_networking_network_design_patterns_multi_vpc_architecture_md', 'fc_resources_networking_network_design_patterns_multi_vpc_architecture_md', '**Multi Vpc Architecture**

Multi-VPC Architecture is a way to split your cloud network into separate, isolated sections. Each VPC can host its own resources and security settings. This helps protect applications, control traffic, and meet compliance needs.', '**Best Practices:**
• Use non-overlapping CIDR blocks to avoid routing conflicts.
• Centralize shared services in a dedicated VPC.
• Monitor inter-VPC traffic with VPC Flow Logs.

**Key Insight:**
- Multi-VPC design reduces risk of lateral movement in case of compromise.
  - AWS offers multiple connectivity options to link VPCs securely.

**Use Case:**
- Isolating development, staging, and production environments into separate VPCs.
  - Hosting workloads for different business units in separate VPCs with controlled interconnectivity.

**Results:**
- Improved security isolation and compliance alignment.
  - Flexible scaling and independent lifecycle management per VPC.

**AWS Services:**
- "VPC – Isolated virtual network in AWS."
• "VPC Peering – Direct private connection between two VPCs."
• "AWS Transit Gateway – Central hub for connecting multiple VPCs."
• "PrivateLink – Secure service access between VPCs without internet."
• "Route Tables – Define allowed traffic paths between VPCs."
• "Security Groups and NACLs – Control inbound/outbound traffic at instance and subnet levels."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.005005', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('5a43f156-32eb-46c1-87ad-040730af744f', 'fc_resources_networking_network_design_patterns_network_topologies_md', 'fc_resources_networking_network_design_patterns_network_topologies_md', '**Network Topologies**

A network topology is the layout of how devices connect and communicate. It affects how data moves, how failures are handled, and how scalable the system is. AWS uses virtual topologies to manage cloud networks.', '**Best Practices:**
• Document topology diagrams with clear node roles and links.
• Align topology with workload type and failure domains.
• Use logical segmentation to simplify routing and security.

**Key Insight:**
- Topology impacts routing complexity, fault isolation, and scalability.
  - AWS services like Transit Gateway and Cloud WAN align with hub-and-spoke.

**Use Case:**
- Using hub-and-spoke with AWS Transit Gateway to connect multiple VPCs.
  - Implementing full mesh VPN between critical regions for high availability.

**Results:**
- Predictable routing behavior and fault isolation.
  - Scalable and auditable network design.

**AWS Services:**
- "Hub and Spoke – Central hub connects to multiple spokes; preferred for AWS Transit Gateway."
• "Full Mesh – Every node connects to every other; high redundancy, high complexity."
• "Partial Mesh – Selected nodes interconnect; balances resilience and cost."
• "Ring – Nodes form a closed loop; predictable paths, vulnerable to single breaks."
• "Tree – Hierarchical branching; scalable, but root-dependent."
• "Bus – Single backbone; simple but prone to collisions."
• "Point to Point – Direct link between two nodes; low latency, limited scope."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.014149', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('44f22d9d-b51b-40be-997a-861e11ebe6ab', 'fc_resources_networking_network_foundations_osi_and_tcp_and_ip_models_md', 'fc_resources_networking_network_foundations_osi_and_tcp_and_ip_models_md', '**Osi And Tcp And Ip Models**

The OSI model has seven layers that describe how data moves from one device to another. The TCP/IP model is simpler with four layers and is used in real networks. AWS uses these ideas in its virtual networking services.', '**Best Practices:**
• Map AWS services to OSI/TCP-IP layers for better troubleshooting.
• Use consistent terminology across teams.
• Train staff on both models for shared understanding.

**Key Insight:**
- OSI is a teaching and design tool; TCP/IP is the operational standard.
  - AWS services span multiple layers, often abstracting lower ones.

**Use Case:**
- Troubleshooting latency by identifying the affected layer.
  - Designing AWS architectures with clear separation of concerns.

**Results:**
- Improved troubleshooting and design clarity.
  - Better communication between technical teams.

**AWS Services:**
- "OSI Model – Seven layers: Physical, Data Link, Network, Transport, Session, Presentation, Application."
• "TCP/IP Model – Four layers: Link, Internet, Transport, Application."
• "Layer Mapping – OSI layers 1–2 map to TCP/IP Link; OSI 3 to Internet; OSI 4 to Transport; OSI 5–7 to Application."
• "Protocols – Examples: HTTP, TCP, UDP, IP, Ethernet."
• "AWS Services Mapping – ELB (Transport/Application), VPC routing (Network), Direct Connect (Link)."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.053981', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('304091f0-ab16-484e-aec4-bbe0262a695b', 'fc_resources_networking_network_foundations_route_table_design_md', 'fc_resources_networking_network_foundations_route_table_design_md', '**Route Table Design**

A route table is like a map for your network. It tells data where to go based on its destination address. Good design ensures that data takes the right path quickly and securely.', '**Best Practices:**
• Document all routes and their purpose.
• Avoid overly broad 0.0.0.0/0 routes unless necessary.
• Test routing changes in a staging environment before production.
• Use explicit subnet associations to avoid accidental routing changes.

**Key Insight:**
- Clear route segmentation improves security and simplifies troubleshooting.
  - Overlapping CIDRs can cause routing conflicts and unpredictable behavior.

**Use Case:**
- Isolating public and private subnets by associating them with different route tables.
  - Directing inter-VPC traffic through a [[Transit Gateway]] for centralized control.

**Results:**
- Predictable and secure traffic flows.
  - Easier troubleshooting and change management.
  - Scalable routing architecture that supports growth.

**AWS Services:**
- "Main Route Table – The default routing table for a VPC; automatically associated with subnets unless overridden."
• "Custom Route Tables – User-defined tables for specific subnet routing needs."
• "Routes – Destination CIDR blocks mapped to targets."
• "Targets – Gateways, peering connections, NAT devices, or network interfaces that handle traffic."
• "Route Propagation – Automatic route updates from VPN or Transit Gateway."
• "Blackhole Routes – Routes with invalid targets, indicating unreachable destinations."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.063277', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('cf69e8ba-3db5-47bb-8185-b92cd0a76393', 'fc_resources_networking_network_security_services_aws_firewall_manager_md', 'fc_resources_networking_network_security_services_aws_firewall_manager_md', '**Aws Firewall Manager**

AWS Firewall Manager lets you set and enforce firewall rules across all your AWS accounts from one place. It works with WAF, Shield Advanced, Network Firewall, and security groups to keep policies consistent.', '**Best Practices:**
• Define clear policy scopes to avoid unintended enforcement.
• Regularly review compliance reports.
• Combine Firewall Manager with tagging strategies for targeted enforcement.

**Key Insight:**
- Firewall Manager reduces operational overhead and enforces security consistency.
  - It integrates with AWS Organizations for multi-account governance.

**Use Case:**
- Enforcing WAF rules across all CloudFront distributions in an organization.
  - Applying Network Firewall policies to all VPCs in specific accounts.
  - Ensuring Shield Advanced protection on all internet-facing resources.

**Results:**
- Consistent firewall policy enforcement across AWS environments.
  - Reduced configuration drift and improved compliance posture.

**AWS Services:**
- "Security Policy – Defines the firewall rules and scope of enforcement."
• "Policy Scope – Determines which accounts, resources, and regions are covered."
• "Resource Compliance – Monitors resources for adherence to policies."
• "Integration Services – WAF, Shield Advanced, Network Firewall, Security Groups."
• "AWS Organizations – Enables multi-account policy management."
• "Compliance Dashboard – Centralized view of policy status."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.073136', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('989c6ddc-d622-4bc1-b013-5f775c8107aa', 'fc_resources_networking_network_security_services_aws_network_firewall_md', 'fc_resources_networking_network_security_services_aws_network_firewall_md', '**Aws Network Firewall**

AWS Network Firewall protects your VPC at the network level. It can block, allow, or inspect traffic based on rules, helping secure workloads from unwanted or malicious network activity.', '**Best Practices:**
• Use centralized rule groups for consistency across VPCs.
• Enable logging for audit and incident response.
• Test rules in staging before production deployment.

**Key Insight:**
- Network Firewall complements WAF by operating at lower network layers.
  - It supports both stateless and stateful inspection for flexible control.

**Use Case:**
- Enforcing outbound traffic restrictions for compliance.
  - Blocking known malicious IP ranges at the VPC perimeter.
  - Inspecting traffic for intrusion detection/prevention.

**Results:**
- Enhanced VPC security posture with controlled traffic flows.
  - Improved compliance with regulatory requirements.

**AWS Services:**
- "Firewall Policy – Defines rule groups and default actions."
• "Rule Groups – Sets of rules for stateless or stateful inspection."
• "Stateless Rules – Evaluate individual packets without connection context."
• "Stateful Rules – Track connection state for deeper inspection."
• "Logging Configuration – Sends traffic logs to CloudWatch, S3, or Kinesis."
• "Endpoint – VPC attachment point for firewall traffic inspection."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.084198', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0446ef2c-f5aa-48c3-9a91-d54d7a220169', 'fc_resources_networking_network_security_services_aws_shield_md', 'fc_resources_networking_network_security_services_aws_shield_md', '**Aws Shield**

AWS Shield protects AWS applications from DDoS attacks. The Standard tier is always on and free, while Advanced adds more detection, mitigation, and 24/7 response support.', '**Best Practices:**
• Combine Shield with AWS WAF for multi-layer defense.
• Enable CloudWatch alarms for DDoS metrics.
• Use Shield Advanced for workloads with strict uptime SLAs.

**Key Insight:**
- Shield Standard is sufficient for many workloads, but Advanced is valuable for high-risk, high-visibility applications.
  - Integration with AWS WAF enhances Layer 7 protection.

**Use Case:**
- Protecting a public-facing API from volumetric DDoS attacks.
  - Safeguarding a global e-commerce site during peak sales events.

**Results:**
- Reduced downtime and impact from DDoS events.
  - Improved resilience for internet-facing applications.

**AWS Services:**
- "Shield Standard – Automatic protection against common network and transport layer DDoS attacks."
• "Shield Advanced – Enhanced detection, mitigation, cost protection, and DDoS Response Team (DRT) access."
• "Integration Points – Works with CloudFront, Route 53, ALB/NLB, and Global Accelerator."
• "Attack Vectors – SYN/ACK floods, UDP reflection, HTTP floods."
• "Metrics and Reports – CloudWatch metrics and detailed attack diagnostics."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.095327', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('90c02652-efcc-4418-a539-e7adc723ce32', 'fc_resources_networking_network_security_services_aws_waf_md', 'fc_resources_networking_network_security_services_aws_waf_md', '**Aws Waf**

AWS WAF is a firewall for your web apps. It blocks malicious requests, filters traffic, and protects against attacks like SQL injection or cross-site scripting.', '**Best Practices:**
• Start with AWS Managed Rules and refine with custom rules.
• Use rate-based rules to mitigate brute-force attacks.
• Regularly review logs to adjust filtering.

**Key Insight:**
- WAF provides fine-grained control over HTTP/S traffic.
  - Managed rules accelerate deployment and reduce maintenance.

**Use Case:**
- Blocking SQL injection attempts on a public API.
  - Limiting requests from abusive IP addresses.
  - Filtering traffic by geographic location.

**Results:**
- Reduced exposure to web exploits.
  - Improved application availability and security posture.

**AWS Services:**
- "Web ACL – Collection of rules applied to a resource."
• "Rules and Rule Groups – Define conditions for allowing, blocking, or counting requests."
• "Managed Rule Groups – Preconfigured rules from AWS or partners."
• "Custom Rules – User-defined conditions for filtering."
• "Rate-Based Rules – Limit requests from specific IPs."
• "Integration Points – CloudFront, ALB, API Gateway, AppSync."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.105869', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('6d200d01-2c07-47a6-8e85-a838d830106b', 'fc_resources_networking_network_security_services_security_group_design_patterns_md', 'fc_resources_networking_network_security_services_security_group_design_patterns_md', '**Security Group Design Patterns**

A Security Group is like a virtual firewall for your cloud resources. It decides what kind of traffic can come in or go out, based on rules you set.', '**Best Practices:**
• Apply least privilege—only open required ports and protocols.
• Use descriptive names and tags for SGs.
• Regularly audit and remove unused rules.
• Group rules logically by function or tier.

**Key Insight:**
- SGs are stateful, so return traffic is automatically allowed.
  - Using SG references improves maintainability in dynamic scaling environments.

**Use Case:**
- Isolating database servers so they only accept traffic from application servers.
  - Allowing SSH access only from a bastion host SG.

**Results:**
- Clear, maintainable, and secure network access control.
  - Reduced attack surface and easier audits.

**AWS Services:**
- "Inbound Rules – Define allowed incoming traffic by protocol, port, and source."
• "Outbound Rules – Define allowed outgoing traffic by protocol, port, and destination."
• "Self-Referencing SGs – Allow communication between resources using the same SG."
• "Referenced SGs – Allow traffic from resources in another SG."
• "Rule Evaluation – All rules are evaluated with an implicit deny for anything not explicitly allowed."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.126382', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('4257ac42-e58d-4498-8f95-bdbdfd720d8f', 'fc_resources_networking_network_security_services_traffic_inspection_strategies_md', 'fc_resources_networking_network_security_services_traffic_inspection_strategies_md', '**Traffic Inspection Strategies**

Traffic inspection is about looking inside network flows—at the packet or session level—to detect malicious activity, troubleshoot issues, and enforce security policies.', '**Best Practices:**
• Scope inspection to critical workloads to reduce overhead.
• Use Gateway Load Balancer for scalable appliance deployment.
• Encrypt mirrored traffic in transit.
• Regularly review inspection rules and signatures.

**Key Insight:**
- Deep inspection provides richer security data but can impact performance.
  - Combining metadata and packet-level inspection offers a balanced approach.

**Use Case:**
- Detecting data exfiltration attempts.
  - Troubleshooting application latency caused by network issues.
  - Enforcing compliance with industry-specific traffic policies.

**Results:**
- Enhanced threat detection and compliance visibility.
  - Faster troubleshooting of network issues.

**AWS Services:**
- "Traffic Mirroring – Captures and forwards network traffic for analysis."
• "AWS Network Firewall – Stateful inspection and intrusion prevention."
• "IDS/IPS Appliances – Detect and block malicious traffic patterns."
• "Gateway Load Balancer – Deploys and scales virtual appliances inline."
• "VPC Flow Logs – Provides metadata for traffic analysis."
• "TLS Inspection – Decrypts and inspects encrypted traffic where permitted."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.137426', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('70db1e3b-2325-4a18-8ccf-7a2d2af04f7f', 'fc_resources_networking_network_security_services_traffic_mirroring_md', 'fc_resources_networking_network_security_services_traffic_mirroring_md', '**Traffic Mirroring**

Traffic Mirroring copies network traffic from AWS resources so you can analyze it with security or monitoring tools. It helps detect threats, troubleshoot issues, and meet compliance requirements.', '**Best Practices:**
• Apply filters to capture only relevant traffic.
• Use dedicated monitoring appliances to avoid impacting production workloads.
• Encrypt mirrored traffic in transit.

**Key Insight:**
- Traffic Mirroring provides packet-level visibility, unlike Flow Logs.
  - It can impact performance and incur costs for high-volume traffic.

**Use Case:**
- Capturing suspicious traffic for forensic analysis.
  - Monitoring application performance at the packet level.
  - Meeting compliance requirements for network visibility.

**Results:**
- Enhanced network visibility for security and troubleshooting.
  - Improved detection of anomalies and threats.

**AWS Services:**
- "Mirror Source – ENI from which traffic is captured."
• "Mirror Target – ENI or Network Load Balancer that receives mirrored traffic."
• "Mirror Filter – Rules defining which traffic to capture."
• "Traffic Mirror Session – Configuration linking source, target, and filter."
• "Monitoring Appliance – Tool or service analyzing mirrored traffic."
• "VPC – Network environment where mirroring is configured."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.148611', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('af4a44be-95bf-4cf4-b509-66c00d85a9ae', 'fc_resources_networking_network_security_services_zero_trust_networking_md', 'fc_resources_networking_network_security_services_zero_trust_networking_md', '**Zero Trust Networking**

Zero Trust Networking eliminates the idea of a trusted internal network. It enforces identity-based access controls, encryption, and continuous verification for all connections.', '**Best Practices:**
• Enforce least privilege with IAM policies and SG rules.
• Use encryption in transit for all connections.
• Integrate monitoring tools like GuardDuty and Security Hub.
• Apply microsegmentation to limit lateral movement.
• Regularly review and rotate credentials.

**Key Insight:**
- Zero Trust shifts security from network location to identity and context.
  - Continuous verification is essential—authentication is not a one-time event.

**Use Case:**
- Protecting sensitive APIs from unauthorized internal access.
  - Enforcing strict access controls for multi-account architectures.
  - Securing hybrid connectivity with identity-based policies.

**Results:**
- Reduced attack surface and minimized impact of breaches.
  - Stronger compliance posture for regulated workloads.

**AWS Services:**
- "Identity and Access Management (IAM) – Central to enforcing least privilege."
• "Security Groups (SG) and NACLs – Restrict traffic to explicitly allowed flows."
• "PrivateLink – Provides private connectivity without exposing services to the internet."
• "AWS WAF – Protects applications from malicious HTTP/S traffic."
• "mTLS – Ensures mutual authentication between services."
• "Continuous Monitoring – Detects anomalies and enforces adaptive policies."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.160405', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('440efdb2-c604-4601-a107-7c5343caf6a4', 'fc_resources_networking_operational_excellence_change_management_in_networking_md', 'fc_resources_networking_operational_excellence_change_management_in_networking_md', '**Change Management In Networking**

Change management is the process of controlling how and when network changes happen, so they are safe, documented, and reversible if needed.', '**Best Practices:**
• Use version control for all network configuration files.
• Test changes in staging before production rollout.
• Maintain clear rollback procedures.
• Automate change validation where possible.

**Key Insight:**
- Structured change processes reduce outages and security incidents.
  - Rollback readiness is critical for high-availability environments.

**Use Case:**
- Updating VPC route tables to integrate a new Transit Gateway.
  - Modifying Security Group rules for a production workload under compliance constraints.

**Results:**
- Reduced risk of service disruption.
  - Improved compliance and audit readiness.
  - Faster recovery from failed changes.

**AWS Services:**
- "Change Request (CR) – Formal proposal describing the change, rationale, and scope."
• "Impact Analysis – Assessment of potential effects on services, security, and compliance."
• "Approval Workflow – Stakeholder review and sign-off before implementation."
• "Change Window – Scheduled time for applying changes to minimize disruption."
• "Rollback Plan – Predefined steps to revert changes if issues occur."
• "Post-Change Review – Evaluation of outcomes and lessons learned."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.171966', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('728a6edc-7add-47e5-af65-84486aaafd61', 'fc_resources_networking_operational_excellence_cloud_financial_management_md', 'fc_resources_networking_operational_excellence_cloud_financial_management_md', '**Cloud Financial Management**

CFM ensures that every dollar spent on AWS networking supports business goals, using monitoring, governance, and optimization to control costs and improve ROI.', '**Best Practices:**
• Tag all network resources with cost center and environment.
• Review Cost Explorer monthly for anomalies.
• Set budgets and alerts for high-cost services like NAT Gateways.
• Integrate CFM with architecture reviews.

**Key Insight:**
- Visibility is the first step—optimization follows.
  - Tagging and governance are essential for accurate cost attribution.

**Use Case:**
- Tracking network spend for a multi-account AWS Organization.
  - Setting budgets for data transfer and NAT Gateway usage.
  - Forecasting costs for a new multi-region architecture.

**Results:**
- Predictable and controlled network spending.
  - Improved accountability for cost drivers.

**AWS Services:**
- "Cost Allocation Tags – Assign ownership and purpose to resources."
• "Budgets and Alerts – Monitor spend against thresholds."
• "Cost Explorer – Analyze historical and current spend patterns."
• "Forecasting – Predict future costs based on usage trends."
• "Optimization Initiatives – Identify and implement savings opportunities."
• "Chargeback/Showback Models – Attribute costs to teams or projects."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.181727', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('b461f72b-6ffa-44c2-9832-19a2757a4f6a', 'fc_resources_networking_operational_excellence_cost_optimization_md', 'fc_resources_networking_operational_excellence_cost_optimization_md', '**Cost Optimization**

Cost optimization is about making your AWS network efficient—removing waste, using the right services, and tracking spend to align with business goals.', '**Best Practices:**
• Regularly audit network resources for unused or underutilized assets.
• Use gateway endpoints for AWS service access where possible.
• Tag all resources for cost allocation and governance.
• Set budgets and alerts to detect anomalies early.

**Key Insight:**
- Small configuration changes can yield significant savings.
  - Continuous monitoring is essential to sustain cost efficiency.

**Use Case:**
- Reducing NAT Gateway charges by replacing with gateway endpoints.
  - Decommissioning unused VPC peering connections.
  - Consolidating traffic through a Transit Gateway for efficiency.

**Results:**
- Lower AWS networking costs without sacrificing service quality.
  - Improved visibility into cost drivers.

**AWS Services:**
- "Idle Resource Cleanup – Identify and remove unused Elastic IPs, NAT Gateways, and load balancers."
• "Gateway Endpoints – Use for S3 and DynamoDB to avoid NAT Gateway data processing charges."
• "Traffic Flow Optimization – Minimize cross-region and internet-bound traffic."
• "Tagging for Cost Allocation – Assign cost center tags to track usage."
• "Monitoring and Alerts – Use budgets and cost anomaly detection."
• "Service Selection – Choose the most cost-effective connectivity option (e.g., TGW vs. peering)."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.193013', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('36295501-9d7a-4ab5-8491-094e44ccd1a5', 'fc_resources_networking_operational_excellence_governance_and_monitoring_md', 'fc_resources_networking_operational_excellence_governance_and_monitoring_md', '**Governance And Monitoring**

Governance sets the rules; monitoring checks that they’re followed. Together, they keep AWS networking environments secure, compliant, and efficient.', '**Best Practices:**
• Define clear governance policies aligned with compliance frameworks.
• Automate compliance checks with AWS Config rules.
• Centralize monitoring dashboards for cross-account visibility.
• Integrate alerts with incident response workflows.
• Regularly review governance policies for relevance.

**Key Insight:**
- Governance without monitoring is blind; monitoring without governance is aimless.
  - Automation improves both enforcement and detection.

**Use Case:**
- Enforcing compliance with network security policies.
  - Detecting unauthorized changes to VPC configurations.
  - Monitoring network performance and availability.

**Results:**
- Consistent compliance and security posture.
  - Faster detection and resolution of issues.

**AWS Services:**
- "AWS Config – Tracks configuration changes and compliance against rules."
• "CloudWatch – Monitors metrics, logs, and events for operational health."
• "CloudTrail – Records API calls for auditing and forensics."
• "Security Hub – Aggregates security findings across AWS accounts."
• "Trusted Advisor – Provides best practice checks for cost, performance, and security."
• "AWS Organizations – Centralizes governance across multiple accounts."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.203814', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('af59f9a2-8633-4cb4-8d98-294a8ab22584', 'fc_resources_networking_operational_excellence_latency_reduction_strategies_md', 'fc_resources_networking_operational_excellence_latency_reduction_strategies_md', '**Latency Reduction Strategies**

Reducing latency means making your applications respond faster by optimizing network paths, caching data closer to users, and minimizing processing delays.', '**Best Practices:**
• Deploy workloads in multiple regions close to users.
• Use caching to reduce repeated data fetches.
• Optimize DNS resolution with Route 53 latency-based routing.
• Minimize cross-region calls in latency-sensitive paths.
• Monitor latency metrics continuously.

**Key Insight:**
- Latency reduction often requires both network and application-level optimizations.
  - AWS edge services can significantly reduce round-trip times.

**Use Case:**
- Improving response times for a global SaaS platform.
  - Reducing lag in multiplayer gaming.
  - Accelerating API calls for mobile applications.

**Results:**
- Faster response times and improved user experience.
  - Increased application adoption and retention.

**AWS Services:**
- "Edge Locations – Deploy workloads closer to users via CloudFront or Local Zones."
• "Global Accelerator – Route traffic over AWS’s private backbone for faster delivery."
• "Caching Layers – Use CloudFront, ElastiCache, or API Gateway caching."
• "Direct Connect – Provide dedicated, low-latency links to AWS."
• "Placement groups – Keep tightly coupled instances physically close."
• "Multi-Region Deployment – Serve users from the nearest AWS Region."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.214104', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('9a1f4bab-f9c5-4155-9056-90bf354e4f87', 'fc_resources_networking_operational_excellence_network_automation_patterns_md', 'fc_resources_networking_operational_excellence_network_automation_patterns_md', '**Network Automation Patterns**

Network automation patterns use AWS services and scripts to manage networking tasks automatically, ensuring speed, accuracy, and compliance.', '**Best Practices:**
• Start with read-only detection before enabling automated remediation.
• Version-control all automation scripts and templates.
• Test automation in staging before production rollout.
• Use tagging to scope automation targets.
• Document automation workflows for auditability.

**Key Insight:**
- Automation enforces standards at scale without slowing down delivery.
  - Event-driven patterns enable near real-time remediation.

**Use Case:**
- Automatically removing unused security group rules.
  - Enforcing tagging policies on network resources.
  - Scaling Transit Gateway attachments based on traffic load.

**Results:**
- Faster, more consistent network operations.
  - Reduced manual effort and operational risk.

**AWS Services:**
- "Event-Driven Automation – Trigger actions based on CloudWatch Events or EventBridge rules."
• "Configuration Compliance – Use AWS Config to detect and remediate non-compliant resources."
• "Infrastructure as Code (IaC) – Manage network resources with CloudFormation, CDK, or Terraform."
• "Lambda Functions – Execute custom logic for network changes or remediation."
• "Continuous Monitoring – Automate alerts and responses to network anomalies."
• "Self-Healing Patterns – Automatically replace or reconfigure unhealthy components."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.224769', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('ccb0ebcb-335e-47a5-8b13-7659aa173a16', 'fc_resources_networking_operational_excellence_network_optimization_md', 'fc_resources_networking_operational_excellence_network_optimization_md', '**Network Optimization**

Network optimization means tuning your AWS environment so data moves faster, more reliably, and at lower cost. It combines design patterns, service selection, and continuous monitoring.', '**Best Practices:**
• Use placement groups for tightly coupled workloads.
• Enable enhanced networking on EC2 instances.
• Monitor network metrics and adjust configurations proactively.
• Use caching layers like CloudFront for static and dynamic content.
• Minimize cross-region traffic unless necessary.

**Key Insight:**
- Network optimization is an ongoing process, not a one-time setup.
  - AWS offers multiple services to address different performance bottlenecks.

**Use Case:**
- Reducing latency for a real-time analytics platform.
  - Increasing throughput for data replication between regions.
  - Optimizing API response times for global users.

**Results:**
- Lower latency, higher throughput, and improved user experience.
  - Reduced network costs through efficient routing.

**AWS Services:**
- "Placement groups – Control instance placement for low-latency communication."
• "Enhanced Networking – Use Elastic Network Adapter (ENA) or Intel VF for higher throughput."
• "Global Accelerator – Route traffic over AWS’s private backbone."
• "CloudFront – Cache and deliver content closer to users."
• "VPC Endpoints – Reduce latency and cost for AWS service access."
• "Transit Gateway – Optimize inter-VPC and hybrid routing."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.234966', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('c3d75f32-bd14-433d-966a-4703c474ceb8', 'fc_resources_networking_operational_excellence_performance_benchmarking_md', 'fc_resources_networking_operational_excellence_performance_benchmarking_md', '**Performance Benchmarking**

Performance benchmarking tests your AWS network to see how fast, stable, and reliable it is, providing a baseline for optimization and troubleshooting.', '**Best Practices:**
• Establish clear performance baselines.
• Use synthetic tests during off-peak hours to avoid impact.
• Automate benchmarking as part of CI/CD pipelines.
• Compare results across multiple test runs for accuracy.

**Key Insight:**
- Benchmarking provides objective data for performance tuning.
  - Continuous benchmarking detects regressions early.

**Use Case:**
- Validating network performance before production launch.
  - Comparing performance across AWS regions.
  - Troubleshooting degraded application responsiveness.

**Results:**
- Verified network performance against SLAs.
  - Data-driven decisions for optimization.

**AWS Services:**
- "Throughput Testing – Measures maximum data transfer rates."
• "Latency Measurement – Tracks round-trip time between endpoints."
• "Jitter Analysis – Evaluates variability in packet delay."
• "Packet Loss Detection – Identifies dropped packets affecting performance."
• "Synthetic Testing – Simulates traffic to measure performance under load."
• "Monitoring Integration – Uses CloudWatch, VPC Flow Logs, and third-party tools."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.247522', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('dc3ae0ec-0fd9-461e-ae9f-bf13750dda4b', 'fc_resources_networking_operational_excellence_resilience_testing_md', 'fc_resources_networking_operational_excellence_resilience_testing_md', '**Resilience Testing**

Resilience testing is about proving your system can survive trouble. It uses planned experiments to simulate failures and confirm that recovery processes work as intended.', '**Best Practices:**
• Start with low-risk tests and increase complexity over time.
• Automate resilience tests where possible.
• Document and review results to improve processes.
• Involve cross-functional teams in planning and execution.
• Align tests with business-critical SLAs.

**Key Insight:**
- Resilience is built through preparation, not reaction.
  - Testing in production-like environments yields the most accurate results.

**Use Case:**
- Ensuring a multi-region application fails over seamlessly.
  - Validating that backups restore within acceptable timeframes.
  - Testing the impact of losing a critical dependency.

**Results:**
- Verified ability to recover from failures within defined RTO/RPO.
  - Increased confidence in system reliability.

**AWS Services:**
- "Chaos Engineering – Introducing controlled failures to test system behavior."
• "Failover Testing – Verifying automatic switch to backup systems."
• "Disaster Recovery Drills – Simulating large-scale outages."
• "Load and Stress Testing – Pushing systems beyond normal limits."
• "RTO/RPO Validation – Ensuring recovery meets business requirements."
• "Monitoring and Alerting – Observing system behavior during tests."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.258815', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('5d6e5438-54fc-43f0-a6b1-4a677a20e448', 'fc_resources_networking_operational_excellence_security_controls_in_vpc_md', 'fc_resources_networking_operational_excellence_security_controls_in_vpc_md', '**Security Controls In Vpc**

VPC security controls combine AWS features like security groups, NACLs, firewalls, and monitoring tools to protect workloads from threats while enabling authorized communication.', '**Best Practices:**
• Apply least privilege to all security group and NACL rules.
• Use VPC endpoints for private AWS service access.
• Enable Flow Logs for all VPCs and subnets.
• Regularly review and prune unused rules.
• Integrate with AWS Firewall Manager for multi-account governance.

**Key Insight:**
- Combining multiple security controls reduces the attack surface.
  - Monitoring and logging are as important as access restrictions.

**Use Case:**
- Restricting database access to only application servers.
  - Blocking outbound traffic to unauthorized IP ranges.
  - Monitoring for unusual traffic patterns.

**Results:**
- Hardened VPC environment with reduced risk of unauthorized access.
  - Improved compliance with security standards.

**AWS Services:**
- "Security Groups – Stateful, instance-level firewalls controlling inbound/outbound traffic."
• "Network ACLs (NACLs) – Stateless, subnet-level traffic filters."
• "VPC Endpoints – Private connections to AWS services without internet exposure."
• "AWS Network Firewall – Stateful inspection and intrusion prevention at VPC perimeter."
• "Traffic Mirroring – Packet-level visibility for analysis."
• "Flow Logs – Capture metadata about network traffic for auditing."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.271202', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('50a89f6f-8992-4cc0-8783-3aad00b7326e', 'fc_resources_networking_operational_excellence_vpc_best_practices_md', 'fc_resources_networking_operational_excellence_vpc_best_practices_md', '**Vpc Best Practices**

Following VPC best practices helps you build a secure, reliable, and scalable AWS network. It involves careful IP planning, subnet design, security layers, and monitoring.', '**Best Practices:**
• Reserve IP space for future subnets and peering.
• Use least privilege in security groups and NACLs.
• Enable Flow Logs for all VPCs and subnets.
• Deploy redundant NAT Gateways for high availability.
• Tag resources for cost allocation and governance.

**Key Insight:**
- Good VPC design reduces operational risk and simplifies scaling.
  - Automation ensures consistency across environments.

**Use Case:**
- Designing a multi-tier application with separate subnets for web, app, and database layers.
  - Implementing hybrid connectivity with secure routing and monitoring.

**Results:**
- Secure, scalable, and maintainable VPC architecture.
  - Easier troubleshooting and compliance reporting.

**AWS Services:**
- "CIDR Planning – Allocate non-overlapping ranges for future growth."
• "Subnet Segmentation – Separate public, private, and isolated workloads."
• "Routing Design – Use route tables and gateways for controlled traffic flow."
• "Security Layers – Apply security groups, NACLs, and firewall rules."
• "Monitoring and Logging – Enable VPC Flow Logs and CloudWatch metrics."
• "Automation – Use IaC tools for repeatable deployments."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.282172', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('3f74f145-1512-490d-a223-d77d7b617366', 'fc_resources_networking_remote_access_services_aws_client_vpn_md', 'fc_resources_networking_remote_access_services_aws_client_vpn_md', '**Aws Client Vpn**

AWS Client VPN lets users connect securely to AWS from anywhere. It uses encrypted tunnels and identity checks to protect access. It’s useful for remote work and accessing private cloud systems.', '**Best Practices:**
• Use SAML or Active Directory for centralized identity management.
• Define least privilege authorization rules per user group.
• Monitor usage and connection metrics regularly.

**Key Insight:**
- Client VPN supports granular access control and integrates with identity providers.
  - It simplifies remote access without exposing public interfaces.

**Use Case:**
- Allowing remote developers to access internal APIs hosted in private subnets.
  - Enabling contractors to securely connect to AWS resources without exposing public endpoints.

**Results:**
- Secure, scalable remote access to AWS environments.
  - Improved access control and auditability for distributed teams.

**AWS Services:**
- "Client VPN Endpoint – Entry point for remote connections."
• "Authentication Options – Supports Active Directory, SAML, and mutual certificate."
• "Target Network – VPC or subnet where resources reside."
• "Authorization Rules – Define who can access what."
• "Route Tables – Control traffic flow from VPN clients."
• "CloudWatch Metrics – Monitor connection health and usage."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.29454', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('0c39fc31-c1c8-48bd-8d95-cdf8a552d9ff', 'fc_resources_networking_resilence_strategies_disaster_recovery_strategies_md', 'fc_resources_networking_resilence_strategies_disaster_recovery_strategies_md', '**Disaster Recovery Strategies**

DR strategies are plans for getting systems back online after a disaster. They define how quickly and how much data you can recover, and the architecture needed to achieve that.', '**Best Practices:**
• Test DR plans regularly with simulated outages.
• Use cross-region replication for critical data.
• Document runbooks for recovery procedures.
• Integrate DR with security and compliance frameworks.
• Monitor replication and backup health continuously.

**Key Insight:**
- The more aggressive the RTO/RPO, the higher the cost and complexity.
  - Automation reduces human error and speeds recovery.

**Use Case:**
- Meeting compliance requirements for financial transaction recovery.
  - Ensuring minimal downtime for a global e-commerce platform.
  - Protecting critical healthcare systems from data loss.

**Results:**
- Predictable recovery times and minimal data loss during disasters.
  - Increased stakeholder confidence in business continuity.

**AWS Services:**
- "Backup and Restore – Periodic backups stored in AWS or offsite; lowest cost, highest RTO/RPO."
• "Pilot Light – Minimal core infrastructure always running; scaled up during recovery."
• "Warm Standby – Scaled-down but fully functional environment ready to scale up."
• "Multi-Site Active/Active – Fully redundant environments in multiple regions; lowest RTO/RPO, highest cost."
• "Data Replication – Continuous or scheduled replication to secondary sites."
• "Automation and Orchestration – Scripts and tools to speed recovery."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.305846', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('5b4103e4-53f8-4bc2-bc3d-cf6641dc26b5', 'fc_resources_networking_resilence_strategies_high_availability_models_md', 'fc_resources_networking_resilence_strategies_high_availability_models_md', '**High Availability Models**

High Availability means designing systems so they keep working even if parts fail. In AWS, this is done by having backups, using multiple locations, and setting up automatic switching when something goes wrong.', '**Best Practices:**
• Distribute resources across multiple AZs or regions.
• Automate failover and recovery processes.
• Regularly test failover scenarios.

**Key Insight:**
- HA design is a trade-off between cost and recovery speed.
  - AWS offers managed services with built-in HA features.

**Use Case:**
- Deploying a multi-AZ RDS database for automatic failover.
  - Using an active-active architecture for a global API service.

**Results:**
- Reduced downtime and improved service reliability.
  - Predictable recovery behavior during failures.

**AWS Services:**
- "Cold Standby – Backup system powered off until needed; low cost, slower recovery."
• "Warm Standby – Scaled-down version of production running; faster recovery."
• "Hot Standby – Fully redundant system running in parallel; instant failover."
• "Multi-AZ Deployment – Resources duplicated across Availability Zones."
• "Load Balancing – Distributes traffic to healthy instances."
• "Health Checks – Automated monitoring to trigger failover."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.316197', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('a3c31f83-0002-4f7c-8e92-f76d0ea33de4', 'fc_resources_networking_resilence_strategies_incident_response_in_networking_md', 'fc_resources_networking_resilence_strategies_incident_response_in_networking_md', '**Incident Response In Networking**

Incident response is about acting fast and methodically when something goes wrong in your AWS network—using monitoring, automation, and clear procedures to restore normal operations.', '**Best Practices:**
• Maintain updated incident response playbooks.
• Automate common containment and remediation actions.
• Conduct regular incident response drills.
• Integrate detection tools with centralized alerting.
• Document all actions for compliance and learning.

**Key Insight:**
- Speed and clarity are critical—well-prepared playbooks save minutes that matter.
  - Automation reduces human error during high-pressure incidents.

**Use Case:**
- Responding to a DDoS attack on a public API.
  - Containing a compromised EC2 instance communicating with a malicious IP.
  - Restoring connectivity after a misconfigured route table disrupts service.

**Results:**
- Reduced impact and faster recovery from network incidents.
  - Improved readiness and confidence in handling future events.

**AWS Services:**
- "Detection Tools – CloudTrail, GuardDuty, VPC Flow Logs, and CloudWatch alarms."
• "Playbooks – Predefined step-by-step response guides."
• "Containment Actions – Isolating compromised resources or blocking malicious traffic."
• "Eradication and Recovery – Removing threats and restoring services."
• "Post-Incident Review – Analyzing root causes and improving processes."
• "Automation – Lambda and EventBridge for rapid remediation."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.326636', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('2cef366e-7729-42ac-a709-4f5582a1a525', 'fc_resources_networking_vpc_connectivity_services_aws_privatelink_deployment_md', 'fc_resources_networking_vpc_connectivity_services_aws_privatelink_deployment_md', '**Aws Privatelink Deployment**

AWS PrivateLink lets you connect to services privately inside AWS. You set up a Network Load Balancer, create endpoints, and control access with security groups and IAM policies—keeping traffic off the public internet.', '**Best Practices:**
• Use TLS for end-to-end encryption.
• Restrict endpoint access with IAM and SG rules.
• Enable private DNS for transparent service consumption.

**Key Insight:**
- PrivateLink isolates service access to AWS’s private network.
  - It supports cross-account and cross-VPC connectivity without route table changes.

**Use Case:**
- Offering a SaaS API privately to customer VPCs.
  - Accessing AWS services without internet exposure.
  - Connecting to partner services securely.

**Results:**
- Secure, private connectivity to services.
  - Reduced attack surface and compliance-friendly architecture.

**AWS Services:**
- "Network Load Balancer (NLB) – Fronts the service for PrivateLink access."
• "VPC Endpoint Service – Publishes the service for PrivateLink consumers."
• "Interface Endpoint – Consumer-side connection to the service."
• "Security Groups – Control inbound and outbound traffic."
• "Private DNS – Optional DNS integration for seamless access."
• "IAM Policies – Restrict who can connect to the service."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.337067', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('42c2b8a1-6fb7-43d1-884f-c26515c79d67', 'fc_resources_networking_vpc_connectivity_services_aws_transit_gateway_md', 'fc_resources_networking_vpc_connectivity_services_aws_transit_gateway_md', '**Aws Transit Gateway**

AWS Transit Gateway is like a central router in the cloud. It connects many networks—VPCs, accounts, and even on-premises—so they can talk to each other through one hub instead of many separate links.', '**Best Practices:**
• Use separate TGW route tables for different environments (prod, dev).
• Enable route propagation selectively to control traffic.
• Monitor TGW metrics with CloudWatch.

**Key Insight:**
- TGW reduces complexity and centralizes control.
  - It supports inter-region peering for global architectures.

**Use Case:**
- Connecting 20+ VPCs across multiple accounts without full mesh peering.
  - Linking hybrid networks with Direct Connect and VPN through a single hub.

**Results:**
- Simplified network topology with centralized routing.
  - Easier scaling and management of hybrid and multi-VPC networks.

**AWS Services:**
- "Transit Gateway – Central hub for network connectivity."
• "Attachments – Connections from VPCs, VPNs, or Direct Connect to TGW."
• "Route Tables – Control traffic flow between attachments."
• "Propagation – Automatic route sharing between attachments."
• "Peering – Connects TGWs across regions."
• "Transit Gateway Network Manager – Monitors and manages TGW deployments."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.347579', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('958560a4-f154-4697-9943-a03e0eab4bd6', 'fc_resources_networking_vpc_connectivity_services_interface_endpoints_md', 'fc_resources_networking_vpc_connectivity_services_interface_endpoints_md', '**Interface Endpoints**

An Interface Endpoint lets your private AWS network connect to services like EC2, KMS, or CloudWatch without using the internet. It uses a virtual network card to make the connection secure and private.', '**Best Practices:**
• Restrict access using security groups and IAM policies.
• Enable private DNS for seamless service integration.
• Monitor endpoint traffic with VPC Flow Logs.

**Key Insight:**
- Interface endpoints extend PrivateLink to nearly all AWS services.
  - They improve security and simplify compliance by avoiding public routing.

**Use Case:**
- Accessing AWS KMS from a private subnet without internet exposure.
  - Connecting to a partner SaaS application via PrivateLink.

**Results:**
- Secure, private access to AWS services from VPC.
  - Reduced attack surface and improved compliance posture.

**AWS Services:**
- "Interface Endpoint – ENI-based connection to AWS services."
• "AWS PrivateLink – Enables private access to services across VPCs."
• "Elastic Network Interface (ENI) – Virtual NIC used for endpoint traffic."
• "Security Groups – Control traffic to/from the endpoint."
• "DNS Integration – Optional private DNS name resolution."
• "VPC – Network where the endpoint is deployed."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.358038', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('aa84174b-279c-4613-8ea9-f5383b617686', 'fc_resources_networking_vpc_connectivity_services_nat_gateway_and_instance_md', 'fc_resources_networking_vpc_connectivity_services_nat_gateway_and_instance_md', '**Nat Gateway And Instance**

A NAT Gateway or NAT Instance lets private AWS resources connect out to the internet while staying hidden from incoming connections. The Gateway is managed by AWS and scales automatically; the Instance is self-managed and customizable.', '**Best Practices:**
• Place NAT in a public subnet with an Elastic IP.
• Use multiple NAT Gateways for multi-AZ resilience.
• Monitor traffic and costs with VPC Flow Logs and CloudWatch.

**Key Insight:**
- NAT Gateways are simpler to operate but cost more at scale.
  - NAT Instances offer flexibility but require patching and scaling management.

**Use Case:**
- Allowing private EC2 instances to download updates from the internet.
  - Enabling private workloads to call external APIs securely.

**Results:**
- Secure outbound internet access for private subnets.
  - Reduced attack surface compared to public-facing resources.

**AWS Services:**
- "NAT Gateway – AWS-managed, highly available, and scalable NAT service."
• "NAT Instance – EC2 instance configured to perform NAT functions."
• "Elastic IP – Public IP assigned to NAT for outbound traffic."
• "Route Table – Directs private subnet traffic to NAT."
• "Security Groups/NACLs – Control traffic to and from NAT."
• "High Availability – Multi-AZ deployment for resilience."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.369091', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('25704a16-3cd9-419e-9549-3918aeed9401', 'fc_resources_networking_vpc_connectivity_services_peering_connection_planning_md', 'fc_resources_networking_vpc_connectivity_services_peering_connection_planning_md', '**Peering Connection Planning**

Peering connection planning is about connecting VPCs so they can communicate directly, without going over the internet, while avoiding unused links and routing inefficiencies.', '**Best Practices:**
• Plan CIDR ranges before creating peering connections.
• Document all peering links and their purpose.
• Monitor traffic to ensure links are used effectively.
• Use tags for cost allocation and governance.

**Key Insight:**
- Peering is non-transitive—each connection is direct between two VPCs.
  - CIDR planning is critical to avoid conflicts that block peering.

**Use Case:**
- Connecting development and production VPCs for shared services.
  - Linking VPCs across accounts for partner integrations.

**Results:**
- Reliable, secure, and efficient inter-VPC communication.
  - Reduced latency and cost compared to internet-based routing.

**AWS Services:**
- "VPC Peering Connection – Direct network link between two VPCs."
• "CIDR Compatibility – Non-overlapping IP ranges required for peering."
• "Routing Tables – Control traffic flow between peered VPCs."
• "Security Groups and NACLs – Enforce access control for peered traffic."
• "Cross-Region Peering – Connects VPCs in different AWS regions."
• "Transit Gateway Alternative – Centralized hub for multiple VPC connections."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.379187', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('94515c5e-4572-4c33-96b8-93d5d6733466', 'fc_resources_networking_vpc_connectivity_services_vpc_gateway_endpoints_md', 'fc_resources_networking_vpc_connectivity_services_vpc_gateway_endpoints_md', '**Vpc Gateway Endpoints**

A VPC Gateway Endpoint is a way to connect your private AWS network directly to services like S3 or DynamoDB. It avoids using the internet, making the connection safer and faster.', '**Best Practices:**
• Use IAM policies to restrict access only through the endpoint.
• Tag endpoints for cost allocation and audit tracking.
• Validate route table entries to ensure correct traffic flow.

**Key Insight:**
- Gateway endpoints improve security posture by eliminating internet exposure.
  - They reduce data transfer costs for supported services.

**Use Case:**
- Accessing S3 buckets from EC2 instances in private subnets without internet gateway.
  - Enforcing IAM policies that restrict access only through the endpoint.

**Results:**
- Secure, private access to S3/DynamoDB.
  - Reduced reliance on NAT Gateway and lower data transfer costs.

**AWS Services:**
- "Gateway Endpoint – A route table-based connection to S3 or DynamoDB."
• "Prefix List – Defines target service IP ranges for routing."
• "Route Table – Directs traffic to the endpoint."
• "IAM Policies – Controls access to services via the endpoint."
• "VPC – The network where the endpoint is deployed."
• "S3/DynamoDB – Supported services for gateway endpoints."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.389613', 0);
INSERT INTO public.flashcards (id, card_id, question_id, front, back, domain, topics, ease_factor, interval_days, review_count, last_reviewed, next_review, created_at, repetitions) VALUES ('2c648362-36c0-45be-824f-00251a58d824', 'fc_resources_networking_vpc_connectivity_services_vpc_peering_md', 'fc_resources_networking_vpc_connectivity_services_vpc_peering_md', '**Vpc Peering**

VPC Peering is a way to link two AWS networks so they can talk to each other privately. It doesn’t use the internet and works across accounts or regions. It’s good for simple connections but doesn’t support transitive routing.', '**Best Practices:**
• Use non-overlapping CIDR blocks to avoid routing conflicts.
• Tag peering connections for audit and cost tracking.
• Monitor traffic with VPC Flow Logs.

**Key Insight:**
- VPC Peering is simple and cost-effective for direct links.
  - It does not support transitive routing or centralized control.

**Use Case:**
- Connecting a shared services VPC to multiple application VPCs.
  - Linking VPCs in different accounts for internal API communication.

**Results:**
- Secure, private communication between VPCs.
  - Reduced reliance on public internet or NAT gateways.

**AWS Services:**
- "VPC Peering Connection – The link between two VPCs."
• "Route Tables – Define traffic paths between VPCs."
• "Security groups – Control traffic between peered resources."
• "CIDR Blocks – Must not overlap between VPCs."
• "Cross-Account Peering – Allows peering between different AWS accounts."
• "Inter-Region Peering – Connects VPCs across AWS regions."', 'Development', '{}', 2.50, 0, 0, NULL, '2026-01-14 00:06:59.738064', '2026-01-14 00:05:55.401065', 0);


--
-- PostgreSQL database dump complete
--

\unrestrict yuFocPzVzyUbuzT6oFkYG0yVKP2rUfaSCGQtvNMw5lV8caLJRVYU70yDLHxThkL

