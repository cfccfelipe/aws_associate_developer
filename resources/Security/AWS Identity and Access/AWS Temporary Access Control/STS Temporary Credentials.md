---
title: STS Temporary Credentials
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
  - "#sts"
  - "#temporarycredentials"
  - "#security"
  - "#aws"
audience:
  - Cloud Security Architect
  - DevOps Engineer
  - Compliance Officer
moc: AWS Temporary Access Control
moc_reason: part_of
moc_strength: core
previous: "[[OIDC Federation AWS]]"
next: "[[IAM Roles AWS]]"
next_reason: extends
created_date: 2025-09-07
created_time: 08:03
t_element:
  - "**Access Key ID** – Public identifier for the temporary credential."
  - "**Secret Access Key** – Confidential key used to sign requests."
  - "**Session Token** – Additional security token required for temporary credentials."
  - "**Duration** – Configurable validity period (minutes to hours)."
  - "**Issuance Methods** – `AssumeRole`, `GetSessionToken`, `AssumeRoleWithSAML`, `AssumeRoleWithWebIdentity`, `GetFederationToken`."
  - "**Scope** – Permissions defined by the IAM role or policy associated with the session."
  - "**Automatic Expiry** – Credentials become invalid after the set duration."
t_case_of_use:
  - "**Identity Federation** – Allow external users from an IdP to access AWS resources."
  - "**Cross-Account Access** – Grant temporary access to resources in another AWS account."
  - "**Temporary Elevated Permissions** – Provide just-in-time admin access for maintenance or incident response."
  - "**Service-to-Service Access** – Enable AWS services to interact securely without long-term keys."
t_choice:
  - Select the appropriate STS API based on the access scenario.
  - Set the minimum necessary session duration.
t_judgment: Enforce MFA for sensitive role assumptions.
t_insight:
  - Temporary credentials reduce the attack surface compared to long-term keys.
  - STS integrates with IAM roles, federation, and external IdPs.
  - Expiry enforces automatic revocation without manual intervention.
t_best_practice:
  - Use STS for all temporary access scenarios.
  - Require MFA for privileged role assumptions.
  - Limit session duration and scope to the minimum necessary.
  - Monitor usage via CloudTrail.
t_pitfall:
  - Granting overly broad permissions to temporary sessions.
  - Not enforcing MFA for sensitive operations.
  - Misconfiguring trust policies, allowing unintended access.
t_results:
  - Secure, time-bound access to AWS resources.
  - Reduced risk of credential compromise.
  - Compliance with least privilege and Zero Trust principles.
t_challenge:
  - Coordinating trust relationships across accounts.
  - Managing session durations for different workloads.
  - Auditing and correlating temporary access events.
t_step-name:
  - Choose STS API
  - Configure Trust Policy
  - Request Temporary Credentials
  - Use and Monitor
t_step-description:
  - Select `AssumeRole`, `GetSessionToken`, or other STS API based on scenario.
  - Define which principals can assume the role.
  - Call the chosen STS API to obtain credentials.
  - Use credentials for AWS API calls; monitor via CloudTrail.
t_step-importance:
  - Ensures correct credential issuance.
  - Controls who can request temporary credentials.
  - Activates temporary access.
  - Detects misuse or anomalies.
t_step-result:
  - Appropriate temporary credentials generated.
  - Secure trust relationship.
  - Credentials issued with defined scope and duration.
  - Verified, compliant usage.
t_step-pitfalls:
  - Using the wrong API for the use case.
  - Overly permissive trust policies.
  - Not storing session token securely.
  - Ignoring unusual activity alerts.
t_step-traceability:
  - Linked to AWS STS documentation.
  - Linked to IAM role configuration.
  - Linked to API call logs.
  - Linked to security monitoring.
t_step-example:
  - Use `AssumeRoleWithSAML` for SAML-based federation.
  - Allow only a specific AWS account to assume the role.
  - "`aws sts assume-role --role-arn arn:aws:iam::123456789012:role/TempRole --role-session-name DevSession`"
  - Alert on API calls from unexpected regions.
t_context: STS Temporary Credentials are short-lived security credentials issued by the AWS Security Token Service (STS) that allow trusted users or services to access AWS resources for a limited time. They are a cornerstone of Temporary Access Control in AWS, enabling secure, time-bound access without distributing long-term credentials.
t_summary: AWS STS issues temporary credentials consisting of an Access Key ID, Secret Access Key, and Session Token. These credentials function like long-term access keys but expire automatically after a set duration (from a few minutes up to several hours). They are commonly used for identity federation, cross-account access, and granting temporary elevated permissions. Once expired, they cannot be reused, reducing the risk of credential compromise.
t_example: A developer assumes a role with `sts:AssumeRole` to gain 1-hour access to a production S3 bucket for troubleshooting, after which the credentials expire automatically.
---

### Context

context:: [[STS Temporary Credentials]] are short-lived security credentials issued by the AWS Security Token Service (STS) that allow trusted users or services to access AWS resources for a limited time. They are a cornerstone of **Temporary Access Control** in AWS, enabling secure, time-bound access without distributing long-term credentials.

### Summary

