# AWS Developer Associate - Essential Service Features

This guide focuses on the **developer-specific features** you need to know for each in-scope AWS service, organized by exam domain emphasis.

---

## 🔥 Tier 1 Services (Must Know Deeply)

### AWS Lambda

**Core Concepts:**
- **Execution Environment:** Runtime, handler, context object, /tmp storage (512MB-10GB)
- **Initialization:** Code outside handler runs once per container (warm start optimization)
- **Event Sources:** Synchronous (API Gateway, ALB) vs Asynchronous (S3, SNS, EventBridge) vs Stream/Poll-based (SQS, Kinesis, DynamoDB Streams)
- **Concurrency:** Reserved, provisioned, burst (1000 default, region limit)
- **Timeouts:** Max 15 minutes (900 seconds)
- **Memory:** 128MB - 10GB (CPU scales with memory)

**Key Features for Exam:**
- **Environment Variables:** Store config, can be encrypted with KMS
- **Layers:** Share code/dependencies across functions (max 5 layers, 250MB total)
- **Versions:** Immutable snapshots ($LATEST is mutable)
- **Aliases:** Pointers to versions, enable weighted routing for canary/blue-green
- **Destinations:** Route async invocation results (success/failure) to SQS, SNS, EventBridge, Lambda
- **DLQ:** Dead Letter Queue for failed async invocations (SQS or SNS)
- **VPC Access:** Uses ENIs, can access private resources, but adds cold start latency
- **Extensions:** Run alongside function (internal/external, logging, monitoring, security)
- **Error Handling:** Retries 2x for async, 0x for sync, configurable for streams

**Performance Optimization:**
- Initialize SDK clients outside handler
- Use SnapStart for Java (instant startup)
- Adjust memory for CPU needs (test 128MB vs 1024MB vs 3008MB)
- Use Lambda Power Tuning for cost/performance balance
- Keep packages small, use layers
- Enable X-Ray for tracing

**Deployment:**
- Zip file (50MB max) or container image (10GB max)
- Use SAM or CDK for IaC deployment
- SAM Local for local testing
- CodeDeploy for deployment strategies (Linear, Canary, All-at-once)

---

### Amazon DynamoDB

**Core Concepts:**
- **NoSQL:** Key-value and document database
- **Tables:** Collection of items (rows)
- **Items:** Collection of attributes (max 400KB)
- **Primary Key:** Partition key (required) + sort key (optional)
- **Capacity Modes:** On-demand (pay-per-request) vs Provisioned (RCU/WCU)

**Key Features for Exam:**
- **Partition Key Design:** High cardinality, uniform access pattern (use composite keys, add random suffix)
- **Sort Key:** Enables range queries, hierarchical data modeling
- **Global Secondary Index (GSI):** Different partition/sort key, eventually consistent, project attributes
- **Local Secondary Index (LSI):** Same partition key, different sort key, strongly/eventually consistent, limit 5 per table
- **DynamoDB Streams:** Change data capture, 24-hour retention, Lambda trigger
- **Conditional Writes:** Optimistic locking (version attribute), prevent overwrites
- **Batch Operations:** BatchGetItem (100 items), BatchWriteItem (25 items), TransactWriteItems (25 items, ACID)
- **Query vs Scan:** Query = efficient (uses key), Scan = inefficient (full table scan)
- **TTL:** Auto-delete expired items (free, eventually consistent)
- **Point-in-Time Recovery (PITR):** Backup/restore to any second in last 35 days
- **Global Tables:** Multi-region, active-active replication

**Consistency Models:**
- **Eventually Consistent Reads:** Default, lower cost, 1 RCU = 8KB/sec
- **Strongly Consistent Reads:** Higher cost, 1 RCU = 4KB/sec, not available on GSI

**Error Handling:**
- **ProvisionedThroughputExceededException:** Throttling, implement exponential backoff with jitter
- **ConditionalCheckFailedException:** Conditional write failed
- **ValidationException:** Invalid request format

---

### Amazon API Gateway

**Types:**
- **REST API:** Full-featured, caching, request/response transformation, private/edge/regional
- **HTTP API:** Lower cost, lower latency, JWT authorizers, OIDC/OAuth 2.0
- **WebSocket API:** Bidirectional, persistent connections, $connect/$disconnect/$default routes

