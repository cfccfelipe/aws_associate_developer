---
title: AWS Identity and Access
type: concept
importance: high
complexity: medium
priority: NaN
urgency: high
category: AWS Security, Identity and Governance
status:
  - open
  - done
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#aws"
  - "#access"
  - "#security"
  - "#identity"
audience:
  - Cloud Security Architect
  - DevOps Engineer
  - Compliance Officer
moc: AWS Identity and Access
moc_reason: part_of
moc_strength: core
previous: "[[AWS Identity and Accesaas]]"
next: "[[Access Control Principles]]"
next_reason: extends
created_date: 2025-09-07
created_time: 07:28
t_element:
  - "**Identity-Based Policies** – Permissions attached to IAM users, groups, or roles."
  - "**Resource-Based Policies** – Permissions attached directly to AWS resources (e.g., S3 bucket policies)."
  - "**Permission Boundaries** – Limits the maximum permissions an IAM entity can have."
  - "**Service Control Policies (SCPs)** – Organization-wide permission guardrails."
  - "**Session Policies** – Temporary, inline policies applied to a session."
  - "**MFA Enforcement** – Requiring multi-factor authentication for sensitive actions."
  - "**Access Analyzer** – Identifies resources shared outside the account."
t_case_of_use:
  - "**Enforcing Least Privilege** – Grant only the permissions necessary for a role or user."
  - "**Cross-Account Access** – Use roles and resource policies to allow secure access between accounts."
  - "**Temporary Access** – Grant time-bound permissions for contractors or workloads."
  - "**Compliance Guardrails** – Apply SCPs to enforce regulatory requirements."
t_choice:
  - Decide between identity-based and resource-based policies for a given scenario.
  - Determine when to use SCPs vs. permission boundaries.
t_judgment: Apply MFA requirements based on sensitivity of operations.
t_insight:
  - Access management is the enforcement arm of AWS identity strategy.
  - Combining multiple policy types provides layered security.
  - Explicit denies override all allows in AWS policy evaluation.
t_best_practice:
  - Use least privilege as the default stance.
  - Regularly review and refine policies with Access Analyzer.
  - Separate duties by using distinct roles for different functions.
t_pitfall:
  - Overlapping or conflicting policies causing unintended denies.
  - Over-permissive wildcard actions (`*`) in policies.
  - Not monitoring for unused permissions.
t_results:
  - Controlled, auditable access to AWS resources.
  - Reduced risk of unauthorized actions.
  - Compliance with internal and external security standards.
t_challenge:
  - Managing complex policy sets across multiple accounts.
  - Balancing operational agility with strict security controls.
  - Keeping policies aligned with evolving workloads.
t_step-name:
  - Identify Access Requirements
  - Select Policy Type
  - Implement and Attach Policies
  - Monitor and Audit
t_step-description:
  - Define who needs access, to what resources, and for how long.
  - Choose between identity-based, resource-based, SCP, or permission boundary.
  - Write and attach policies to identities or resources.
  - Use Access Analyzer and CloudTrail to review access patterns.
t_step-importance:
  - Ensures permissions match business needs.
  - Matches enforcement method to scenario.
  - Enforces access rules.
  - Detects anomalies and unused permissions.
t_step-result:
  - Access requirement matrix.
  - Appropriate policy type selected.
  - Active permissions in AWS.
  - Updated, optimized policies.
t_step-pitfalls:
  - Missing critical permissions or granting excessive ones.
  - Using SCPs for fine-grained resource control.
  - Syntax errors in JSON policy documents.
  - Ignoring findings from Access Analyzer.
t_step-traceability:
  - Linked to governance documentation.
  - Linked to policy design docs.
  - Linked to policy repository.
  - Linked to audit reports.
t_step-example:
  - Data analyst needs read-only access to Athena queries.
  - Use resource-based policy for S3 bucket shared with another account.
  - Attach `AmazonS3ReadOnlyAccess` to analyst role.
  - Remove unused `ec2:TerminateInstances` permission.
t_context: AWS Identity and Access refers to the set of AWS capabilities, services, and practices that control who can access AWS resources, how they authenticate, and what actions they can perform. It is the operational layer of AWS Identity and Access, enforcing security boundaries and governance policies across workloads and accounts.
t_summary: AWS Access Management encompasses the creation and enforcement of permissions, authentication methods, and access policies for AWS resources. It includes identity-based policies, resource-based policies, permission boundaries, service control policies (SCPs), and session policies. It ensures that only authorized identities—human or machine—can perform approved actions, supporting least privilege and compliance requirements.
t_example: An S3 bucket policy allows read-only access to a specific IAM role in another AWS account for data sharing.
---

### Context

context:: [[AWS Identity and Access]] refers to the set of AWS capabilities, services, and practices that control **who** can access AWS resources, **how** they authenticate, and **what** actions they can perform. It is the operational layer of AWS Identity and Access, enforcing security boundaries and governance policies across workloads and accounts.

### Summary

summary:: AWS Access Management encompasses the creation and enforcement of permissions, authentication methods, and access policies for AWS resources. It includes identity-based policies, resource-based policies, permission boundaries, service control policies (SCPs), and session policies. It ensures that only authorized identities—human or machine—can perform approved actions, supporting least privilege and compliance requirements.

### Elements 

