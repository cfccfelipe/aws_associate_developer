# AWS Developer Associate Exam - 6-Day Study Plan
## January 12-18, 2026 | 3 Hours Daily = 18 Total Hours

---

## 📊 Study Strategy Overview

### Time Allocation by Domain
Based on exam weightings and complexity:
- **Domain 1 - Development (32%):** 6 hours
- **Domain 2 - Security (26%):** 5 hours  
- **Domain 3 - Deployment (24%):** 4.5 hours
- **Domain 4 - Troubleshooting (18%):** 3.5 hours

### Daily Session Structure (3 hours)
Each day follows this pattern:
1. **Theory Review (60 min):** Read concept materials, take notes
2. **Practice Questions (60 min):** Complete quiz sets, review explanations
3. **Active Learning (60 min):** Flashcards, interactive quiz app, weak areas review

---

## 📅 Day 1 - Sunday, January 12, 2026
### Focus: Domain 1 - Lambda & Event-Driven Architecture

**Hour 1: Theory Review (60 min)**
- Lambda execution environment & lifecycle
- Lambda configuration (memory, timeout, layers, extensions)
- Event source mappings (SQS, DynamoDB Streams, Kinesis)
- Lambda destinations and error handling
- Performance optimization (init outside handler, SnapStart)

📖 **Materials to Review:**
- `resources/Exams/Developer-Associate/1.Development/Lambda/`
- `resources/Serverless/Lambda coding practices.md`
- `resources/Serverless/Serverless patterns/Lambda Execution Lifecycle.md`
- `resources/Serverless/Serverless patterns/Lambda Programming Best Practices.md`

**Hour 2: Practice Questions (60 min)**
- Complete 30 questions from Development question set (Lambda focus)
- Target: Questions 1-30 in `Development question.md`
- Review all explanations, especially incorrect answers

🎯 **Use the Quiz App:**
```bash
cd /home/fortune/aws_exam
python src/main.py quiz --domain development --count 30 --topic lambda
```

**Hour 3: Active Learning (60 min)**
- Flashcards: Lambda configuration parameters (20 min)
- Flashcards: Event source types and triggers (20 min)
- Review weak areas identified in questions (20 min)

🎯 **Use Flashcard Mode:**
```bash
python src/main.py flashcards --category lambda
```

**🎯 Learning Objectives:**
- [ ] Understand Lambda execution model and cold starts
- [ ] Configure Lambda memory, timeout, and concurrency
- [ ] Implement event source mappings for SQS, Kinesis, DynamoDB
- [ ] Use Lambda layers and extensions
- [ ] Implement proper error handling with destinations and DLQs

---

## 📅 Day 2 - Monday, January 13, 2026
### Focus: Domain 1 - DynamoDB & Data Stores

**Hour 1: Theory Review (60 min)**
- DynamoDB partition keys and sort keys design
- GSIs vs LSIs (when to use each)
- DynamoDB Streams and change data capture
- Consistency models (strong vs eventual)
- Caching strategies (ElastiCache, DAX)
- S3 storage classes and lifecycle policies

📖 **Materials to Review:**
- `resources/Exams/Developer-Associate/1.Development/Data Stores/`
- `resources/Serverless/DynamoDB design rules.md`
- `resources/Databases/AWS Databases Services/`

**Hour 2: Practice Questions (60 min)**
- Complete 30 questions from Development question set (DynamoDB/Data focus)
- Target: Questions 31-60 in `Development question.md`

🎯 **Use the Quiz App:**
```bash
python src/main.py quiz --domain development --count 30 --topic dynamodb
```

**Hour 3: Active Learning (60 min)**
- Flashcards: DynamoDB key design patterns (15 min)
- Flashcards: Caching strategies (15 min)
- Flashcards: S3 storage classes (15 min)
- Practice: Design partition keys for given scenarios (15 min)

