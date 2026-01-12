---
title: AWS Access Governance
type: concept
importance: high
complexity: high
priority: NaN
urgency: medium
status:
  - open
  - skip
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#aws"
  - "#governance"
  - "#security"
  - "#accesscontrol"
audience:
  - cloud_architect
  - security_engineer
  - compliance_officer
moc: AWS Cloud Security Principle
moc_reason: part_of
moc_strength: core
previous: "[[AWS Identity Management]]"
next: "[[AWS Compliance Automation]]"
next_reason: leads_to
created_date: 2025-09-05
created_time: 08:04
t_step-name:
  - Define governance model
  - Configure AWS Organizations and SCPs
  - Implement permission boundaries
  - Monitor and audit access
  - Automate remediation
t_step-description:
  - Establish roles, responsibilities, and policy hierarchy.
  - Set up organizational units and apply SCPs.
  - Apply boundaries to IAM roles and users.
  - Use Access Analyzer, Config, and CloudTrail for continuous review.
  - Trigger Lambda or SSM to fix violations automatically.
t_step-importance:
  - Provides structure for consistent enforcement.
  - Enforces baseline restrictions across accounts.
  - Prevents privilege escalation.
  - Detects and addresses policy drift.
  - Reduces time to compliance.
t_step-result:
  - Documented governance framework.
  - Controlled account capabilities.
  - Capped permissions regardless of attached policies.
  - Ongoing compliance assurance.
  - Immediate correction of misconfigurations.
t_step-pitfalls:
  - Overcomplicating policy layers.
  - Overly restrictive SCPs blocking legitimate operations.
  - Misaligned boundaries with operational needs.
  - Ignoring findings or alerts.
  - Unintended changes from automation.
t_step-traceability:
  - Governance model document ID.
  - SCP policy IDs.
  - Boundary policy ARNs.
  - Audit report IDs.
  - Automation runbook IDs.
t_step-example:
  - Defining security, compliance, and operations roles.
  - Blocking deletion of CloudTrail logs.
  - Limiting EC2 instance types that can be launched.
  - Alerting on new public S3 buckets.
  - Auto-removing public access from S3 buckets.
t_context: AWS Access Governance ensures that permissions, roles, and entitlements across AWS accounts are controlled, monitored, and aligned with organizational policies. It addresses the need for consistent enforcement of least privilege, compliance with regulations, and prevention of privilege creep.
t_summary: AWS Access Governance is the strategic framework for defining, enforcing, and auditing access policies across AWS environments. It integrates identity management, permission boundaries, guardrails, and continuous monitoring to ensure that access rights are appropriate, traceable, and compliant. It leverages AWS Organizations, IAM Access Analyzer, Service Control Policies (SCPs), and automated remediation to maintain security posture.
t_insight:
  - Centralized governance reduces risk in multi-account environments.
  - SCPs enforce organization-wide access boundaries.
  - Continuous review prevents privilege creep.
  - Automated remediation accelerates compliance enforcement.
  - Access governance is both a security and compliance function.
t_case_of_use:
  - Applying SCPs to restrict creation of internet-facing resources across all AWS accounts.
  - Using IAM Access Analyzer to detect and remediate public S3 buckets.
t_element:
  - AWS Organizations – Centralized account management and policy enforcement.
  - Service Control Policies – Organization-wide permission boundaries.
  - IAM Access Analyzer – Detects unintended resource sharing.
  - Permission Boundaries – Limits maximum permissions for IAM entities.
  - CloudTrail – Audits access changes and usage.
  - Config Rules – Validates compliance with access policies.
  - Automated Remediation – Lambda or SSM automation to fix violations.
t_best_practice:
  - Apply SCPs at the OU level for consistent enforcement.
  - Regularly review IAM policies for unused permissions.
  - Use permission boundaries for delegated administration.
  - Automate detection and remediation of violations.
t_choice: Determine the balance between restrictive SCPs and operational flexibility.
t_judgment: Decide which violations warrant automated remediation versus manual review.
t_pitfall:
  - Over-restricting SCPs causing operational delays.
  - Not updating governance policies as services evolve.
  - Failing to monitor cross-account access.
category: AWS Security
t_example: Denying all IAM role creation outside a designated security account via SCP.
---

### Context
context:: AWS Access Governance ensures that permissions, roles, and entitlements across AWS accounts are controlled, monitored, and aligned with organizational policies. It addresses the need for consistent enforcement of least privilege, compliance with regulations, and prevention of privilege creep.

### Summary
summary:: AWS Access Governance is the strategic framework for defining, enforcing, and auditing access policies across AWS environments. It integrates identity management, permission boundaries, guardrails, and continuous monitoring to ensure that access rights are appropriate, traceable, and compliant. It leverages AWS Organizations, IAM Access Analyzer, Service Control Policies (SCPs), and automated remediation to maintain security posture.

