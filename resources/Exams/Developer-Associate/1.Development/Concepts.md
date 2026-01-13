---
tags:
  - "#dva"
---

# AWS Developer Associate (DVA-C02) Task Statements & Domains

---

## 📝 Task Statement 1: Develop code for applications hosted on AWS

### Knowledge of:
- **Architectural patterns** → event-driven, microservices, monolithic, choreography, orchestration, fanout
- **Idempotency** → ensure repeated requests don’t cause duplicate side effects
- **Stateful vs Stateless** → stateful retains session/data; stateless processes each request independently
- **Tightly vs Loosely coupled**;; → tight = dependencies; loose = modular, resilient
- **Fault-tolerant design patterns** → retries w/ exponential backoff + jitter, dead-letter queues
- **Synchronous vs Asynchronous** → sync = blocking, async = decoupled/non-blocking

### Skills in:
- Creating fault-tolerant/resilient apps (Java, C#, Python, JS, TS, Go)
- Creating/extending APIs (transformations, validation rules, override status codes)
- Writing/running unit tests (e.g., AWS SAM)
- Writing code for messaging services (SNS, SQS, EventBridge)
- Using AWS SDKs/APIs in code
- Handling data streaming (Kinesis, DynamoDB Streams)

---

## 📝 Task Statement 2: Develop code for AWS Lambda

### Knowledge of:
- **Event source mapping**;; → connect streams/queues to Lambda
- **Stateless applications**;; → Lambda functions don’t persist state
- **Unit testing** → validate logic locally/in dev env
- **Event-driven architecture** → triggers from events
- **Scalability** → auto scaling concurrency
- **VPC access** → Lambda ENIs for private resources

### Skills in:
- Configuring Lambda (env vars, memory, concurrency, timeout, runtime, handler, layers, extensions, triggers, destinations)
- Handling event lifecycle/errors (Lambda Destinations, DLQs)
- Writing/running test code with AWS tools
- Integrating Lambda with AWS services (S3, DynamoDB, API Gateway, etc.)
- Tuning Lambda for performance (init outside handler, optimize memory/compute)

---

## 📝 Task Statement 3: Use data stores in application development

### Knowledge of:
- Relational vs Non-relational databases
- CRUD operations
- High-cardinality partition keys → balanced access in DynamoDB
- Cloud storage options → file, object, databases
- Consistency models → strongly vs eventually consistent
- Query vs Scan operations (DynamoDB)
- DynamoDB keys & indexing
- Caching strategies → write-through, read-through, lazy loading, TTL
- S3 tiers & lifecycle management
- Ephemeral vs Persistent storage patterns

### Skills in:
- Serializing/deserializing data for persistence
- Using/managing/maintaining data stores
- Managing data lifecycles
- Using caching services (ElastiCache, DynamoDB TTL)

---

## 🔒 Security (26%)
- Authentication/authorization, IAM roles, bearer tokens, federated access
- Encryption keys, cross-account encryption, key rotation, certificates
- Secure env variables & sensitive data with Secrets Manager

---

## 🚀 Deployment (24%)
- Preparing/deploying artifacts
- Testing in dev environments, automating deployment testing
- Using AWS CI/CD services (CodePipeline, CodeBuild, CodeDeploy, SAM, CDK)
- Infra as code (CloudFormation, CDK)
- Managing repos, commits, rollbacks, release management, runtime configs

---

## 🔧 Troubleshooting & Optimization (18%)
- Root cause analysis, observability, performance tuning
- Metrics, logs, traces, custom metrics
- Logging strategies, alerts, tracing with annotations
- Optimizing memory/compute, caching, subscription filter policies

---

## 📘 About the course
- Intermediate-level, readiness check for exam
- Covers permissions, business logic, authentication, deployment, debugging
- Organized into 4 modules (one per domain)
- Includes lessons + sample exam walkthroughs
- Provides resources + flashcards
- Helps identify knowledge gaps
- Registration/resources on AWS certification page

---

## ⭐ Key Takeaways
- Use exam guide to understand domains
- Evaluate preparedness as you progress
- Focus on HA, scalability, security, cost optimization, deployment best practices
- Course = readiness check, not full AWS service coverage