**🎯 Learning Objectives:**
- [ ] Design high-cardinality partition keys
- [ ] Implement GSIs and LSIs appropriately
- [ ] Use DynamoDB Streams for event-driven patterns
- [ ] Choose appropriate caching strategy (lazy loading vs write-through)
- [ ] Select correct S3 storage class based on access patterns

---

## 📅 Day 3 - Tuesday, January 14, 2026
### Focus: Domain 1 - API Gateway & Application Integration

**Hour 1: Theory Review (60 min)**
- API Gateway types (REST, HTTP, WebSocket)
- Integration types (Lambda, HTTP, AWS Service)
- Request/response transformations
- Authentication methods (IAM, Cognito, Lambda authorizers)
- SQS vs SNS vs EventBridge use cases
- Step Functions orchestration patterns

📖 **Materials to Review:**
- `resources/Exams/Developer-Associate/1.Development/Apps/`
- `resources/Serverless/API Gateway design.md`
- `resources/Serverless/AWS APIs/`
- `resources/Observability/Amazon EventBridge Overview.md`

**Hour 2: Practice Questions (60 min)**
- Complete 30 questions from Development question set (API/Integration focus)
- Target: Questions 61-90 in `Development question.md`

🎯 **Use the Quiz App:**
```bash
python src/main.py quiz --domain development --count 30 --topic api
```

**Hour 3: Active Learning (60 min)**
- Flashcards: API Gateway integration types (15 min)
- Flashcards: SQS vs SNS comparison (15 min)
- Flashcards: EventBridge patterns (15 min)
- Review: Architectural patterns (choreography vs orchestration) (15 min)

**🎯 Learning Objectives:**
- [ ] Choose appropriate API Gateway type for requirements
- [ ] Implement API Gateway authentication
- [ ] Configure request/response transformations
- [ ] Select appropriate messaging service (SQS/SNS/EventBridge)
- [ ] Design event-driven architectures
- [ ] Use Step Functions for workflow orchestration

---

## 📅 Day 4 - Wednesday, January 15, 2026
### Focus: Domain 2 - Security (IAM, Cognito, KMS)

**Hour 1: Theory Review (60 min)**
- IAM policies (resource-based, identity-based, SCPs)
- IAM roles and temporary credentials (STS)
- Amazon Cognito (user pools vs identity pools)
- Bearer tokens and OAuth/SAML federation
- Principle of least privilege
- Cross-account access patterns

📖 **Materials to Review:**
- `resources/Exams/Developer-Associate/2.Security/`
- `resources/Security/AWS Identity and Access/`
- `resources/Security/AWS Temporary Access Control/`

**Hour 2: Practice Questions (60 min)**
- Complete 40 questions from Security question set (IAM/Cognito focus)
- Target: Questions 1-40 in `Security question.md`

🎯 **Use the Quiz App:**
```bash
python src/main.py quiz --domain security --count 40 --topic iam
```

**Hour 3: Active Learning (60 min)**
- Flashcards: IAM policy structure and evaluation logic (20 min)
- Flashcards: Cognito components (20 min)
- Review: Common IAM scenarios and solutions (20 min)

**🎯 Learning Objectives:**
- [ ] Write and interpret IAM policies
- [ ] Implement role assumption with STS
- [ ] Configure Cognito user pools and identity pools
- [ ] Implement federated access (SAML, OIDC)
- [ ] Apply principle of least privilege
- [ ] Secure API Gateway with different auth methods

---

## 📅 Day 5 - Thursday, January 16, 2026
### Focus: Domain 2 (Encryption) + Domain 3 (CI/CD)

**Hour 1: Theory Review (60 min)**
- KMS key types (AWS managed vs customer managed)
- Encryption at rest and in transit
- AWS Secrets Manager vs Parameter Store
- Certificate Manager (ACM)
- Envelope encryption
- CodePipeline, CodeBuild, CodeDeploy workflow
- IaC with CloudFormation, SAM, CDK

