---
title: "[[Serverless anti-patterns]]"
category: "[[Architecture pitfalls]]"
moc: "[[Design missteps]]"
moc_stage: Review
moc_verb: avoid
tags:
  - "#topic"
  - "#serverless"
  - "#architecture"
  - "#antipatterns"
audience:
  - cloud architects
  - developers
  - devops
previous: "[[Hybrid integration patterns]]"
next: "[[Lambda vs Fargate]]"
importance: "5"
urgency: "5"
complexity: "2"
priority: 3.7
status: open
phase: draft
version: 0.1
last_review: 2025-11-23
created_date: 2025-11-23
created_time: 08:12
t_summary: "Serverless anti-patterns are the traps that undermine scalability, cost efficiency, and resilience. Think of them as potholes on a highway: easy to overlook until they cause damage. Reflect: are your architectures free of hidden anti-patterns, or are they silently eroding performance and reliability?"
t_case_of_use: A startup migrates to serverless but faces ballooning costs and unpredictable latency. How can identifying anti-patterns prevent these issues?
t_context: "The startup’s priorities are scalability, cost control, and reliability. Risks include runaway costs, throttling errors, and brittle workflows. Stakeholders: developers, architects, finance teams. Tools: CloudWatch, X-Ray, DynamoDB, Lambda. Guiding question: which anti-patterns must be avoided to ensure sustainable serverless adoption?"
t_step_description:
  - Avoid monolithic Lambdas.
  - Prevent synchronous chaining of Lambdas.
  - Don’t ignore idempotency.
  - Avoid over-reliance on `$LATEST`.
  - Monitor costs continuously.
t_step_traceability:
  - Large functions with multiple responsibilities increase cold starts and complexity.
  - Sync chains amplify latency and error propagation.
  - Lack of idempotency causes duplicate side effects during retries.
  - Deploying directly to `$LATEST` risks instability and rollback failures.
  - Unmonitored workloads can silently accumulate costs.
t_step_result:
  - Modular, maintainable functions with faster execution.
  - Decoupled workflows with async queues or Step Functions.
  - Reliable, fault-tolerant execution.
  - Safer deployments with versioning and aliases.
  - Predictable, optimized expenses.
t_insight:
  - Monolithic Lambdas undermine scalability and maintainability.
  - Synchronous chaining amplifies latency and fragility.
  - Idempotency is essential for reliable retries.
  - Versioning prevents rollback failures.
t_lessons:
  - Always modularize functions for clarity.
  - Use async queues or Step Functions instead of sync chains.
  - Monitor costs proactively with CloudWatch and Cost Explorer.
t_thought:
  - Which of your functions risk becoming monolithic?
  - How can async orchestration replace sync chains in your workflows?
  - What safeguards ensure idempotency in your system?
t_element:
  - "[[Monolithic Lambda]] - Large, multi-purpose functions."
  - "[[Synchronous chaining]] - Direct Lambda-to-Lambda calls."
  - "[[Idempotency]] - Prevents duplicate side effects."
  - "[[Versioning and aliases]] - Safer deployments and rollbacks."
  - "[[Cost monitoring]] - CloudWatch and Cost Explorer for visibility."
t_best_practice:
  - Modularize Lambdas for clarity and scalability.
  - Use async queues or Step Functions for orchestration.
  - Enforce idempotency in all critical workflows.
  - Deploy with versions and aliases, not `$LATEST`.
t_results:
  - Sustainable, scalable serverless adoption.
  - Reduced latency and error propagation.
  - Predictable, optimized costs.
t_pitfall:
  - Building monolithic Lambdas.
  - Chaining Lambdas synchronously.
  - Ignoring idempotency in retries.
  - Deploying directly to `$LATEST`.
---

### The Hook (Self-awareness)

summary:: Serverless anti-patterns are the traps that undermine scalability, cost efficiency, and resilience. Think of them as potholes on a highway: easy to overlook until they cause damage. Reflect: are your architectures free of hidden anti-patterns, or are they silently eroding performance and reliability?

---

### The Core Story (Structured-critical Thinking)

case_of_use:: A startup migrates to serverless but faces ballooning costs and unpredictable latency. How can identifying anti-patterns prevent these issues?

context:: The startup’s priorities are scalability, cost control, and reliability. Risks include runaway costs, throttling errors, and brittle workflows. Stakeholders: developers, architects, finance teams. Tools: CloudWatch, X-Ray, DynamoDB, Lambda. Guiding question: which anti-patterns must be avoided to ensure sustainable serverless adoption?

**Workflow Steps:**

step_description:: Avoid monolithic Lambdas.  
step_traceability:: Large functions with multiple responsibilities increase cold starts and complexity.  
step_result:: Modular, maintainable functions with faster execution.

step_description:: Prevent synchronous chaining of Lambdas.  
step_traceability:: Sync chains amplify latency and error propagation.  
step_result:: Decoupled workflows with async queues or Step Functions.

step_description:: Don’t ignore idempotency.  
step_traceability:: Lack of idempotency causes duplicate side effects during retries.  
step_result:: Reliable, fault-tolerant execution.

step_description:: Avoid over-reliance on `$LATEST`.  
step_traceability:: Deploying directly to `$LATEST` risks instability and rollback failures.  
step_result:: Safer deployments with versioning and aliases.

step_description:: Monitor costs continuously.  
step_traceability:: Unmonitored workloads can silently accumulate costs.  
step_result:: Predictable, optimized expenses.

---

### The Resolution (Strategic Retention)

insight:: Monolithic Lambdas undermine scalability and maintainability.  
insight:: Synchronous chaining amplifies latency and fragility.  
insight:: Idempotency is essential for reliable retries.  
insight:: Versioning prevents rollback failures.  

lessons:: Always modularize functions for clarity.  
lessons:: Use async queues or Step Functions instead of sync chains.  
lessons:: Monitor costs proactively with CloudWatch and Cost Explorer.  

thought:: Which of your functions risk becoming monolithic?  
thought:: How can async orchestration replace sync chains in your workflows?  
thought:: What safeguards ensure idempotency in your system?  

---

### The Toolkit (Knowledge Application)

element:: [[Monolithic Lambda]] - Large, multi-purpose functions.  
element:: [[Synchronous chaining]] - Direct Lambda-to-Lambda calls.  
element:: [[Idempotency]] - Prevents duplicate side effects.  
element:: [[Versioning and aliases]] - Safer deployments and rollbacks.  
element:: [[Cost monitoring]] - CloudWatch and Cost Explorer for visibility.  

best_practice:: Modularize Lambdas for clarity and scalability.  
best_practice:: Use async queues or Step Functions for orchestration.  
best_practice:: Enforce idempotency in all critical workflows.  
best_practice:: Deploy with versions and aliases, not `$LATEST`.  

results:: Sustainable, scalable serverless adoption.  
results:: Reduced latency and error propagation.  
results:: Predictable, optimized costs.  

pitfall:: Building monolithic Lambdas.  
pitfall:: Chaining Lambdas synchronously.  
pitfall:: Ignoring idempotency in retries.  
pitfall:: Deploying directly to `$LATEST`.  

---
