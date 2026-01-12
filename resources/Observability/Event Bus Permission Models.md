---
title: "[[Event Bus Permission Models]]"
category: "[[Cloud Security Automation]]"
moc: "[[Cross-Account Event Routing]]"
moc_stage: "Secure"
moc_verb: "authorize"
tags: ["#eventbridge","#permissions","#cross-account","#security","#organizations"]
audience: ["cloud-architect","security-lead","platform-owner"]
previous: "[[Lambda Quarantine Actions]]"
next: "[[Security Automation Deployment Summary]]"
importance: "5"
urgency: "4"
complexity: "3"
priority: 3.5
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-11-10"
created_date: "2025-11-10"
created_time: "14:52"
---

### The Hook (Self-awareness)

summary:: Event Bus permission models determine who can send and receive events across accounts. Like configuring access to a secure radio channel, these models balance openness with control. Are your event buses locked down, scalable, and ready for multi-account automation?

---

### The Core Story (Structured-critical Thinking)

case_of_use:: A security automation system spans dozens of AWS accounts. Member accounts must forward risk events to a centralized EventBridge bus in the management account. What permission models ensure secure, scalable routing without manual overhead?

context:: EventBridge supports permissions scoped per account, per organization, or open to all. The `PutPermission` API and resource policies define access. Per-org scope simplifies setup and scales well. Policy size limits (~10,000 characters) affect how many accounts can be listed. Events must remain in-region. Sending accounts pay for EventBridge usage; receiving accounts pay for Lambda invocations.

**Workflow Steps:**

step_description:: Choose permission scope: per-account, per-organization, or public.
step_traceability:: Use `PutPermission` with `Principal` and `Condition` fields. Prefer `aws:PrincipalOrgID` for org-wide access.
step_result:: Scalable, secure access control for event routing.

step_description:: Inspect and validate event bus policies.
step_traceability:: Use `DescribeEventBus` and `ListPermissions`. Confirm expected principals and conditions.
step_result:: Verified access configuration with auditability.

step_description:: Monitor policy size and complexity.
step_traceability:: Track character count and number of principals. Avoid exceeding limits (~50 orgs).
step_result:: Maintainable, performant policy definitions.

step_description:: Align permissions with billing and security boundaries.
step_traceability:: Understand cost split: sender pays for events, receiver pays for targets. Scope access to trusted accounts.
step_result:: Predictable cost and reduced risk of misuse.

step_description:: Document and version permission models.
step_traceability:: Store policies in IaC templates. Use tags and comments for clarity.
step_result:: Transparent, reproducible governance setup.

---

### The Resolution (Strategic Retention)

insight:: Permission models define the trust boundary for event routing.
insight:: Org-scoped permissions simplify setup and scale securely.
insight:: Policy size limits require planning and documentation.

lessons:: Use `aws:PrincipalOrgID` for scalable org-wide access.
lessons:: Monitor policy size and validate with `DescribeEventBus`.
lessons:: Align permissions with cost and security boundaries.

thought:: thought 1 What trade-offs exist between per-account and per-org permission models?
thought:: thought 2 How do policy size limits affect scalability?
thought:: thought 3 What practices ensure secure and auditable event routing?

---

### The Toolkit (Knowledge Application)

element:: [[PutPermission API]] - Grants access to event bus for specified principals.
element:: [[aws:PrincipalOrgID]] - Condition key for org-wide access control.
element:: [[DescribeEventBus]] - Retrieves current policy and configuration.
element:: [[EventBridge Pricing]] - Sender pays for events; receiver pays for target invocation.
element:: [[Policy Size Limit]] - ~10,000 characters; ~50 orgs max.

best_practice:: Use org-scoped permissions for scalable, secure access.
best_practice:: Validate and document policies regularly.
best_practice:: Monitor policy size and align with billing boundaries.

results:: result 1 Secure, scalable event routing across AWS accounts.
results:: result 2 Simplified governance with org-wide permissions.
results:: result 3 Predictable cost and auditable access control.

pitfall:: pitfall 1 Listing accounts individually reduces scalability.
pitfall:: pitfall 2 Exceeding policy size limits breaks automation.
pitfall:: pitfall 3 Skipping validation risks unauthorized access.

---
