---
title: "[[Service Control Policies AWS]]"
category: "[[AWS Security, Identity and Governance]]"
moc: "[[AWS Governance and Multi-Account]]"
moc_stage: Build
moc_verb: execute
tags:
  - "#topic"
  - "#scp"
  - "#awsorganizations"
  - "#governance"
  - "#multiaccount"
audience:
  - Cloud Security Architect
  - Governance Lead
  - Compliance Officer
previous: "[[AWS Governance and Multi-Account]]"
next: "[[Governance OU Design]]"
importance: "5"
urgency: "5"
complexity: "3"
priority: 3.8
status: open
phase: draft
version: 0.1
last_review: 2025-10-02
created_date: 2025-09-07
created_time: 09:27
t_step-description:
  - First, you must have an AWS Organization. This is the foundation for using SCPs.
  - Next, you need to group your accounts into a logical hierarchy of Organizational Units (OUs).
  - Now it's time to write your SCPs. These are JSON documents that define your security guardrails.
  - With your SCPs written, it's time to attach them to your root, OUs, or individual accounts.
  - Finally, you must continuously monitor and refine your SCPs. Use tools like IAM Access Analyzer and service last accessed data to ensure your guardrails are effective and not overly restrictive.
t_step-traceability:
  - This is a one-time setup, documented in your AWS Organizations configuration.
  - This is a critical part of your governance plan, a blueprint for how you will manage your accounts.
  - Your SCPs should be stored in a version-controlled repository, allowing you to track changes and collaborate with other teams.
  - This is a change management process, requiring careful planning and communication.
  - This is part of your regular governance review cycle, a continuous process of improvement.
t_step-result:
  - The ability to create and attach SCPs to your accounts and OUs.
  - A clear and logical governance hierarchy that will make it easy to apply your SCPs.
  - A set of well-defined, version-controlled SCPs, ready to be attached to your OUs.
  - Your SCPs are now enforced, providing a powerful layer of preventive security.
  - Optimized and effective security guardrails that evolve with your business and the threat landscape.
t_summary: Service Control Policies (SCPs) are the guardrails of your AWS Organization. They don't grant permissions; they set boundaries. Think of them as a fence around your AWS environment, preventing users and roles from wandering into dangerous territory. SCPs are essential for enforcing your security, compliance, and operational standards at scale, especially in a multi-account setup.
t_case_of_use: You are a cloud security architect for a large enterprise. Your CISO has mandated that all AWS accounts must restrict access to specific regions, enforce encryption for all new S3 buckets, block public access to all resources, and prohibit the use of any unapproved AWS services. Your weapon of choice? Service Control Policies.
t_context: The challenge is to strike the right balance between security and developer productivity. You need to manage the complexity of your SCPs in a large and growing OU hierarchy, and you need to coordinate your changes with other governance teams. The key decision is whether to use a deny list or an allow list strategy, a choice that will be driven by your organization's risk appetite. The central judgment is to test your SCPs in a staging environment before unleashing them on your production accounts.
t_insight:
  - 1. SCPs are preventive guardrails, not permission grants. They set boundaries, they don't give access.
  - 2. The effective permissions for a user or role are the intersection of their IAM policies and the applicable SCPs.
  - 3. The design of your OU hierarchy has a direct impact on the complexity of managing your SCPs.
t_lessons:
  - 1. SCPs are a powerful tool, but they must be used with care. A poorly written SCP can have unintended and far-reaching consequences.
  - 2. A well-defined exception process is essential for managing the use of SCPs. There will always be cases where you need to make an exception to the rule.
  - 3. Continuous review and refinement of your SCPs is necessary to ensure they remain effective and relevant as your business and the threat landscape evolve.
t_results:
  - 1. Consistent enforcement of your organizational security guardrails across all your AWS accounts.
  - 2. A significant reduction in the risk of misconfigurations and unauthorized actions.
  - 3. An improved compliance posture, with clear evidence of your security controls.