### Takeaways
insight:: Centralized governance reduces risk in multi-account environments.  
insight:: SCPs enforce organization-wide access boundaries.  
insight:: Continuous review prevents privilege creep.  
insight:: Automated remediation accelerates compliance enforcement.  
insight:: Access governance is both a security and compliance function.

### Cases of Use
case_of_use:: Applying SCPs to restrict creation of internet-facing resources across all AWS accounts.  
case_of_use:: Using IAM Access Analyzer to detect and remediate public S3 buckets.  

example:: Denying all IAM role creation outside a designated security account via SCP.

### Elements
element:: AWS Organizations – Centralized account management and policy enforcement.  
element:: Service Control Policies – Organization-wide permission boundaries.  
element:: IAM Access Analyzer – Detects unintended resource sharing.  
element:: Permission Boundaries – Limits maximum permissions for IAM entities.  
element:: CloudTrail – Audits access changes and usage.  
element:: Config Rules – Validates compliance with access policies.  
element:: Automated Remediation – Lambda or SSM automation to fix violations.

### Steps Workflow
- step-name:: Define governance model  
  - step-description:: Establish roles, responsibilities, and policy hierarchy.  
  - step-importance:: Provides structure for consistent enforcement.  
  - step-result:: Documented governance framework.  
  - step-pitfalls:: Overcomplicating policy layers.  
  - step-traceability:: Governance model document ID.  
  - step-example:: Defining security, compliance, and operations roles.

- step-name:: Configure AWS Organizations and SCPs  
  - step-description:: Set up organizational units and apply SCPs.  
  - step-importance:: Enforces baseline restrictions across accounts.  
  - step-result:: Controlled account capabilities.  
  - step-pitfalls:: Overly restrictive SCPs blocking legitimate operations.  
  - step-traceability:: SCP policy IDs.  
  - step-example:: Blocking deletion of CloudTrail logs.

- step-name:: Implement permission boundaries  
  - step-description:: Apply boundaries to IAM roles and users.  
  - step-importance:: Prevents privilege escalation.  
  - step-result:: Capped permissions regardless of attached policies.  
  - step-pitfalls:: Misaligned boundaries with operational needs.  
  - step-traceability:: Boundary policy ARNs.  
  - step-example:: Limiting EC2 instance types that can be launched.

- step-name:: Monitor and audit access  
  - step-description:: Use Access Analyzer, Config, and CloudTrail for continuous review.  
  - step-importance:: Detects and addresses policy drift.  
  - step-result:: Ongoing compliance assurance.  
  - step-pitfalls:: Ignoring findings or alerts.  
  - step-traceability:: Audit report IDs.  
  - step-example:: Alerting on new public S3 buckets.

- step-name:: Automate remediation  
  - step-description:: Trigger Lambda or SSM to fix violations automatically.  
  - step-importance:: Reduces time to compliance.  
  - step-result:: Immediate correction of misconfigurations.  
  - step-pitfalls:: Unintended changes from automation.  
  - step-traceability:: Automation runbook IDs.  
  - step-example:: Auto-removing public access from S3 buckets.

### Best Practices
best_practice:: Apply SCPs at the OU level for consistent enforcement.  
best_practice:: Regularly review IAM policies for unused permissions.  
best_practice:: Use permission boundaries for delegated administration.  
best_practice:: Automate detection and remediation of violations.

### Decision-Making
choice:: Determine the balance between restrictive SCPs and operational flexibility.  
judgment:: Decide which violations warrant automated remediation versus manual review.

### Pitfalls
pitfall:: Over-restricting SCPs causing operational delays.  
pitfall:: Not updating governance policies as services evolve.  
pitfall:: Failing to monitor cross-account access.

### Reference
[[AWS Organizations Documentation]] - [[AWS Access Analyzer Guide]]

### Glossary
[[SCP]]: Service Control Policy, an AWS Organizations feature to set permission boundaries.  
[[Permission Boundary]]: IAM policy that defines the maximum permissions an entity can have.  
[[Privilege Creep]]: Gradual accumulation of access rights beyond what is necessary.

### Sparks
[[Cross-Account Access Control]]  
[[Automated Compliance Enforcement]]  
[[Policy Drift Detection]]  
[[Delegated Administration]]



title:: AWS Access Governance
moc:: AWS Cloud Security Principle
title:: AWS Access Governance
moc:: AWS Cloud Security Principle
title:: AWS Access Governance
moc:: AWS Cloud Security Principle
title:: AWS Access Governance
moc:: AWS Cloud Security Principle
title:: AWS Access Governance
moc:: AWS Cloud Security Principle

moc:: AWS Cloud Security Principle
title:: AWS Access Governance
moc:: AWS Cloud Security Principle
title:: AWS Access Governance
moc:: AWS Cloud Security Principle
title:: AWS Access Governance