**Key Features for Exam:**
- **Integration Types:**
  - **Lambda Proxy:** Passes entire request to Lambda, Lambda returns proper response format
  - **Lambda Custom:** Use VTL mapping templates to transform request/response
  - **HTTP Proxy:** Forward to HTTP endpoint
  - **HTTP Custom:** Transform with VTL
  - **AWS Service:** Integrate directly with AWS services (S3, DynamoDB, Kinesis)
  - **Mock:** Return static response

- **Authorization:**
  - **IAM:** SigV4 signed requests
  - **Cognito User Pools:** JWT tokens
  - **Lambda Authorizer:** Custom auth logic (token-based or request-based)
  - **API Keys:** For usage plans, not for authorization

- **Request/Response Transformation:** VTL (Velocity Template Language) mapping templates
- **Stages:** Environments (dev/test/prod), stage variables for dynamic config
- **Deployment:** Must deploy to stage after changes
- **Caching:** Stage-level cache (0.5GB-237GB), TTL 0-3600 seconds
- **Throttling:** Account limit (10,000 rps), burst 5000, per-method limits
- **Usage Plans:** Rate limiting, quotas, API keys
- **Custom Domains:** Use ACM certificate, Route 53 alias record
- **CORS:** Enable for browser-based clients

**Monitoring:**
- CloudWatch metrics (4XX, 5XX, latency, cache hit/miss)
- CloudWatch Logs (execution logs, access logs)
- X-Ray for tracing

---

### AWS IAM

**Core Concepts:**
- **Users:** Long-term credentials (password, access keys)
- **Groups:** Collections of users, apply policies
- **Roles:** Temporary credentials via AssumeRole
- **Policies:** JSON documents defining permissions

**Key Features for Exam:**
- **Policy Types:**
  - **Identity-based:** Attached to users/groups/roles
  - **Resource-based:** Attached to resources (S3 bucket policy, Lambda resource policy)
  - **Permissions Boundaries:** Max permissions a user/role can have
  - **Service Control Policies (SCPs):** Organization-level restrictions
  - **Session Policies:** Limit permissions during AssumeRole

- **Policy Evaluation Logic:**
  1. Explicit Deny → denies request
  2. Organization SCP → if deny, request denied
  3. Resource-based policy → if allow, might allow (depends on trust)
  4. IAM permissions boundary → limits max permissions
  5. Identity-based policy → if allow, request allowed
  6. If no allow, implicit deny

- **Principal Types:**
  - **AWS Account:** 123456789012
  - **IAM User:** arn:aws:iam::123456789012:user/username
  - **IAM Role:** arn:aws:iam::123456789012:role/rolename
  - **Federated User:** Web identity or SAML
  - **AWS Service:** lambda.amazonaws.com

- **Conditions:** Restrict access based on context (IP, MFA, time, tags)
- **Roles:** Delegate access, cross-account, service roles (Lambda, EC2, ECS)
- **STS:** Temporary credentials (AssumeRole, AssumeRoleWithWebIdentity, GetSessionToken)

**Best Practices:**
- Use roles, not access keys
- Principle of least privilege
- Enable MFA for sensitive operations
- Rotate credentials regularly
- Use policy conditions to restrict access
- Use IAM Access Analyzer to find unintended access

---

### Amazon S3

**Key Features for Exam:**
- **Storage Classes:**
  - **Standard:** Frequent access, 99.99% availability, 11 9s durability
  - **Intelligent-Tiering:** Auto-moves between tiers based on access
  - **Standard-IA:** Infrequent access, lower cost, retrieval fee
  - **One Zone-IA:** Single AZ, lower cost
  - **Glacier Instant Retrieval:** Archive, millisecond retrieval
  - **Glacier Flexible Retrieval:** Archive, minutes-hours retrieval
  - **Glacier Deep Archive:** Lowest cost, 12-hour retrieval

- **Lifecycle Policies:** Transition objects between classes, expire old versions
- **Versioning:** Keep multiple versions, enable to protect from deletes
- **Event Notifications:** Trigger Lambda, SQS, SNS on object operations (PUT, POST, DELETE)
- **Server-Side Encryption:**
  - **SSE-S3:** S3-managed keys (default)
  - **SSE-KMS:** KMS-managed keys, audit with CloudTrail
  - **SSE-C:** Customer-provided keys
  - **DSSE-KMS:** Dual-layer encryption with KMS

- **Access Control:**
  - **Bucket Policies:** Resource-based policies (public access, cross-account)
  - **IAM Policies:** User/role-based access
  - **ACLs:** Legacy, use bucket policies instead
  - **Block Public Access:** Account/bucket level safety

