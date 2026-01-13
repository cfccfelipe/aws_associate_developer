---
title: "[[IAM permissions mode Serverlessl]]"
category: "[[Security engineering]]"
moc: "[[Access control design]]"
moc_stage: Plan
moc_verb: prioritize
tags:
  - "#topic"
  - "#iam"
  - "#security"
  - "#aws"
audience:
  - security engineers
  - cloud architects
  - devops
previous: "[[Lambda execution lifecycle]]"
next: "[[Lambda coding practices]]"
importance: "5"
urgency: "5"
complexity: "2"
priority: 3.7
status: open
phase: draft
version: 0.1
last_review: 2025-11-23
created_date: 2025-11-23
created_time: 07:54
---

### The Hook (Self-awareness)

summary:: The IAM permissions model in AWS Lambda separates **who can invoke** a function from **what the function can do**. This duality ensures layered security and minimizes risk. Think of it like a theater: the ticket grants you entry (resource policy), but backstage access requires a special badge (execution role). Reflect: are your current permissions designed with least privilege in mind?

---

### The Core Story (Structured-critical Thinking)

case_of_use:: A financial services company needs to allow cross-account invocation of Lambda functions while ensuring functions only write to specific DynamoDB tables. How can they design permissions to balance flexibility with security?

context:: The company operates multiple AWS accounts under an organization. Risks include unauthorized access, privilege escalation, and data leaks. Stakeholders: security engineers, developers, auditors. Tools: IAM roles, resource-based policies, AWS SAM templates, Access Analyzer. Guiding question: how can permissions be structured to enforce least privilege while enabling cross-account workflows?

**Workflow Steps:**

step_description:: Define resource-based policies to control who can invoke functions.  
step_traceability:: Policies grant `lambda:InvokeFunction` to principals; cross-account access requires explicit conditions.  
step_result:: Secure invocation boundaries across accounts.

step_description:: Configure execution roles with least privilege IAM policies.  
step_traceability:: Roles include trust policies allowing Lambda to assume them; restrict actions to DynamoDB writes.  
step_result:: Functions operate with minimal permissions, reducing attack surface.

step_description:: Use AWS SAM templates to simplify policy authoring.  
step_traceability:: SAM expands shorthand into CloudFormation, enforcing least privilege by default.  
step_result:: Consistent, auditable policy definitions across environments.

step_description:: Monitor and audit with IAM Access Analyzer.  
step_traceability:: Analyzer generates least-privilege policies from CloudTrail logs.  
step_result:: Continuous validation of permissions against actual usage.

---

### The Resolution (Strategic Retention)

insight:: Resource-based policies define invocation rights; execution roles define service actions.  
insight:: Least privilege is the guiding principle for both sides.  
insight:: SAM templates reduce complexity and enforce consistency.  

lessons:: Always separate invocation permissions from execution permissions.  
lessons:: Use Access Analyzer to refine policies based on real usage.  
lessons:: Apply resource policies for cross-account access, execution roles for service actions.  

thought:: How can you ensure your Lambda functions only perform necessary actions?  
thought:: What risks arise if invocation and execution permissions are conflated?  
thought:: How often should policies be audited against CloudTrail logs?  

---

### The Toolkit (Knowledge Application)

element:: [[Resource-based policy]] - Controls who can invoke the function.  
element:: [[Execution role]] - Defines what the function can do in AWS.  
element:: [[Trust policy]] - Allows Lambda to assume the execution role.  
element:: [[AWS SAM]] - Simplifies policy authoring with templates.  
element:: [[Access Analyzer]] - Generates least-privilege policies from logs.  
element:: [[VPC permissions]] - Required for ENI creation when accessing VPC resources.  
element:: [[PrivateLink]] - Enables private Lambda API access without public IPs.  

best_practice:: Separate invocation and execution permissions for clarity and security.  
best_practice:: Apply least privilege principle to all IAM policies.  
best_practice:: Use SAM templates for consistent, auditable policy definitions.  

results:: Secure cross-account workflows with minimal permissions.  
results:: Reduced complexity in policy management.  
results:: Continuous validation of permissions against usage.  

pitfall:: Granting overly broad permissions in execution roles