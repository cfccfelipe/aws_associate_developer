---
title: KMS Key Policies
type: concept
importance: high
complexity: medium
priority: NaN
urgency: high
category: Encryption and Key Managment
status:
  - open
  - mark
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#kms"
  - "#keypolicy"
  - "#security"
  - "#encryption"
audience:
  - Cloud Security Architect
  - Compliance Officer
  - DevSecOps Engineer
moc: Key Management Services
moc_reason: explains
moc_strength: core
previous: "[[Encryption and Key Management]]"
next: "[[AWS KMS]]"
next_reason: extends
created_date: 2025-09-06
created_time: 20:27
t_element:
  - "**Policy Document** – JSON structure defining statements, actions, resources, and conditions."
  - "**Principals** – IAM users, roles, or AWS services allowed to use or manage the key."
  - "**Actions** – KMS API operations permitted (e.g., `kms:Encrypt`, `kms:Decrypt`, `kms:CreateGrant`)."
  - "**Conditions** – Contextual restrictions (e.g., source VPC, encryption context)."
  - "**Default Policy** – Automatically created when a CMK is provisioned."
  - "**Integration** – Works with IAM policies and grants for layered control."
t_case_of_use:
  - "**Restrict Key Usage** – Limit decryption to specific IAM roles in production."
  - "**Enable Cross-Account Access** – Allow another AWS account to use the key for encryption."
  - "**Compliance Enforcement** – Enforce encryption context for regulated data."
t_choice:
  - Decide whether to use the default policy or a custom, restrictive policy.
  - Determine if cross-account principals should be included.
t_judgment: Define conditions to enforce contextual access control.
t_insight:
  - Key policies are the ultimate authority for KMS key access.
  - Combining key policies with IAM policies enables fine-grained control.
  - Conditions can enforce strong contextual restrictions.
t_best_practice:
  - Follow least privilege—grant only necessary actions to specific principals.
  - Use conditions to bind key usage to specific contexts.
  - Regularly review and update key policies for compliance.
t_pitfall:
  - Overly permissive policies can expose sensitive data.
  - Removing all principals from a key policy can lock out access.
  - Misconfigured cross-account access can lead to unintended sharing.
t_results:
  - Controlled, auditable access to encryption keys.
  - Compliance with regulatory requirements.
  - Reduced risk of unauthorized decryption.
t_challenge:
  - Balancing operational flexibility with strict security.
  - Coordinating policy changes across multiple accounts.
  - Ensuring policy syntax and conditions are correct.
t_step-name:
  - Identify Access Requirements
  - Draft Key Policy
  - Attach Policy to CMK
  - Test Access
t_step-description:
  - Determine who needs to use or manage the key and for what actions.
  - Write JSON statements defining principals, actions, and conditions.
  - Apply the policy to the customer-managed key in KMS.
  - Verify that allowed principals can perform actions and others
t_step-importance:
  - Ensures policy aligns with operational needs.
  - Establishes the access control baseline.
  - Activates the defined access controls.
t_step-result:
  - Access requirement matrix.
  - Draft policy document.
  - Policy enforced by KMS.
t_step-pitfalls:
  - Missing a required principal or action.
  - Syntax errors or overly broad statements.
  - Attaching to wrong key.
t_step-traceability:
  - Linked to access control documentation.
  - Linked to policy repository.
  - Linked to KMS key ID.
t_step-example:
  - Only `AppServerRole` can decrypt.
  - Statement allowing `kms:Encrypt` for `DataPipelineRole`.
  - Apply via AWS Console or CLI.
t_context: KMS Key Policies define the primary access control mechanism for AWS KMS customer-managed keys (CMKs). They specify who can use and manage a key, and under what conditions, forming the root of trust for encryption operations and compliance enforcement.
t_summary: A KMS Key Policy is a resource-based policy attached directly to a KMS key. It determines which IAM principals can perform cryptographic operations (encrypt, decrypt, re-encrypt, generate data keys) and administrative actions (enable, disable, rotate keys). Key policies work in conjunction with IAM policies and grants, but they are the authoritative control for key access.
t_example: A key policy allows only the `DataEncryptionRole` in account 111122223333 to perform `kms:Decrypt` when the encryption context includes `{"Project":"X"}`.
---