- **Performance:**
  - **Multipart Upload:** >100MB, required for >5GB
  - **Transfer Acceleration:** Use CloudFront edge locations
  - **Byte-Range Fetches:** Download parts of objects
  - **S3 Select:** Query objects with SQL

- **Cross-Region Replication (CRR):** Async replication, versioning required
- **Signed URLs/Cookies:** Temporary access to private objects
- **Static Website Hosting:** Host HTML/CSS/JS, use CloudFront for CDN

---

### AWS CodePipeline, CodeBuild, CodeDeploy

#### CodePipeline
**Key Concepts:**
- **Pipeline:** Workflow with stages (source → build → test → deploy)
- **Stage:** Group of actions (sequential or parallel)
- **Action:** Single task (source, build, test, deploy, approval, invoke)

**Features:**
- **Source Providers:** CodeCommit, GitHub, S3, ECR
- **Build Providers:** CodeBuild, Jenkins
- **Deploy Providers:** CodeDeploy, ECS, Elastic Beanstalk, CloudFormation, S3
- **Approval Actions:** Manual approval gate
- **Invoke Actions:** Lambda, Step Functions
- **Artifacts:** Output from one stage, input to next (stored in S3)
- **Cross-Account:** Deploy to different AWS accounts
- **Rollback:** CloudFormation stack update rollback, CodeDeploy rollback

#### CodeBuild
**Key Concepts:**
- **Build Projects:** Configure source, environment, buildspec
- **buildspec.yml:** Define build commands and artifacts
- **Build Environment:** Managed images (Ubuntu, Amazon Linux) or custom Docker

**Buildspec Phases:**
```yaml
version: 0.2
phases:
  install:  # Install dependencies
  pre_build:  # Commands before build
  build:  # Build commands
  post_build:  # Commands after build
artifacts:  # What to upload to S3
reports:  # Test reports
cache:  # Dependencies to cache
```

**Features:**
- **Environment Variables:** Plaintext, Parameter Store, Secrets Manager
- **VPC:** Run in VPC to access private resources
- **Caching:** Local (Docker layers) or S3 (dependencies)
- **Reports:** JUnit XML, Cucumber JSON (test results, code coverage)
- **Logs:** CloudWatch Logs, S3

#### CodeDeploy
**Key Concepts:**
- **Application:** Logical container for deployments
- **Deployment Group:** Target instances/services (EC2, Lambda, ECS)
- **Deployment Configuration:** How to deploy (AllAtOnce, HalfAtATime, OneAtATime, Linear, Canary)
- **AppSpec:** Define deployment actions (appspec.yml for EC2/ECS, appspec.json for Lambda)

**Deployment Strategies:**
- **In-Place (EC2):** Update existing instances, downtime possible
- **Blue/Green (EC2/ECS/Lambda):** New environment, traffic shift, rollback easy
- **Canary (Lambda):** Shift traffic gradually (Canary10Percent5Minutes)
- **Linear (Lambda):** Shift traffic in equal increments (Linear10PercentEvery1Minute)
- **All-at-Once (Lambda):** Immediate shift

**Features:**
- **Hooks (EC2):** ApplicationStop, BeforeInstall, AfterInstall, ApplicationStart, ValidateService
- **Hooks (Lambda):** BeforeAllowTraffic, AfterAllowTraffic
- **Rollback:** Automatic or manual, redeploy previous version
- **Alarms:** Integrate with CloudWatch alarms, auto-rollback

---

### Amazon CloudWatch

**Key Features for Exam:**
- **Metrics:** Data points over time (CPU, disk, network, custom)
- **Namespaces:** Container for metrics (AWS/EC2, AWS/Lambda, Custom)
- **Dimensions:** Name/value pairs to filter metrics (InstanceId, FunctionName)
- **Custom Metrics:** PutMetricData API, up to 30 dimensions
- **Embedded Metric Format (EMF):** Structured logs that generate metrics
- **Standard Resolution:** 1-minute granularity (free for AWS services)
- **High Resolution:** 1-second granularity (custom metrics, extra cost)

**Alarms:**
- **Metric Alarm:** Trigger on threshold (CPU > 80%)
- **Composite Alarm:** Combine multiple alarms
- **Actions:** SNS notification, Auto Scaling, EC2 action (stop/terminate/reboot), Systems Manager

**Logs:**
- **Log Groups:** Container for log streams
- **Log Streams:** Sequence of log events from same source
- **Retention:** 1 day to never expire (default never)
- **CloudWatch Logs Insights:** Query logs with SQL-like language
- **Subscription Filters:** Stream logs to Lambda, Kinesis Data Firehose, Kinesis Data Streams
- **Metric Filters:** Extract metrics from logs