t_thought:
  - 1. How can we use SCPs to not only improve our security posture, but also to optimize our cloud costs by restricting the use of expensive services?
  - 2. What is the most effective way to manage the lifecycle of our SCPs, from creation to decommissioning?
  - 3. How can we use SCPs to foster a culture of security awareness and shared responsibility throughout our organization?
t_element:
  - "[[Policy Scope]] – SCPs apply to all IAM users and roles in your member accounts, with the exception of the management account."
  - "[[Attachment Points]] – You can attach SCPs to the root of your organization, to specific OUs, or to individual accounts."
  - "[[Deny List Strategy]] – A strategy where you deny specific actions or services, while allowing all others. This is a good starting point for most organizations."
  - "[[Allow List Strategy]] – A more restrictive strategy where you explicitly allow only specific actions or services, and deny all others."
  - "[[Inheritance]] – SCPs attached at higher levels of your organization (like the root or an OU) are inherited by all the accounts and OUs below them."
  - "[[Evaluation Logic]] – The effective permissions for a user or role are the intersection of their IAM policies and all applicable SCPs."
  - "[[Policy Structure]] – SCPs are JSON documents with a specific structure, including `Version`, `Statement`, `Effect`, `Action`/`NotAction`, `Resource`, and `Condition`."
  - "[[Testing and Simulation]] – Use tools like IAM Access Analyzer and service last accessed data to test and simulate your SCPs before you deploy them."
  - "[[Exemptions]] – SCPs do not affect service-linked roles, which are used by AWS services to manage resources on your behalf."
t_best_practice:
  - 1. Start with a deny list strategy to block high-risk actions, and then gradually move to a more restrictive allow list strategy as your security posture matures.
  - 2. Always test your SCPs in a non-production OU before you roll them out to your production accounts.
  - 3. Use service last accessed data to refine your SCPs and ensure they are not overly restrictive.
  - 4. Document and version-control all your SCPs, just like you would with any other code.
t_pitfall:
  - 1. Attaching an overly restrictive SCP to the root of your organization without proper testing can have catastrophic consequences.
  - 2. Removing the default `FullAWSAccess` SCP without replacing it with a well-defined allow list SCP can effectively lock you out of your accounts.
  - 3. Forgetting that SCPs do not apply to the management account can leave a gaping hole in your security posture.
---
#### The Hook (Self-awareness)

summary:: Service Control Policies (SCPs) are the guardrails of your AWS Organization. They don't grant permissions; they set boundaries. Think of them as a fence around your AWS environment, preventing users and roles from wandering into dangerous territory. SCPs are essential for enforcing your security, compliance, and operational standards at scale, especially in a multi-account setup.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: You are a cloud security architect for a large enterprise. Your CISO has mandated that all AWS accounts must restrict access to specific regions, enforce encryption for all new S3 buckets, block public access to all resources, and prohibit the use of any unapproved AWS services. Your weapon of choice? Service Control Policies.

context:: The challenge is to strike the right balance between security and developer productivity. You need to manage the complexity of your SCPs in a large and growing OU hierarchy, and you need to coordinate your changes with other governance teams. The key decision is whether to use a deny list or an allow list strategy, a choice that will be driven by your organization's risk appetite. The central judgment is to test your SCPs in a staging environment before unleashing them on your production accounts.

Workflow Steps:

  - step-description:: First, you must have an AWS Organization. This is the foundation for using SCPs.
  - step-traceability:: This is a one-time setup, documented in your AWS Organizations configuration.
  - step-result:: The ability to create and attach SCPs to your accounts and OUs.

  - step-description:: Next, you need to group your accounts into a logical hierarchy of Organizational Units (OUs).
  - step-traceability:: This is a critical part of your governance plan, a blueprint for how you will manage your accounts.
  - step-result:: A clear and logical governance hierarchy that will make it easy to apply your SCPs.

  - step-description:: Now it's time to write your SCPs. These are JSON documents that define your security guardrails.
  - step-traceability:: Your SCPs should be stored in a version-controlled repository, allowing you to track changes and collaborate with other teams.
  - step-result:: A set of well-defined, version-controlled SCPs, ready to be attached to your OUs.

  - step-description:: With your SCPs written, it's time to attach them to your root, OUs, or individual accounts.
  - step-traceability:: This is a change management process, requiring careful planning and communication.
  - step-result:: Your SCPs are now enforced, providing a powerful layer of preventive security.

  - step-description:: Finally, you must continuously monitor and refine your SCPs. Use tools like IAM Access Analyzer and service last accessed data to ensure your guardrails are effective and not overly restrictive.
  - step-traceability:: This is part of your regular governance review cycle, a continuous process of improvement.
  - step-result:: Optimized and effective security guardrails that evolve with your business and the threat landscape.

