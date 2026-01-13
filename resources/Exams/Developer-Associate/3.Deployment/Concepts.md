---
tags:
  - dva
---


# AWS Developer Associate (DVA-C02) – Deployment Domain Copy Test

---

## 📝 Task Statement 1: Prepare application artifacts to be deployed to AWS

### Knowledge of:
- Accessing configuration data ;;→ AWS AppConfig, Secrets Manager, Parameter Store
- Lambda deployment packaging;; → zip, container images, layers, configuration options
- Git-based version control tools → Git, AWS CodeCommit
- Container images → Docker/ECR

### Skills in:
- Managing dependencies (env vars, config files, container images)
- Organizing files & directory structure for deployment
- Using code repositories in deployment environments
- Applying resource requirements (memory, cores)

---

## 📝 Task Statement 2: Test applications in development environments

### Knowledge of:
- AWS service features for deployment ;; (SAM, Elastic Beanstalk, CodePipeline)
- Integration testing with mock endpoints
- Lambda versions & aliases

### Skills in:
- Testing deployed code with AWS services/tools
- Performing mock API integrations & resolving dependencies
- Testing apps with dev endpoints (API Gateway stages)
- Deploying stack updates to staging (e.g., SAM template to test env)

---

## 📝 Task Statement 3: Automate deployment testing

### Knowledge of:
- API Gateway stages
- Branches/actions in CI/CD workflows
- Automated software testing → unit, mock

### Skills in:
- Creating test events (JSON payloads for Lambda, API Gateway, SAM)
- Deploying API resources to multiple environments
- Creating environments with approved versions (Lambda aliases, container tags, Amplify branches, Copilot envs)
- Implementing/deploying IaC templates (SAM, CloudFormation)
- Managing environments (dev/test/prod in API Gateway)

---

## 📝 Task Statement 4: Deploy code by using AWS CI/CD services

### Knowledge of:
- Git-based version control (Git, CodeCommit)
- Manual/automated approvals in CodePipeline
- Accessing configs (AppConfig, Secrets Manager)
- CI/CD workflows with AWS services
- Application deployment tools → CloudFormation, CDK, SAM, CodeArtifact, Copilot, Amplify, Lambda
- Lambda packaging options
- API Gateway stages & custom domains
- Deployment strategies → canary, blue/green, rolling

### Skills in:
- Updating IaC templates (SAM, CloudFormation)
- Managing environments with AWS services
- Deploying versions with strategies (canary, blue/green, rolling)
- Committing code to trigger build/test/deploy
- Using orchestrated workflows for multi-env deployments
- Performing rollbacks with existing strategies
- Using labels/branches for version & release management
- Using runtime configs for dynamic deployments (e.g., API Gateway stage variables in Lambda)

---

## 🚀 Key Focus Areas
1. Preparing & packaging artifacts  
2. Testing in dev environments & automating deployment testing  
3. Using AWS CI/CD services & IaC  
4. Managing repos, commits, rollbacks, release management, runtime configs