**Dashboards:**
- Create custom dashboards with widgets (line, stacked area, number, pie, bar)
- Cross-region, cross-account
- Automatic refresh

**ServiceLens:**
- Integrates X-Ray traces with CloudWatch metrics and logs
- Service map showing dependencies and health

**Synthetics:**
- Canaries to monitor endpoints
- Simulate user actions

---

### AWS X-Ray

**Key Features for Exam:**
- **Distributed Tracing:** Track requests across microservices
- **Traces:** End-to-end path of a request
- **Segments:** Work done by a single service
- **Subsegments:** More granular work within a segment
- **Annotations:** Key-value pairs for indexing/filtering (max 50 per segment)
- **Metadata:** Additional data not indexed (max 64KB per segment)
- **Service Map:** Visual representation of services and dependencies
- **Trace Groups:** Filter and analyze traces

**Instrumentation:**
- **X-Ray SDK:** Auto-instrument AWS SDK calls, HTTP requests, SQL queries
- **X-Ray Daemon:** Runs on EC2/ECS/Lambda, sends trace data to X-Ray
- **Lambda:** Built-in X-Ray support, enable with environment variable
- **API Gateway:** Enable X-Ray tracing in stage settings
- **Elastic Beanstalk:** Enable in console

**Sampling Rules:**
- Control how many requests to trace
- Default: 1 request/sec + 5% of additional requests
- Custom rules: Match on service name, URL path, HTTP method

**Error Types:**
- **Fault:** Server error (5XX)
- **Error:** Client error (4XX)
- **Throttle:** 429 Too Many Requests

---

### AWS Secrets Manager

**Key Features for Exam:**
- **Secret Types:** Database credentials, API keys, tokens, SSH keys, custom
- **Automatic Rotation:** Lambda function rotates secrets on schedule
- **Versioning:** AWSCURRENT, AWSPENDING, AWSPREVIOUS labels
- **Cross-Region Replication:** Replicate secrets to other regions
- **Resource Policies:** Control access to secrets
- **Encryption:** KMS encryption by default (aws/secretsmanager or custom key)
- **Pricing:** $0.40/secret/month + $0.05 per 10,000 API calls

**vs Systems Manager Parameter Store:**
| Feature | Secrets Manager | Parameter Store |
|---------|----------------|-----------------|
| **Rotation** | Built-in, automatic | Manual (Lambda) |
| **Cost** | $0.40/secret/month | Free (standard), $0.05/param/month (advanced) |
| **Size** | 65,536 bytes | 4KB (standard), 8KB (advanced) |
| **Cross-region** | Built-in replication | Manual (Lambda) |
| **Versioning** | Automatic | Manual |
| **Use Case** | Credentials, sensitive | Configuration, secrets |

---

### Amazon SQS

**Key Features for Exam:**
- **Queue Types:**
  - **Standard:** Unlimited throughput, at-least-once delivery, best-effort ordering
  - **FIFO:** Up to 3000 msg/sec (with batching), exactly-once, strict ordering

- **Message Size:** 1 byte - 256KB
- **Retention:** 1 minute - 14 days (default 4 days)
- **Visibility Timeout:** 0 seconds - 12 hours (default 30 seconds)
- **Long Polling:** Wait up to 20 seconds for messages (reduces empty receives)
- **Delay Queues:** Postpone delivery up to 15 minutes
- **Message Attributes:** Metadata (10 attributes, 256KB total)
- **Dead Letter Queue:** Send failed messages after maxReceiveCount
- **Server-Side Encryption:** KMS or SQS-managed keys

**Patterns:**
- **Decoupling:** Separate producers from consumers
- **Load Leveling:** Buffer requests during traffic spikes
- **Async Processing:** Offload work from web servers
- **Fan-out:** SNS → multiple SQS queues
- **Lambda Trigger:** Poll SQS, batch up to 10,000 records

**Error Handling:**
- **Visibility Timeout:** Extend if processing takes longer
- **DLQ:** Set maxReceiveCount, send to DLQ after retries
- **Exponential Backoff:** Retry with increasing delays

---

### Amazon SNS

