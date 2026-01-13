---
title: Compute primitives
type: concept
importance: high
complexity: medium
priority: NaN
urgency: high
category: AWS Compute
status:
  - open
  - done
phase: draft
version: 0.1
last_review: 2025-09-13
tags:
  - "#topic"
  - "#compute"
  - "#architecture"
  - "#decision"
audience:
  - cloud architect
  - technical strategist
moc: AWS Compute Domain
moc_reason: starter
moc_strength: core
previous: "[[AWS Cloud Map]]"
next: "[[EC2 fundamentals]]"
next_reason: leads_to
created_date: 2025-09-13
created_time: 15:07
t_step-name:
  - Identify workload traits
  - Map primitives to traits
  - Validate integration
t_step-description:
  - Define statefulness, lifecycle, latency, and control requirements.
  - Match EC2, containers, serverless to workload needs.
  - Ensure primitive works with storage, networking, and monitoring.
t_step-importance:
  - Aligns primitive to workload.
  - Ensures fit-for-purpose deployment.
  - Prevents runtime issues.
t_step-result:
  - Clear primitive selection criteria.
  - Primitive selected.
  - Deployment-ready architecture.
t_step-pitfalls:
  - Overlooking hidden dependencies.
  - Choosing based on familiarity, not fit.
  - Missing IAM or VPC configs.
t_step-traceability:
  - Architecture decision log.
  - Decision matrix.
  - Integration checklist.
t_step-example:
  - Stateful app with custom drivers → EC2.
  - Event-driven → serverless.
  - Container with EFS mount and CloudWatch logging.
t_context: Compute primitives are the foundational building blocks for deploying workloads in AWS. They define how applications interact with infrastructure, scale, and manage state. Choosing the right primitive—EC2, containers, or serverless—depends on workload traits like latency, lifecycle, and operational control.
t_summary: Compute primitives are the basic ways to run applications in the cloud. You can choose virtual machines, containers, or serverless functions depending on how your app works and what it needs.
t_element:
  - EC2 – Virtual machines with full OS control, ideal for stateful and long-running workloads.
  - Containers – Lightweight, fast-starting units of code with dependencies, suited for microservices and stateless apps.
  - Serverless – Event-driven functions that scale automatically and run for short durations.
t_case_of_use:
  - EC2 for legacy applications requiring OS-level access and persistent storage.
  - Containers for scalable microservices with shared host OS.
  - Serverless for real-time data processing triggered by events.
t_example: A video encoding pipeline uses EC2 for GPU workloads, containers for orchestration, and serverless for metadata tagging.
t_choice:
  - Select primitive based on workload statefulness and lifecycle.
  - Evaluate latency sensitivity and scaling needs.
t_judgment: Decide between operational control (EC2) vs abstraction (serverless).
t_alternative: Use hybrid models combining primitives for different layers.
t_insight: Each primitive has trade-offs in control, cost, and scalability.
t_lesson: Matching workload traits to primitives improves performance and cost-efficiency.
t_best_practice:
  - Use EC2 for full control and complex networking.
  - Use containers for portability and modularity.
  - Use serverless for rapid deployment and event-driven logic.
t_pitfall:
  - Misaligned primitive choice leads to overprovisioning or underperformance.
  - Ignoring statefulness can cause data loss in serverless or containers.
t_results:
  - Workload runs on optimal infrastructure with aligned scaling and cost.
  - Simplified operations and improved resource utilization.
t_challenge:
  - Balancing control vs abstraction.
  - Integrating primitives in hybrid architectures.
  - Estimating cost across models.
---

### Context

context:: Compute primitives are the foundational building blocks for deploying workloads in AWS. They define how applications interact with infrastructure, scale, and manage state. Choosing the right primitive—EC2, containers, or serverless—depends on workload traits like latency, lifecycle, and operational control.

### Summary

summary:: Compute primitives are the basic ways to run applications in the cloud. You can choose virtual machines, containers, or serverless functions depending on how your app works and what it needs.

### Elements

element:: EC2 – Virtual machines with full OS control, ideal for stateful and long-running workloads.
element:: Containers – Lightweight, fast-starting units of code with dependencies, suited for microservices and stateless apps.
element:: Serverless – Event-driven functions that scale automatically and run for short durations.

### Cases of Use

case_of_use:: EC2 for legacy applications requiring OS-level access and persistent storage.
case_of_use:: Containers for scalable microservices with shared host OS.
case_of_use:: Serverless for real-time data processing triggered by events.

example:: A video encoding pipeline uses EC2 for GPU workloads, containers for orchestration, and serverless for metadata tagging.

### Decision-Making

choice:: Select primitive based on workload statefulness and lifecycle.
choice:: Evaluate latency sensitivity and scaling needs.
judgment:: Decide between operational control (EC2) vs abstraction (serverless).
alternative:: Use hybrid models combining primitives for different layers.

### Takeaways

insight:: Each primitive has trade-offs in control, cost, and scalability.
lesson:: Matching workload traits to primitives improves performance and cost-efficiency.

### Best Practices

best_practice:: Use EC2 for full control and complex networking.
best_practice:: Use containers for portability and modularity.
best_practice:: Use serverless for rapid deployment and event-driven logic.

### Pitfalls

pitfall:: Misaligned primitive choice leads to overprovisioning or underperformance.
pitfall:: Ignoring statefulness can cause data loss in serverless or containers.

### Expected Results

results:: Workload runs on optimal infrastructure with aligned scaling and cost.
results:: Simplified operations and improved resource utilization.

### Challenges

challenge:: Balancing control vs abstraction.
challenge:: Integrating primitives in hybrid architectures.
challenge:: Estimating cost across models.

### Steps Workflow

- step-name:: Identify workload traits
  - step-description:: Define statefulness, lifecycle, latency, and control requirements.
  - step-importance:: Aligns primitive to workload.
  - step-result:: Clear primitive selection criteria.
  - step-pitfalls:: Overlooking hidden dependencies.
  - step-traceability:: Architecture decision log.
  - step-example:: Stateful app with custom drivers → EC2.

- step-name:: Map primitives to traits
  - step-description:: Match EC2, containers, serverless to workload needs.
  - step-importance:: Ensures fit-for-purpose deployment.
  - step-result:: Primitive selected.
  - step-pitfalls:: Choosing based on familiarity, not fit.
  - step-traceability:: Decision matrix.
  - step-example:: Event-driven → serverless.

- step-name:: Validate integration
  - step-description:: Ensure primitive works with storage, networking, and monitoring.
  - step-importance:: Prevents runtime issues.
  - step-result:: Deployment-ready architecture.
  - step-pitfalls:: Missing IAM or VPC configs.
  - step-traceability:: Integration checklist.
  - step-example:: Container with EFS mount and CloudWatch logging.

### Reference

[[AWS Docs]] - [[Compute Options Overview]]

### Glossary

[[Compute primitive]]: Foundational method to run workloads in cloud  
[[Stateful workload]]: Application that maintains data across sessions  
[[Event-driven]]: Triggered by external signals or changes

### Concepts

[[Workload lifecycle]]  
[[Infrastructure abstraction]]  
[[Hybrid compute models]]