- element:: **Identity-Based Policies** – Permissions attached to IAM users, groups, or roles.
- element:: **Resource-Based Policies** – Permissions attached directly to AWS resources (e.g., S3 bucket policies).
- element:: **Permission Boundaries** – Limits the maximum permissions an IAM entity can have.
- element:: **Service Control Policies (SCPs)** – Organization-wide permission guardrails.
- element:: **Session Policies** – Temporary, inline policies applied to a session.
- element:: **MFA Enforcement** – Requiring multi-factor authentication for sensitive actions.
- element:: **Access Analyzer** – Identifies resources shared outside the account.

### Cases of Use

- case_of_use:: **Enforcing Least Privilege** – Grant only the permissions necessary for a role or user.
- case_of_use:: **Cross-Account Access** – Use roles and resource policies to allow secure access between accounts.
- case_of_use:: **Temporary Access** – Grant time-bound permissions for contractors or workloads.
- case_of_use:: **Compliance Guardrails** – Apply SCPs to enforce regulatory requirements.

example:: An S3 bucket policy allows read-only access to a specific IAM role in another AWS account for data sharing.

### Decision-Making

- choice:: Decide between identity-based and resource-based policies for a given scenario.
- choice:: Determine when to use SCPs vs. permission boundaries.
- judgment:: Apply MFA requirements based on sensitivity of operations.

### Takeaways

- insight:: Access management is the enforcement arm of AWS identity strategy.
- insight:: Combining multiple policy types provides layered security.
- insight:: Explicit denies override all allows in AWS policy evaluation.

### Best Practices

- best_practice:: Use least privilege as the default stance.
- best_practice:: Regularly review and refine policies with Access Analyzer.
- best_practice:: Separate duties by using distinct roles for different functions.

### Pitfalls

- pitfall:: Overlapping or conflicting policies causing unintended denies.
- pitfall:: Over-permissive wildcard actions (`*`) in policies.
- pitfall:: Not monitoring for unused permissions.

### Expected Results

- results:: Controlled, auditable access to AWS resources.
- results:: Reduced risk of unauthorized actions.
- results:: Compliance with internal and external security standards.

### Challenges

- challenge:: Managing complex policy sets across multiple accounts.
- challenge:: Balancing operational agility with strict security controls.
- challenge:: Keeping policies aligned with evolving workloads.

### Steps Workflow

- step-name:: Identify Access Requirements
  - step-description:: Define who needs access, to what resources, and for how long.
  - step-importance:: Ensures permissions match business needs.
  - step-result:: Access requirement matrix.
  - step-pitfalls:: Missing critical permissions or granting excessive ones.
  - step-traceability:: Linked to governance documentation.
  - step-example:: Data analyst needs read-only access to Athena queries.

- step-name:: Select Policy Type
  - step-description:: Choose between identity-based, resource-based, SCP, or permission boundary.
  - step-importance:: Matches enforcement method to scenario.
  - step-result:: Appropriate policy type selected.
  - step-pitfalls:: Using SCPs for fine-grained resource control.
  - step-traceability:: Linked to policy design docs.
  - step-example:: Use resource-based policy for S3 bucket shared with another account.

- step-name:: Implement and Attach Policies
  - step-description:: Write and attach policies to identities or resources.
  - step-importance:: Enforces access rules.
  - step-result:: Active permissions in AWS.
  - step-pitfalls:: Syntax errors in JSON policy documents.
  - step-traceability:: Linked to policy repository.
  - step-example:: Attach `AmazonS3ReadOnlyAccess` to analyst role.

- step-name:: Monitor and Audit
  - step-description:: Use Access Analyzer and CloudTrail to review access patterns.
  - step-importance:: Detects anomalies and unused permissions.
  - step-result:: Updated, optimized policies.
  - step-pitfalls:: Ignoring findings from Access Analyzer.
  - step-traceability:: Linked to audit reports.
  - step-example:: Remove unused `ec2:TerminateInstances` permission.

### Reference

[[AWS]] - [[IAM Documentation]]  
[[AWS]] - [[Access Management for AWS Resources]]

### Glossary

[[Identity-Based Policy]]: Permissions attached to IAM identities.  
[[Resource-Based Policy]]: Permissions attached to AWS resources.  
[[SCP]]: Service Control Policy, organization-wide guardrail.  
[[Permission Boundary]]: Maximum permissions an IAM entity can have.

### Concepts

[[IAM AWS]]  
[[IAM Roles AWS]]  
[[IAM Policies AWS]]  
[[Service Control Policies AWS]]  
[[Permission Boundaries AWS]]  
[[MFA in AWS]]  
[[IAM Access Analyzer AWS]]
___



title:: AWS Access Management
category:: AWS Identity and Access
moc:: AWS Access Management
title:: AWS Access Management
category:: AWS Identity and Access
moc:: AWS Access Management
title:: AWS Access Management
category:: AWS Identity and Access
moc:: AWS Access Management
title:: AWS Access Management
category:: AWS Identity and Access
moc:: AWS Access Management
title:: AWS Access Management
category:: AWS Identity and Access
moc:: AWS Access Management

category:: AWS Identity and Access
moc:: AWS Access Management
title:: AWS Access Management
category:: AWS Identity and Access
moc:: AWS Access Management
title:: AWS Access Management
category:: AWS Identity and Access
moc:: AWS Access Management
title:: AWS Access Management
