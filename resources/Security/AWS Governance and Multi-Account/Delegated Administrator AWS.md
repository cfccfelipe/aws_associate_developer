---
title: "[[Delegated Administrator AWS]]"
category: "[[AWS Security, Identity and Governance]]"
moc: "[[AWS Governance and Multi-Account]]"
moc_stage: "Build"
moc_verb: "execute"
tags: ["#topic", "#delegatedadmin", "#awsorganizations", "#governance", "#multiaccount"]
audience: ["Cloud Security Architect", "Governance Lead", "Platform Engineer"]
previous: "[[Account Factory AWS]]"
next: "[[AWS Config Organization Aggregator]]"
importance: "5"
urgency: "3"
complexity: "3"
priority: 3.2
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-10-02"
created_date: "2025-09-07"
created_time: "09:36"

---
#### The Hook (Self-awareness)

summary:: The Delegated Administrator is a powerful feature in AWS Organizations that allows you to delegate the administration of your AWS services to a member account. This means you can offload the day-to-day management of services like GuardDuty, Security Hub, and AWS Config to a dedicated account, reducing the operational burden on your management account and improving your security posture.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: You are a cloud security architect for a large enterprise. You need to delegate the administration of GuardDuty and Security Hub to your security team's dedicated account. You also need to delegate the setup of your AWS Config aggregator to your compliance team's account, and you need to allow your platform engineering team to manage your tag policies and SCPs.

context:: The challenge is to coordinate your delegated administrator roles across multiple teams, track and audit their activities, and manage any changes to their assignments without disrupting your services. The key decision is which services to delegate, a choice that will be driven by your desire to reduce the use of your management account. The central judgment is whether to centralize the administration of multiple services under a single delegated administrator or to distribute them across multiple accounts.

Workflow Steps:

  - step-description:: First, you need to determine which services or policies should be managed outside of your management account.
  - step-traceability:: This is a critical first step, documented in your governance plan.
  - step-result:: A list of candidate services and accounts for delegation.

  - step-description:: Next, you need to enable trusted access for the service in AWS Organizations.
  - step-traceability:: This is a one-time setup, documented in your service integration checklist.
  - step-result:: The service can now be managed at the organization level.

  - step-description:: Now it's time to assign the member account as the delegated administrator using the AWS CLI, API, or console.
  - step-traceability:: This is a change management process, with all changes logged in your delegation records.
  - step-result:: The delegated administrator account is now active.

  - step-description:: Finally, you must confirm the delegated administrator's permissions and monitor their usage.
  - step-traceability:: This is a key part of your audit process, with all activities logged for review.
  - step-result:: A verified delegation with a complete audit trail.

---
#### The Resolution (Strategic Retention)

insight:: 1. Delegated administration is a powerful tool for improving your security posture by reducing the exposure of your management account.
insight:: 2. Trusted access is a prerequisite for service-level delegation.
insight:: 3. Delegation can be either service-specific or policy-specific.

lessons:: 1. The management account should be used for as few operational tasks as possible. It's the crown jewels of your AWS environment.
lessons:: 2. Delegated administration is a powerful tool for implementing the principle of least privilege.
lessons:: 3. A clear understanding of the permissions granted to a delegated administrator is essential for maintaining a strong security posture.

results:: 1. A reduced operational load on your management account.
results:: 2. A distributed governance model that is aligned with your organizational roles and responsibilities.
results:: 3. An improved security posture through the application of the principle of least privilege.

thought:: 1. How can we automate the process of delegating administrator privileges to our teams?
thought:: 2. What is the most effective way to monitor and audit the activities of our delegated administrators?
thought:: 3. How can we use delegated administration to improve our incident response capabilities?

---
#### The Toolkit (Knowledge Application)

element:: [[Delegated Administrator Account]] – A member account that has been granted administrative permissions for a specific AWS service or Organizations feature.
element:: [[Trusted Access]] – A required setting that allows a service to integrate with AWS Organizations.
element:: [[Service-Specific Delegation]] – The registration of a delegated administrator for a particular AWS service, such as `guardduty:EnableOrganizationAdminAccount`.
element:: [[Organizations Policy Delegation]] – The use of resource-based delegation policies to allow a member account to manage certain Organizations policies.
element:: [[Permissions Scope]] – Delegated administrators receive service-specific administrative permissions, as well as read-only permissions to AWS Organizations.
element:: [[Blast Radius Reduction]] – The practice of minimizing the use of the management account for operational tasks to reduce the impact of a compromise.
element:: [[Multi-Admin Model]] – The practice of using different delegated administrators for different services.

best_practice:: 1. Use dedicated accounts for your delegated administrator roles, such as a security account or a compliance account.
best_practice:: 2. Enable trusted access only for the services that you need to delegate.
best_practice:: 3. Document all your delegated administrator assignments and their scopes.
best_practice:: 4. Regularly review the permissions and usage of your delegated administrators.

pitfall:: 1. Assigning delegated administrator privileges to an account without the proper security controls in place.
pitfall:: 2. Forgetting to enable trusted access before you attempt to delegate a service.
pitfall:: 3. Overloading a single account with too many delegated administrator roles.
---