---
title: "[[Organizational Units AWS]]"
category: "[[AWS Security, Identity and Governance]]"
moc: "[[AWS Governance and Multi-Account]]"
moc_stage: "Plan"
moc_verb: "map"
tags: ["#topic", "#organizationalunits", "#governance", "#multiaccount", "#security"]
audience: ["Cloud Governance Lead", "Cloud Security Architect", "DevOps Engineer"]
previous: "[[Landing Zone Blueprint]]"
next: "[[Preventive Guardrails AWS]]"
importance: "5"
urgency: "3"
complexity: "3"
priority: 3.2
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-10-02"
created_date: "2025-09-07"
created_time: "06:12"

---
#### The Hook (Self-awareness)

summary:: AWS Organizational Units (OUs) are the building blocks of a well-governed multi-account environment. They allow you to group your accounts in a way that reflects your business, whether it's by environment (dev, prod), business unit (finance, marketing), or compliance domain (HIPAA, PCI). OUs are the key to scalable governance, allowing you to apply policies, manage account provisioning, and delegate administrative responsibilities with ease.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: You are a cloud governance lead for a large enterprise. You need to create a multi-account structure that separates your development, testing, and production environments. You also need to group your accounts that are subject to HIPAA and PCI compliance, and you need to apply specific policies to your finance and HR workloads.

context:: The challenge is to design an OU hierarchy that strikes the right balance between control and flexibility. You need to manage the inheritance of your Service Control Policies (SCPs) and handle exceptions for specialized workloads. You also need to coordinate your OU changes with other teams and regions. The key decision is how to structure your OU hierarchy, whether it's based on your organizational structure or your workload types. The central judgment is whether to delegate the administration of your OUs to specific teams.

Workflow Steps:

  - step-description:: First, you need to map your organizational needs to an OU hierarchy. This is a critical design step that will have a lasting impact on your governance model.
  - step-traceability:: This is a key part of your governance architecture, a blueprint for your multi-account strategy.
  - step-result:: A well-documented OU design that will guide your implementation.

  - step-description:: Next, you need to create and nest your OUs using the AWS Console or CLI.
  - step-traceability:: This is a change management process, with all changes logged in your organizational change logs.
  - step-result:: Your OU hierarchy is now in place, ready for you to apply your governance policies.

  - step-description:: Now it's time to attach your SCPs to your OUs to enforce your security and compliance policies.
  - step-traceability:: Your SCPs should be stored in a version-controlled repository, allowing you to track changes and collaborate with other teams.
  - step-result:: Your governance rules are now enforced, providing a powerful layer of preventive security.

  - step-description:: With your OUs and SCPs in place, you can now delegate the administration of specific OUs to your teams.
  - step-traceability:: This is done by creating IAM roles with scoped permissions, a key part of your delegation model.
  - step-result:: Scoped administrative access, allowing your teams to manage their own resources while staying within the guardrails you've defined.

  - step-description:: Finally, you must continuously monitor your OUs for compliance violations using tools like AWS Config and AWS Security Hub.
  - step-traceability:: This is a critical part of your audit and compliance process, with all findings documented in detailed reports.
  - step-result:: Compliance dashboards for each of your OUs, giving you a real-time view of your security posture.

---
#### The Resolution (Strategic Retention)

insight:: 1. OUs are the key to scalable, policy-driven governance in a multi-account AWS environment.
insight:: 2. They simplify compliance enforcement and make it easy to isolate your workloads.
insight:: 3. The design of your OU hierarchy has a direct and lasting impact on your operational agility and your security posture.

lessons:: 1. A well-designed OU structure is a critical enabler of effective cloud governance. It's not something you can afford to get wrong.
lessons:: 2. The principle of least privilege should be applied at the OU level, not just at the IAM user or role level.
lessons:: 3. Your OU design is not a one-time activity. It should be reviewed and updated regularly to reflect changes in your organization and your cloud environment.

results:: 1. Clear and consistent governance boundaries across all your AWS accounts.
results:: 2. Simplified policy management and delegation of administrative responsibilities.
results:: 3. Improved auditability and a stronger alignment with your compliance requirements.

thought:: 1. How can we use our OU structure to not only improve our security posture, but also to optimize our cloud costs by isolating workloads and applying cost-saving policies?
thought:: 2. What is the most effective way to manage the lifecycle of our OUs, from creation to decommissioning?
thought:: 3. How can we use our OU structure to foster a culture of security awareness and shared responsibility throughout our organization?

---
#### The Toolkit (Knowledge Application)

element:: [[Root OU]] – The top-level container for all your accounts and OUs. It's the starting point for your entire organizational structure.
element:: [[Child OU]] – An OU that is nested under the root or another OU. This is how you create your hierarchical structure.
element:: [[Service Control Policies (SCPs)]] – The governance rules that you apply to your OUs. They define the boundaries of what is and is not allowed in your accounts.
element:: [[Delegated Admins]] – IAM roles or users that have been granted scoped permissions to manage specific OUs.
element:: [[OU Tags]] – Metadata that you can attach to your OUs for classification, automation, and reporting.
element:: [[Integration]] – OUs are tightly integrated with other AWS services, including AWS Control Tower, AWS Account Factory, and AWS Config.

best_practice:: 1. Use separate OUs for your production and non-production environments. This is a fundamental security best practice.
best_practice:: 2. Apply your SCPs at the OU level to enforce consistent controls across all your accounts.
best_practice:: 3. Tag your OUs to enable automation and simplify your reporting.

pitfall:: 1. A flat OU structure will limit your ability to apply granular security policies.
pitfall:: 2. Overlapping SCPs can cause unintended access restrictions and create a management nightmare.
pitfall:: 3. Poor OU naming conventions can hinder clarity, automation, and your ability to effectively manage your environment.
---