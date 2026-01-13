---
title: "[[Account Factory AWS]]"
category: "[[AWS Security, Identity and Governance]]"
moc: "[[AWS Governance and Multi-Account]]"
moc_stage: "Build"
moc_verb: "scaffold"
tags: ["#topic", "#accountfactory", "#controltower", "#governance", "#multiaccount"]
audience: ["Cloud Security Architect", "Governance Lead", "Platform Engineer"]
previous: "[[AWS Control Tower]]"
next: "[[Delegated Administrator AWS]]"
importance: "5"
urgency: "5"
complexity: "3"
priority: 3.8
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-09-08"
created_date: "2025-09-07"
created_time: "09:33"
---
#### The Hook (Self-awareness)

summary:: Account Factory provides a self-service mechanism for provisioning AWS accounts that comply with organizational governance policies. It uses AWS Service Catalog to present account templates, enforces OU placement, applies SCPs, and deploys baseline resources such as logging, security services, and network configurations. It supports both new account creation and enrollment of existing accounts into Control Tower governance.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A DevOps team needs to provision compliant accounts for new teams or projects in minutes, ensure all accounts have consistent security and operational baselines, and recycle accounts by updating parameters and redeploying baselines.

context:: The main challenge is balancing flexibility for teams with strict governance requirements, keeping templates aligned with evolving best practices, and managing lifecycle changes for accounts at scale. Key decisions involve which parameters are customizable by requesters versus fixed by governance, and determining baseline services and configurations applied to all accounts. The central judgment is selecting integration points with CI/CD or IaC tools for automation.

Workflow Steps:

  - step-description:: Create Service Catalog products with baseline configurations.
  - step-traceability:: Linked to governance repository.
  - step-result:: Approved, reusable templates.

  - step-description:: Map templates to specific OUs and SCPs.
  - step-traceability:: Linked to AWS Organizations config.
  - step-result:: Accounts provisioned in correct governance scope.

  - step-description:: Launch account from template via Service Catalog or API.
  - step-traceability:: Linked to provisioning logs.
  - step-result:: Operational account with baseline applied.

  - step-description:: Bring unmanaged accounts into Control Tower governance.
  - step-traceability:: Linked to enrollment checklist.
  - step-result:: Existing account aligned to baseline.

  - step-description:: Revise templates as governance evolves.
  - step-traceability:: Linked to change management.
  - step-result:: Current, compliant templates.

---
#### The Resolution (Strategic Retention)

insight:: 1. Account Factory enforces governance at the point of account creation.
insight:: 2. Integration with AWS Organizations ensures consistent OU and SCP application.
insight:: 3. Automation reduces manual setup errors and accelerates delivery.

lessons:: 1. The key to effective account provisioning is to standardize and automate as much as possible.
lessons:: 2. A well-defined account baseline is crucial for maintaining a consistent security and operational posture.
lessons:: 3. Governance is not a barrier to agility; it is an enabler of safe and scalable innovation.

results:: 1. Faster, consistent account provisioning.
results:: 2. Reduced operational overhead for account setup.
results:: 3. Improved compliance and security posture.

thought:: 1. How can we streamline the approval process for new account requests?
thought:: 2. What is the most effective way to manage and version our account templates?
thought:: 3. How can we leverage Account Factory to support our disaster recovery strategy?

---
#### The Toolkit (Knowledge Application)

element:: [[Account Provisioning Templates]] – Predefined configurations for new accounts, including OU placement and baseline services.
element:: [[Integration with AWS Organizations]] – Automatically adds accounts to the correct OU and applies relevant SCPs.
element:: [[Baseline Deployment]] – Configures logging, security services (GuardDuty, Config, CloudTrail), and network setup.
element:: [[Enrollment of Existing Accounts]] – Brings unmanaged accounts under Control Tower governance.
element:: [[Parameterization]] – Allows customization of account name, email, and SSO user during provisioning.
element:: [[Lifecycle Management]] – Supports updating, unenrolling, closing, or repurposing accounts.
element:: [[Automation Hooks]] – Integrates with pipelines (e.g., Terraform AFT) for advanced customization.
element:: [[Security Integration]] – Ensures accounts are provisioned with MFA, IAM roles, and guardrails enabled.

best_practice:: 1. Maintain version-controlled account templates.
best_practice:: 2. Limit customization to prevent drift from governance standards.
best_practice:: 3. Integrate with approval workflows for account requests.
best_practice:: 4. Use automation (e.g., AFT) for complex provisioning scenarios.

pitfall:: 1. Allowing excessive customization can weaken governance.
pitfall:: 2. Not updating templates when governance policies change.
pitfall:: 3. Enrolling existing accounts without aligning them to baseline configurations.
---