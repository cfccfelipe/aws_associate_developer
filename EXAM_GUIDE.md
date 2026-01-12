# AWS Certified Developer Associate (DVA-C02) - Official Exam Guide

## Exam Overview

**Exam Code:** DVA-C02
**Duration:** 130 minutes
**Questions:** 65 questions (multiple choice and multiple response)
**Passing Score:** 720/1000
**Cost:** 150 USD
**Validity:** 3 years
**Languages:** English, Japanese, Korean, Portuguese (Brazil), Simplified Chinese, Spanish (Latin America)

---

## Exam Domains and Weightings

| Domain | Weight | Focus Areas |
|--------|---------|-------------|
| **Domain 1: Development with AWS Services** | 32% | Application development, Lambda, data stores |
| **Domain 2: Security** | 26% | Authentication, encryption, sensitive data |
| **Domain 3: Deployment** | 24% | Artifacts, testing, CI/CD, IaC |
| **Domain 4: Troubleshooting and Optimization** | 18% | Root cause analysis, observability, optimization |

**Total:** 100%

---

## Domain 1: Development with AWS Services (32%)

### Task Statement 1.1: Develop code for applications hosted on AWS

**Knowledge of:**
- Architectural patterns (event-driven, microservices, monolithic, choreography, orchestration, fanout)
- Idempotency
- Differences between stateful and stateless concepts
- Differences between tightly coupled and loosely coupled components
- Fault-tolerant design patterns (retry logic with exponential backoff and jitter, dead-letter queues)
- Differences between synchronous and asynchronous patterns

