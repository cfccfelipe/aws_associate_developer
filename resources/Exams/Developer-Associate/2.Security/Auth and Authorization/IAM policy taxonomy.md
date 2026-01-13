---
title: "[[IAM policy taxonomy]]"
category: "[[Access control]]"
moc: "[[IAM foundations]]"
moc_stage: "Plan"
moc_verb: "map"
tags: ["#topic","#iam","#policies","#accesscontrol"]
audience: ["developers","cloudarchitects","securityengineers"]
previous: "[[Choreography vs orchestration]]"
next: "[[Roles and federation flows]]"
importance: "5"
urgency: "5"
complexity: "2"
priority: "4.67"
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-11-23"
created_date: "2025-11-23"
created_time: "16:27"

---
#### The Hook (Self-awareness)

summary:: IAM policy taxonomy defines how permissions are structured and enforced across AWS accounts. Like different keys opening specific doors, identity-based, resource-based, and boundary policies determine who can access what. Reflect: do your current IAM policies balance flexibility with governance?

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A fintech company faces audit findings due to overly permissive IAM policies. They must restructure policies within one month to enforce least privilege. How can IAM policy taxonomy guide governance and compliance?

context:: Current setup uses AWS-managed policies without boundaries, exposing accounts to risk. Stakeholders: developers, security engineers, compliance officers. Tools: IAM identity-based policies, resource-based policies, permission boundaries, SCPs. Risks: unauthorized access, compliance violations, audit failures. Goal: enforce least privilege and governance.

**Workflow Steps:**

step_description:: Apply identity-based policies to users, groups, and roles.  
step_traceability:: Grants permissions directly to identities.  
step_result:: Clear, traceable access control.

step_description:: Use resource-based policies for cross-account access.  
step_traceability:: Policies attach directly to resources.  
step_result:: Controlled sharing without identity sprawl.

step_description:: Define permission boundaries for scoped roles.  
step_traceability:: Boundaries cap maximum permissions.  
step_result:: Prevents privilege escalation.

step_description:: Apply Service Control Policies (SCPs) across accounts.  
step_traceability:: SCPs enforce guardrails at organizational level.  
step_result:: Centralized governance.

step_description:: Differentiate AWS-managed vs customer-managed policies.  
step_traceability:: Managed policies simplify use but may be broad.  
step_result:: Tailored governance with custom policies.

---
#### The Resolution (Strategic Retention)

insight:: Identity-based policies grant direct permissions.  
insight:: Resource-based policies enable controlled sharing.  
lessons:: Permission boundaries prevent privilege escalation.  
lessons:: SCPs enforce organizational guardrails.  
lessons:: Custom policies improve governance.

thought:: Which identities in your system require scoped boundaries?  
thought:: How can resource-based policies simplify cross-account access?  
thought:: What SCPs enforce least privilege across accounts?  
thought:: When should you replace AWS-managed policies with custom ones?

---
#### The Toolkit (Knowledge Application)

element:: [[Identity-based policies]] - Attach to users, groups, roles.  
element:: [[Resource-based policies]] - Attach directly to resources.  
element:: [[Permission boundaries]] - Cap maximum permissions.  
element:: [[Service Control Policies]] - Enforce org-wide guardrails.  
element:: [[AWS-managed vs customer-managed policies]] - Differentiate governance strategies.

best_practice:: Use permission boundaries for scoped roles.  
best_practice:: Apply SCPs for organizational governance.  
best_practice:: Replace broad AWS-managed policies with custom ones.  
best_practice:: Monitor policies for compliance.

results:: Least privilege enforcement, improved governance, audit readiness.  
pitfall:: Avoid overly permissive managed policies; they expose risks.  
pitfall:: Do not ignore boundaries; privilege escalation occurs.  
pitfall:: Avoid neglecting SCPs; governance gaps persist.

---
