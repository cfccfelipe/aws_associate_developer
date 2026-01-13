---
title: "[[Preventive Guardrails AWS]]"
category: "[[AWS Security, Identity and Governance]]"
moc: "[[AWS Governance and Multi-Account]]"
moc_stage: "Build"
moc_verb: "execute"
tags: ["#topic", "#guardrails", "#scp", "#governance", "#controltower"]
audience: ["Cloud Governance Lead", "Cloud Security Architect", "Compliance Officer"]
previous: "[[Organizational Units AWS]]"
next: "[[Detective Guardrails AWS]]"
importance: "5"
urgency: "3"
complexity: "3"
priority: 3.2
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-10-02"
created_date: "2025-09-07"
created_time: "06:14"

---
#### The Hook (Self-awareness)

summary:: Preventive guardrails are your first line of defense against policy violations. They are the proactive security controls that stop bad things from happening in the first place. Think of them as the bouncers at the door of your AWS environment, checking IDs and making sure only the right people get in. Unlike detective guardrails, which clean up the mess after a party, preventive guardrails stop the party from getting out of hand in the first place.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: You are a cloud governance lead. Your CISO has tasked you with implementing a set of preventive guardrails to enforce your company's security policies. You need to deny the creation of public S3 buckets, prevent anyone from disabling AWS CloudTrail, restrict the use of unapproved AWS regions, and block the use of any services that haven't been vetted by your security team.

context:: The challenge is to find the right balance between governance and agility. You need to enforce your security policies without slowing down your developers. You need to manage exceptions for specialized workloads, and you need to keep your guardrails up-to-date as AWS releases new services and features. The key decision is which elective guardrails to enable, a choice that will be driven by your risk appetite and the specific needs of your workloads. The central judgment is whether to customize your SCPs to create additional, more restrictive guardrails.

Workflow Steps:

  - step-description:: First, you need to review the list of mandatory and elective preventive guardrails available in AWS Control Tower.
  - step-traceability:: This is a critical first step, documented in your governance documentation.
  - step-result:: A guardrail selection matrix that will guide your implementation.

  - step-description:: Next, you need to apply your selected guardrails to your target OUs using the AWS Control Tower console.
  - step-traceability:: This is a change management process, with all changes logged in AWS Control Tower.
  - step-result:: Your guardrails are now applied and being monitored by AWS Control Tower.

  - step-description:: Now it's time to test your guardrails. Attempt to perform the restricted actions to confirm that your guardrails are working as expected.
  - step-traceability:: The results of your testing are documented in detailed test reports, providing assurance that your controls are effective.
  - step-result:: Verified enforcement of your security policies.

  - step-description:: With your guardrails in place, it's time to communicate with your stakeholders. Make sure everyone understands the new rules of the road.
  - step-traceability:: This is a critical part of your governance onboarding materials, ensuring that everyone is on the same page.
  - step-result:: Stakeholder alignment and a shared understanding of your security policies.

  - step-description:: Finally, you must continuously review and refine your guardrails to ensure they remain effective and relevant over time.
  - step-traceability:: This is part of your regular governance review cycle, a continuous process of improvement.
  - step-result:: An adaptive and effective guardrail strategy that evolves with your business and the threat landscape.

---
#### The Resolution (Strategic Retention)

insight:: 1. Preventive guardrails enforce your governance policies before violations can occur, saving you time and money.
insight:: 2. They reduce the need for reactive remediation and costly audits.
insight:: 3. OU-based inheritance simplifies the propagation of your security policies across your entire organization.

lessons:: 1. Preventive guardrails are a powerful tool, but they must be used with care. A poorly configured guardrail can have unintended and far-reaching consequences.
lessons:: 2. A well-defined exception process is essential for managing the use of preventive guardrails. There will always be cases where you need to make an exception to the rule.
lessons:: 3. Continuous review and refinement of your guardrails is necessary to ensure they remain effective and relevant as your business and the threat landscape evolve.

results:: 1. A significant reduction in policy violations and misconfigurations.
results:: 2. An improved security posture and a stronger alignment with your compliance requirements.
results:: 3. Streamlined and simplified governance across all your AWS accounts.

thought:: 1. How can we use preventive guardrails to not only improve our security posture, but also to optimize our cloud costs by restricting the use of expensive services?
thought:: 2. What is the most effective way to manage the lifecycle of our guardrails, from creation to decommissioning?
thought:: 3. How can we use preventive guardrails to foster a culture of security awareness and shared responsibility throughout our organization?

---
#### The Toolkit (Knowledge Application)

element:: [[Service Control Policies (SCPs)]] – The underlying technology that powers preventive guardrails. These are JSON-based policies that define the allowed or denied actions in your AWS environment.
element:: [[OU Scope]] – Preventive guardrails are applied to Organizational Units (OUs) and are inherited by all the member accounts.
element:: [[Control Categories]] – Preventive guardrails are organized into categories, including security, operations, compliance, and region restrictions.
element:: [[Guardrail Status]] – Guardrails can be either mandatory (always enforced) or elective (optional).
element:: [[Integration]] – Preventive guardrails are tightly integrated with AWS Organizations and AWS Control Tower landing zones.

best_practice:: 1. Start with the mandatory guardrails and then incrementally enable the elective ones as your security posture matures.
best_practice:: 2. Always document the rationale for your guardrails and communicate it to your account owners.
best_practice:: 3. Test the impact of your guardrails in a sandbox environment before you apply them to your production accounts.

pitfall:: 1. Overly restrictive guardrails can block legitimate operations and slow down your developers.
pitfall:: 2. Misaligned OU placement can apply your guardrails to the wrong accounts, with unintended consequences.
pitfall:: 3. A lack of communication can lead to confusion, frustration, and a flood of support tickets.
---