---
title: "[[Cross-Account Roles AWS]]"
category: "[[AWS Security, Identity and Governance]]"
moc: "[[AWS Governance and Multi-Account]]"
moc_stage: "Build"
moc_verb: "execute"
tags: ["#topic", "#crossaccount", "#iam", "#governance", "#security"]
audience: ["Cloud Security Architect", "Cloud Governance Lead", "DevOps Engineer"]
previous: "[[Governance OU Design]]"
next: "[[Landing Zone Blueprint]]"
importance: "5"
urgency: "3"
complexity: "3"
priority: 3.2
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-10-02"
created_date: "2025-09-07"
created_time: "06:16"

---
#### The Hook (Self-awareness)

summary:: Cross-account roles are the secret handshake of a multi-account AWS environment. They are the foundational mechanism that allows you to centralize your services, audit your accounts, and share your resources. A cross-account role is defined in the target account with a trust policy that specifies which external account or principal can assume the role, and an IAM policy that defines the allowed actions. Access is granted via the `sts:AssumeRole` API call, which returns a set of temporary credentials.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: You are a security operations engineer. You need to assume a `SecurityAuditRole` in all your member accounts to run compliance checks using AWS Config and Security Hub. You also need to allow your centralized logging account to assume roles in your other accounts to collect logs, and you need to allow your networking account to manage the VPCs for your multiple workloads.

context:: The challenge is to coordinate your trust and permissions policies across all your accounts, manage the proliferation of roles in a large and growing organization, and ensure that you are in compliance with all your regulatory requirements for access control. The key decision is which accounts require cross-account access and for what purposes. The central judgment is how to configure the session duration for your roles, balancing your operational needs with your security requirements.

Workflow Steps:

  - step-description:: First, you need to identify the actions and resources that are needed by the external account.
  - step-traceability:: This is a critical first step, documented in your governance documentation.
  - step-result:: An access requirement matrix that will guide your implementation.

  - step-description:: Next, you need to define a trust policy that allows the external account or principal to assume the role.
  - step-traceability:: This is a key part of your IAM role configuration.
  - step-result:: A role that is ready to be assumed by the external account.

  - step-description:: Now it's time to grant the least privilege permissions that are required for the intended tasks.
  - step-traceability:: Your permissions policies should be stored in a version-controlled repository, allowing you to track changes and collaborate with other teams.
  - step-result:: A set of scoped permissions that will limit the blast radius of any potential security incident.

  - step-description:: With your role in place, you can now use the `sts:AssumeRole` API call to obtain a set of temporary credentials.
  - step-traceability:: This is a key part of your STS API logs, providing a complete audit trail of all your cross-account activity.
  - step-result:: A set of temporary access keys and a session token that you can use to access the target account.

  - step-description:: Finally, you must track the usage of your roles using AWS CloudTrail and AWS Config.
  - step-traceability:: This is a critical part of your audit process, with all findings documented in detailed reports.
  - step-result:: A set of audit-ready logs that you can use to demonstrate your compliance.

---
#### The Resolution (Strategic Retention)

insight:: 1. Cross-account roles eliminate the need for duplicate IAM users in your multiple accounts.
insight:: 2. Your trust policies are critical for controlling who can assume your roles.
insight:: 3. The use of temporary credentials reduces the risk of a long-term key compromise.

lessons:: 1. Cross-account roles are a powerful tool, but they must be used with care. A poorly configured role can have unintended and far-reaching consequences.
lessons:: 2. The principle of least privilege should be applied to both the trust policy and the permissions policy of your cross-account roles.
lessons:: 3. Continuous monitoring of your cross-account role usage is essential for detecting and responding to security threats.

results:: 1. Secure and auditable access between your AWS accounts.
results:: 2. A reduced administrative overhead for your identity management.
results:: 3. An improved governance posture in your multi-account environment.

thought:: 1. How can we automate the creation and management of our cross-account roles to reduce the risk of human error?
thought:: 2. What is the most effective way to audit the use of our cross-account roles to ensure that they are being used appropriately?
thought:: 3. How can we use cross-account roles to improve our incident response capabilities and reduce our mean time to recovery?

---
#### The Toolkit (Knowledge Application)

element:: [[IAM Role]] – An IAM identity with a set of permissions that can be assumed by a trusted entity.
element:: [[Trust Policy]] – A policy that defines which principals from other accounts can assume the role.
element:: [[Permissions Policy]] – A policy that specifies the allowed actions and resources for the role.
element:: [[STS Temporary Credentials]] – A set of short-lived keys that are issued upon the assumption of a role.
element:: [[Session Duration]] – A configurable setting that determines how long the temporary credentials are valid.
element:: [[Integration]] – Cross-account roles are tightly integrated with other AWS services, including AWS Organizations, AWS Control Tower, and federated identities.

best_practice:: 1. Apply the principle of least privilege to both your trust and permissions policies.
best_practice:: 2. Use role session names and tags to improve the traceability of your cross-account activity.
best_practice:: 3. Monitor all your `AssumeRole` activity using AWS CloudTrail.

pitfall:: 1. Overly broad trust policies can allow unintended access to your accounts.
pitfall:: 2. Not restricting the session duration of your roles can increase your exposure to risk.
pitfall:: 3. Failing to log and monitor your cross-account activity can leave you blind to security threats.
---