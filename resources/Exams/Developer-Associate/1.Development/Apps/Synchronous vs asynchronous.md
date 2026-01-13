---
title: "[[Synchronous vs asynchronous]]"
category: "[[Application design]]"
moc: "[[Reliability patterns]]"
moc_stage: Operate
moc_verb: validate
tags:
  - "#topic"
  - "#synchronous"
  - "#asynchronous"
  - "#awsdesign"
  - dva
audience:
  - developers
  - cloudarchitects
  - apiowners
previous: "[[Idempotency in serverless]]"
next: "[[Stateful vs stateless]]"
importance: "4"
urgency: "4"
complexity: "2"
priority: "4.0"
status: open
phase: draft
version: 0.1
last_review: 2025-11-23
created_date: 2025-11-23
created_time: 16:01
t_summary: "Synchronous;; APIs provide immediate responses, while asynchronous flows persist work for later processing. Like ordering coffee: synchronous is waiting at the counter, asynchronous is getting a text when it’s ready. Reflect: do your workloads demand instant responses or can they tolerate eventual completion?"
t_case_of_use: A financial service must process transactions instantly but can batch fraud detection asynchronously. They need to balance responsiveness and reliability. How can synchronous and asynchronous patterns be applied effectively?
t_context: "Customer APIs require immediate confirmation, while fraud detection can run in the background. Risks: poor customer experience if synchronous APIs are slow, or missed fraud if async workflows fail. Tools: API Gateway, Lambda, SQS, Step Functions. Stakeholders: developers, compliance, product owners."
t_step_description:
  - Implement synchronous APIs with API Gateway → Lambda → DynamoDB.
  - Offload fraud detection to asynchronous workflows with SQS and Step Functions.
  - Configure retries and DLQs for async tasks.
  - Monitor latency and throughput metrics.
t_step_traceability:
  - Customers expect immediate confirmation of transactions.
  - Background processing reduces latency for customer-facing APIs.
  - Ensures reliability even under failures.
  - CloudWatch provides visibility into sync and async workflows.
t_step_result:
  - Fast, reliable user experience.
  - Efficient fraud detection without impacting responsiveness.
  - Consistent fraud detection outcomes.
  - Balanced performance and reliability.
t_insight:
  - Synchronous APIs deliver immediate responses but risk latency.
  - Asynchronous workflows improve scalability and resilience.
t_lessons:
  - DLQs and retries ensure async reliability.
  - Monitoring balances performance across both patterns.
t_thought:
  - Which workflows in your system truly require synchronous responses?
  - How can async processing reduce latency in customer-facing APIs?
  - What retry and DLQ strategies strengthen async reliability?
t_element:
  - "[[API Gateway]] - Manages synchronous API requests."
  - "[[Lambda]] - Executes synchronous and asynchronous tasks."
  - "[[SQS]] - Queues for async workflows."
  - "[[Step Functions]] - Orchestrates async processes."
  - "[[CloudWatch]] - Monitors latency and throughput."
t_best_practice:
  - Use sync for customer-critical APIs, async for background tasks.
  - Always configure retries and DLQs for async workflows.
  - Monitor latency to balance responsiveness and reliability.
t_results: Improved customer experience, scalable fraud detection, balanced system performance.
t_pitfall:
  - Avoid making all workflows synchronous; it increases latency and costs.
  - Do not ignore async error handling; failures will accumulate.
  - Avoid neglecting monitoring; blind spots reduce reliability.
---
#### The Hook (Self-awareness)

summary:: Synchronous;; APIs provide immediate responses, while asynchronous flows persist work for later processing. Like ordering coffee: synchronous is waiting at the counter, asynchronous is getting a text when it’s ready. Reflect: do your workloads demand instant responses or can they tolerate eventual completion?

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A financial service must process transactions instantly but can batch fraud detection asynchronously. They need to balance responsiveness and reliability. How can synchronous and asynchronous patterns be applied effectively?

context:: Customer APIs require immediate confirmation, while fraud detection can run in the background. Risks: poor customer experience if synchronous APIs are slow, or missed fraud if async workflows fail. Tools: API Gateway, Lambda, SQS, Step Functions. Stakeholders: developers, compliance, product owners.

**Workflow Steps:**

step_description:: Implement synchronous APIs with API Gateway → Lambda → DynamoDB.  
step_traceability:: Customers expect immediate confirmation of transactions.  
step_result:: Fast, reliable user experience.

step_description:: Offload fraud detection to asynchronous workflows with SQS and Step Functions.  
step_traceability:: Background processing reduces latency for customer-facing APIs.  
step_result:: Efficient fraud detection without impacting responsiveness.

step_description:: Configure retries and DLQs for async tasks.  
step_traceability:: Ensures reliability even under failures.  
step_result:: Consistent fraud detection outcomes.

step_description:: Monitor latency and throughput metrics.  
step_traceability:: CloudWatch provides visibility into sync and async workflows.  
step_result:: Balanced performance and reliability.

---
#### The Resolution (Strategic Retention)

insight:: Synchronous APIs deliver immediate responses but risk latency.  
insight:: Asynchronous workflows improve scalability and resilience.  
lessons:: DLQs and retries ensure async reliability.  
lessons:: Monitoring balances performance across both patterns.

thought:: Which workflows in your system truly require synchronous responses?  
thought:: How can async processing reduce latency in customer-facing APIs?  
thought:: What retry and DLQ strategies strengthen async reliability?

---
#### The Toolkit (Knowledge Application)

element:: [[API Gateway]] - Manages synchronous API requests.  
element:: [[Lambda]] - Executes synchronous and asynchronous tasks.  
element:: [[SQS]] - Queues for async workflows.  
element:: [[Step Functions]] - Orchestrates async processes.  
element:: [[CloudWatch]] - Monitors latency and throughput.

best_practice:: Use sync for customer-critical APIs, async for background tasks.  
best_practice:: Always configure retries and DLQs for async workflows.  
best_practice:: Monitor latency to balance responsiveness and reliability.

results:: Improved customer experience, scalable fraud detection, balanced system performance.  
pitfall:: Avoid making all workflows synchronous; it increases latency and costs.  
pitfall:: Do not ignore async error handling; failures will accumulate.  
pitfall:: Avoid neglecting monitoring; blind spots reduce reliability.

---