---
#### The Resolution (Strategic Retention)

insight:: 1. SCPs are preventive guardrails, not permission grants. They set boundaries, they don't give access.
insight:: 2. The effective permissions for a user or role are the intersection of their IAM policies and the applicable SCPs.
insight:: 3. The design of your OU hierarchy has a direct impact on the complexity of managing your SCPs.

lessons:: 1. SCPs are a powerful tool, but they must be used with care. A poorly written SCP can have unintended and far-reaching consequences.
lessons:: 2. A well-defined exception process is essential for managing the use of SCPs. There will always be cases where you need to make an exception to the rule.
lessons:: 3. Continuous review and refinement of your SCPs is necessary to ensure they remain effective and relevant as your business and the threat landscape evolve.

results:: 1. Consistent enforcement of your organizational security guardrails across all your AWS accounts.
results:: 2. A significant reduction in the risk of misconfigurations and unauthorized actions.
results:: 3. An improved compliance posture, with clear evidence of your security controls.

thought:: 1. How can we use SCPs to not only improve our security posture, but also to optimize our cloud costs by restricting the use of expensive services?
thought:: 2. What is the most effective way to manage the lifecycle of our SCPs, from creation to decommissioning?
thought:: 3. How can we use SCPs to foster a culture of security awareness and shared responsibility throughout our organization?

---
#### The Toolkit (Knowledge Application)

element:: [[Policy Scope]] – SCPs apply to all IAM users and roles in your member accounts, with the exception of the management account.
element:: [[Attachment Points]] – You can attach SCPs to the root of your organization, to specific OUs, or to individual accounts.
element:: [[Deny List Strategy]] – A strategy where you deny specific actions or services, while allowing all others. This is a good starting point for most organizations.
element:: [[Allow List Strategy]] – A more restrictive strategy where you explicitly allow only specific actions or services, and deny all others.
element:: [[Inheritance]] – SCPs attached at higher levels of your organization (like the root or an OU) are inherited by all the accounts and OUs below them.
element:: [[Evaluation Logic]] – The effective permissions for a user or role are the intersection of their IAM policies and all applicable SCPs.
element:: [[Policy Structure]] – SCPs are JSON documents with a specific structure, including `Version`, `Statement`, `Effect`, `Action`/`NotAction`, `Resource`, and `Condition`.
element:: [[Testing and Simulation]] – Use tools like IAM Access Analyzer and service last accessed data to test and simulate your SCPs before you deploy them.
element:: [[Exemptions]] – SCPs do not affect service-linked roles, which are used by AWS services to manage resources on your behalf.

best_practice:: 1. Start with a deny list strategy to block high-risk actions, and then gradually move to a more restrictive allow list strategy as your security posture matures.
best_practice:: 2. Always test your SCPs in a non-production OU before you roll them out to your production accounts.
best_practice:: 3. Use service last accessed data to refine your SCPs and ensure they are not overly restrictive.
best_practice:: 4. Document and version-control all your SCPs, just like you would with any other code.

pitfall:: 1. Attaching an overly restrictive SCP to the root of your organization without proper testing can have catastrophic consequences.
pitfall:: 2. Removing the default `FullAWSAccess` SCP without replacing it with a well-defined allow list SCP can effectively lock you out of your accounts.
pitfall:: 3. Forgetting that SCPs do not apply to the management account can leave a gaping hole in your security posture.
---