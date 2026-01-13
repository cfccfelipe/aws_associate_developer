---
title: "[[Event-driven patterns]]"
category: "[[System design]]"
moc: "[[Event orchestration]]"
moc_stage: "Plan"
moc_verb: "map"
tags: ["#topic","#eventdriven","#architecture","#aws"]
audience: ["system architects","developers","cloud engineers"]
previous: "[[Observability pillars]]"
next: "[[Step Functions orchestration]]"
importance: "5"
urgency: "5"
complexity: "2"
priority: 3.7
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-11-23"
created_date: "2025-11-23"
created_time: "08:00"
---

### The Hook (Self-awareness)

summary:: Event-driven patterns decouple producers and consumers, enabling scalable, resilient workflows. Imagine a relay race: each runner (service) passes the baton (event) without waiting for the next to finish. Reflect: are your systems designed to react to events asynchronously, or are they still tightly coupled?

---

### The Core Story (Structured-critical Thinking)

case_of_use:: A retail company needs to process thousands of orders per minute during flash sales. How can they design workflows that scale instantly and avoid bottlenecks?

context:: The company’s priorities are scalability, resilience, and cost efficiency. Risks include order failures, latency, and downstream overload. Stakeholders: developers, architects, operations. Tools: SNS, SQS, Kinesis, EventBridge, Lambda. Guiding question: how can event-driven patterns ensure reliable order processing?

**Workflow Steps:**

step_description:: Define producers, routers, and consumers in architecture.  
step_traceability:: Producers emit events (orders), routers distribute via SNS/SQS/EventBridge, consumers (Lambda) react.  
step_result:: Decoupled, scalable workflows.

step_description:: Choose synchronous or asynchronous invocation models.  
step_traceability:: Synchronous APIs risk timeouts; asynchronous queues buffer spikes.  
step_result:: Reliable processing under variable load.

step_description:: Integrate managed services for orchestration.  
step_traceability:: Step Functions coordinate workflows; DynamoDB stores state; API Gateway manages APIs.  
step_result:: Modular, resilient architecture.

step_description:: Design for retries and idempotency.  
step_traceability:: Async sources auto-retry; idempotent functions prevent duplicate side effects.  
step_result:: Durable, fault-tolerant workflows.

---

### The Resolution (Strategic Retention)

insight:: Event-driven design reduces coupling and failure propagation.  
insight:: Asynchronous workflows buffer traffic and improve resilience.  
insight:: Managed services simplify orchestration and scaling.  

lessons:: Always design for idempotency in event-driven systems.  
lessons:: Use asynchronous queues to handle unpredictable spikes.  
lessons:: Integrate managed services to reduce custom orchestration code.  

thought:: Which workflows in your system could benefit from asynchronous buffering?  
thought:: How can idempotency be enforced in your current functions?  
thought:: What managed services can replace custom orchestration logic?  

---

### The Toolkit (Knowledge Application)

element:: [[Producer]] - Emits events (e.g., order placed).  
element:: [[Router]] - Distributes events (SNS, SQS, EventBridge).  
element:: [[Consumer]] - Reacts to events (Lambda).  
element:: [[Synchronous pattern]] - Direct API → Lambda → DB.  
element:: [[Asynchronous pattern]] - Queue/stream → Lambda → downstream.  
element:: [[Idempotency]] - Ensures duplicate events don’t cause side effects.  

best_practice:: Use asynchronous queues for resilience and scalability.  
best_practice:: Design functions to be idempotent.  
best_practice:: Integrate managed services for orchestration.  

results:: Scalable, resilient workflows that handle unpredictable traffic.  
results:: Reduced coupling and failure propagation.  
results:: Simplified orchestration with managed services.  

pitfall:: Designing tightly coupled synchronous workflows.  
pitfall:: Ignoring retry semantics in async sources.  
pitfall:: Failing to enforce idempotency in consumers.  

---
