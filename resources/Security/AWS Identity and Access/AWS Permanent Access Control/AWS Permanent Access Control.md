---
title: AWS Permanent Access Control
type: concept
importance: high
complexity: medium
priority: NaN
urgency: high
category: AWS Identity and Access
status:
  - open
  - done
phase: active
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#permanentaccess"
  - "#security"
  - "#identity"
  - "#aws"
audience:
  - Cloud Security Architect
  - DevOps Engineer
  - Compliance Officer
moc: AWS Permanent Access Control
moc_reason: part_of
moc_strength: core
previous: "[[Access Control Principles]]"
next: "[[IAM AWS]]"
next_reason: extends
created_date: 2025-09-07
created_time: 07:48
t_element:
  - "**Root User** – The account owner with unrestricted access; should be used only for critical tasks."
  - "**IAM Users** – Named identities with long-term credentials for individuals or applications."
  - "**Access Keys** – Long-lived programmatic credentials for IAM users."
  - "**Passwords** – Console login credentials for IAM users."
  - "**Groups** – Logical collections of IAM users for permission management."
  - "**Managed Policies** – AWS or customer-managed reusable permission sets."
  - "**Inline Policies** – Policies embedded directly in a single IAM identity."
t_case_of_use:
  - "**Continuous Service Access** – Applications requiring uninterrupted access to AWS APIs."
  - "**Administrative Accounts** – Long-term accounts for system administrators."
  - "**Automation Scripts** – Legacy scripts using static access keys."
t_choice:
  - Decide whether a task truly requires permanent credentials or can use temporary ones.
  - Determine password and access key rotation intervals.
t_judgment: Apply least privilege to all permanent identities.
t_insight:
  - Permanent credentials are higher risk and should be minimized.
  - Root user should be locked down with MFA and used rarely.
  - Rotation and monitoring are critical for security.
t_best_practice:
  - Avoid using root user for daily operations.
  - Enable MFA for all permanent identities.
  - Rotate access keys regularly (every 90 days or less).
  - Use groups to manage permissions consistently.
t_pitfall:
  - Storing access keys in code or config files.
  - Over-permissive policies attached to permanent identities.
  - Not rotating credentials after personnel changes.
t_results:
  - Secure, controlled long-term access to AWS resources.
  - Reduced risk of credential compromise.
  - Compliance with security frameworks requiring credential management.
t_challenge:
  - Balancing operational convenience with security.
  - Migrating legacy systems from permanent to temporary credentials.
  - Auditing and tracking usage of long-term credentials.
t_step-name:
  - Identify Permanent Access Needs
  - Create IAM Users or Groups
  - Assign and Secure Credentials
  - Enable MFA
  - Monitor and Rotate
t_step-description:
  - Determine which identities require long-term credentials.
  - Provision IAM users and assign them to groups with appropriate policies.
  - Generate passwords or access keys; store securely.
  - Require MFA for all console logins.
  - Audit usage and rotate credentials regularly.
t_step-importance:
  - Prevents unnecessary permanent access.
  - Establishes identity structure.
  - Protects against credential leakage.
  - Adds a layer of protection.
  - Reduces exposure window.
t_step-result:
  - List of justified permanent identities.
  - Permanent identities with scoped permissions.
  - Securely stored long-term credentials.
  - MFA enforced for permanent identities.
  - Updated, secure credentials.
t_step-pitfalls:
  - Granting permanent access for convenience.
  - Assigning policies directly to users instead of groups.
  - Storing keys in plaintext.
  - Not enforcing MFA for privileged accounts.
  - Ignoring unused credentials.
t_step-traceability:
  - Linked to access request records.
  - Linked to IAM creation logs.
  - Linked to secrets management system.
  - Linked to IAM configuration logs.
  - Linked to CloudTrail and IAM credential reports.
t_step-example:
  - Admin account for compliance audits.
  - Create `FinanceTeam` group with billing view permissions.
  - Store access keys in AWS Secrets Manager.
  - Enable MFA for all members of `Admin` group.
  - Rotate access keys every 60 days.
t_context: "[[AWS Permanent Access Control]] refers to the management of identities and credentials that provide long-term, persistent access to AWS resources. Unlike temporary credentials, these do not expire automatically and remain valid until explicitly revoked or rotated. This category includes the AWS root user, IAM users, and their associated access keys or passwords."
t_summary: Permanent access control in AWS involves creating, securing, and managing identities with long-lived credentials. These credentials are convenient for continuous access but pose higher security risks if compromised. Best practices focus on minimizing their use, enforcing least privilege, and implementing strong authentication and rotation policies.
t_example: A build server uses an IAM user with long-term access keys to deploy infrastructure via AWS CLI (though best practice would be to migrate to a role with temporary credentials).
---

### Context

context:: [[AWS Permanent Access Control]] refers to the management of identities and credentials that provide **long-term, persistent access** to AWS resources. Unlike temporary credentials, these do not expire automatically and remain valid until explicitly revoked or rotated. This category includes the AWS root user, IAM users, and their associated access keys or passwords.

### Summary

summary:: Permanent access control in AWS involves creating, securing, and managing identities with long-lived credentials. These credentials are convenient for continuous access but pose higher security risks if compromised. Best practices focus on minimizing their use, enforcing least privilege, and implementing strong authentication and rotation policies.

