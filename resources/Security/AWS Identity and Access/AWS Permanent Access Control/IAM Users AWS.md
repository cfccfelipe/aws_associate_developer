---
title: IAM Users AWS
type: concept
importance: high
complexity: low
priority: NaN
urgency: high
category: AWS Identity and Access
status:
  - done
phase: active
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#iam"
  - "#users"
  - "#security"
  - "#accesscontrol"
audience:
  - Cloud Security Architect
  - DevOps Engineer
  - Compliance Officer
moc: AWS Permanent Access Control
moc_reason: part_of
moc_strength: core
previous: "[[IAM AWS]]"
next: "[[IAM Groups AWS]]"
next_reason: extends
created_date: 2025-09-07
created_time: 07:54
t_element:
  - "**User Name** – Friendly name for identification; appears in ARNs."
  - "**ARN** – Amazon Resource Name uniquely identifying the IAM user."
  - "**Unique ID** – Internal AWS identifier for the user."
  - "**Console Password** – For AWS Management Console access."
  - "**Access Keys** – For AWS CLI, SDK, or API access."
  - "**Permissions** – Defined via managed or inline IAM policies."
  - "**Groups** – Logical collections of IAM users for shared permissions."
  - "**MFA** – Multi-factor authentication for enhanced security."
t_case_of_use:
  - "**Dedicated Admin Accounts** – Separate named accounts for administrators."
  - "**Service Accounts** – For workloads that cannot use roles."
  - "**Legacy Automation** – Scripts requiring static access keys."
t_choice:
  - Use IAM users only when federation or roles are not possible.
  - Assign permissions via groups rather than directly to users.
t_judgment: Enforce MFA for all IAM users with console access.
t_insight:
  - IAM users are permanent identities; manage them with strict controls.
  - Groups simplify permission management for multiple users.
  - Access keys should be rotated regularly.
t_best_practice:
  - Minimize the number of IAM users; prefer temporary credentials.
  - Enable MFA for all IAM users.
  - Rotate access keys every 90 days or less.
  - Use groups for permission assignments.
t_pitfall:
  - Over-permissive policies attached directly to users.
  - Storing access keys in code or public repositories.
  - Not disabling unused IAM users promptly.
t_results:
  - Secure, auditable long-term access for specific identities.
  - Reduced risk of unauthorized access.
  - Compliance with credential management policies.
t_challenge:
  - Migrating from IAM users to federated access.
  - Managing access keys securely.
  - Auditing user activity at scale.
t_step-name:
  - Create IAM User
  - Assign to Groups
  - Configure Credentials
  - Enable MFA
  - Monitor and Rotate
t_step-description:
  - Use AWS Console, CLI, or IaC to create a named IAM user.
  - Add user to one or more IAM groups with appropriate policies.
  - Set console password and/or create access keys.
  - Require MFA for console access.
  - Audit usage and rotate credentials regularly.
t_step-importance:
  - Establishes the identity.
  - Simplifies permission management.
  - Enables access.
  - Adds security layer.
  - Maintains security posture.
t_step-result:
  - IAM user created with no permissions by default.
  - User inherits group permissions.
  - User can log in or use AWS CLI/API.
  - MFA enforced.
  - Updated, secure credentials.
t_step-pitfalls:
  - Assigning permissions directly without group usage.
  - Adding to groups with excessive permissions.
  - Not enforcing MFA.
  - Not registering backup MFA devices.
  - Ignoring unused credentials.
t_step-traceability:
  - Linked to IAM creation logs.
  - Linked to group membership logs.
  - Linked to credential report.
  - Linked to MFA configuration logs.
  - Linked to CloudTrail logs.
t_step-example:
  - "`aws iam create-user --user-name FinanceAnalyst`"
  - Add to `BillingReadOnly` group.
  - Create access keys via `aws iam create-access-key`.
  - Assign virtual MFA device via AWS Console.
  - Rotate access keys every 60 days.
t_context: "[[IAM Users AWS]] are long-term AWS identities created within an AWS account to represent a specific person or workload. Each IAM user has a unique name and associated credentials (password for console access, access keys for programmatic access). They are part of AWS Permanent Access Control and should be used sparingly in favor of temporary credentials when possible."
t_summary: An IAM user is an entity in AWS Identity and Access Management that can be assigned permissions to access AWS resources. IAM users are distinct from the AWS root user and can be organized into groups for easier permission management. They can have both console and programmatic access, and their permissions are defined through IAM policies. AWS recommends using IAM users only when federation or temporary credentials are not feasible.
t_example: A finance analyst IAM user with console access and read-only permissions to AWS Billing and Cost Explorer.
---

### Context

context:: [[IAM Users AWS]] are long-term AWS identities created within an AWS account to represent a specific person or workload. Each IAM user has a unique name and associated credentials (password for console access, access keys for programmatic access). They are part of AWS Permanent Access Control and should be used sparingly in favor of temporary credentials when possible.

### Summary

