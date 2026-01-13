---
title: AWS Governance and Multi-Account
type: concept
importance: high
complexity: high
priority: NaN
urgency: high
category: AWS Architecture
status:
  - open
  - done
phase: draft
version: 0.3
last_review: 2025-09-08
tags:
  - "#topic"
  - "#governance"
  - "#multiaccount"
  - "#aws"
  - "#organizations"
  - "#controltower"
audience:
  - Cloud Security Architect
  - Governance Lead
  - Compliance Officer
moc: AWS Security, Identity and Governance
moc_reason: part_of
moc_strength: core
previous: "[[IAM Best Practices AWS]]"
next: "[[topic/Software/Cloud Engineering/Cloud Providers/AWS Architecture/AWS Security, Identity and Governance/AWS Governance and Multi-Account/AWS Governance and Multi-Account]]"
next_reason: extends
created_date: 2025-09-07
created_time: 09:07
t_element:
  - "**AWS Organizations** – Core service for account grouping, policy enforcement, and consolidated billing."
  - "**Organizational Units (OUs)** – Logical groupings for applying governance policies."
  - "**Service Control Policies (SCPs)** – Preventive guardrails restricting actions across accounts."
  - "**AWS Control Tower** – Automated landing zone deployment and governance orchestration."
  - "**Account Factory** – Self-service account provisioning with pre-approved configurations."
  - "**Delegated Administrators** – Accounts authorized to manage specific AWS services."
  - "**Centralized Logging** – Aggregated CloudTrail and Config logs for auditing."
  - "**Security Services Integration** – Security Hub, GuardDuty, IAM Access Analyzer at org level."
  - "**Cost Governance** – Budgets, cost allocation tags, and consolidated billing."
  - "**Compliance Frameworks** – Mapping guardrails to standards like ISO 27001, SOC 2, PCI DSS."
t_case_of_use:
  - "**Enterprise Landing Zone** – Deploy a compliant multi-account environment for a new business unit."
  - "**Regulatory Compliance** – Enforce mandatory controls to meet industry regulations."
  - "**Environment Isolation** – Separate production, staging, and development workloads."
  - "**Cost Segmentation** – Track and control costs by account or OU."
t_choice:
  - Determine OU structure based on business units, environments, or compliance domains.
  - Select mandatory and elective guardrails aligned with risk appetite.
t_judgment: Decide the balance between central governance and delegated account autonomy.
t_insight:
  - Multi-account governance improves security isolation and operational clarity.
  - SCPs and OUs are foundational for consistent policy enforcement.
  - Automation via Control Tower accelerates compliant account provisioning.
t_best_practice:
  - Plan OU and account structure before deployment.
  - Enable all mandatory guardrails and review elective ones regularly.
  - Centralize logging and monitoring for all accounts.
  - Use delegated administrators to distribute operational load.
t_pitfall:
  - Poor OU design leading to complex policy management.
  - Overly restrictive SCPs blocking legitimate operations.
  - Not integrating governance with identity and access management strategy.
t_results:
  - Secure, compliant, and scalable AWS environment.
  - Faster onboarding of new accounts and workloads.
  - Continuous compliance monitoring and enforcement.
t_challenge:
  - Adapting governance to evolving business and regulatory requirements.
  - Managing exceptions without eroding guardrails.
  - Scaling governance processes as the organization grows.
t_step-name:
  - Define Governance Objectives
  - Design OU Structure
  - Apply SCPs
  - Deploy Control Tower
  - Centralize Logging and Monitoring
  - Review and Iterate
t_step-description:
  - Identify security, compliance, and operational goals.
  - Group accounts logically for policy application.
  - Attach preventive guardrails to OUs/accounts.
  - Automate landing zone setup and account provisioning.
  - Aggregate logs in a dedicated account.
  - Periodically assess governance effectiveness.
t_step-importance:
  - Guides OU and policy design.
  - Simplifies governance.
  - Enforces governance policies.
  - Ensures consistent, compliant environments.
  - Improves auditability.
  - Adapts governance to changes.
t_step-result:
  - Governance requirements documented.
  - Clear account hierarchy.
  - Restricted actions across accounts.
  - Operational multi-account environment.
  - Single source of truth for security events.
  - Updated policies and structures.
t_step-pitfalls:
  - Vague objectives leading to misaligned controls.
  - Arbitrary grouping causing policy sprawl.
  - Blocking required services.
  - Not customizing guardrails for business needs.
  - Not securing the log archive account.
  - Ignoring feedback from account owners.
