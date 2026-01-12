---
title: IAM Policy Evaluation Logic AWS
type: concept
importance: high
complexity: medium
priority: NaN
urgency: high
category: AWS Identity and Access
status:
  - open
  - mark
  - memory
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#iam"
  - "#policy"
  - "#evaluation"
  - "#logic"
  - "#aws"
audience:
  - Cloud Security Architect
  - DevSecOps Engineer
  - Compliance Officer
moc: IAM Policies AWS
moc_reason: explains
moc_strength: core
previous: "[[IAM Policies AWS]]"
next: "[[IAM Condition Keys AWS]]"
next_reason: extends
created_date: 2025-09-07
created_time: 08:49
t_element:
  - "**Default Deny** – All requests start as denied until explicitly allowed."
  - "**Explicit Allow** – Grants permission if no explicit deny exists."
  - "**Explicit Deny** – Overrides any allows."
  - "**Identity-Based Policies** – Attached to IAM users, groups, or roles."
  - "**Resource-Based Policies** – Attached directly to AWS resources."
  - "**Permission Boundaries** – Limit the maximum permissions an identity can have."
  - "**Service Control Policies (SCPs)** – Organization-level limits applied via AWS Organizations."
  - "**Session Policies** – Additional restrictions applied to temporary credentials."
  - "**Policy Variables and Condition Keys** – Contextual controls for fine-grained access."
t_case_of_use:
  - "**Troubleshooting Access Denials** – Identify whether a deny is from SCP, permission boundary, or policy."
  - "**Designing Governance Layers** – Combine SCPs, boundaries, and policies for multi-level control."
  - "**Security Auditing** – Verify that explicit denies are in place for critical operations."
t_choice:
  - Decide where to enforce restrictions—at the identity, resource, boundary, or organization level.
  - Use explicit denies for non-negotiable security requirements.
t_judgment: Determine the minimal set of overlapping controls needed to meet compliance without overcomplication.
t_insight:
  - Explicit deny always wins, regardless of other allows.
  - Effective permissions are the intersection of all applicable policy types.
  - Understanding evaluation order is key to resolving access issues.
t_best_practice:
  - Use IAM Policy Simulator to test scenarios before deployment.
  - Document all governance layers affecting critical resources.
  - Apply explicit denies for high-risk actions.
t_pitfall:
  - Assuming an allow in one policy guarantees access.
  - Overlapping denies causing unintended service disruptions.
  - Ignoring SCPs or permission boundaries when troubleshooting.
t_results:
  - Predictable, auditable access decisions.
  - Reduced time to troubleshoot access issues.
  - Stronger enforcement of least privilege.
t_challenge:
  - Coordinating multiple policy layers across teams.
  - Maintaining clarity in complex multi-account environments.
  - Educating stakeholders on evaluation logic.
t_step-name:
  - Authenticate Principal
  - Gather Applicable Policies
  - Evaluate Explicit Denies
  - Evaluate Allows
  - Apply Boundaries and SCPs
t_step-description:
  - Verify the identity of the requester.
  - Collect identity-based, resource-based, SCPs, permission boundaries, and session policies.
  - Check all policies for explicit denies.
  - Determine if any policy explicitly allows the action.
  - Intersect allows with permission boundaries and SCPs.
t_step-importance:
  - Ensures only valid principals are evaluated.
  - Defines the scope of evaluation.
  - Denies override all allows.
  - Grants permission if no explicit deny exists.
  - Enforces governance limits.
t_step-result:
  - Authenticated principal context.
  - Complete policy set for evaluation.
  - Immediate deny if found.
  - Allowed action if conditions met.
  - Final effective permissions.
t_step-pitfalls:
  - Skipping authentication for anonymous-allowed services.
  - Missing a policy type in analysis.
  - Overly broad deny statements.
  - Misconfigured conditions blocking allow.
  - Boundaries or SCPs unintentionally blocking required actions.
t_step-traceability:
  - Linked to AWS authentication logs.
  - Linked to IAM and Organizations config.
  - Linked to policy repository.
  - Linked to IAM policy simulator results.
  - Linked to governance documentation.
t_step-example:
  - IAM user logs in via AWS CLI.
  - Retrieve SCPs from AWS Organizations.
  - "`Effect: Deny` on `s3:*`."
  - Allow `ec2:StartInstances` from specific IP range.
  - SCP denies `ec2:TerminateInstances` globally.
t_context: IAM Policy Evaluation Logic AWS defines the sequence and rules AWS uses to determine whether a request is allowed or denied. It integrates multiple policy types—identity-based, resource-based, permission boundaries, service control policies (SCPs), and session policies—into a single decision process. Understanding this logic is critical for troubleshooting access issues, enforcing least privilege, and designing secure architectures.
t_summary: AWS evaluates IAM policies in a specific order. By default, all requests are implicitly denied. An explicit allow in any applicable policy can override the default deny, but an explicit deny in any policy type overrides all allows. The effective permissions are the result of combining identity-based and resource-based policies (union), then intersecting with permission boundaries, SCPs, and session policies. This layered evaluation ensures that multiple governance controls can coexist.
t_example: A user has an identity-based policy allowing `s3:PutObject`, but an SCP denies all `s3:*` actions in the account. The request is denied due to the explicit deny in the SCP.
---

### Context

context:: [[IAM Policy Evaluation Logic AWS]] defines the sequence and rules AWS uses to determine whether a request is allowed or denied. It integrates multiple policy types—identity-based, resource-based, permission boundaries, service control policies (SCPs), and session policies—into a single decision process. Understanding this logic is critical for troubleshooting access issues, enforcing least privilege, and designing secure architectures.