**Skills in:**
- Creating fault-tolerant and resilient applications in programming languages (Java, C#, Python, JavaScript, TypeScript, Go)
- Creating, extending, and maintaining APIs (API Gateway)
- Using the AWS CLI, AWS SDKs, and AWS CloudShell
- Using encryption-at-rest and in-transit capabilities (TLS, IPsec, API Gateway with AWS services)
- Developing event-driven architectures by using services like EventBridge
- Developing solutions that use Amazon S3 event notifications and AWS Lambda
- Interacting with AWS services

**AWS Services and Features:**
- Analytics: Kinesis
- Application Integration: AppSync, EventBridge, SNS, SQS, Step Functions
- Compute: EC2, Lambda
- Containers: ECS, EKS
- Database: Aurora, DynamoDB, ElastiCache, RDS
- Developer Tools: Cloud9, CodeArtifact, CodeCommit, CodeDeploy, CodePipeline
- Networking: API Gateway, Elastic Load Balancing, VPC
- Security: IAM, KMS
- Storage: S3

### Task Statement 1.2: Develop code for AWS Lambda

**Knowledge of:**
- Event source mapping
- Stateless applications
- Unit testing
- Event-driven architecture
- Scalability
- The access of private resources in VPCs from Lambda code

**Skills in:**
- Configuring Lambda functions (memory, timeout, runtime, handler, layers, extensions, triggers, destinations)
- Configuring Lambda execution environment, permissions, and lifecycle
- Using Lambda runtimes, extensions, and layers
- Writing Lambda functions (event handlers)
- Using the AWS CLI, AWS SDKs, and AWS CloudShell
- Managing the deployment process (environment variables, secrets management)
- Debugging Lambda functions using Amazon CloudWatch and AWS X-Ray

**AWS Services and Features:**
- Compute: Lambda
- Developer Tools: SAM, CDK
- Networking: API Gateway, Application Load Balancer
- Storage: S3, EFS

### Task Statement 1.3: Use data stores in application development

**Knowledge of:**
- Relational and non-relational databases
- Create, read, update, and delete (CRUD) operations
- High-cardinality partition keys for balanced partition access
- Cloud storage options (file, object, databases)
- Consistency models in databases (strongly consistent, eventually consistent)
- Differences between query and scan operations
- DynamoDB keys and indexing
- Caching strategies (lazy loading, write-through, read-through, TTL)
- Amazon S3 tiers and lifecycle management
- Differences between ephemeral and persistent data storage patterns

**Skills in:**
- Serializing and deserializing data to provide persistence to a data store
- Using, managing, and maintaining data stores
- Managing data lifecycles
- Using data caching services

**AWS Services and Features:**
- Database: Aurora, DynamoDB, ElastiCache, MemoryDB for Redis, RDS
- Storage: EBS, EFS, S3, S3 Glacier

---

## Domain 2: Security (26%)

### Task Statement 2.1: Implement authentication and/or authorization for applications and AWS services

**Knowledge of:**
- Identity federation (SAML, OIDC, Amazon Cognito)
- Bearer tokens (OAuth, AWS STS)
- The differences between user authentication and application authentication (user pools, identity pools)
- Resource-based policies, service policies, and principal policies
- Role-based access control (RBAC)
- Application authorization that uses ACLs
- The principle of least privilege
- Differences between AWS managed policies and customer-managed policies
- IAM

**Skills in:**
- Using an identity provider to implement federated access (Cognito, IAM)
- Securing applications by using bearer tokens
- Configuring programmatic access to AWS
- Making authenticated calls to AWS services
- Assuming an IAM role
- Defining permissions for principals

**AWS Services and Features:**
- Security: Cognito, IAM, KMS, Secrets Manager, Systems Manager Parameter Store, STS, IAM Identity Center
- Networking: API Gateway

### Task Statement 2.2: Implement encryption by using AWS services

**Knowledge of:**
- Encryption at rest and in transit
- Certificate management (AWS Certificate Manager)
- Key protection (key rotation, key lifecycle)
- Differences between client-side encryption and server-side encryption
- Differences between AWS managed KMS keys and customer-managed KMS keys

**Skills in:**
- Using encryption keys to encrypt or decrypt data
- Generating certificates and SSH keys for development purposes
- Using encryption across account boundaries
- Enabling and disabling key rotation

**AWS Services and Features:**
- Security: Certificate Manager, KMS
- Database: RDS, DynamoDB
- Storage: S3, EBS
- Networking: API Gateway

### Task Statement 2.3: Manage sensitive data in application code

**Knowledge of:**
- Data classification (PII, PHI)
- Environment variables
- Secrets management (Secrets Manager, Systems Manager Parameter Store)
- Secure credential handling

**Skills in:**
- Encrypting environment variables that contain sensitive data
- Using secret management services to secure sensitive data
- Sanitizing sensitive data

**AWS Services and Features:**
- Security: Secrets Manager, Systems Manager Parameter Store, KMS
- Compute: Lambda

---

## Domain 3: Deployment (24%)

### Task Statement 3.1: Prepare application artifacts to be deployed to AWS

**Knowledge of:**
- Ways to access application configuration data (AWS AppConfig, Secrets Manager, Parameter Store)
- Lambda deployment packaging, layers, and configuration options
- Git-based version control tools (Git, AWS CodeCommit)
- Container images

**Skills in:**
- Managing the dependencies of the code module (environment variables, configuration files, container images)
- Organizing files and a directory structure for application deployment
- Using code repositories in deployment environments
- Applying application requirements for resources (memory, cores)

**AWS Services and Features:**
- Developer Tools: CodeArtifact, CodeCommit
- Compute: Lambda
- Containers: ECR
- Management: AppConfig
- Security: Secrets Manager, Systems Manager Parameter Store

### Task Statement 3.2: Test applications in development environments

**Knowledge of:**
- Features in AWS services that perform application deployment
- Integration testing that uses mock endpoints
- Lambda versions and aliases

**Skills in:**
- Testing deployed code by using AWS services and tools
- Performing mock integration for APIs and resolving integration dependencies
- Testing applications by using development endpoints (API Gateway stages)
- Deploying application stack updates to existing environments (SAM templates, CDK)

**AWS Services and Features:**
- Developer Tools: Cloud9, CloudShell, SAM, CDK
- Compute: Lambda, Elastic Beanstalk
- Networking: API Gateway
- Containers: Copilot, Amplify

### Task Statement 3.3: Automate deployment testing

**Knowledge of:**
- API Gateway stages
- Branches and actions in the continuous integration and continuous delivery (CI/CD) workflow
- Automated software testing (unit tests, mock tests)

**Skills in:**
- Creating test events (JSON payloads for Lambda, API Gateway)
- Deploying API resources to various environments
- Creating application environments that correspond to approved versions (Lambda aliases, container image tags, AWS Amplify branches, AWS Copilot environments)
- Implementing and deploying infrastructure as code (IaC) templates (SAM, CloudFormation)
- Managing environments in individual AWS services (API Gateway stages)

**AWS Services and Features:**
- Developer Tools: CodeBuild, CodeCommit, CodeDeploy, CodePipeline, SAM, CDK
- Compute: Lambda
- Networking: API Gateway
- Provisioning: CloudFormation
- Containers: Amplify, Copilot

### Task Statement 3.4: Deploy code by using AWS CI/CD services

**Knowledge of:**
- Git-based version control tools (Git, CodeCommit)
- Manual and automated approvals in CodePipeline
- Access application configurations from AWS AppConfig and Secrets Manager
- CI/CD workflows that use AWS services
- Application deployment that uses AWS services and tools (CloudFormation, CDK, SAM, CodeArtifact, Copilot, Amplify, Lambda)
- Lambda deployment packaging options
- API Gateway stages and custom domains
- Deployment strategies (canary, blue/green, rolling)

**Skills in:**
- Updating existing IaC templates (SAM, CloudFormation)
- Managing application environments by using AWS services
- Deploying an application version by using deployment strategies
- Committing code to a repository to invoke build, test, and deployment actions
- Using orchestrated workflows to deploy code to different environments
- Performing application rollbacks by using existing deployment strategies
- Using labels and branches for version and release management
- Using existing runtime configurations to create dynamic deployments (API Gateway stage variables, Lambda environment variables)

**AWS Services and Features:**
- Developer Tools: CodeArtifact, CodeBuild, CodeCommit, CodeDeploy, CodePipeline, SAM, CDK
- Compute: Lambda, Elastic Beanstalk
- Networking: API Gateway
- Provisioning: CloudFormation, AppConfig
- Containers: Amplify, Copilot, ECR
- Storage: S3

---

## Domain 4: Troubleshooting and Optimization (18%)

### Task Statement 4.1: Assist in a root cause analysis

**Knowledge of:**
- Logging and monitoring systems (CloudWatch, X-Ray)
- Log query languages (CloudWatch Logs Insights)
- Data visualizations (CloudWatch dashboards)
- Code analysis tools
- Common HTTP error codes
- Common exceptions generated by SDKs
- Service maps in AWS X-Ray

**Skills in:**
- Debugging code to identify defects
- Interpreting application metrics, logs, and traces
- Querying logs to find relevant data
- Implementing custom metrics (CloudWatch embedded metric format)
- Reviewing application health by using dashboards and insights
- Troubleshooting deployment failures by using service output logs

**AWS Services and Features:**
- Developer Tools: CodeBuild, CodeCommit, CodeDeploy, CodePipeline, X-Ray
- Management: CloudWatch, CloudWatch Logs, CloudWatch Synthetics
- Compute: Lambda

### Task Statement 4.2: Instrument code for observability

**Knowledge of:**
- Distributed tracing
- Differences between logging, monitoring, and observability
- Structured logging (JSON, correlation IDs)
- Application metrics (custom, embedded, built-in)

**Skills in:**
- Implementing an effective logging strategy to record application behavior and state
- Implementing code that emits custom metrics
- Adding annotations for tracing services
- Implementing notification alerts for specific actions (quota limits, deployment completions, errors)
- Implementing tracing by using AWS services and tools (X-Ray, CloudWatch ServiceLens)

**AWS Services and Features:**
- Developer Tools: X-Ray
- Management: CloudWatch, CloudWatch Logs
- Application Integration: SNS

### Task Statement 4.3: Optimize applications by using AWS services and features

**Knowledge of:**
- Caching
- Concurrency
- Messaging services (SQS, SNS)

**Skills in:**
- Profiling application performance
- Determining minimum memory and compute power for an application
- Using subscription filter policies to optimize messaging
- Caching content based on request headers

**AWS Services and Features:**
- Networking: API Gateway, CloudFront, Elastic Load Balancing
- Database: ElastiCache, MemoryDB for Redis, DynamoDB Accelerator (DAX)
- Application Integration: SQS, SNS
- Compute: Lambda
- Management: CloudWatch

---

## In-Scope AWS Services and Features

### Analytics
- Amazon Kinesis

### Application Integration
- AWS AppSync
- Amazon EventBridge
- Amazon SNS
- Amazon SQS
- AWS Step Functions

### Compute
- Amazon EC2
- AWS Elastic Beanstalk
- AWS Lambda
- AWS Serverless Application Model (AWS SAM)

### Containers
- AWS Copilot
- Amazon ECR
- Amazon ECS
- Amazon EKS

### Database
- Amazon Aurora
- Amazon DynamoDB
- Amazon DynamoDB Accelerator (DAX)
- Amazon ElastiCache
- Amazon MemoryDB for Redis
- Amazon RDS

### Developer Tools
- AWS Amplify
- AWS Cloud9
- AWS CloudShell
- AWS CodeArtifact
- AWS CodeBuild
- AWS CodeCommit
- AWS CodeDeploy
- AWS CodePipeline
- AWS CodeStar
- Amazon CodeGuru
- AWS CDK
- AWS X-Ray

### Management and Governance
- AWS AppConfig
- AWS CLI
- Amazon CloudWatch
- Amazon CloudWatch Logs
- AWS Systems Manager

### Networking and Content Delivery
- Amazon API Gateway
- Amazon CloudFront
- Elastic Load Balancing
- Amazon Route 53
- Amazon VPC

### Security, Identity, and Compliance
- AWS Certificate Manager (ACM)
- Amazon Cognito
- AWS IAM
- AWS IAM Identity Center
- AWS KMS
- AWS Secrets Manager
- AWS Security Token Service (AWS STS)
- AWS WAF

### Storage
- Amazon EBS
- Amazon EFS
- Amazon S3
- Amazon S3 Glacier

---

## Key Developer Concepts to Master

### 1. Lambda Best Practices
- Initialize SDK clients outside the handler
- Use environment variables for configuration
- Implement proper error handling with DLQs
- Optimize memory for cost/performance balance
- Use Lambda layers for shared dependencies
- Implement proper logging with structured logs
- Use Lambda destinations for async invocations
- Understand cold starts and mitigation strategies

### 2. DynamoDB Design
- Choose appropriate partition keys (high cardinality)
- Use composite sort keys for complex queries
- Implement GSIs and LSIs strategically
- Use DynamoDB Streams for change data capture
- Implement optimistic locking with conditional writes
- Use batch operations for efficiency
- Implement proper error handling with exponential backoff
- Use TTL for automatic item expiration

### 3. API Gateway Integration
- Understand REST vs HTTP vs WebSocket APIs
- Implement proper authentication (IAM, Cognito, Lambda authorizers)
- Use request/response transformations
- Implement caching strategies
- Use stage variables for environment configs
- Implement throttling and usage plans
- Use custom domains with ACM certificates
- Monitor with CloudWatch and X-Ray

### 4. CI/CD Best Practices
- Use infrastructure as code (CloudFormation, CDK, SAM)
- Implement automated testing at all stages
- Use blue/green or canary deployment strategies
- Implement rollback mechanisms
- Use Git-based workflows with CodeCommit
- Integrate security scanning in pipelines
- Use CodeArtifact for dependency management
- Implement approval gates for production

### 5. Security Best Practices
- Always use IAM roles, never access keys in code
- Implement least privilege access
- Encrypt data at rest and in transit
- Use Secrets Manager for sensitive data
- Implement proper VPC configurations
- Use security groups and NACLs appropriately
- Enable CloudTrail for audit logging
- Implement MFA for sensitive operations

### 6. Observability Best Practices
- Implement structured logging with correlation IDs
- Use CloudWatch custom metrics
- Implement distributed tracing with X-Ray
- Create meaningful dashboards
- Set up proactive alarms
- Use CloudWatch Logs Insights for analysis
- Implement synthetic monitoring with CloudWatch Synthetics
- Track business metrics alongside technical metrics

---

## Study Recommendations

### Domain Weightings Study Time (Based on 3 hours/day for 6 days = 18 hours total)

- **Domain 1 (32%):** ~6 hours - Focus on Lambda, DynamoDB, event-driven patterns
- **Domain 2 (26%):** ~5 hours - Focus on IAM, KMS, Cognito, secrets management
- **Domain 3 (24%):** ~4.5 hours - Focus on CI/CD services, IaC, deployment strategies
- **Domain 4 (18%):** ~3.5 hours - Focus on CloudWatch, X-Ray, optimization techniques

### Daily Study Plan Structure

Each 3-hour session should include:
1. **Theory Review (60 min):** Read concept documents
2. **Practice Questions (60 min):** Complete 20-30 questions
3. **Hands-on/Flashcards (60 min):** Use the quiz app and review services

### Priority Services to Master

**Tier 1 (Must Know Deeply):**
- AWS Lambda
- Amazon DynamoDB
- Amazon API Gateway
- AWS IAM
- Amazon S3
- AWS CodePipeline/CodeBuild/CodeDeploy
- Amazon CloudWatch
- AWS X-Ray
- AWS Secrets Manager
- Amazon SQS/SNS

**Tier 2 (Know Well):**
- Amazon ECS/ECR
- Amazon RDS/Aurora
- Amazon ElastiCache
- Amazon Cognito
- AWS KMS
- AWS CloudFormation/SAM/CDK
- Amazon EventBridge
- AWS Step Functions
- Amazon Kinesis
- AWS Systems Manager

**Tier 3 (Know Basics):**
- AWS Elastic Beanstalk
- Amazon EKS
- AWS AppSync
- AWS Amplify
- AWS CodeArtifact
- Amazon CodeGuru
- AWS AppConfig
- Amazon CloudFront
- AWS Certificate Manager
- Amazon VPC (developer perspective)

---

## Exam Day Tips

1. **Time Management:** 130 minutes for 65 questions = 2 minutes per question
2. **Flag and Review:** Mark difficult questions and return to them
3. **Elimination:** Eliminate obviously wrong answers first
4. **AWS Best Practices:** When in doubt, choose the most secure, most automated, most scalable option
5. **Read Carefully:** Pay attention to keywords like "MOST", "LEAST", "cost-effective", "operationally efficient"
6. **Scenario Analysis:** Understand the business requirement before jumping to technical solutions
7. **Service Limits:** Be aware of service quotas and when to request increases
8. **Free Tier:** Know which services have free tiers for development/testing

---

## Additional Resources

- AWS Developer Associate Exam Guide (Official)
- AWS Whitepapers: Well-Architected Framework (focus on Operational Excellence, Security, Performance)
- AWS Developer Guide documentation for all in-scope services
- AWS Skill Builder: Developer Associate Learning Path
- AWS re:Invent videos on developer topics
- AWS Blogs: DevOps, Serverless, Containers
- Hands-on Labs: AWS Workshop Studio

---

**Last Updated:** January 2026
**Exam Version:** DVA-C02