**Key Features for Exam:**
- **Topics:** Pub/sub communication channel
- **Subscriptions:** HTTP/S, Email, SQS, Lambda, SMS, Mobile push
- **Message Size:** Up to 256KB
- **Message Attributes:** Metadata for filtering (10 attributes, 256KB total)
- **Filter Policies:** Subscribers receive only matching messages
- **Message Ordering:** Standard (no ordering), FIFO (ordering with SQS FIFO)
- **Delivery Retries:** HTTP/S with exponential backoff (3 attempts)
- **DLQ:** Send failed deliveries to SQS DLQ
- **Server-Side Encryption:** KMS encryption
- **Access Control:** Topic policies (resource-based)

**Patterns:**
- **Fan-out:** One message to multiple subscribers (SQS queues, Lambda functions)
- **Filtering:** Subscription filter policies to route messages
- **Mobile Push:** Send to iOS, Android, Fire OS, Windows
- **Email/SMS:** Notifications to users

**vs SQS:**
| Feature | SNS | SQS |
|---------|-----|-----|
| **Pattern** | Pub/Sub (push) | Point-to-point (pull) |
| **Subscribers** | Multiple | Single (per message) |
| **Retention** | No retention | 1-14 days |
| **Use Case** | Notifications, fan-out | Decoupling, buffering |

---

## 🔸 Tier 2 Services (Know Well)

### Amazon Cognito

**Components:**
- **User Pools:** User directory, sign-up/sign-in, JWT tokens
- **Identity Pools:** Temporary AWS credentials for users (federated or guest)

**User Pools:**
- **Authentication:** Username/password, social (Google, Facebook, Amazon), SAML, OIDC
- **Features:** MFA, email/phone verification, password policies, custom attributes, groups
- **Tokens:** ID token (user info), access token (API access), refresh token
- **Hosted UI:** Pre-built login/signup pages
- **Lambda Triggers:** Pre-signup, post-authentication, pre-token-generation, etc.
- **App Clients:** Define which apps can access user pool

**Identity Pools:**
- **Purpose:** Exchange tokens (Cognito, social, SAML) for temporary AWS credentials
- **Roles:** Authenticated role, unauthenticated role (guest access)
- **Integration:** Works with User Pools or external identity providers

**Common Pattern:**
1. User signs in to User Pool → receives JWT tokens
2. Exchange JWT for AWS credentials via Identity Pool
3. Access AWS services (S3, DynamoDB) with temp credentials

---

### AWS KMS

**Key Features for Exam:**
- **KMS Keys (formerly CMKs):** Encrypt/decrypt data keys
- **Key Types:**
  - **AWS Managed:** Created/managed by AWS (aws/s3, aws/rds, etc.), free, auto-rotate yearly
  - **Customer Managed:** You create/manage, $1/month, optional rotation
  - **AWS Owned:** Used internally by AWS, not visible to you

- **Key Specs:**
  - **Symmetric:** AES-256, single key for encrypt/decrypt, never leaves KMS
  - **Asymmetric:** RSA or ECC, public/private key pair, public key can be downloaded

- **Operations:**
  - **Encrypt:** Encrypt data <4KB directly with KMS
  - **Decrypt:** Decrypt data encrypted with KMS
  - **GenerateDataKey:** Create data key for envelope encryption
  - **ReEncrypt:** Change KMS key without downloading data

- **Envelope Encryption:** Encrypt large data with data key, encrypt data key with KMS key
- **Key Policies:** Resource-based policies (required, default gives account access)
- **Grants:** Temporary, programmatic access to keys (for AWS services)
- **Key Rotation:** Automatic yearly rotation (customer-managed keys), manual for imported keys
- **Cross-Account:** Key policy allows external account, external IAM policy allows access

**Encryption at Rest:**
- **EBS:** Default SSE with aws/ebs key
- **S3:** SSE-S3 (default), SSE-KMS, SSE-C
- **RDS:** Encrypt database with KMS
- **DynamoDB:** SSE with aws/dynamodb or customer-managed
- **Lambda:** Environment variables encrypted with KMS
- **Secrets Manager:** Secrets encrypted with KMS

---

### Amazon RDS & Aurora

**RDS Key Features:**
- **Engines:** MySQL, PostgreSQL, MariaDB, Oracle, SQL Server
- **Multi-AZ:** Synchronous standby replica for HA (automatic failover)
- **Read Replicas:** Async replication for read scaling (up to 15 for Aurora, 5 for others)
- **Automated Backups:** Point-in-time recovery (1-35 days retention)
- **Snapshots:** Manual backups, stored in S3
- **Encryption:** At-rest with KMS, in-transit with TLS
- **IAM Authentication:** Database authentication with IAM roles (MySQL, PostgreSQL, Aurora)
- **Enhanced Monitoring:** OS-level metrics (CloudWatch Agent)
- **Performance Insights:** Database performance analysis

