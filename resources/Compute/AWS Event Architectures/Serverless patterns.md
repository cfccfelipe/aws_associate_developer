---
title: Serverless patterns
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
  - "#serverless"
  - "#eventdriven"
  - "#scaling"
audience:
  - cloud architect
  - application developer
moc: AWS Event Architectures
moc_reason: part_of
moc_strength: core
previous: "[[Fargate basics]]"
next: "[[Step Functions]]"
next_reason: used_in
created_date: 2025-09-13
created_time: 15:22
t_step-name:
  - Define event sources
  - Implement functions
  - Orchestrate workflow
t_step-description:
  - Identify triggers like S3 uploads, API calls, or schedule events.
  - Write Lambda functions for each discrete task.
  - Use Step Functions to coordinate tasks and handle retries.
t_step-importance:
  - Establishes reactive architecture.
  - Modularizes logic and improves maintainability.
  - Adds reliability and structure.
t_step-result:
  - Clear event map.
  - Functions ready for deployment.
  - Managed workflow with visibility.
t_step-pitfalls:
  - Overlooking edge cases or failure paths.
  - Overloading functions with multiple responsibilities.
  - Missing error handling or timeout logic.
t_step-traceability:
  - EventBridge rules, S3 notifications.
  - Function code, IAM role.
  - State machine definition, execution logs.
t_step-example:
  - S3 `putObject` triggers Lambda.
  - "`processOrder()` Lambda triggered by API Gateway."
  - Order fulfillment workflow with three Lambda steps.
t_context: Serverless patterns define how applications are built using managed services that automatically scale, respond to events, and eliminate infrastructure management. These patterns are ideal for stateless, short-lived, and event-driven workloads, enabling rapid development and operational efficiency.
t_summary: Serverless patterns are ways to build apps that run only when needed. You don’t manage servers—they scale automatically and stop when done, saving time and money.
t_element:
  - Lambda Functions – Stateless compute triggered by events.
  - EventBridge – Event bus for routing and filtering events.
  - API Gateway – Frontend for serverless APIs.
  - DynamoDB – Scalable NoSQL database for serverless apps.
  - S3 – Object storage for static assets and triggers.
  - Step Functions – Orchestration of serverless workflows.
  - IAM Roles – Permissions for serverless components.
t_case_of_use:
  - Build a REST API using API Gateway and Lambda.
  - Trigger image processing when a file is uploaded to S3.
  - Automate business workflows using Step Functions and Lambda.
t_example: An e-commerce site uses serverless patterns to process orders, update inventory, and send notifications—all triggered by events and scaled automatically.
t_choice: Use serverless for stateless, event-driven workloads.
t_judgment: Decide whether latency, cold starts, or execution limits affect suitability.
t_alternative: Use containers or EC2 for long-running or stateful tasks.
t_insight: Serverless patterns reduce operational overhead and accelerate delivery.
t_lesson: Event-driven design enables modular, scalable architectures.
t_best_practice:
  - Keep functions small and focused on single tasks.
  - Use environment variables and Parameter Store for configuration.
  - Monitor with CloudWatch and enable structured logging.
t_pitfall:
  - Cold starts can impact latency-sensitive applications.
  - Execution time limits may restrict long-running tasks.
  - Overuse of synchronous calls reduces scalability.
t_results:
  - Applications scale automatically and respond to events in real time.
  - Reduced infrastructure management and faster deployment cycles.
  - Cost aligned with actual usage and value delivered.
t_challenge:
  - Designing loosely coupled, event-driven systems.
  - Managing permissions and security boundaries across services.
  - Debugging distributed workflows and tracing events.
---

### Context

context:: Serverless patterns define how applications are built using managed services that automatically scale, respond to events, and eliminate infrastructure management. These patterns are ideal for stateless, short-lived, and event-driven workloads, enabling rapid development and operational efficiency.

### Summary

summary:: Serverless patterns are ways to build apps that run only when needed. You don’t manage servers—they scale automatically and stop when done, saving time and money.

### Elements

element:: Lambda Functions – Stateless compute triggered by events.
element:: EventBridge – Event bus for routing and filtering events.
element:: API Gateway – Frontend for serverless APIs.
element:: DynamoDB – Scalable NoSQL database for serverless apps.
element:: S3 – Object storage for static assets and triggers.
element:: Step Functions – Orchestration of serverless workflows.
element:: IAM Roles – Permissions for serverless components.

### Cases of Use

case_of_use:: Build a REST API using API Gateway and Lambda.
case_of_use:: Trigger image processing when a file is uploaded to S3.
case_of_use:: Automate business workflows using Step Functions and Lambda.

example:: An e-commerce site uses serverless patterns to process orders, update inventory, and send notifications—all triggered by events and scaled automatically.

### Decision-Making

choice:: Use serverless for stateless, event-driven workloads.
judgment:: Decide whether latency, cold starts, or execution limits affect suitability.
alternative:: Use containers or EC2 for long-running or stateful tasks.

### Takeaways

insight:: Serverless patterns reduce operational overhead and accelerate delivery.
lesson:: Event-driven design enables modular, scalable architectures.

### Best Practices

best_practice:: Keep functions small and focused on single tasks.
best_practice:: Use environment variables and Parameter Store for configuration.
best_practice:: Monitor with CloudWatch and enable structured logging.

### Pitfalls

pitfall:: Cold starts can impact latency-sensitive applications.
pitfall:: Execution time limits may restrict long-running tasks.
pitfall:: Overuse of synchronous calls reduces scalability.

### Expected Results

results:: Applications scale automatically and respond to events in real time.
results:: Reduced infrastructure management and faster deployment cycles.
results:: Cost aligned with actual usage and value delivered.

### Challenges

challenge:: Designing loosely coupled, event-driven systems.
challenge:: Managing permissions and security boundaries across services.
challenge:: Debugging distributed workflows and tracing events.

### Steps Workflow

- step-name:: Define event sources
  - step-description:: Identify triggers like S3 uploads, API calls, or schedule events.
  - step-importance:: Establishes reactive architecture.
  - step-result:: Clear event map.
  - step-pitfalls:: Overlooking edge cases or failure paths.
  - step-traceability:: EventBridge rules, S3 notifications.
  - step-example:: S3 `putObject` triggers Lambda.

- step-name:: Implement functions
  - step-description:: Write Lambda functions for each discrete task.
  - step-importance:: Modularizes logic and improves maintainability.
  - step-result:: Functions ready for deployment.
  - step-pitfalls:: Overloading functions with multiple responsibilities.
  - step-traceability:: Function code, IAM role.
  - step-example:: `processOrder()` Lambda triggered by API Gateway.

- step-name:: Orchestrate workflow
  - step-description:: Use Step Functions to coordinate tasks and handle retries.
  - step-importance:: Adds reliability and structure.
  - step-result:: Managed workflow with visibility.
  - step-pitfalls:: Missing error handling or timeout logic.
  - step-traceability:: State machine definition, execution logs.
  - step-example:: Order fulfillment workflow with three Lambda steps.

### Reference

[[AWS Docs]] - [[Serverless Application Patterns]]

### Glossary

[[Serverless]]: Cloud model where infrastructure is managed by provider  
[[Event-driven]]: Architecture triggered by changes or actions  
[[Cold Start]]: Delay when function is invoked after idle period

### Concepts

[[Reactive architecture]]  
[[Function orchestration]]  
[[Stateless execution]]