summary:: An IAM user is an entity in AWS Identity and Access Management that can be assigned permissions to access AWS resources. IAM users are distinct from the AWS root user and can be organized into groups for easier permission management. They can have both console and programmatic access, and their permissions are defined through IAM policies. AWS recommends using IAM users only when federation or temporary credentials are not feasible.

### Elements 

- element:: **User Name** – Friendly name for identification; appears in ARNs.
- element:: **ARN** – Amazon Resource Name uniquely identifying the IAM user.
- element:: **Unique ID** – Internal AWS identifier for the user.
- element:: **Console Password** – For AWS Management Console access.
- element:: **Access Keys** – For AWS CLI, SDK, or API access.
- element:: **Permissions** – Defined via managed or inline IAM policies.
- element:: **Groups** – Logical collections of IAM users for shared permissions.
- element:: **MFA** – Multi-factor authentication for enhanced security.

### Cases of Use

- case_of_use:: **Dedicated Admin Accounts** – Separate named accounts for administrators.
- case_of_use:: **Service Accounts** – For workloads that cannot use roles.
- case_of_use:: **Legacy Automation** – Scripts requiring static access keys.

example:: A finance analyst IAM user with console access and read-only permissions to AWS Billing and Cost Explorer.

### Decision-Making

- choice:: Use IAM users only when federation or roles are not possible.
- choice:: Assign permissions via groups rather than directly to users.
- judgment:: Enforce MFA for all IAM users with console access.

### Takeaways

- insight:: IAM users are permanent identities; manage them with strict controls.
- insight:: Groups simplify permission management for multiple users.
- insight:: Access keys should be rotated regularly.

### Best Practices

- best_practice:: Minimize the number of IAM users; prefer temporary credentials.
- best_practice:: Enable MFA for all IAM users.
- best_practice:: Rotate access keys every 90 days or less.
- best_practice:: Use groups for permission assignments.

### Pitfalls

- pitfall:: Over-permissive policies attached directly to users.
- pitfall:: Storing access keys in code or public repositories.
- pitfall:: Not disabling unused IAM users promptly.

### Expected Results

- results:: Secure, auditable long-term access for specific identities.
- results:: Reduced risk of unauthorized access.
- results:: Compliance with credential management policies.

### Challenges

- challenge:: Migrating from IAM users to federated access.
- challenge:: Managing access keys securely.
- challenge:: Auditing user activity at scale.

### Steps Workflow

- step-name:: Create IAM User
  - step-description:: Use AWS Console, CLI, or IaC to create a named IAM user.
  - step-importance:: Establishes the identity.
  - step-result:: IAM user created with no permissions by default.
  - step-pitfalls:: Assigning permissions directly without group usage.
  - step-traceability:: Linked to IAM creation logs.
  - step-example:: `aws iam create-user --user-name FinanceAnalyst`

- step-name:: Assign to Groups
  - step-description:: Add user to one or more IAM groups with appropriate policies.
  - step-importance:: Simplifies permission management.
  - step-result:: User inherits group permissions.
  - step-pitfalls:: Adding to groups with excessive permissions.
  - step-traceability:: Linked to group membership logs.
  - step-example:: Add to `BillingReadOnly` group.

- step-name:: Configure Credentials
  - step-description:: Set console password and/or create access keys.
  - step-importance:: Enables access.
  - step-result:: User can log in or use AWS CLI/API.
  - step-pitfalls:: Not enforcing MFA.
  - step-traceability:: Linked to credential report.
  - step-example:: Create access keys via `aws iam create-access-key`.

- step-name:: Enable MFA
  - step-description:: Require MFA for console access.
  - step-importance:: Adds security layer.
  - step-result:: MFA enforced.
  - step-pitfalls:: Not registering backup MFA devices.
  - step-traceability:: Linked to MFA configuration logs.
  - step-example:: Assign virtual MFA device via AWS Console.

- step-name:: Monitor and Rotate
  - step-description:: Audit usage and rotate credentials regularly.
  - step-importance:: Maintains security posture.
  - step-result:: Updated, secure credentials.
  - step-pitfalls:: Ignoring unused credentials.
  - step-traceability:: Linked to CloudTrail logs.
  - step-example:: Rotate access keys every 60 days.

### Reference

[AWS IAM Users Documentation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_users.html)  
[GeeksforGeeks – IAM in AWS](https://www.geeksforgeeks.org/devops/identity-and-access-management-iam-in-amazon-web-services-aws/)

### Glossary

[[IAM User]]: AWS identity with long-term credentials for a specific person or workload.  
[[Access Key]]: Long-lived programmatic credential for an IAM user.  
[[Group]]: Collection of IAM users sharing permissions.

### Concepts

[[AWS Permanent Identities and Long-Term Credentials]]  
[[IAM Groups AWS]]  
[[AWS MFA]]  
[[AWS Access Key Management]]  
[[AWS Identity and Access]]
___



title:: IAM Users AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM Users AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM Users AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM Users AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM Users AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control

category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM Users AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM Users AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM Users AWS