t_step-traceability:
  - Linked to corporate security policy.
  - Linked to AWS Organizations config.
  - Linked to governance policy repository.
  - Linked to deployment plan.
  - Linked to audit requirements.
  - Linked to governance review cycle.
t_step-example:
  - Require encryption for all data at rest.
  - Separate OUs for Prod, Dev, Sandbox.
  - Deny disabling CloudTrail.
  - Enable all mandatory guardrails.
  - Use AWS CloudTrail Organization Trail.
  - Quarterly governance review.
t_context: AWS Governance & Multi-Account defines the strategic and operational framework for managing multiple AWS accounts under a unified governance model. It ensures security, compliance, cost control, and operational efficiency by leveraging AWS Organizations, AWS Control Tower, Service Control Policies (SCPs), and centralized monitoring. This approach is essential for enterprises scaling workloads, isolating environments, and enforcing consistent guardrails across accounts.
t_summary: AWS recommends a multi-account strategy to isolate workloads, manage security boundaries, and simplify billing. Governance in this context involves designing an account hierarchy (via Organizational Units), applying preventive controls (SCPs, permission boundaries), detective controls (AWS Config, CloudTrail, Access Analyzer), and provisioning automation (Control Tower, Account Factory). The goal is to balance centralized control with delegated autonomy, ensuring that each account operates within approved security and compliance parameters.
t_example: A global enterprise uses AWS Control Tower to provision accounts for each department, applies SCPs to enforce encryption, and centralizes logging in a dedicated audit account.
---

### Context

context:: [[AWS Governance & Multi-Account]] defines the strategic and operational framework for managing multiple AWS accounts under a unified governance model. It ensures security, compliance, cost control, and operational efficiency by leveraging AWS Organizations, AWS Control Tower, Service Control Policies (SCPs), and centralized monitoring. This approach is essential for enterprises scaling workloads, isolating environments, and enforcing consistent guardrails across accounts.

### Summary

summary:: AWS recommends a **multi-account strategy** to isolate workloads, manage security boundaries, and simplify billing. Governance in this context involves designing an **account hierarchy** (via Organizational Units), applying **preventive controls** (SCPs, permission boundaries), **detective controls** (AWS Config, CloudTrail, Access Analyzer), and **provisioning automation** (Control Tower, Account Factory). The goal is to balance **centralized control** with **delegated autonomy**, ensuring that each account operates within approved security and compliance parameters.

### Elements 

- element:: **AWS Organizations** – Core service for account grouping, policy enforcement, and consolidated billing.
- element:: **Organizational Units (OUs)** – Logical groupings for applying governance policies.
- element:: **Service Control Policies (SCPs)** – Preventive guardrails restricting actions across accounts.
- element:: **AWS Control Tower** – Automated landing zone deployment and governance orchestration.
- element:: **Account Factory** – Self-service account provisioning with pre-approved configurations.
- element:: **Delegated Administrators** – Accounts authorized to manage specific AWS services.
- element:: **Centralized Logging** – Aggregated CloudTrail and Config logs for auditing.
- element:: **Security Services Integration** – Security Hub, GuardDuty, IAM Access Analyzer at org level.
- element:: **Cost Governance** – Budgets, cost allocation tags, and consolidated billing.
- element:: **Compliance Frameworks** – Mapping guardrails to standards like ISO 27001, SOC 2, PCI DSS.

### Cases of Use

- case_of_use:: **Enterprise Landing Zone** – Deploy a compliant multi-account environment for a new business unit.
- case_of_use:: **Regulatory Compliance** – Enforce mandatory controls to meet industry regulations.
- case_of_use:: **Environment Isolation** – Separate production, staging, and development workloads.
- case_of_use:: **Cost Segmentation** – Track and control costs by account or OU.

example:: A global enterprise uses AWS Control Tower to provision accounts for each department, applies SCPs to enforce encryption, and centralizes logging in a dedicated audit account.

### Decision-Making

- choice:: Determine OU structure based on business units, environments, or compliance domains.
- choice:: Select mandatory and elective guardrails aligned with risk appetite.
- judgment:: Decide the balance between central governance and delegated account autonomy.

### Takeaways

- insight:: Multi-account governance improves security isolation and operational clarity.
- insight:: SCPs and OUs are foundational for consistent policy enforcement.
- insight:: Automation via Control Tower accelerates compliant account provisioning.

### Best Practices

- best_practice:: Plan OU and account structure before deployment.
- best_practice:: Enable all mandatory guardrails and review elective ones regularly.
- best_practice:: Centralize logging and monitoring for all accounts.
- best_practice:: Use delegated administrators to distribute operational load.

