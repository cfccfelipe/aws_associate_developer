---
title: IAM AWS
type: concept
importance: high
complexity: medium
priority: NaN
urgency: high
category: AWS Identity and Access
status:
  - done
  - open
phase: active
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#iam"
  - "#security"
  - "#accesscontrol"
audience:
  - Cloud Security Architect
  - DevOps Engineer
  - Compliance Officer
moc: AWS Permanent Access Control
moc_reason: part_of
moc_strength: core
previous: "[[AWS Permanent Access Control]]"
next: "[[IAM Users AWS]]"
next_reason: extends
created_date: 2025-09-07
created_time: 07:25
t_element:
  - "**Users** – Individual identities with long-term credentials."
  - "**Groups** – Collections of users sharing permissions."
  - "**Roles** – Identities assumed by trusted entities for temporary access."
  - "**Policies** – JSON documents defining allowed or denied actions."
  - "**MFA** – Multi-factor authentication for enhanced security."
  - "**Access Analyzer** – Detects resources shared outside the account."
  - "**STS Temporary Credentials** – Short-lived keys for secure access."
t_case_of_use:
  - "**Developer Access Control** – Assign least privilege policies to developers."
  - "**Service Role Assignment** – Grant EC2 instances permissions to access S3."
  - "**Cross-Account Access** – Allow an audit account to assume roles in other accounts."
t_choice:
  - Use roles instead of long-term access keys for applications.
  - Enforce MFA for all privileged accounts.
t_judgment: Apply least privilege by granting only necessary actions and resources.
t_insight:
  - IAM is the backbone of AWS security and governance.
  - Roles and temporary credentials reduce credential exposure risk.
  - Regular audits prevent privilege creep.
t_best_practice:
  - Enable MFA for all IAM users with console access.
  - Use managed policies as templates, then refine to custom policies.
  - Rotate access keys every 90 days or less.
t_pitfall:
  - Over-permissive policies like `AdministratorAccess` for non-admins.
  - Hardcoding credentials in code or configuration files.
  - Not reviewing unused IAM entities.
t_results:
  - Secure, auditable access control.
  - Reduced risk of unauthorized access.
  - Compliance with internal and external security standards.
t_challenge:
  - Managing permissions at scale across multiple accounts.
  - Balancing security with developer productivity.
  - Keeping policies updated with evolving workloads.
t_step-name:
  - Define Access Requirements
  - Create IAM Entities
  - Attach Policies
  - Enable MFA and Monitoring
  - Review and Refine
t_step-description:
  - Identify who needs access to which resources and actions.
  - Create users, groups, or roles as needed.
  - Assign permissions via managed or custom policies.
  - Require MFA for sensitive operations and monitor IAM activity.
  - Periodically audit IAM policies and usage.
t_step-importance:
  - Ensures permissions align with business needs.
  - Establishes identities for access control.
  - Controls allowed actions.
  - Enhances security posture.
  - Maintains least privilege and compliance.
t_step-result:
  - Access requirement matrix.
  - IAM entities ready for policy attachment.
  - Scoped permissions applied.
  - Reduced risk of credential compromise.
  - Updated, secure IAM configuration.
t_step-pitfalls:
  - Missing critical permissions or granting excessive ones.
  - Using root account for daily operations.
  - Attaching overly broad policies.
  - Not enforcing MFA for all privileged users.
  - Ignoring unused roles or stale permissions.
t_step-traceability:
  - Linked to governance documentation.
  - Linked to IAM creation logs.
  - Linked to policy repository.
  - Linked to CloudTrail logs.
  - Linked to Access Analyzer reports.
t_step-example:
  - Developer needs read-only access to S3 bucket.
  - Create `DevTeam` group with S3 read-only policy.
  - Attach `AmazonS3ReadOnlyAccess` to `DevTeam`.
  - Enable MFA for all IAM users in `Admin` group.
  - Remove unused IAM roles quarterly.
t_context: AWS Identity and Access Management (IAM) is the foundational AWS service for defining who can access AWS resources and what actions they can perform. It is critical for enforcing least privilege, enabling secure cross-account access, and integrating with governance frameworks in multi-account environments.
t_summary: IAM AWS provides authentication and authorization controls for AWS resources. It supports users, groups, roles, and policies, enabling fine-grained permissions. It integrates with AWS Organizations, IAM Identity Center, and STS for centralized governance, temporary credentials, and federated access.
t_example: An EC2 instance assumes a role with `s3:PutObject` permission to upload logs to a central S3 bucket without storing credentials.
---

### Context

context:: AWS Identity and Access Management (IAM) is the foundational AWS service for defining **who** can access AWS resources and **what** actions they can perform. It is critical for enforcing least privilege, enabling secure cross-account access, and integrating with governance frameworks in multi-account environments.

### Summary

