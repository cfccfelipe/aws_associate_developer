---
title: "[[Security compliance patterns]]"
category: "[[Cloud security]]"
moc: "[[Governance controls]]"
moc_stage: Plan
moc_verb: prioritize
tags:
  - "#topic"
  - "#security"
  - "#compliance"
  - "#aws"
  - dva
audience:
  - security engineers
  - cloud architects
  - auditors
previous: "[[Polyglot persistence]]"
next: "[[Cost optimization levers]]"
importance: "5"
urgency: "5"
complexity: "3"
priority: 3.8
status: open
phase: draft
version: 0.1
last_review: 2025-11-23
created_date: 2025-11-23
created_time: 08:09
t_summary: "Security compliance patterns ensure serverless systems meet regulatory and organizational standards. Think of them as the seatbelts of cloud architecture: invisible when everything works, but critical when risks arise. Reflect: are your workloads proactively aligned with compliance frameworks, or do you scramble to fix gaps after audits?"
t_case_of_use: A healthcare provider must process patient data under HIPAA regulations using serverless services. How can compliance patterns ensure both innovation and regulatory adherence?
t_context: "The provider’s priorities are patient privacy, audit readiness, and operational agility. Risks include data breaches, regulatory fines, and reputational damage. Stakeholders: security engineers, compliance officers, developers. Tools: IAM, KMS, CloudTrail, Config, Shield. Guiding question: how can compliance patterns be embedded into serverless workflows?"
t_step_description:
  - Enforce least privilege with IAM policies.
  - Encrypt data at rest and in transit.
  - Enable logging and auditing.
  - Apply compliance frameworks.
t_step_traceability:
  - IAM roles restrict access to sensitive data; Access Analyzer validates permissions.
  - KMS manages encryption keys; TLS ensures secure communication.
  - CloudTrail records API calls; Config tracks resource changes.
  - AWS Artifact provides compliance reports; Shield and WAF protect against attacks.
t_step_result:
  - Reduced attack surface and controlled access.
  - Protected patient data across storage and transmission.
  - Audit-ready environment with traceability.
  - Verified adherence to HIPAA and other standards.
t_insight:
  - Compliance must be proactive, not reactive.
  - Encryption and least privilege are foundational.
  - Logging and auditing ensure accountability.
t_lessons:
  - Always embed compliance checks into workflows.
  - Use AWS Artifact for audit evidence.
  - Monitor IAM policies continuously with Access Analyzer.
t_thought:
  - How can compliance frameworks be embedded into your current workflows?
  - What encryption strategies protect sensitive data in your systems?
  - How often do you review audit logs for anomalies?
t_element:
  - "[[IAM]] - Enforces least privilege access."
  - "[[KMS]] - Manages encryption keys."
  - "[[CloudTrail]] - Records API calls for auditing."
  - "[[Config]] ;; Tracks resource changes for compliance."
  - "[[Shield/WAF]] ;; Protects against DDoS and web attacks."
t_best_practice:
  - Enforce least privilege with IAM policies.
  - Encrypt all sensitive data at rest and in transit.
  - Enable logging and auditing for accountability.
t_results:
  - Audit-ready, compliant serverless workflows.
  - Reduced risk of breaches and fines.
  - Increased trust with regulators and customers.
t_pitfall:
  - Treating compliance as an afterthought.
  - Ignoring encryption for non-obvious sensitive data.
  - Failing to monitor IAM policies continuously.
---

### The Hook (Self-awareness)

summary:: Security compliance patterns ensure serverless systems meet regulatory and organizational standards. Think of them as the seatbelts of cloud architecture: invisible when everything works, but critical when risks arise. Reflect: are your workloads proactively aligned with compliance frameworks, or do you scramble to fix gaps after audits?

---

### The Core Story (Structured-critical Thinking)

case_of_use:: A healthcare provider must process patient data under HIPAA regulations using serverless services. How can compliance patterns ensure both innovation and regulatory adherence?

context:: The provider’s priorities are patient privacy, audit readiness, and operational agility. Risks include data breaches, regulatory fines, and reputational damage. Stakeholders: security engineers, compliance officers, developers. Tools: IAM, KMS, CloudTrail, Config, Shield. Guiding question: how can compliance patterns be embedded into serverless workflows?

**Workflow Steps:**

step_description:: Enforce least privilege with IAM policies.  
step_traceability:: IAM roles restrict access to sensitive data; Access Analyzer validates permissions.  
step_result:: Reduced attack surface and controlled access.

step_description:: Encrypt data at rest and in transit.  
step_traceability:: KMS manages encryption keys; TLS ensures secure communication.  
step_result:: Protected patient data across storage and transmission.

step_description:: Enable logging and auditing.  
step_traceability:: CloudTrail records API calls; Config tracks resource changes.  
step_result:: Audit-ready environment with traceability.

step_description:: Apply compliance frameworks.  
step_traceability:: AWS Artifact provides compliance reports; Shield and WAF protect against attacks.  
step_result:: Verified adherence to HIPAA and other standards.

---

### The Resolution (Strategic Retention)

insight:: Compliance must be proactive, not reactive.  
insight:: Encryption and least privilege are foundational.  
insight:: Logging and auditing ensure accountability.  

lessons:: Always embed compliance checks into workflows.  
lessons:: Use AWS Artifact for audit evidence.  
lessons:: Monitor IAM policies continuously with Access Analyzer.  

thought:: How can compliance frameworks be embedded into your current workflows?  
thought:: What encryption strategies protect sensitive data in your systems?  
thought:: How often do you review audit logs for anomalies?  

---

### The Toolkit (Knowledge Application)

element:: [[IAM]] - Enforces least privilege access.  
element:: [[KMS]] ;; Manages encryption keys.  
element:: [[CloudTrail]] ;; Records API calls for auditing.  
element:: [[Config]] ;; Tracks resource changes for compliance.  
element:: [[AWS Artifact]] ;; Provides compliance documentation.  
element:: [[Shield/WAF]] ;; Protects against DDoS and web attacks.  

best_practice:: Enforce least privilege with IAM policies.  
best_practice:: Encrypt all sensitive data at rest and in transit.  
best_practice:: Enable logging and auditing for accountability.  

results:: Audit-ready, compliant serverless workflows.  
results:: Reduced risk of breaches and fines.  
results:: Increased trust with regulators and customers.  

pitfall:: Treating compliance as an afterthought.  
pitfall:: Ignoring encryption for non-obvious sensitive data.  
pitfall:: Failing to monitor IAM policies continuously.  

---