summary:: AWS STS issues temporary credentials consisting of an **Access Key ID**, **Secret Access Key**, and **Session Token**. These credentials function like long-term access keys but expire automatically after a set duration (from a few minutes up to several hours). They are commonly used for identity federation, cross-account access, and granting temporary elevated permissions. Once expired, they cannot be reused, reducing the risk of credential compromise.

### Elements 

- element:: **Access Key ID** – Public identifier for the temporary credential.
- element:: **Secret Access Key** – Confidential key used to sign requests.
- element:: **Session Token** – Additional security token required for temporary credentials.
- element:: **Duration** – Configurable validity period (minutes to hours).
- element:: **Issuance Methods** – `AssumeRole`, `GetSessionToken`, `AssumeRoleWithSAML`, `AssumeRoleWithWebIdentity`, `GetFederationToken`.
- element:: **Scope** – Permissions defined by the IAM role or policy associated with the session.
- element:: **Automatic Expiry** – Credentials become invalid after the set duration.

### Cases of Use

- case_of_use:: **Identity Federation** – Allow external users from an IdP to access AWS resources.
- case_of_use:: **Cross-Account Access** – Grant temporary access to resources in another AWS account.
- case_of_use:: **Temporary Elevated Permissions** – Provide just-in-time admin access for maintenance or incident response.
- case_of_use:: **Service-to-Service Access** – Enable AWS services to interact securely without long-term keys.

example:: A developer assumes a role with `sts:AssumeRole` to gain 1-hour access to a production S3 bucket for troubleshooting, after which the credentials expire automatically.

### Decision-Making

- choice:: Select the appropriate STS API based on the access scenario.
- choice:: Set the minimum necessary session duration.
- judgment:: Enforce MFA for sensitive role assumptions.

### Takeaways

- insight:: Temporary credentials reduce the attack surface compared to long-term keys.
- insight:: STS integrates with IAM roles, federation, and external IdPs.
- insight:: Expiry enforces automatic revocation without manual intervention.

### Best Practices

- best_practice:: Use STS for all temporary access scenarios.
- best_practice:: Require MFA for privileged role assumptions.
- best_practice:: Limit session duration and scope to the minimum necessary.
- best_practice:: Monitor usage via CloudTrail.

### Pitfalls

- pitfall:: Granting overly broad permissions to temporary sessions.
- pitfall:: Not enforcing MFA for sensitive operations.
- pitfall:: Misconfiguring trust policies, allowing unintended access.

### Expected Results

- results:: Secure, time-bound access to AWS resources.
- results:: Reduced risk of credential compromise.
- results:: Compliance with least privilege and Zero Trust principles.

### Challenges

- challenge:: Coordinating trust relationships across accounts.
- challenge:: Managing session durations for different workloads.
- challenge:: Auditing and correlating temporary access events.

### Steps Workflow

- step-name:: Choose STS API
  - step-description:: Select `AssumeRole`, `GetSessionToken`, or other STS API based on scenario.
  - step-importance:: Ensures correct credential issuance.
  - step-result:: Appropriate temporary credentials generated.
  - step-pitfalls:: Using the wrong API for the use case.
  - step-traceability:: Linked to AWS STS documentation.
  - step-example:: Use `AssumeRoleWithSAML` for SAML-based federation.

- step-name:: Configure Trust Policy
  - step-description:: Define which principals can assume the role.
  - step-importance:: Controls who can request temporary credentials.
  - step-result:: Secure trust relationship.
  - step-pitfalls:: Overly permissive trust policies.
  - step-traceability:: Linked to IAM role configuration.
  - step-example:: Allow only a specific AWS account to assume the role.

- step-name:: Request Temporary Credentials
  - step-description:: Call the chosen STS API to obtain credentials.
  - step-importance:: Activates temporary access.
  - step-result:: Credentials issued with defined scope and duration.
  - step-pitfalls:: Not storing session token securely.
  - step-traceability:: Linked to API call logs.
  - step-example:: `aws sts assume-role --role-arn arn:aws:iam::123456789012:role/TempRole --role-session-name DevSession`

- step-name:: Use and Monitor
  - step-description:: Use credentials for AWS API calls; monitor via CloudTrail.
  - step-importance:: Detects misuse or anomalies.
  - step-result:: Verified, compliant usage.
  - step-pitfalls:: Ignoring unusual activity alerts.
  - step-traceability:: Linked to security monitoring.
  - step-example:: Alert on API calls from unexpected regions.

### Reference

[Temporary security credentials in IAM – AWS Docs](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp.html)  
[IAM Security Token Service (STS) Overview – 4sysops](https://4sysops.com/archives/iam-security-token-service-sts-temporary-security-credentials-in-aws/)

### Glossary

[[STS]]: AWS Security Token Service, issues temporary credentials.  
[[Session Token]]: Additional token required for temporary credentials.  
[[AssumeRole]]: STS API to obtain temporary credentials for a role.

### Concepts

[[AWS Temporary Access Control]]  
[[IAM Roles AWS]]  
[[AWS Cognito]]  
[[AWS IAM Identity Center]]  
[[AWS MFA]]
___



title:: STS Temporary Credentials
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: STS Temporary Credentials
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: STS Temporary Credentials
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: STS Temporary Credentials
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: STS Temporary Credentials
category:: AWS Access Management
moc:: AWS Temporary Access Control

category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: STS Temporary Credentials
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: STS Temporary Credentials
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: STS Temporary Credentials