### Summary

summary:: AWS evaluates IAM policies in a specific order. By default, all requests are implicitly denied. An explicit allow in any applicable policy can override the default deny, but an explicit deny in any policy type overrides all allows. The effective permissions are the result of combining identity-based and resource-based policies (union), then intersecting with permission boundaries, SCPs, and session policies. This layered evaluation ensures that multiple governance controls can coexist.

### Elements 

- element:: **Default Deny** – All requests start as denied until explicitly allowed.
- element:: **Explicit Allow** – Grants permission if no explicit deny exists.
- element:: **Explicit Deny** – Overrides any allows.
- element:: **Identity-Based Policies** – Attached to IAM users, groups, or roles.
- element:: **Resource-Based Policies** – Attached directly to AWS resources.
- element:: **Permission Boundaries** – Limit the maximum permissions an identity can have.
- element:: **Service Control Policies (SCPs)** – Organization-level limits applied via AWS Organizations.
- element:: **Session Policies** – Additional restrictions applied to temporary credentials.
- element:: **Policy Variables and Condition Keys** – Contextual controls for fine-grained access.

### Cases of Use

- case_of_use:: **Troubleshooting Access Denials** – Identify whether a deny is from SCP, permission boundary, or policy.
- case_of_use:: **Designing Governance Layers** – Combine SCPs, boundaries, and policies for multi-level control.
- case_of_use:: **Security Auditing** – Verify that explicit denies are in place for critical operations.

example:: A user has an identity-based policy allowing `s3:PutObject`, but an SCP denies all `s3:*` actions in the account. The request is denied due to the explicit deny in the SCP.

### Decision-Making

- choice:: Decide where to enforce restrictions—at the identity, resource, boundary, or organization level.
- choice:: Use explicit denies for non-negotiable security requirements.
- judgment:: Determine the minimal set of overlapping controls needed to meet compliance without overcomplication.

### Takeaways

- insight:: Explicit deny always wins, regardless of other allows.
- insight:: Effective permissions are the intersection of all applicable policy types.
- insight:: Understanding evaluation order is key to resolving access issues.

### Best Practices

- best_practice:: Use IAM Policy Simulator to test scenarios before deployment.
- best_practice:: Document all governance layers affecting critical resources.
- best_practice:: Apply explicit denies for high-risk actions.

### Pitfalls

- pitfall:: Assuming an allow in one policy guarantees access.
- pitfall:: Overlapping denies causing unintended service disruptions.
- pitfall:: Ignoring SCPs or permission boundaries when troubleshooting.

### Expected Results

- results:: Predictable, auditable access decisions.
- results:: Reduced time to troubleshoot access issues.
- results:: Stronger enforcement of least privilege.

### Challenges

- challenge:: Coordinating multiple policy layers across teams.
- challenge:: Maintaining clarity in complex multi-account environments.
- challenge:: Educating stakeholders on evaluation logic.

### Steps Workflow

- step-name:: Authenticate Principal
  - step-description:: Verify the identity of the requester.
  - step-importance:: Ensures only valid principals are evaluated.
  - step-result:: Authenticated principal context.
  - step-pitfalls:: Skipping authentication for anonymous-allowed services.
  - step-traceability:: Linked to AWS authentication logs.
  - step-example:: IAM user logs in via AWS CLI.

- step-name:: Gather Applicable Policies
  - step-description:: Collect identity-based, resource-based, SCPs, permission boundaries, and session policies.
  - step-importance:: Defines the scope of evaluation.
  - step-result:: Complete policy set for evaluation.
  - step-pitfalls:: Missing a policy type in analysis.
  - step-traceability:: Linked to IAM and Organizations config.
  - step-example:: Retrieve SCPs from AWS Organizations.

- step-name:: Evaluate Explicit Denies
  - step-description:: Check all policies for explicit denies.
  - step-importance:: Denies override all allows.
  - step-result:: Immediate deny if found.
  - step-pitfalls:: Overly broad deny statements.
  - step-traceability:: Linked to policy repository.
  - step-example:: `Effect: Deny` on `s3:*`.

- step-name:: Evaluate Allows
  - step-description:: Determine if any policy explicitly allows the action.
  - step-importance:: Grants permission if no explicit deny exists.
  - step-result:: Allowed action if conditions met.
  - step-pitfalls:: Misconfigured conditions blocking allow.
  - step-traceability:: Linked to IAM policy simulator results.
  - step-example:: Allow `ec2:StartInstances` from specific IP range.

- step-name:: Apply Boundaries and SCPs
  - step-description:: Intersect allows with permission boundaries and SCPs.
  - step-importance:: Enforces governance limits.
  - step-result:: Final effective permissions.
  - step-pitfalls:: Boundaries or SCPs unintentionally blocking required actions.
  - step-traceability:: Linked to governance documentation.
  - step-example:: SCP denies `ec2:TerminateInstances` globally.

### Reference

[[AWS]] - [[Policy evaluation logic - AWS IAM Documentation]]

### Glossary

[[Explicit Deny]]: A policy statement that overrides any allows.  
[[Permission Boundary]]: A managed policy that sets the maximum permissions for an identity.  
[[SCP]]: Service Control Policy, applied at the AWS Organizations level.

### Concepts

[[IAM Condition Keys AWS]]  
[[Global Condition Keys AWS]]  
[[ABAC in AWS IAM]]  
[[IAM Best Practices AWS]]
___