### Pitfalls

- pitfall:: Poor OU design leading to complex policy management.
- pitfall:: Overly restrictive SCPs blocking legitimate operations.
- pitfall:: Not integrating governance with identity and access management strategy.

### Expected Results

- results:: Secure, compliant, and scalable AWS environment.
- results:: Faster onboarding of new accounts and workloads.
- results:: Continuous compliance monitoring and enforcement.

### Challenges

- challenge:: Adapting governance to evolving business and regulatory requirements.
- challenge:: Managing exceptions without eroding guardrails.
- challenge:: Scaling governance processes as the organization grows.

### Steps Workflow

- step-name:: Define Governance Objectives
  - step-description:: Identify security, compliance, and operational goals.
  - step-importance:: Guides OU and policy design.
  - step-result:: Governance requirements documented.
  - step-pitfalls:: Vague objectives leading to misaligned controls.
  - step-traceability:: Linked to corporate security policy.
  - step-example:: Require encryption for all data at rest.

- step-name:: Design OU Structure
  - step-description:: Group accounts logically for policy application.
  - step-importance:: Simplifies governance.
  - step-result:: Clear account hierarchy.
  - step-pitfalls:: Arbitrary grouping causing policy sprawl.
  - step-traceability:: Linked to AWS Organizations config.
  - step-example:: Separate OUs for Prod, Dev, Sandbox.

- step-name:: Apply SCPs
  - step-description:: Attach preventive guardrails to OUs/accounts.
  - step-importance:: Enforces governance policies.
  - step-result:: Restricted actions across accounts.
  - step-pitfalls:: Blocking required services.
  - step-traceability:: Linked to governance policy repository.
  - step-example:: Deny disabling CloudTrail.

- step-name:: Deploy Control Tower
  - step-description:: Automate landing zone setup and account provisioning.
  - step-importance:: Ensures consistent, compliant environments.
  - step-result:: Operational multi-account environment.
  - step-pitfalls:: Not customizing guardrails for business needs.
  - step-traceability:: Linked to deployment plan.
  - step-example:: Enable all mandatory guardrails.

- step-name:: Centralize Logging and Monitoring
  - step-description:: Aggregate logs in a dedicated account.
  - step-importance:: Improves auditability.
  - step-result:: Single source of truth for security events.
  - step-pitfalls:: Not securing the log archive account.
  - step-traceability:: Linked to audit requirements.
  - step-example:: Use AWS CloudTrail Organization Trail.

- step-name:: Review and Iterate
  - step-description:: Periodically assess governance effectiveness.
  - step-importance:: Adapts governance to changes.
  - step-result:: Updated policies and structures.
  - step-pitfalls:: Ignoring feedback from account owners.
  - step-traceability:: Linked to governance review cycle.
  - step-example:: Quarterly governance review.

### Reference

[AWS Documentation – Plan your AWS account governance structure](https://docs.aws.amazon.com/accounts/latest/reference/plan-acct-structure.html)  
[AWS Well-Architected – Manage and govern with a multi-account point of view](https://docs.aws.amazon.com/wellarchitected/latest/management-and-governance-guide/manage-and-govern-with-a-multi-account-point-of-view.html)

### Glossary

[[OU]]: Organizational Unit, logical grouping of AWS accounts for policy application.  
[[SCP]]: Service Control Policy, organization-wide permission guardrail.  
[[Landing Zone]]: Preconfigured multi-account AWS environment with governance controls.

### Concepts

[[AWS Organizations Access Governance]]  
[[AWS Control Tower]]  
[[Service Control Policies AWS]]  
[[AWS Config Organization Aggregator]]  
[[AWS IAM Identity Center]]
___
title:: AWS Governance and Multi-Account
category:: AWS Security, Identity & Governance
moc:: AWS Governance & Multi-Account
title:: AWS Governance and Multi-Account
category:: AWS Security, Identity & Governance
moc:: AWS Governance & Multi-Account
title:: AWS Governance and Multi-Account
category:: AWS Security, Identity & Governance
moc:: AWS Governance & Multi-Account
title:: AWS Governance and Multi-Account
category:: AWS Security, Identity & Governance
moc:: AWS Governance & Multi-Account
category:: AWS Security, Identity & Governance
moc:: AWS Governance & Multi-Account
title:: AWS Governance and Multi-Account
category:: AWS Security, Identity & Governance
moc:: AWS Governance & Multi-Account
title:: AWS Governance and Multi-Account
category:: AWS Security, Identity & Governance
moc:: AWS Governance & Multi-Account
title:: AWS Governance and Multi-Account
