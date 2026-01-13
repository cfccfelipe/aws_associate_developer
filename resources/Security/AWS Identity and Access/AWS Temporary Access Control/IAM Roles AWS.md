---
title: IAM Roles AWS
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
  - "#roles"
  - "#security"
  - "#temporaryaccess"
  - "#aws"
audience:
  - Cloud Security Architect
  - DevOps Engineer
  - Compliance Officer
moc: AWS Temporary Access Control
moc_reason: part_of
moc_strength: core
previous: "[[STS Temporary Credentials]]"
next: "[[IAM Policies AWS]]"
next_reason: extends
created_date: 2025-09-07
created_time: 08:05
t_element:
  - "**Trust Policy** – Defines which principals (users, accounts, services) can assume the role."
  - "**Permission Policies** – Define what actions and resources the role can access."
  - "**Temporary Credentials** – Issued by STS when the role is assumed."
  - "**Role Session Name** – Identifier for the session, useful for auditing."
  - "**Service Roles** – Roles assumed by AWS services to perform actions."
  - "**Service-Linked Roles** – Predefined roles linked to specific AWS services."
  - "**Cross-Account Roles** – Allow principals in other AWS accounts to assume the role."
t_case_of_use:
  - "**Cross-Account Access** – Grant access to resources in another AWS account."
  - "**Service Access** – Allow AWS services (e.g., EC2, Lambda) to access other AWS resources."
  - "**Federated Access** – Enable external identities to access AWS resources via SAML/OIDC."
  - "**Temporary Elevated Permissions** – Grant admin rights for a limited time."
t_choice:
  - Use roles instead of long-term credentials for applications and services.
  - Define trust policies narrowly to limit who can assume the role.
t_judgment: Set session durations to the minimum necessary for the task.
t_insight:
  - IAM roles are central to AWS’s least privilege and Zero Trust models.
  - They eliminate the need to distribute long-term credentials.
  - Trust and permission policies together define the security boundary.
t_best_practice:
  - Use roles for all AWS service-to-service access.
  - Require MFA for sensitive role assumptions.
  - Monitor role usage with CloudTrail.
  - Limit trust relationships to specific principals.
t_pitfall:
  - Overly permissive trust policies allowing unintended access.
  - Granting excessive permissions in role policies.
  - Not monitoring role assumptions and usage.
t_results:
  - Secure, auditable, temporary access to AWS resources.
  - Reduced risk of credential compromise.
  - Simplified credential management.
t_challenge:
  - Managing large numbers of roles in multi-account environments.
  - Keeping trust and permission policies aligned with security requirements.
  - Auditing cross-account role usage.
t_step-name:
  - Create Role
  - Assign Role
  - Assume Role
  - Monitor and Audit
t_step-description:
  - Define trust and permission policies; create via Console, CLI, or IaC.
  - Attach the role to a service, user, or external principal.
  - Use AWS STS to obtain temporary credentials.
  - Track role assumptions and usage via CloudTrail.
t_step-importance:
  - Establishes the role’s purpose and scope.
  - Grants the intended access.
  - Activates the role’s permissions.
  - Detects misuse or anomalies.
t_step-result:
  - Role ready to be assumed.
  - Role assumption enabled.
  - Temporary credentials issued.
  - Verified, compliant usage.
t_step-pitfalls:
  - Using overly broad trust policies.
  - Assigning to unintended principals.
  - Not securing session tokens.
  - Ignoring unusual activity alerts.
t_step-traceability:
  - Linked to IAM creation logs.
  - Linked to role assignment logs.
  - Linked to STS logs.
  - Linked to security monitoring.
t_step-example:
  - Create a role for EC2 with S3 read/write access.
  - Attach role to Lambda function for DynamoDB access.
  - "`aws sts assume-role --role-arn arn:aws:iam::123456789012:role/ReadOnlyRole --role-session-name AuditSession`"
  - Alert on role assumptions from unexpected IP ranges.
t_context: IAM Roles AWS are AWS identities with specific permissions that are not associated with a single user or long-term credentials. Instead, they are meant to be assumed by trusted entities—such as IAM users, AWS services, or federated identities—to obtain temporary security credentials. This makes them a foundational element of Temporary Access Control in AWS.
t_summary: An IAM role is similar to an IAM user in that it has permission policies defining what actions are allowed or denied. However, unlike a user, a role does not have permanent credentials. When a role is assumed, AWS STS issues temporary credentials for the session. Roles are used for cross-account access, service-to-service communication, identity federation, and granting temporary elevated permissions. They can also be service-linked, allowing AWS services to perform actions on your behalf.
t_example: An EC2 instance assumes an IAM role with S3 read/write permissions, allowing it to process and store files without embedding long-term credentials.
---

### Context

context:: [[IAM Roles AWS]] are AWS identities with specific permissions that are **not** associated with a single user or long-term credentials. Instead, they are meant to be assumed by trusted entities—such as IAM users, AWS services, or federated identities—to obtain **temporary security credentials**. This makes them a foundational element of **Temporary Access Control** in AWS.

### Summary

