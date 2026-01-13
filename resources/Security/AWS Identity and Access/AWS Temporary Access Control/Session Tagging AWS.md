---
title: Session Tagging AWS
type: concept
importance: high
complexity: medium
priority: NaN
urgency: medium
category: AWS Identity and Access
status:
  - open
  - mark
  - done
phase: draft
version: 0.2
last_review: 2025-09-08
tags:
  - "#topic"
  - "#session"
  - "#tags"
  - "#abac"
  - "#iam"
  - "#sts"
audience:
  - Cloud Security Architect
  - IdP Engineer
  - Platform Engineer
moc: AWS Temporary Access Control
moc_reason: abac_enabler
moc_strength: core
previous: "[[ABAC in AWS IAM]]"
next: "[[Manage Role Sessions AWS]]"
next_reason: extends
created_date: 2025-09-07
created_time: 08:53
t_element:
  - "**Session Tags** – Tags passed at session creation, available as `aws:PrincipalTag/*`."
  - "**Transitive Tags** – Session tags marked to persist across role chaining."
  - "**STS Operations** – `AssumeRole`, `AssumeRoleWithSAML`, `AssumeRoleWithWebIdentity`, `GetFederationToken`."
  - "**Trust Policy Conditions** – Restrict which tags can be passed using `aws:RequestTag/*` and `aws:TagKeys`."
  - "**Federation Mapping** – Map IdP attributes (SAML assertions, OIDC claims) to session tags."
  - "**CloudTrail Visibility** – Session tags appear in CloudTrail events for auditing."
t_case_of_use:
  - "**Workforce ABAC** – Pass department or project attributes from IdP to AWS for access control."
  - "**Temporary Attribute Injection** – Add context-specific tags for a short-lived task."
  - "**Role Chaining with Context** – Maintain attributes across multiple assumed roles."
t_choice:
  - Decide which attributes should be passed as session tags vs. permanent IAM tags.
  - Determine which tags should be transitive for role chaining.
t_judgment: Restrict allowed tags in trust policies to prevent privilege escalation.
t_insight:
  - Session tags enable dynamic ABAC without changing IAM identity configuration.
  - Transitive tags preserve context across role chains.
  - Trust policy restrictions are critical for security.
t_best_practice:
  - Limit allowed session tags in trust policies using `aws:TagKeys` and `aws:RequestTag/*`.
  - Pass only necessary attributes to reduce exposure.
  - Audit session tags in CloudTrail for compliance.
t_pitfall:
  - Allowing arbitrary tags can lead to privilege escalation.
  - Forgetting to mark required tags as transitive in role chaining.
  - Over-reliance on session tags without validating IdP attribute integrity.
t_results:
  - Flexible, context-aware access control for temporary sessions.
  - Consistent ABAC enforcement across federated and assumed roles.
  - Reduced need for static IAM identity changes.
t_challenge:
  - Coordinating attribute mapping between IdP and AWS.
  - Managing tag governance across multiple teams.
  - Ensuring transitive tags are used appropriately.
t_step-name:
  - Define Tag Governance
  - Configure Trust Policy
  - Pass Session Tags
  - Use Tags in Policies
  - Audit and Monitor
t_step-description:
  - Establish allowed keys and values for session tags.
  - Restrict allowed session tags using `aws:TagKeys` and `aws:RequestTag/*`.
  - Include tags in STS API/CLI calls or via IdP attribute mapping.
  - Reference `aws:PrincipalTag/*` in IAM policy conditions.
  - Review CloudTrail logs for session tag usage.
t_step-importance:
  - Prevents inconsistent or insecure tagging.
  - Prevents unauthorized tag injection.
  - Injects dynamic attributes into session.
  - Enforces ABAC logic.
  - Detects misuse or anomalies.
t_step-result:
  - Approved session tag schema.
  - Secure trust relationship.
  - Session with `aws:PrincipalTag/*` values.
  - Dynamic access control.
  - Verified compliance.
t_step-pitfalls:
  - Undefined governance leading to misuse.
  - Overly permissive tag conditions.
  - Missing required tags.
  - Incorrect condition key usage.
  - Ignoring anomalous tag patterns.
