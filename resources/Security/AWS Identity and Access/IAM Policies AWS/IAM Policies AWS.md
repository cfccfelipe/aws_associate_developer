---
title: IAM Policies AWS
type: concept
importance: high
complexity: medium
priority: NaN
urgency: high
category: AWS Identity and Access
status:
  - open
  - mark
  - done
phase: draft
version: 0.3
last_review: 2025-09-08
tags:
  - "#topic"
  - "#iam"
  - "#policies"
  - "#security"
  - "#permissions"
  - "#aws"
audience:
  - Cloud Security Architect
  - DevOps Engineer
  - Compliance Officer
moc: IAM Policies AWS
moc_reason: part_of
moc_strength: core
previous: "[[IAM Roles AWS]]"
next: "[[IAM Policy Evaluation Logic AWS]]"
next_reason: extends
created_date: 2025-09-07
created_time: 08:46
t_element:
  - "**Identity-Based Policies** – Managed or inline policies attached to IAM identities."
  - "**Resource-Based Policies** – Policies attached directly to resources, granting permissions to specified principals."
  - "**Permissions Boundaries** – Managed policies that set the maximum permissions an identity-based policy can grant."
  - "**Service Control Policies (SCPs)** – Organization-level policies that limit permissions across accounts."
  - "**Access Control Lists (ACLs)** – Legacy mechanism for controlling access to certain AWS resources."
  - "**Session Policies** – Policies passed when creating temporary credentials to further restrict permissions."
  - "**Policy Variables** – Dynamic placeholders like `${aws:username}` for contextual access control."
  - "**Condition Keys** – Keys used in `Condition` elements to enforce context-based rules."
t_case_of_use:
  - "**Least Privilege Enforcement** – Grant only the permissions required for a task."
  - "**Cross-Account Access** – Use resource-based policies to allow access from other AWS accounts."
  - "**Temporary Session Restrictions** – Apply session policies to limit temporary credentials."
  - "**Organization-Wide Governance** – Use SCPs to enforce compliance across multiple accounts."
t_choice:
  - Choose between identity-based and resource-based policies depending on the access pattern.
  - Use managed policies for consistency; inline policies for one-off, tightly scoped permissions.
t_judgment: Apply conditions to enforce MFA, IP restrictions, or time-based access.
t_insight:
  - Policies are the foundation of AWS access control.
  - Combining multiple policy types enables fine-grained governance.
  - Conditions and variables make policies context-aware.
t_best_practice:
  - Follow least privilege principles in all policies.
  - Prefer AWS managed policies for common use cases.
t_context: IAM Policies AWS are JSON-based documents in AWS Identity and Access Management that define permissions for identities (users, groups, roles) or resources. They specify what actions are allowed or denied, on which resources, and under what conditions. Policies are evaluated whenever an IAM principal makes a request to AWS, and they are central to enforcing least privilege and access governance.
t_summary: IAM policies are the mechanism by which AWS controls access to resources. They can be identity-based (attached to users, groups, or roles) or resource-based (attached directly to resources like S3 buckets or IAM roles). AWS also supports permissions boundaries, service control policies (SCPs) via AWS Organizations, access control lists (ACLs), and session policies. Policies are written in JSON and consist of statements that include `Effect`, `Action`, `Resource`, and optional `Condition` elements.
t_example: An S3 bucket policy that grants read-only access to a specific IAM role in another AWS account.
---

### Context

context:: [[IAM Policies AWS]] are JSON-based documents in AWS Identity and Access Management that define permissions for identities (users, groups, roles) or resources. They specify what actions are allowed or denied, on which resources, and under what conditions. Policies are evaluated whenever an IAM principal makes a request to AWS, and they are central to enforcing least privilege and access governance.

### Summary

summary:: IAM policies are the mechanism by which AWS controls access to resources. They can be **identity-based** (attached to users, groups, or roles) or **resource-based** (attached directly to resources like S3 buckets or IAM roles). AWS also supports **permissions boundaries**, **service control policies (SCPs)** via AWS Organizations, **access control lists (ACLs)**, and **session policies**. Policies are written in JSON and consist of statements that include `Effect`, `Action`, `Resource`, and optional `Condition` elements.

### Elements 

- element:: **Identity-Based Policies** – Managed or inline policies attached to IAM identities.
- element:: **Resource-Based Policies** – Policies attached directly to resources, granting permissions to specified principals.
- element:: **Permissions Boundaries** – Managed policies that set the maximum permissions an identity-based policy can grant.
- element:: **Service Control Policies (SCPs)** – Organization-level policies that limit permissions across accounts.
- element:: **Access Control Lists (ACLs)** – Legacy mechanism for controlling access to certain AWS resources.
- element:: **Session Policies** – Policies passed when creating temporary credentials to further restrict permissions.
- element:: **Policy Variables** – Dynamic placeholders like `${aws:username}` for contextual access control.
- element:: **Condition Keys** – Keys used in `Condition` elements to enforce context-based rules.

### Cases of Use

- case_of_use:: **Least Privilege Enforcement** – Grant only the permissions required for a task.
- case_of_use:: **Cross-Account Access** – Use resource-based policies to allow access from other AWS accounts.
- case_of_use:: **Temporary Session Restrictions** – Apply session policies to limit temporary credentials.
- case_of_use:: **Organization-Wide Governance** – Use SCPs to enforce compliance across multiple accounts.

example:: An S3 bucket policy that grants read-only access to a specific IAM role in another AWS account.

### Decision-Making

- choice:: Choose between identity-based and resource-based policies depending on the access pattern.
- choice:: Use managed policies for consistency; inline policies for one-off, tightly scoped permissions.
- judgment:: Apply conditions to enforce MFA, IP restrictions, or time-based access.

### Takeaways

- insight:: Policies are the foundation of AWS access control.
- insight:: Combining multiple policy types enables fine-grained governance.
- insight:: Conditions and variables make policies context-aware.

### Best Practices

- best_practice:: Follow least privilege principles in all policies.
- best_practice:: Prefer AWS managed policies for common use cases.
- best_practice



title:: IAM Policies AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: IAM Policies AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: IAM Policies AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: IAM Policies AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: IAM Policies AWS
category:: AWS Access Management
moc:: IAM Policies AWS

category:: AWS Access Management
moc:: IAM Policies AWS
title:: IAM Policies AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: IAM Policies AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: IAM Policies AWS