summary:: An IAM role is similar to an IAM user in that it has permission policies defining what actions are allowed or denied. However, unlike a user, a role does not have permanent credentials. When a role is assumed, AWS STS issues temporary credentials for the session. Roles are used for cross-account access, service-to-service communication, identity federation, and granting temporary elevated permissions. They can also be service-linked, allowing AWS services to perform actions on your behalf.

### Elements 

- element:: **Trust Policy** – Defines which principals (users, accounts, services) can assume the role.
- element:: **Permission Policies** – Define what actions and resources the role can access.
- element:: **Temporary Credentials** – Issued by STS when the role is assumed.
- element:: **Role Session Name** – Identifier for the session, useful for auditing.
- element:: **Service Roles** – Roles assumed by AWS services to perform actions.
- element:: **Service-Linked Roles** – Predefined roles linked to specific AWS services.
- element:: **Cross-Account Roles** – Allow principals in other AWS accounts to assume the role.

### Cases of Use

- case_of_use:: **Cross-Account Access** – Grant access to resources in another AWS account.
- case_of_use:: **Service Access** – Allow AWS services (e.g., EC2, Lambda) to access other AWS resources.
- case_of_use:: **Federated Access** – Enable external identities to access AWS resources via SAML/OIDC.
- case_of_use:: **Temporary Elevated Permissions** – Grant admin rights for a limited time.

example:: An EC2 instance assumes an IAM role with S3 read/write permissions, allowing it to process and store files without embedding long-term credentials.

### Decision-Making

- choice:: Use roles instead of long-term credentials for applications and services.
- choice:: Define trust policies narrowly to limit who can assume the role.
- judgment:: Set session durations to the minimum necessary for the task.

### Takeaways

- insight:: IAM roles are central to AWS’s least privilege and Zero Trust models.
- insight:: They eliminate the need to distribute long-term credentials.
- insight:: Trust and permission policies together define the security boundary.

### Best Practices

- best_practice:: Use roles for all AWS service-to-service access.
- best_practice:: Require MFA for sensitive role assumptions.
- best_practice:: Monitor role usage with CloudTrail.
- best_practice:: Limit trust relationships to specific principals.

### Pitfalls

- pitfall:: Overly permissive trust policies allowing unintended access.
- pitfall:: Granting excessive permissions in role policies.
- pitfall:: Not monitoring role assumptions and usage.

### Expected Results

- results:: Secure, auditable, temporary access to AWS resources.
- results:: Reduced risk of credential compromise.
- results:: Simplified credential management.

### Challenges

- challenge:: Managing large numbers of roles in multi-account environments.
- challenge:: Keeping trust and permission policies aligned with security requirements.
- challenge:: Auditing cross-account role usage.

### Steps Workflow

- step-name:: Create Role
  - step-description:: Define trust and permission policies; create via Console, CLI, or IaC.
  - step-importance:: Establishes the role’s purpose and scope.
  - step-result:: Role ready to be assumed.
  - step-pitfalls:: Using overly broad trust policies.
  - step-traceability:: Linked to IAM creation logs.
  - step-example:: Create a role for EC2 with S3 read/write access.

- step-name:: Assign Role
  - step-description:: Attach the role to a service, user, or external principal.
  - step-importance:: Grants the intended access.
  - step-result:: Role assumption enabled.
  - step-pitfalls:: Assigning to unintended principals.
  - step-traceability:: Linked to role assignment logs.
  - step-example:: Attach role to Lambda function for DynamoDB access.

- step-name:: Assume Role
  - step-description:: Use AWS STS to obtain temporary credentials.
  - step-importance:: Activates the role’s permissions.
  - step-result:: Temporary credentials issued.
  - step-pitfalls:: Not securing session tokens.
  - step-traceability:: Linked to STS logs.
  - step-example:: `aws sts assume-role --role-arn arn:aws:iam::123456789012:role/ReadOnlyRole --role-session-name AuditSession`

- step-name:: Monitor and Audit
  - step-description:: Track role assumptions and usage via CloudTrail.
  - step-importance:: Detects misuse or anomalies.
  - step-result:: Verified, compliant usage.
  - step-pitfalls:: Ignoring unusual activity alerts.
  - step-traceability:: Linked to security monitoring.
  - step-example:: Alert on role assumptions from unexpected IP ranges.

### Reference

[IAM roles – AWS Documentation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html)  
[IAM roles created by IAM Identity Center](https://docs.aws.amazon.com/singlesignon/latest/userguide/identity-center-and-iam-roles.html)

### Glossary

[[Trust Policy]]: IAM policy defining who can assume a role.  
[[Permission Policy]]: IAM policy defining what actions a role can perform.  
[[Service-Linked Role]]: Role linked to an AWS service for actions on your behalf.

### Concepts

[[AWS Temporary Access Control]]  
[[STS Temporary Credentials]]  
[[IAM Policies AWS]]  
[[AWS IAM Identity Center]]  
[[AWS Cognito]]
___



title:: IAM Roles AWS
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: IAM Roles AWS
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: IAM Roles AWS
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: IAM Roles AWS
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: IAM Roles AWS
category:: AWS Access Management
moc:: AWS Temporary Access Control

category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: IAM Roles AWS
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: IAM Roles AWS
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: IAM Roles AWS
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: IAM Roles AWS