### Context

context:: [[KMS Key Policies]] define the primary access control mechanism for AWS KMS customer-managed keys (CMKs). They specify who can use and manage a key, and under what conditions, forming the root of trust for encryption operations and compliance enforcement.

### Summary

summary:: A [[KMS Key Policy]] is a resource-based policy attached directly to a KMS key. It determines which IAM principals can perform cryptographic operations (encrypt, decrypt, re-encrypt, generate data keys) and administrative actions (enable, disable, rotate keys). Key policies work in conjunction with IAM policies and grants, but they are the authoritative control for key access.

### Elements

- element:: **Policy Document** – JSON structure defining statements, actions, resources, and conditions.
- element:: **Principals** – IAM users, roles, or AWS services allowed to use or manage the key.
- element:: **Actions** – KMS API operations permitted (e.g., `kms:Encrypt`, `kms:Decrypt`, `kms:CreateGrant`).
- element:: **Conditions** – Contextual restrictions (e.g., source VPC, encryption context).
- element:: **Default Policy** – Automatically created when a CMK is provisioned.
- element:: **Integration** – Works with IAM policies and grants for layered control.

### Cases of Use

- case_of_use:: **Restrict Key Usage** – Limit decryption to specific IAM roles in production.
- case_of_use:: **Enable Cross-Account Access** – Allow another AWS account to use the key for encryption.
- case_of_use:: **Compliance Enforcement** – Enforce encryption context for regulated data.

example:: A key policy allows only the `DataEncryptionRole` in account 111122223333 to perform `kms:Decrypt` when the encryption context includes `{"Project":"X"}`.

### Decision-Making

- choice:: Decide whether to use the default policy or a custom, restrictive policy.
- choice:: Determine if cross-account principals should be included.
- judgment:: Define conditions to enforce contextual access control.

### Takeaways

- insight:: Key policies are the ultimate authority for KMS key access.
- insight:: Combining key policies with IAM policies enables fine-grained control.
- insight:: Conditions can enforce strong contextual restrictions.

### Best Practices

- best_practice:: Follow least privilege—grant only necessary actions to specific principals.
- best_practice:: Use conditions to bind key usage to specific contexts.
- best_practice:: Regularly review and update key policies for compliance.

### Pitfalls

- pitfall:: Overly permissive policies can expose sensitive data.
- pitfall:: Removing all principals from a key policy can lock out access.
- pitfall:: Misconfigured cross-account access can lead to unintended sharing.

### Expected Results

- results:: Controlled, auditable access to encryption keys.
- results:: Compliance with regulatory requirements.
- results:: Reduced risk of unauthorized decryption.

### Challenges

- challenge:: Balancing operational flexibility with strict security.
- challenge:: Coordinating policy changes across multiple accounts.
- challenge:: Ensuring policy syntax and conditions are correct.

### Steps Workflow

- step-name:: Identify Access Requirements
  - step-description:: Determine who needs to use or manage the key and for what actions.
  - step-importance:: Ensures policy aligns with operational needs.
  - step-result:: Access requirement matrix.
  - step-pitfalls:: Missing a required principal or action.
  - step-traceability:: Linked to access control documentation.
  - step-example:: Only `AppServerRole` can decrypt.

- step-name:: Draft Key Policy
  - step-description:: Write JSON statements defining principals, actions, and conditions.
  - step-importance:: Establishes the access control baseline.
  - step-result:: Draft policy document.
  - step-pitfalls:: Syntax errors or overly broad statements.
  - step-traceability:: Linked to policy repository.
  - step-example:: Statement allowing `kms:Encrypt` for `DataPipelineRole`.

- step-name:: Attach Policy to CMK
  - step-description:: Apply the policy to the customer-managed key in KMS.
  - step-importance:: Activates the defined access controls.
  - step-result:: Policy enforced by KMS.
  - step-pitfalls:: Attaching to wrong key.
  - step-traceability:: Linked to KMS key ID.
  - step-example:: Apply via AWS Console or CLI.

- step-name:: Test Access
  - step-description:: Verify that allowed principals can perform actions and others