t_step-traceability:
  - Linked to security policy.
  - Linked to IAM role configuration.
  - Linked to STS logs.
  - Linked to policy repository.
  - Linked to audit reports.
t_step-example:
  - "Allowed keys: `Project`, `CostCenter`."
  - Deny if `aws:TagKeys` contains keys not in allowed list.
  - "```bash aws sts assume-role \\ --role-arn arn:aws:iam::123456789012:role/ProjectRole \\ --role-session-name AlphaSession \\ --tags Project=Alpha \\ --transitive-tag-keys Project ```"
  - Allow S3 access only if `aws:PrincipalTag/Project` matches `aws:ResourceTag/Project`.
  - Alert on unexpected `CostCenter` values.
t_context: Session Tagging AWS is the process of passing key-value pair attributes (tags) into an AWS STS session when assuming a role or federating a user. These tags become `aws:PrincipalTag` values in the session context and can be used in IAM policy conditions for Attribute-Based Access Control (ABAC). Session tags can b**transiti**, allowing them to persist across chained role assumptions.
t_summary: Session tagging allows dynamic injection of attributes into temporary credentials, enabling fine-grained, context-aware access control without modifying IAM identities or long-term tags. Tags can be passed via AWS CLI, AWS API, or through SAML/OIDC federation attributes. Transitive tags propagate through role chaining, maintaining ABAC context across multiple sessions.
t_example: An engineer assumes a role with `--tags Project=Alpha --transitive-tag-keys Project`, enabling access only to resources tagged `Project=Alpha` across chained roles.
---

### Context

context:: [[Session Tagging AWS]] is the process of passing key-value pair attributes (tags) into an AWS STS session when assuming a role or federating a user. These tags become `aws:PrincipalTag` values in the session context and can be used in IAM policy conditions for Attribute-Based Access Control (ABAC). Session tags can be **transitive**, allowing them to persist across chained role assumptions.

### Summary

summary:: Session tagging allows dynamic injection of attributes into temporary credentials, enabling fine-grained, context-aware access control without modifying IAM identities or long-term tags. Tags can be passed via AWS CLI, AWS API, or through SAML/OIDC federation attributes. Transitive tags propagate through role chaining, maintaining ABAC context across multiple sessions.

### Elements 

- element:: **Session Tags** – Tags passed at session creation, available as `aws:PrincipalTag/*`.
- element:: **Transitive Tags** – Session tags marked to persist across role chaining.
- element:: **STS Operations** – `AssumeRole`, `AssumeRoleWithSAML`, `AssumeRoleWithWebIdentity`, `GetFederationToken`.
- element:: **Trust Policy Conditions** – Restrict which tags can be passed using `aws:RequestTag/*` and `aws:TagKeys`.
- element:: **Federation Mapping** – Map IdP attributes (SAML assertions, OIDC claims) to session tags.
- element:: **CloudTrail Visibility** – Session tags appear in CloudTrail events for auditing.

### Cases of Use

- case_of_use:: **Workforce ABAC** – Pass department or project attributes from IdP to AWS for access control.
- case_of_use:: **Temporary Attribute Injection** – Add context-specific tags for a short-lived task.
- case_of_use:: **Role Chaining with Context** – Maintain attributes across multiple assumed roles.

example:: An engineer assumes a role with `--tags Project=Alpha --transitive-tag-keys Project`, enabling access only to resources tagged `Project=Alpha` across chained roles.

### Decision-Making

- choice:: Decide which attributes should be passed as session tags vs. permanent IAM tags.
- choice:: Determine which tags should be transitive for role chaining.
- judgment:: Restrict allowed tags in trust policies to prevent privilege escalation.

### Takeaways

- insight:: Session tags enable dynamic ABAC without changing IAM identity configuration.
- insight:: Transitive tags preserve context across role chains.
- insight:: Trust policy restrictions are critical for security.

### Best Practices