**Aurora Features:**
- **Storage:** Auto-scaling (10GB-128TB), 6 copies across 3 AZs
- **Endpoints:** Writer (single), reader (load-balanced read replicas), custom
- **Aurora Serverless:** Auto-scaling, pause/resume, pay-per-second
- **Aurora Global Database:** Multi-region, <1 second replication lag
- **Backtrack:** Rewind to point in time without restore (MySQL only)
- **Cloning:** Fast, copy-on-write clones

**Developer Considerations:**
- Use read replicas for read-heavy workloads
- Enable IAM authentication for applications
- Use Secrets Manager for credential rotation
- Use connection pooling (RDS Proxy)
- Monitor slow queries with Performance Insights

---

### Amazon ElastiCache

**Engines:**
- **Redis:** Data structures, persistence, replication, clustering, pub/sub
- **Memcached:** Simple, multi-threaded, no persistence, horizontal scaling

**Key Features:**
- **Caching Strategies:**
  - **Lazy Loading (Cache-Aside):** Load data into cache on cache miss
  - **Write-Through:** Write to cache and DB simultaneously
  - **TTL:** Expire keys after time period

- **Redis Features:**
  - **Replication:** Primary/replica for HA and read scaling
  - **Clustering:** Shard data across multiple nodes
  - **Backup/Restore:** Snapshots for persistence
  - **Sorted Sets:** Leaderboards, time-series data
  - **Pub/Sub:** Message broker functionality
  - **Encryption:** In-transit (TLS), at-rest (KMS)
  - **Auth Token:** Password protection

**vs DynamoDB DAX:**
| Feature | ElastiCache (Redis) | DAX |
|---------|---------------------|-----|
| **Purpose** | General caching | DynamoDB caching only |
| **Latency** | Sub-millisecond | Microseconds |
| **Compatibility** | Requires code change | Drop-in replacement |
| **Use Case** | Database cache, session | DynamoDB acceleration |

---

### Amazon EventBridge

**Key Features for Exam:**
- **Event Buses:** Default (AWS services), custom (your apps), partner (SaaS)
- **Rules:** Match event patterns, route to targets (Lambda, SQS, SNS, Step Functions, etc.)
- **Event Patterns:** Filter events by source, detail-type, content
- **Schedule:** Cron or rate expressions for scheduled events
- **Targets:** Up to 5 targets per rule
- **Archive:** Store events for replay
- **Replay:** Re-process past events
- **Cross-Account:** Send events to other AWS accounts
- **Schema Registry:** Discover, create, manage event schemas
- **Pipes:** Connect source to target with filtering and enrichment

**vs SNS:**
| Feature | EventBridge | SNS |
|---------|-------------|-----|
| **Pattern Matching** | Advanced filtering | Basic filtering |
| **Sources** | 90+ AWS services | Manual publish |
| **Archive/Replay** | Yes | No |
| **Schema Registry** | Yes | No |
| **Use Case** | Event-driven architectures | Simple notifications |

---

### AWS Step Functions

**Key Features for Exam:**
- **State Machine:** Workflow definition (JSON, Amazon States Language)
- **States:**
  - **Task:** Do work (Lambda, ECS, Fargate, Batch, SNS, SQS, DynamoDB, etc.)
  - **Choice:** Branching logic (if/else)
  - **Parallel:** Execute branches in parallel
  - **Wait:** Delay for time period
  - **Succeed/Fail:** Terminal states
  - **Pass:** Pass input to output (for testing)
  - **Map:** Iterate over items

- **Workflow Types:**
  - **Standard:** Exactly-once execution, up to 1 year, audit via CloudWatch Logs
  - **Express:** At-least-once, up to 5 minutes, high throughput, lower cost

- **Error Handling:**
  - **Retry:** Exponential backoff, max attempts
  - **Catch:** Handle errors, transition to fallback state

- **Integration Patterns:**
  - **Request-Response:** Immediate response
  - **Run a Job (.sync):** Wait for completion (ECS, Batch, Glue, SageMaker)
  - **Wait for Callback (.waitForTaskToken):** Wait for external process (API Gateway, SNS)

- **Features:**
  - **Input/Output Processing:** $, $.field, $.field[0]
  - **Callbacks:** External processes send taskToken
  - **Service Integrations:** 220+ AWS services
  - **Monitoring:** CloudWatch metrics, X-Ray tracing

