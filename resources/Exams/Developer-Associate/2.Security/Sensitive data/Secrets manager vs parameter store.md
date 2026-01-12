---
title: "[[Secrets manager vs parameter store]]"
category: "[[Data protection]]"
moc: "[[Secrets governance]]"
moc_stage: "Build"
moc_verb: "deliver"
tags: ["#topic","#secrets","#parameterstore","#dataprotection"]
audience: ["developers","cloudarchitects","securityengineers"]
previous: "[[Bearer token authorization]]"
next: "[[Encryption patterns and KMS]]"
importance: "5"
urgency: "5"
complexity: "2"
priority: "4.67"
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-11-23"
created_date: "2025-11-23"
created_time: "15:56"

---
#### The Hook (Self-awareness)

summary:: Secrets Manager and Parameter Store govern sensitive values differently. Like safes with distinct locks, Secrets Manager secures credentials with rotation, while Parameter Store organizes configs hierarchically. Reflect: do your current workloads separate secrets from configurations effectively?

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A SaaS platform must manage API keys and environment configs securely. Current design hardcodes values in code, risking leaks. They must implement Secrets Manager and Parameter Store within one sprint. How can these services enforce governance and security?

context:: Current setup lacks encryption and rotation. Risks: credential leaks, compliance failures, operational inefficiency. Stakeholders: developers, security engineers, compliance officers. Tools: Secrets Manager, Parameter Store, KMS, VPC endpoints. Goal: secure, organized, auditable secret management.

**Workflow Steps:**

step_description:: Store credentials in Secrets Manager with rotation enabled.  
step_traceability:: Provides encryption, rotation, and resource policies.  
step_result:: Secure, compliant credential management.

step_description:: Use Parameter Store for hierarchical configs.  
step_traceability:: Organizes secure strings and plain configs.  
step_result:: Simplified configuration management.

step_description:: Inject secrets into Lambda/ECS/CloudFormation.  
step_traceability:: Enables secure runtime access.  
step_result:: Reduced hardcoding and improved governance.

step_description:: Access secrets via VPC endpoints.  
step_traceability:: Ensures private, auditable retrievals.  
step_result:: Enhanced security posture.

---
#### The Resolution (Strategic Retention)

insight:: Secrets Manager secures credentials with rotation.  
insight:: Parameter Store organizes configs hierarchically.  
lessons:: VPC endpoints enforce private access.  
lessons:: Injection reduces hardcoding risks.

thought:: How can rotation reduce credential risks in your workloads?  
thought:: What configs belong in Parameter Store vs Secrets Manager?  
thought:: How can VPC endpoints strengthen secret governance?

---
#### The Toolkit (Knowledge Application)

element:: [[Secrets Manager]] - Encrypts and rotates credentials.  
element:: [[Parameter Store]] - Manages hierarchical configs.  
element:: [[KMS]] - Provides encryption keys.  
element:: [[VPC endpoints]] - Enforce private access.  
element:: [[CloudFormation/Lambda/ECS]] - Inject secrets securely.

best_practice:: Use Secrets Manager for sensitive credentials.  
best_practice:: Apply Parameter Store for configs.  
best_practice:: Enable rotation for compliance.  
best_practice:: Access secrets via private endpoints.

results:: Secure, organized, compliant secret governance.  
pitfall:: Avoid hardcoding secrets; leaks occur.  
pitfall:: Do not ignore rotation; credentials expire insecurely.  
pitfall:: Avoid public retrieval; audit gaps persist.

---
