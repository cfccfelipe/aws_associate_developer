---
title: "[[Defense in depth blueprint]]"
category: "[[Security architecture]]"
moc: "[[Security governance]]"
moc_stage: Operate
moc_verb: layer
tags:
  - "#topic"
  - "#defenseindepth"
  - "#security"
  - "#aws"
audience:
  - developers
  - cloudarchitects
  - securityengineers
previous: "[[VPC access from Lambda]]"
next: "[[Compliance-aware data pipelines]]"
importance: "5"
urgency: "5"
complexity: "3"
priority: "4.67"
status: open
phase: draft
version: 0.1
last_review: 2025-11-23
created_date: 2025-11-23
created_time: 16:10
t_summary: "Defense in depth applies multiple layers of security controls to reduce risk. Like a castle with walls, moats, and guards, layered defenses ensure attackers must bypass multiple barriers. Reflect: do your current architectures combine preventative and detective controls effectively?"
t_case_of_use: A financial services company must protect sensitive transactions against evolving threats. Current setup relies only on IAM and encryption, leaving gaps in detection. They must implement defense in depth within one quarter. How can layered controls reduce blast radius and improve posture?
t_context: "Current design lacks detective controls and segmentation. Risks: undetected breaches, compliance failures, reputational damage. Stakeholders: developers, architects, compliance officers. Tools: IAM, Cognito, WAF, KMS, CloudTrail, Config, GuardDuty, Macie. Goal: layered security posture with preventative and detective measures."
t_step_description:
  - Apply IAM least privilege and segmentation.
  - Encrypt data at rest and in transit with KMS.
  - Enforce WAF rules at the edge.
  - Monitor activity with CloudTrail and Config.
  - Detect anomalies with GuardDuty and Macie.
t_step_traceability:
  - Prevents unauthorized access and reduces blast radius.
  - Ensures confidentiality and compliance.
  - Blocks malicious inputs before reaching APIs.
  - Provides visibility into changes and access.
  - Identifies threats and sensitive data exposure.
t_step_result:
  - Stronger preventative control.
  - Secure data lifecycle.
  - Reduced attack surface.
  - Improved governance and audit readiness.
  - Continuous detection and response.
t_insight:
  - Preventative controls reduce blast radius.
  - Detective controls identify anomalies.
t_lessons:
  - Layering improves resilience.
  - Monitoring strengthens compliance.
t_thought:
  - How can segmentation reduce blast radius in your workloads?
  - What detective tools best identify anomalies?
  - How can preventative and detective layers complement each other?
t_element:
  - "[[IAM least privilege]] - Prevent unauthorized access."
  - "[[KMS encryption]] - Secure data lifecycle."
  - "[[WAF rules]] - Block malicious inputs."
  - "[[CloudTrail/Config]] - Monitor activity."
  - "[[GuardDuty/Macie]] - Detect anomalies."
t_best_practice:
  - Apply least privilege and segmentation.
  - Encrypt data consistently.
  - Enforce WAF rules at the edge.
  - Monitor and detect anomalies continuously.
t_results: Reduced risk, improved compliance, resilient security posture.
t_pitfall:
  - Avoid relying only on preventative controls; breaches may go undetected.
  - Do not ignore detective tools; anomalies persist.
  - Avoid neglecting segmentation; blast radius increases.
---
#### The Hook (Self-awareness)

summary:: Defense in depth applies multiple layers of security controls to reduce risk. Like a castle with walls, moats, and guards, layered defenses ensure attackers must bypass multiple barriers. Reflect: do your current architectures combine preventative and detective controls effectively?

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A financial services company must protect sensitive transactions against evolving threats. Current setup relies only on IAM and encryption, leaving gaps in detection. They must implement defense in depth within one quarter. How can layered controls reduce blast radius and improve posture?

context:: Current design lacks detective controls and segmentation. Risks: undetected breaches, compliance failures, reputational damage. Stakeholders: developers, architects, compliance officers. Tools: IAM, Cognito, WAF, KMS, CloudTrail, Config, GuardDuty, Macie. Goal: layered security posture with preventative and detective measures.

**Workflow Steps:**

step_description:: Apply IAM least privilege and segmentation.  
step_traceability:: Prevents unauthorized access and reduces blast radius.  
step_result:: Stronger preventative control.

step_description:: Encrypt data at rest and in transit with KMS.  
step_traceability:: Ensures confidentiality and compliance.  
step_result:: Secure data lifecycle.

step_description:: Enforce WAF rules at the edge.  
step_traceability:: Blocks malicious inputs before reaching APIs.  
step_result:: Reduced attack surface.

step_description:: Monitor activity with CloudTrail and Config.  
step_traceability:: Provides visibility into changes and access.  
step_result:: Improved governance and audit readiness.

step_description:: Detect anomalies with GuardDuty and Macie.  
step_traceability:: Identifies threats and sensitive data exposure.  
step_result:: Continuous detection and response.

---
#### The Resolution (Strategic Retention)

insight:: Preventative controls reduce blast radius.  
insight:: Detective controls identify anomalies.  
lessons:: Layering improves resilience.  
lessons:: Monitoring strengthens compliance.

thought:: How can segmentation reduce blast radius in your workloads?  
thought:: What detective tools best identify anomalies?  
thought:: How can preventative and detective layers complement each other?

---
#### The Toolkit (Knowledge Application)

element:: [[IAM least privilege]] - Prevent unauthorized access.  
element:: [[KMS encryption]] - Secure data lifecycle.  
element:: [[WAF rules]] - Block malicious inputs.  
element:: [[CloudTrail/Config]] - Monitor activity.  
element:: [[GuardDuty/Macie]] - Detect anomalies.

best_practice:: Apply least privilege and segmentation.  
best_practice:: Encrypt data consistently.  
best_practice:: Enforce WAF rules at the edge.  
best_practice:: Monitor and detect anomalies continuously.

results:: Reduced risk, improved compliance, resilient security posture.  
pitfall:: Avoid relying only on preventative controls; breaches may go undetected.  
pitfall:: Do not ignore detective tools; anomalies persist.  
pitfall:: Avoid neglecting segmentation; blast radius increases.

---