---

### AWS CloudFormation, SAM, CDK

#### CloudFormation
**Key Concepts:**
- **Template:** JSON/YAML file describing infrastructure
- **Stack:** Instance of template (resources created together)
- **Change Set:** Preview changes before executing
- **Drift Detection:** Detect manual changes to resources

**Template Sections:**
- **Resources:** Required, defines AWS resources
- **Parameters:** Input values (reusable templates)
- **Mappings:** Key-value lookup tables
- **Conditions:** Create resources conditionally
- **Outputs:** Values to export or display
- **Metadata:** Additional information

**Intrinsic Functions:**
- **Ref:** Reference parameter or resource
- **Fn::GetAtt:** Get attribute of resource
- **Fn::Sub:** Substitute variables
- **Fn::Join:** Join strings
- **Fn::Select:** Select from list
- **Fn::ImportValue:** Import from another stack
- **Condition Functions:** If, And, Or, Not, Equals

#### SAM (Serverless Application Model)
**Key Features:**
- **Extends CloudFormation:** Transform: AWS::Serverless-2016-10-31
- **Simplified Syntax:** Fewer lines for Lambda, API Gateway, DynamoDB
- **Local Testing:** sam local start-api, sam local invoke
- **Deployment:** sam build, sam package, sam deploy
- **Policies:** Pre-built IAM policies (DynamoDBCrudPolicy, SQSPollerPolicy)

**Resource Types:**
- **AWS::Serverless::Function:** Lambda function
- **AWS::Serverless::Api:** API Gateway
- **AWS::Serverless::SimpleTable:** DynamoDB table
- **AWS::Serverless::HttpApi:** HTTP API (lower latency, lower cost)
- **AWS::Serverless::StateMachine:** Step Functions
- **AWS::Serverless::LayerVersion:** Lambda layer

#### CDK (Cloud Development Kit)
**Key Features:**
- **Programming Languages:** TypeScript, JavaScript, Python, Java, C#, Go
- **Constructs:** Reusable cloud components (L1 = CFN resources, L2 = curated, L3 = patterns)
- **Synthesis:** cdk synth generates CloudFormation template
- **Deployment:** cdk deploy creates/updates stack
- **Testing:** Unit tests for infrastructure code

---

### Amazon ECS & ECR

#### ECS (Elastic Container Service)
**Key Concepts:**
- **Cluster:** Logical grouping of tasks/services
- **Task Definition:** Blueprint for your application (image, CPU, memory, env vars, networking)
- **Task:** Instance of task definition (running containers)
- **Service:** Maintains desired number of tasks, integrates with ELB

**Launch Types:**
- **EC2:** You manage instances, full control, lower cost
- **Fargate:** Serverless, AWS manages infrastructure, easier, slightly higher cost

**Features:**
- **Task Roles:** IAM role for containers to access AWS services
- **Execution Role:** IAM role for ECS agent (pull image, send logs)
- **Service Discovery:** Cloud Map integration
- **Load Balancing:** ALB/NLB integration
- **Auto Scaling:** Target tracking, step, scheduled
- **Secrets:** Inject from Secrets Manager or Parameter Store

#### ECR (Elastic Container Registry)
**Key Features:**
- **Private Registry:** Store Docker/OCI images
- **Image Scanning:** Detect vulnerabilities
- **Lifecycle Policies:** Auto-delete old images
- **Replication:** Cross-region, cross-account
- **Encryption:** At-rest with KMS
- **IAM Integration:** Control access with policies

---

## 🔹 Tier 3 Services (Know Basics)

### AWS Elastic Beanstalk
- **PaaS:** Upload code, Beanstalk handles deployment (capacity, load balancing, auto-scaling, monitoring)
- **Platforms:** Java, .NET, Node.js, Python, Ruby, Go, Docker, PHP
- **Deployment:** All-at-once, rolling, rolling with additional batch, immutable, blue/green
- **Configuration:** .ebextensions/ directory with YAML/JSON config files
- **Monitoring:** CloudWatch metrics, health dashboard

### Amazon EKS (Elastic Kubernetes Service)
- **Managed Kubernetes:** Control plane managed by AWS
- **Node Types:** Managed node groups, self-managed, Fargate
- **IAM:** IRSA (IAM Roles for Service Accounts) for pod-level permissions
- **Networking:** VPC CNI plugin, Calico for network policies
- **Storage:** EBS, EFS, FSx integrations