- best_practice:: Limit allowed session tags in trust policies using `aws:TagKeys` and `aws:RequestTag/*`.
- best_practice:: Pass only necessary attributes to reduce exposure.
- best_practice:: Audit session tags in CloudTrail for compliance.

### Pitfalls

- pitfall:: Allowing arbitrary tags can lead to privilege escalation.
- pitfall:: Forgetting to mark required tags as transitive in role chaining.
- pitfall:: Over-reliance on session tags without validating IdP attribute integrity.

### Expected Results

- results:: Flexible, context-aware access control for temporary sessions.
- results:: Consistent ABAC enforcement across federated and assumed roles.
- results:: Reduced need for static IAM identity changes.

### Challenges

- challenge:: Coordinating attribute mapping between IdP and AWS.
- challenge:: Managing tag governance across multiple teams.
- challenge:: Ensuring transitive tags are used appropriately.

### Steps Workflow

- step-name:: Define Tag Governance
  - step-description:: Establish allowed keys and values for session tags.
  - step-importance:: Prevents inconsistent or insecure tagging.
  - step-result:: Approved session tag schema.
  - step-pitfalls:: Undefined governance leading to misuse.
  - step-traceability:: Linked to security policy.
  - step-example:: Allowed keys: `Project`, `CostCenter`.

- step-name:: Configure Trust Policy
  - step-description:: Restrict allowed session tags using `aws:TagKeys` and `aws:RequestTag/*`.
  - step-importance:: Prevents unauthorized tag injection.
  - step-result:: Secure trust relationship.
  - step-pitfalls:: Overly permissive tag conditions.
  - step-traceability:: Linked to IAM role configuration.
  - step-example:: Deny if `aws:TagKeys` contains keys not in allowed list.

- step-name:: Pass Session Tags
  - step-description:: Include tags in STS API/CLI calls or via IdP attribute mapping.
  - step-importance:: Injects dynamic attributes into session.
  - step-result:: Session with `aws:PrincipalTag/*` values.
  - step-pitfalls:: Missing required tags.
  - step-traceability:: Linked to STS logs.
  - step-example:: 
    ```bash
    aws sts assume-role \
      --role-arn arn:aws:iam::123456789012:role/ProjectRole \
      --role-session-name AlphaSession \
      --tags Project=Alpha \
      --transitive-tag-keys Project
    ```

- step-name:: Use Tags in Policies
  - step-description:: Reference `aws:PrincipalTag/*` in IAM policy conditions.
  - step-importance:: Enforces ABAC logic.
  - step-result:: Dynamic access control.
  - step-pitfalls:: Incorrect condition key usage.
  - step-traceability:: Linked to policy repository.
  - step-example:: Allow S3 access only if `aws:PrincipalTag/Project` matches `aws:ResourceTag/Project`.

- step-name:: Audit and Monitor
  - step-description:: Review CloudTrail logs for session tag usage.
  - step-importance:: Detects misuse or anomalies.
  - step-result:: Verified compliance.
  - step-pitfalls:: Ignoring anomalous tag patterns.
  - step-traceability:: Linked to audit reports.
  - step-example:: Alert on unexpected `CostCenter` values.

### Reference

[AWS IAM Documentation – Pass session tags in AWS STS](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_session-tags.html)  
[Auth0 – Use AWS Session Tags for RBAC](https://auth0.com/docs/customize/integrations/aws/session-tags)

### Glossary

[[Session Tag]]: Key-value attribute passed into an AWS STS session.  
[[Transitive Tag]]: Session tag that persists across role chaining.  
[[aws:PrincipalTag]]: Condition key representing a principal's tag in a session.

### Concepts

[[ABAC in AWS IAM]]  
[[Manage Role Sessions AWS]]  
[[IAM Condition Keys AWS]]  
[[Global Condition Keys AWS]]
___



title:: Session Tagging AWS
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: Session Tagging AWS
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: Session Tagging AWS
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: Session Tagging AWS
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: Session Tagging AWS
category:: AWS Access Management
moc:: AWS Temporary Access Control

category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: Session Tagging AWS
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: Session Tagging AWS
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: Session Tagging AWS