summary:: IAM AWS provides authentication and authorization controls for AWS resources. It supports users, groups, roles, and policies, enabling fine-grained permissions. It integrates with AWS Organizations, IAM Identity Center, and STS for centralized governance, temporary credentials, and federated access.

### Elements 

- element:: **Users** – Individual identities with long-term credentials.
- element:: **Groups** – Collections of users sharing permissions.
- element:: **Roles** – Identities assumed by trusted entities for temporary access.
- element:: **Policies** – JSON documents defining allowed or denied actions.
- element:: **MFA** – Multi-factor authentication for enhanced security.
- element:: **Access Analyzer** – Detects resources shared outside the account.
- element:: **STS Temporary Credentials** – Short-lived keys for secure access.

### Cases of Use

- case_of_use:: **Developer Access Control** – Assign least privilege policies to developers.
- case_of_use:: **Service Role Assignment** – Grant EC2 instances permissions to access S3.
- case_of_use:: **Cross-Account Access** – Allow an audit account to assume roles in other accounts.

example:: An EC2 instance assumes a role with `s3:PutObject` permission to upload logs to a central S3 bucket without storing credentials.

### Decision-Making

- choice:: Use roles instead of long-term access keys for applications.
- choice:: Enforce MFA for all privileged accounts.
- judgment:: Apply least privilege by granting only necessary actions and resources.

### Takeaways

- insight:: IAM is the backbone of AWS security and governance.
- insight:: Roles and temporary credentials reduce credential exposure risk.
- insight:: Regular audits prevent privilege creep.

### Best Practices

- best_practice:: Enable MFA for all IAM users with console access.
- best_practice:: Use managed policies as templates, then refine to custom policies.
- best_practice:: Rotate access keys every 90 days or less.

### Pitfalls

- pitfall:: Over-permissive policies like `AdministratorAccess` for non-admins.
- pitfall:: Hardcoding credentials in code or configuration files.
- pitfall:: Not reviewing unused IAM entities.

### Expected Results

- results:: Secure, auditable access control.
- results:: Reduced risk of unauthorized access.
- results:: Compliance with internal and external security standards.

### Challenges

- challenge:: Managing permissions at scale across multiple accounts.
- challenge:: Balancing security with developer productivity.
- challenge:: Keeping policies updated with evolving workloads.

### Steps Workflow

- step-name:: Define Access Requirements
  - step-description:: Identify who needs access to which resources and actions.
  - step-importance:: Ensures permissions align with business needs.
  - step-result:: Access requirement matrix.
  - step-pitfalls:: Missing critical permissions or granting excessive ones.
  - step-traceability:: Linked to governance documentation.
  - step-example:: Developer needs read-only access to S3 bucket.

- step-name:: Create IAM Entities
  - step-description:: Create users, groups, or roles as needed.
  - step-importance:: Establishes identities for access control.
  - step-result:: IAM entities ready for policy attachment.
  - step-pitfalls:: Using root account for daily operations.
  - step-traceability:: Linked to IAM creation logs.
  - step-example:: Create `DevTeam` group with S3 read-only policy.

- step-name:: Attach Policies
  - step-description:: Assign permissions via managed or custom policies.
  - step-importance:: Controls allowed actions.
  - step-result:: Scoped permissions applied.
  - step-pitfalls:: Attaching overly broad policies.
  - step-traceability:: Linked to policy repository.
  - step-example:: Attach `AmazonS3ReadOnlyAccess` to `DevTeam`.

- step-name:: Enable MFA and Monitoring
  - step-description:: Require MFA for sensitive operations and monitor IAM activity.
  - step-importance:: Enhances security posture.
  - step-result:: Reduced risk of credential compromise.
  - step-pitfalls:: Not enforcing MFA for all privileged users.
  - step-traceability:: Linked to CloudTrail logs.
  - step-example:: Enable MFA for all IAM users in `Admin` group.

- step-name:: Review and Refine
  - step-description:: Periodically audit IAM policies and usage.
  - step-importance:: Maintains least privilege and compliance.
  - step-result:: Updated, secure IAM configuration.
  - step-pitfalls:: Ignoring unused roles or stale permissions.
  - step-traceability:: Linked to Access Analyzer reports.
  - step-example:: Remove unused IAM roles quarterly.

### Reference

[[AWS]] - [[IAM Documentation]]  
[[AWS]] - [[Security Best Practices for IAM]]

### Glossary

[[IAM]]: AWS service for managing identities and permissions.  
[[Policy]]: JSON document defining permissions.  
[[Role]]: IAM identity assumed by trusted entities.

### Concepts

[[IAM Roles AWS]]  
[[IAM Policies AWS]]  
[[IAM Access Analyzer AWS]]  
[[MFA in AWS]]  
[[AWS IAM Identity Center]]  
[[AWS Cognito]]  
[[STS Temporary Credentials]]  
[[Cross-Account Roles AWS]]
___



title:: IAM AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control

category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM AWS
