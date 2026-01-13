# AWS Developer Associate (DVA-C02) – Security Domain Copy Test

---

## 📝 Task Statement 1: Implement authentication and/or authorization for applications and AWS services

### Knowledge of:
- **Identity federation** → SAML, OIDC, Amazon Cognito
- **Bearer tokens** → JWT, OAuth, AWS STS
- **Cognito user pools vs identity pools** → user pools = authentication; identity pools = temporary AWS credentials
- **Policies** → resource-based, service policies, principal policies
- **RBAC (Role-Based Access Control)** → assign permissions by role
- **ACLs** → application-level authorization
- **Principle of least privilege** → grant only required permissions
- **AWS managed vs customer-managed policies** → managed = AWS-provided; customer-managed = custom
- **IAM** → central service for identity and access

### Skills in:
- Using identity providers for federated access (Cognito, IAM)
- Securing apps with bearer tokens
- Configuring programmatic AWS access
- Making authenticated calls to AWS services
- Assuming IAM roles
- Defining permissions for principals

---

## 📝 Task Statement 2: Implement encryption by using AWS services

### Knowledge of:
- **Encryption at rest & in transit**
- **Certificate management** → ACM, ACM Private CA
- **Key protection** → rotation, lifecycle
- **Client-side vs server-side encryption**
- **AWS managed vs customer-managed KMS keys**

### Skills in:
- Encrypting/decrypting data with KMS keys
- Generating certificates & SSH keys
- Using encryption across account boundaries
- Enabling/disabling key rotation

---

## 📝 Task Statement 3: Manage sensitive data in application code

### Knowledge of:
- **Data classification** → PII, PHI
- **Environment variables** → secure storage of configs
- **Secrets management** → AWS Secrets Manager, Systems Manager Parameter Store
- **Secure credential handling**

### Skills in:
- Encrypting sensitive environment variables
- Using secret management services
- Sanitizing sensitive data

---

## 🔒 Key Focus Areas
1. **Authentication/Authorization** → IAM roles, bearer tokens, federated access  
2. **Encryption** → keys, cross-account encryption, rotation, certificates  
3. **Sensitive Data** → secure env variables, secrets management, sanitization