### AWS AppSync
- **GraphQL API:** Managed GraphQL service
- **Data Sources:** DynamoDB, RDS, Lambda, HTTP endpoints, ElastiCache
- **Resolvers:** VTL templates or Lambda functions
- **Real-time:** WebSocket subscriptions
- **Offline:** Sync data when reconnected

### AWS CodeCommit
- **Git Repository:** Fully-managed Git service
- **Authentication:** IAM, HTTPS Git credentials, SSH keys
- **Triggers:** SNS, Lambda
- **Approval Rules:** PR approval workflows

### AWS CodeArtifact
- **Artifact Repository:** Maven, Gradle, npm, pip, NuGet
- **Upstream Repos:** Proxy public repositories (npm, PyPI)
- **Access Control:** IAM policies
- **Cross-Account:** Share packages

### AWS Systems Manager Parameter Store
- **Hierarchical Storage:** /app/dev/db/url
- **Types:** String, StringList, SecureString (KMS encrypted)
- **Tiers:** Standard (free, 4KB, 10,000 params), Advanced ($0.05/month, 8KB, 100,000 params)
- **Versioning:** Track parameter history
- **Policies:** TTL, expiration notifications

### AWS AppConfig
- **Configuration Management:** Feature flags, operational parameters
- **Validators:** JSON Schema, Lambda validation
- **Deployment Strategies:** Linear, exponential, immediate
- **Rollback:** Automatic rollback on CloudWatch alarms

### Amazon Kinesis Data Streams
- **Real-time Streaming:** Ingest, process, analyze streaming data
- **Shards:** Throughput units (1MB/sec in, 2MB/sec out per shard)
- **Retention:** 24 hours (default) to 365 days
- **Consumers:** Lambda, KCL, Kinesis Data Firehose, Kinesis Data Analytics
- **Ordering:** Per partition key within shard

### AWS Certificate Manager (ACM)
- **SSL/TLS Certificates:** Provision, manage, deploy certificates
- **Free:** Public certificates for AWS services
- **Auto-Renewal:** Automatic renewal before expiration
- **Integration:** CloudFront, API Gateway, Elastic Load Balancing
- **ACM Private CA:** Create private certificates

### Amazon CloudFront
- **CDN:** Content delivery network
- **Origins:** S3, ALB, EC2, API Gateway, custom HTTP
- **Caching:** Edge locations, cache behaviors
- **Security:** Signed URLs/cookies, Origin Access Identity (OAI), AWS WAF
- **Lambda@Edge:** Run code at edge locations

---

## 📝 Developer Best Practices Summary

### Lambda Development
- Initialize SDK clients outside handler
- Use environment variables for config
- Implement idempotency for at-least-once invocations
- Use layers for shared dependencies
- Enable X-Ray tracing
- Set appropriate memory (test for optimal cost/performance)
- Use destinations for async error handling

### DynamoDB Development
- Design high-cardinality partition keys
- Use composite sort keys for flexible queries
- Implement conditional writes for consistency
- Use batch operations for efficiency
- Implement exponential backoff for throttling
- Use DynamoDB Streams for CDC
- Enable TTL for auto-expiration

### API Gateway Development
- Use Lambda proxy integration for simplicity
- Implement proper authorization (IAM, Cognito, Lambda authorizers)
- Enable CORS for browser clients
- Use stage variables for environment configs
- Enable caching for read-heavy APIs
- Implement throttling and usage plans
- Monitor with CloudWatch and X-Ray

### Security Development
- Never hardcode credentials
- Use IAM roles for applications
- Use Secrets Manager for sensitive data
- Enable encryption at rest and in transit
- Implement least privilege access
- Use VPC endpoints for private AWS service access
- Enable CloudTrail for audit logging

### CI/CD Development
- Use IaC for all infrastructure (CloudFormation, SAM, CDK)
- Implement automated testing at all stages
- Use Git-based workflows
- Implement approval gates for production
- Use blue/green or canary deployments
- Implement automatic rollback on failures
- Store artifacts in S3 or CodeArtifact

### Observability Development
- Implement structured logging with correlation IDs
- Emit custom metrics for business KPIs
- Use X-Ray for distributed tracing
- Create CloudWatch dashboards for monitoring
- Set up proactive alarms
- Use CloudWatch Logs Insights for analysis
- Implement health checks and synthetic monitoring

---

**This guide covers the essential features for each service from a developer perspective. Focus on understanding when to use each service and how they integrate together for building modern cloud applications.**