📖 **Materials to Review:**
- `resources/Security/AWS Security Data and Monitoring/Encryption and Key Managment/`
- `resources/Exams/Developer-Associate/3.Deployment/`
- `resources/CICD/`

**Hour 2: Practice Questions (60 min)**
- Complete remaining Security questions (20 min / 15 questions)
- Complete 30 Deployment questions (40 min)
- Target: Security Q41-end, Deployment Q1-30

🎯 **Use the Quiz App:**
```bash
python src/main.py quiz --domain security --count 15 --topic encryption
python src/main.py quiz --domain deployment --count 30 --topic cicd
```

**Hour 3: Active Learning (60 min)**
- Flashcards: KMS operations and use cases (15 min)
- Flashcards: Secrets Manager features (15 min)
- Flashcards: CodePipeline stages and actions (15 min)
- Review: Deployment strategies (blue/green, canary, rolling) (15 min)

**🎯 Learning Objectives:**
- [ ] Implement KMS encryption for various services
- [ ] Choose between Secrets Manager and Parameter Store
- [ ] Manage certificates with ACM
- [ ] Design CI/CD pipelines with CodePipeline
- [ ] Implement IaC with CloudFormation/SAM/CDK
- [ ] Use deployment strategies (blue/green, canary)

---

## 📅 Day 6 - Friday, January 17, 2026
### Focus: Domain 3 (Deployment) + Domain 4 (Troubleshooting)

**Hour 1: Theory Review (60 min)**
- Lambda deployment packaging (zip, containers, layers)
- SAM template structure and local testing
- API Gateway stages and stage variables
- CloudWatch Logs and custom metrics
- X-Ray tracing and service maps
- Performance optimization strategies

📖 **Materials to Review:**
- `resources/Exams/Developer-Associate/3.Deployment/Artifacts/`
- `resources/Exams/Developer-Associate/3.Deployment/Automation/`
- `resources/Exams/Developer-Associate/4.Troubleshooting and Optimization/`
- `resources/Observability/CloudWatch observability.md`

**Hour 2: Practice Questions (60 min)**
- Complete remaining Deployment questions (15 min / 10 questions)
- Complete 35 Optimization questions (45 min)
- Target: Deployment Q31-end, Optimization Q1-35

🎯 **Use the Quiz App:**
```bash
python src/main.py quiz --domain deployment --count 10
python src/main.py quiz --domain optimization --count 35 --topic cloudwatch
```

**Hour 3: Active Learning (60 min)**
- Flashcards: SAM template components (15 min)
- Flashcards: CloudWatch metrics and alarms (15 min)
- Flashcards: X-Ray concepts (15 min)
- Review all flagged/incorrect questions from previous days (15 min)

**🎯 Learning Objectives:**
- [ ] Package and deploy Lambda functions with SAM
- [ ] Use SAM for local testing
- [ ] Configure API Gateway stages and variables
- [ ] Implement CloudWatch custom metrics
- [ ] Use X-Ray for distributed tracing
- [ ] Optimize application performance

---

## 📅 Day 7 - Saturday, January 18, 2026 (EXAM DAY PREP)
### Focus: Final Review & Mock Exam

**Hour 1: Comprehensive Review (60 min)**
- Review all flashcards (quick pass)
- Review EXAM_GUIDE.md key concepts
- Review Services.md for quick service references
- Review common question patterns and keywords

**Hour 2: Mock Exam (60 min)**
- Complete 50 remaining Optimization questions
- Simulate exam conditions (timed, no breaks)
- Target: Optimization Q36-end

🎯 **Mock Exam Mode:**
```bash
python src/main.py quiz --count 50 --timed --random
```

**Hour 3: Final Preparation (60 min)**
- Review mock exam results
- Identify and study weak areas
- Review key formulas and service limits
- Relax and build confidence