### Elements 

- element:: **Root User** – The account owner with unrestricted access; should be used only for critical tasks.
- element:: **IAM Users** – Named identities with long-term credentials for individuals or applications.
- element:: **Access Keys** – Long-lived programmatic credentials for IAM users.
- element:: **Passwords** – Console login credentials for IAM users.
- element:: **Groups** – Logical collections of IAM users for permission management.
- element:: **Managed Policies** – AWS or customer-managed reusable permission sets.
- element:: **Inline Policies** – Policies embedded directly in a single IAM identity.

### Cases of Use

- case_of_use:: **Continuous Service Access** – Applications requiring uninterrupted access to AWS APIs.
- case_of_use:: **Administrative Accounts** – Long-term accounts for system administrators.
- case_of_use:: **Automation Scripts** – Legacy scripts using static access keys.

example:: A build server uses an IAM user with long-term access keys to deploy infrastructure via AWS CLI (though best practice would be to migrate to a role with temporary credentials).

### Decision-Making

- choice:: Decide whether a task truly requires permanent credentials or can use temporary ones.
- choice:: Determine password and access key rotation intervals.
- judgment:: Apply least privilege to all permanent identities.

### Takeaways

- insight:: Permanent credentials are higher risk and should be minimized.
- insight:: Root user should be locked down with MFA and used rarely.
- insight:: Rotation and monitoring are critical for security.

### Best Practices

- best_practice:: Avoid using root user for daily operations.
- best_practice:: Enable MFA for all permanent identities.
- best_practice:: Rotate access keys regularly (every 90 days or less).
- best_practice:: Use groups to manage permissions consistently.

### Pitfalls

- pitfall:: Storing access keys in code or config files.
- pitfall:: Over-permissive policies attached to permanent identities.
- pitfall:: Not rotating credentials after personnel changes.

### Expected Results

- results:: Secure, controlled long-term access to AWS resources.
- results:: Reduced risk of credential compromise.
- results:: Compliance with security frameworks requiring credential management.

### Challenges

- challenge:: Balancing operational convenience with security.
- challenge:: Migrating legacy systems from permanent to temporary credentials.
- challenge:: Auditing and tracking usage of long-term credentials.

### Steps Workflow

- step-name:: Identify Permanent Access Needs
  - step-description:: Determine which identities require long-term credentials.
  - step-importance:: Prevents unnecessary permanent access.
  - step-result:: List of justified permanent identities.
  - step-pitfalls:: Granting permanent access for convenience.
  - step-traceability:: Linked to access request records.
  - step-example:: Admin account for compliance audits.

- step-name:: Create IAM Users or Groups
  - step-description:: Provision IAM users and assign them to groups with appropriate policies.
  - step-importance:: Establishes identity structure.
  - step-result:: Permanent identities with scoped permissions.
  - step-pitfalls:: Assigning policies directly to users instead of groups.
  - step-traceability:: Linked to IAM creation logs.
  - step-example:: Create `FinanceTeam` group with billing view permissions.

- step-name:: Assign and Secure Credentials
  - step-description:: Generate passwords or access keys; store securely.
  - step-importance:: Protects against credential leakage.
  - step-result:: Securely stored long-term credentials.
  - step-pitfalls:: Storing keys in plaintext.
  - step-traceability:: Linked to secrets management system.
  - step-example:: Store access keys in AWS Secrets Manager.

- step-name:: Enable MFA
  - step-description:: Require MFA for all console logins.
  - step-importance:: Adds a layer of protection.
  - step-result:: MFA enforced for permanent identities.
  - step-pitfalls:: Not enforcing MFA for privileged accounts.
  - step-traceability:: Linked to IAM configuration logs.
  - step-example:: Enable MFA for all members of `Admin` group.

- step-name:: Monitor and Rotate
  - step-description:: Audit usage and rotate credentials regularly.
  - step-importance:: Reduces exposure window.
  - step-result:: Updated, secure credentials.
  - step-pitfalls:: Ignoring unused credentials.
  - step-traceability:: Linked to CloudTrail and IAM credential reports.
  - step-example:: Rotate access keys every 60 days.

### Reference

[AWS IAM – Access Management Overview](https://docs.aws.amazon.com/IAM/latest/UserGuide/introduction_access-management.html)  
[AWS Security Best Practices for IAM](https://aws.amazon.com/iam/resources/best-practices/)

### Glossary

[[Permanent Credentials]]: Long-lived credentials that remain valid until revoked or rotated.  
[[Root User]]: AWS account owner with unrestricted access.  
[[IAM User]]: Named AWS identity with long-term credentials.

### Concepts

[[AWS Permanent Identities and Long-Term Credentials]]  
[[IAM Users AWS]]  
[[IAM Groups AWS]]  
[[AWS MFA]]  
[[AWS Access Key Management]]
___



title:: AWS Permanent Access Control
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: AWS Permanent Access Control
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: AWS Permanent Access Control
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: AWS Permanent Access Control
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: AWS Permanent Access Control
category:: AWS Access Management
moc:: AWS Permanent Access Control

category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: AWS Permanent Access Control
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: AWS Permanent Access Control
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: AWS Permanent Access Control
