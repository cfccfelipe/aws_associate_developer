---
title: AWS IAM Identity Center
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
version: 0.2
last_review: 2025-09-08
tags:
  - "#topic"
  - "#iam"
  - "#identitycenter"
  - "#sso"
  - "#security"
audience:
  - Cloud Security Architect
  - DevOps Engineer
  - IT Administrator
moc: AWS Temporary Access Control
moc_reason: part_of
moc_strength: core
previous: "[[AWS Temporary Access Control]]"
next: "[[AWS Cognito]]"
next_reason: extends
created_date: 2025-09-07
created_time: 08:00
t_element:
  - "**Identity Source Integration** – Connect to external IdPs or use the built-in directory."
  - "**Single Sign-On (SSO)** – Unified login for AWS accounts and supported applications."
  - "**Permission Sets** – Predefined collections of IAM policies assigned to users/groups."
  - "**Attribute-Based Access Control (ABAC)** – Use user attributes to dynamically grant access."
  - "**Multi-Account Access Management** – Assign and manage permissions across AWS Organizations."
  - "**Application Integration** – SSO for AWS services and third-party SAML 2.0 apps."
  - "**Audit and Reporting** – Track access assignments and usage for compliance"
t_context: AWS IAM Identity Center is AWS’s recommended service for centrally managing workforce access to AWS accounts and applications. It provides single sign-on (SSO) capabilities, integrates with existing identity providers, and enables consistent access control across multi-account AWS environments and SAML 2.0-enabled applications. It is part of Temporary Access Control because it issues short-lived credentials when users sign in.
t_summary: AWS IAM Identity Center connects your existing workforce identity source (e.g., Okta, Google Workspace, Microsoft Entra ID, Active Directory) or uses its built-in directory to manage user and group access. It allows administrators to assign permissions to AWS accounts and applications based on roles or attributes, streamlining onboarding, auditing, and compliance. It works alongside IAM roles and policies to enforce least privilege while improving user experience with centralized authentication and temporary session credentials.
---

### Context

context:: [[AWS IAM Identity Center]] is AWS’s recommended service for centrally managing workforce access to AWS accounts and applications. It provides single sign-on (SSO) capabilities, integrates with existing identity providers, and enables consistent access control across multi-account AWS environments and SAML 2.0-enabled applications. It is part of **Temporary Access Control** because it issues short-lived credentials when users sign in.

### Summary

summary:: AWS IAM Identity Center connects your existing workforce identity source (e.g., Okta, Google Workspace, Microsoft Entra ID, Active Directory) or uses its built-in directory to manage user and group access. It allows administrators to assign permissions to AWS accounts and applications based on roles or attributes, streamlining onboarding, auditing, and compliance. It works alongside IAM roles and policies to enforce least privilege while improving user experience with centralized authentication and temporary session credentials.

### Elements 

- element:: **Identity Source Integration** – Connect to external IdPs or use the built-in directory.
- element:: **Single Sign-On (SSO)** – Unified login for AWS accounts and supported applications.
- element:: **Permission Sets** – Predefined collections of IAM policies assigned to users/groups.
- element:: **Attribute-Based Access Control (ABAC)** – Use user attributes to dynamically grant access.
- element:: **Multi-Account Access Management** – Assign and manage permissions across AWS Organizations.
- element:: **Application Integration** – SSO for AWS services and third-party SAML 2.0 apps.
- element:: **Audit and Reporting** – Track access assignments and usage for compliance



title:: AWS IAM Identity Center
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: AWS IAM Identity Center
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: AWS IAM Identity Center
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: AWS IAM Identity Center
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: AWS IAM Identity Center
category:: AWS Access Management
moc:: AWS Temporary Access Control

category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: AWS IAM Identity Center
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: AWS IAM Identity Center
category:: AWS Access Management
moc:: AWS Temporary Access Control
title:: AWS IAM Identity Center