**🎯 Final Checklist:**
- [ ] Review all incorrect answers from practice sessions
- [ ] Memorize service short names vs full names
- [ ] Review common HTTP error codes (400, 401, 403, 404, 500, 502, 503, 504)
- [ ] Review Lambda limits (timeout, memory, payload, concurrency)
- [ ] Review DynamoDB limits (item size, partition throughput)
- [ ] Get 8 hours sleep before exam
- [ ] Have ID ready for exam check-in

---

## 📊 Progress Tracking

Use the quiz app to track your progress:

```bash
# View your overall statistics
python src/main.py stats

# View progress by domain
python src/main.py stats --domain development
python src/main.py stats --domain security
python src/main.py stats --domain deployment
python src/main.py stats --domain optimization
```

---

## 🎯 Daily Success Metrics

Track these metrics each day:
- **Questions completed:** Target 30-40/day
- **Accuracy rate:** Target 70%+ (increase daily)
- **Flashcards reviewed:** Target 50+/day
- **Weak topics identified:** Document for review
- **Study hours completed:** 3 hours/day

---

## 📝 Study Tips

1. **Active Learning:** Don't just read - write notes, draw diagrams, explain concepts aloud
2. **Question Analysis:** For each incorrect answer, understand WHY it's wrong
3. **Pattern Recognition:** Notice question patterns and keywords (MOST, LEAST, cost-effective)
4. **Service Comparisons:** Create comparison tables (SQS vs SNS, RDS vs DynamoDB, etc.)
5. **Hands-On Practice:** If you have AWS free tier, test concepts hands-on
6. **Sleep & Health:** Get adequate sleep, stay hydrated, take short breaks
7. **Confidence Building:** Review what you know well before the exam

---

## 🚨 Red Flag Topics (Focus Extra Attention)

Based on common weak areas:
- Lambda concurrency and throttling
- DynamoDB partition key design
- IAM policy evaluation logic
- API Gateway integration types and transformations
- CloudFormation intrinsic functions
- X-Ray sampling rules and annotations
- Step Functions error handling
- Cognito user pools vs identity pools
- KMS grant vs key policy
- CodeDeploy deployment configurations

---

## 🔧 Quick Reference Commands

### Quiz App Commands
```bash
# Start interactive quiz session
python src/main.py quiz

# Study flashcards
python src/main.py flashcards

# View statistics
python src/main.py stats

# Specific domain practice
python src/main.py quiz --domain development --count 20

# Timed practice (exam simulation)
python src/main.py quiz --count 65 --timed

# Review incorrect answers
python src/main.py review
```

### Update Question Database
```bash
# Rebuild question database from markdown files
python src/parser.py
```

---

## 📚 Quick Service Reference

Keep `resources/Exams/Developer-Associate/Services.md` handy for quick lookups of:
- Service purposes and use cases
- Key features and integration points
- Common configuration options
- When to use which service

---

## ✅ Final Day Before Exam

**DO:**
- Light review of flashcards
- Read through EXAM_GUIDE.md
- Review your weak topics list
- Get good sleep (8 hours)
- Eat a healthy meal
- Arrive early / test setup early (if online)

**DON'T:**
- Cram new information
- Stay up late studying
- Take practice exams (avoid anxiety)
- Drink too much caffeine
- Stress about what you don't know

---

## 🎓 Exam Day Strategy

1. **Time Management:** 2 minutes per question, flag and move on if stuck
2. **Read Carefully:** Look for keywords (MOST, LEAST, cost-effective, operationally efficient)
3. **Elimination:** Remove obviously wrong answers first
4. **Best Practices:** When unsure, choose the most secure/automated/scalable option
5. **Flag for Review:** Mark questions you're unsure about
6. **Use All Time:** Review flagged questions if time permits
7. **Stay Calm:** Take deep breaths if feeling anxious

---

**Good luck! You've got this! 🚀**

Remember: You have strong materials, good practice questions, and a solid study plan. Trust your preparation and stay confident!
