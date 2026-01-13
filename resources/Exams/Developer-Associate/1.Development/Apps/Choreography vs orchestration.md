---
title: "[[Choreography vs orchestration]]"
category: "[[Cloud architecture]]"
moc: "[[Architecture foundations]]"
moc_stage: Plan
moc_verb: explore
tags:
  - "#topic"
  - "#choreography"
  - "#orchestration"
  - "#eventdriven"
  - dva
audience:
  - developers
  - cloudarchitects
  - systemdesigners
previous: "[[Well-architected operational excellence]]"
next: "[[Idempotency in serverless]]"
importance: "4"
urgency: "4"
complexity: "2"
priority: 3
status: open
phase: draft
version: 0.1
last_review: 2025-11-23
created_date: 2025-11-23
created_time: 15:57
t_summary: "Choreography and orchestration;; are two patterns for coordinating distributed systems. Choreography is like a dance where each participant reacts to cues independently, while orchestration is like a conductor guiding the entire symphony. Reflect: does your system need autonomous reactions or centralized control?"
t_case_of_use: A healthcare platform must coordinate patient data updates across multiple services. Some updates require strict sequencing, while others can be loosely coupled. How can choreography and orchestration be applied to balance autonomy and control?
t_context: "Current design struggles with visibility and error handling. Risks: inconsistent patient records, compliance issues. Stakeholders: developers, compliance officers, product managers. Tools: Step Functions, EventBridge, SNS, SQS. Goal: reliable coordination with clear error management."
t_step_description:
  - Apply choreography for loosely coupled services using EventBridge.
  - Use orchestration with Step Functions for complex workflows.
  - Combine both patterns in hybrid designs.
  - Monitor workflows with CloudWatch and X-Ray.
t_step_traceability:
  - Distributed reactions reduce dependencies and increase agility.
  - Centralized control manages retries, branching, and timeouts.
  - EventBridge coordinates state changes, Step Functions handle complex flows.
  - Observability ensures compliance and error detection.
t_step_result:
  - Autonomous services with minimal coupling.
  - Reliable execution of critical sequences.
  - Balanced visibility and flexibility.
  - Transparent operations and improved trust.
t_insight:
  - Choreography;; enables autonomy and agility.
  - Orchestration;; provides visibility and control.
t_lessons:
  - Hybrid patterns balance flexibility and reliability.
  - Monitoring ensures compliance and resilience.
t_thought:
  - Which workflows in your system require strict sequencing?
  - How can choreography reduce coupling in your architecture?
  - What hybrid design balances visibility and autonomy?
t_element:
  - "[[Step Functions]];; - Centralized orchestration for complex workflows."
  - "[[EventBridge]];; - Distributed event bus for choreography."
  - "[[SNS/SQS]];; - Messaging backbone for decoupling."
  - "[[CloudWatch/X-Ray]] - Observability for workflows."
t_best_practice:
  - Use choreography for loosely coupled services.
  - Apply orchestration for complex, error-prone workflows.
  - Combine both for hybrid resilience.
t_results: Balanced coordination, improved visibility, resilient workflows.
t_pitfall:
  - Avoid using only choreography for complex flows; errors may go unnoticed.
  - Do not over-centralize orchestration; it reduces agility.
  - Avoid neglecting observability; compliance risks increase.
---
#### The Hook (Self-awareness)

summary:: Choreography and orchestration;; are two patterns for coordinating distributed systems. Choreography is like a dance where each participant reacts to cues independently, while orchestration is like a conductor guiding the entire symphony. Reflect: does your system need autonomous reactions or centralized control?

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A healthcare platform must coordinate patient data updates across multiple services. Some updates require strict sequencing, while others can be loosely coupled. How can choreography and orchestration be applied to balance autonomy and control?

context:: Current design struggles with visibility and error handling. Risks: inconsistent patient records, compliance issues. Stakeholders: developers, compliance officers, product managers. Tools: Step Functions, EventBridge, SNS, SQS. Goal: reliable coordination with clear error management.

**Workflow Steps:**

step_description:: Apply choreography for loosely coupled services using EventBridge.  
step_traceability:: Distributed reactions reduce dependencies and increase agility.  
step_result:: Autonomous services with minimal coupling.

step_description:: Use orchestration with Step Functions for complex workflows.  
step_traceability:: Centralized control manages retries, branching, and timeouts.  
step_result:: Reliable execution of critical sequences.

step_description:: Combine both patterns in hybrid designs.  
step_traceability:: EventBridge coordinates state changes, Step Functions handle complex flows.  
step_result:: Balanced visibility and flexibility.

step_description:: Monitor workflows with CloudWatch and X-Ray.  
step_traceability:: Observability ensures compliance and error detection.  
step_result:: Transparent operations and improved trust.

---
#### The Resolution (Strategic Retention)

insight:: Choreography;; enables autonomy and agility.  
insight:: Orchestration;; provides visibility and control.  
lessons:: Hybrid patterns balance flexibility and reliability.  
lessons:: Monitoring ensures compliance and resilience.

thought:: Which workflows in your system require strict sequencing?  
thought:: How can choreography reduce coupling in your architecture?  
thought:: What hybrid design balances visibility and autonomy?

---
#### The Toolkit (Knowledge Application)

element:: [[Step Functions]];; - Centralized orchestration for complex workflows.  
element:: [[EventBridge]];; - Distributed event bus for choreography.  
element:: [[SNS/SQS]];; - Messaging backbone for decoupling.  
element:: [[CloudWatch/X-Ray]] - Observability for workflows.

best_practice:: Use choreography for loosely coupled services.  
best_practice:: Apply orchestration for complex, error-prone workflows.  
best_practice:: Combine both for hybrid resilience.

results:: Balanced coordination, improved visibility, resilient workflows.  
pitfall:: Avoid using only choreography for complex flows; errors may go unnoticed.  
pitfall:: Do not over-centralize orchestration; it reduces agility.  
pitfall:: Avoid neglecting observability; compliance risks increase.

---
