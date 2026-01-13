---
title: "[[Cross-account pipelines]]"
category: "[[DevOps engineering]]"
moc: "[[CI/CD foundations]]"
moc_stage: Operate
moc_verb: federate
tags:
  - "#topic"
  - "#cicd"
  - "#crossaccount"
  - "#devops"
  - dva
audience:
  - developers
  - cloudarchitects
  - devopsengineers
previous: "[[Deployment strategies]]"
next: "[[API testing and staging]]"
importance: "5"
urgency: "5"
complexity: "4"
priority: "4.67"
status: open
phase: draft
version: 0.1
last_review: 2025-11-23
created_date: 2025-11-23
created_time: 16:24
t_summary: "Cross-account pipelines enforce isolation while enabling federated deployments. Like secure bridges between islands, they connect accounts with scoped roles and artifact governance. Reflect: do your current CI/CD pipelines isolate environments across accounts and regions effectively?"
t_case_of_use: A global enterprise must deploy workloads across multiple AWS accounts for isolation and compliance. Current pipelines operate only within a single account, risking governance gaps. They must implement cross-account pipelines within one quarter. How can StackSets, STS, and artifact policies enforce secure federation?
t_context: "Current setup uses monolithic pipelines tied to one account. Risks: compliance failures, poor isolation, governance gaps. Stakeholders: developers, DevOps engineers, compliance officers. Tools: StackSets, STS AssumeRole, S3/KMS policies, tagging strategies. Goal: secure, isolated, federated CI/CD pipelines."
t_step_description:
  - Use StackSets for multi-account IaC deployments.
  - Assume roles with STS in deploy stages.
  - Manage S3/KMS policies for artifact encryption.
  - Enforce environment isolation via accounts and regions.
  - Tag branches, aliases, and image tags for controlled releases.
t_step_traceability:
  - Automates resource provisioning across accounts/regions.
  - Provides scoped, temporary cross-account access.
  - Enforces secure artifact sharing across accounts.
  - Segregates dev/test/prod workloads.
  - Provides traceability and governance in pipelines.
t_step_result:
  - Consistent governance.
  - Secure federation.
  - Protected, auditable artifacts.
  - Reduced blast radius.
  - Reliable, auditable deployments.
t_insight:
  - StackSets automate multi-account deployments.
  - STS enforces scoped federation.
t_lessons:
  - Artifact encryption secures cross-account sharing.
  - Isolation reduces blast radius.
  - Tagging strengthens governance.
t_thought:
  - How can StackSets simplify your multi-account deployments?
  - What STS role assumptions enforce least privilege?
  - How can artifact encryption strengthen compliance?
  - What tagging strategies improve release governance?
t_element:
  - "[[StackSets]];; - Multi-account IaC deployments."
  - "[[STS AssumeRole]] - Scoped federation."
  - "[[S3/KMS policies]] - Artifact encryption."
  - "[[Environment isolation]] - Segregate workloads."
  - "[[Tagging strategies]] - Controlled releases."
t_best_practice:
  - Use StackSets for governance.
  - Assume roles with STS for scoped access.
  - Encrypt artifacts with KMS.
  - Isolate environments by accounts/regions.
  - Tag releases for traceability.
t_results: Secure, federated, compliant pipelines.
t_pitfall:
  - Avoid monolithic pipelines; governance gaps occur.
  - Do not skip artifact encryption; leaks arise.
  - Avoid neglecting tagging; traceability weakens.
---
#### The Hook (Self-awareness)

summary:: Cross-account pipelines enforce isolation while enabling federated deployments. Like secure bridges between islands, they connect accounts with scoped roles and artifact governance. Reflect: do your current CI/CD pipelines isolate environments across accounts and regions effectively?

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A global enterprise must deploy workloads across multiple AWS accounts for isolation and compliance. Current pipelines operate only within a single account, risking governance gaps. They must implement cross-account pipelines within one quarter. How can StackSets, STS, and artifact policies enforce secure federation?

context:: Current setup uses monolithic pipelines tied to one account. Risks: compliance failures, poor isolation, governance gaps. Stakeholders: developers, DevOps engineers, compliance officers. Tools: StackSets, STS AssumeRole, S3/KMS policies, tagging strategies. Goal: secure, isolated, federated CI/CD pipelines.

**Workflow Steps:**

step_description:: Use StackSets for multi-account IaC deployments.  
step_traceability:: Automates resource provisioning across accounts/regions.  
step_result:: Consistent governance.

step_description:: Assume roles with STS in deploy stages.  
step_traceability:: Provides scoped, temporary cross-account access.  
step_result:: Secure federation.

step_description:: Manage S3/KMS policies for artifact encryption.  
step_traceability:: Enforces secure artifact sharing across accounts.  
step_result:: Protected, auditable artifacts.

step_description:: Enforce environment isolation via accounts and regions.  
step_traceability:: Segregates dev/test/prod workloads.  
step_result:: Reduced blast radius.

step_description:: Tag branches, aliases, and image tags for controlled releases.  
step_traceability:: Provides traceability and governance in pipelines.  
step_result:: Reliable, auditable deployments.

---
#### The Resolution (Strategic Retention)

insight:: StackSets automate multi-account deployments.  
insight:: STS enforces scoped federation.  
lessons:: Artifact encryption secures cross-account sharing.  
lessons:: Isolation reduces blast radius.  
lessons:: Tagging strengthens governance.

thought:: How can StackSets simplify your multi-account deployments?  
thought:: What STS role assumptions enforce least privilege?  
thought:: How can artifact encryption strengthen compliance?  
thought:: What tagging strategies improve release governance?

---
#### The Toolkit (Knowledge Application)

element:: [[StackSets]];; - Multi-account IaC deployments.  
element:: [[STS AssumeRole]] - Scoped federation.  
element:: [[S3/KMS policies]] - Artifact encryption.  
element:: [[Environment isolation]] - Segregate workloads.  
element:: [[Tagging strategies]] - Controlled releases.

best_practice:: Use StackSets for governance.  
best_practice:: Assume roles with STS for scoped access.  
best_practice:: Encrypt artifacts with KMS.  
best_practice:: Isolate environments by accounts/regions.  
best_practice:: Tag releases for traceability.

results:: Secure, federated, compliant pipelines.  
pitfall:: Avoid monolithic pipelines; governance gaps occur.  
pitfall:: Do not skip artifact encryption; leaks arise.  
pitfall:: Avoid neglecting tagging; traceability weakens.

---
