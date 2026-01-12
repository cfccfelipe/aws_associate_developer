---
title: "[[Lambda coding practices]]"
category: "[[Software engineering]]"
moc: "[[Function design]]"
moc_stage: Build
moc_verb: scaffold
tags:
  - "#topic"
  - "#lambda"
  - "#coding"
  - "#bestpractices"
audience:
  - developers
  - software architects
  - qa engineers
previous: "[[IAM permissions model Serverless]]"
next: "[[Packaging and deployment]]"
importance: "5"
urgency: "4"
complexity: "3"
priority: 3.5
status: open
phase: draft
version: 0.1
last_review: 2025-11-23
created_date: 2025-11-23
created_time: 07:55
---

### The Hook (Self-awareness)

summary:: Lambda coding practices emphasize modularity, statelessness, and separation of business logic from handlers. This ensures portability, maintainability, and performance. Think of it like building Lego blocks: each function is a piece with a single responsibility, easily tested and reused. Reflect: are your current functions designed as independent, stateless modules or do they carry hidden dependencies?

---

### The Core Story (Structured-critical Thinking)

case_of_use:: A media company needs to process millions of images daily for compression, thumbnailing, and indexing. How can they design Lambda functions to be efficient, testable, and resilient?

context:: The company’s priorities are performance, maintainability, and resilience. Risks include bloated packages, cold start delays, and state loss. Stakeholders: developers, QA engineers, and operations teams. Tools: Node.js, Python, DynamoDB, S3, CloudWatch. Guiding question: how can coding practices ensure scalable and maintainable Lambda functions?

**Workflow Steps:**

step_description:: Separate business logic from handler code.  
step_traceability:: Evidence shows handlers tightly coupled with logic hinder portability and testing.  
step_result:: Achieve modular, testable functions.

step_description:: Keep functions stateless and externalize persistence.  
step_traceability:: Use DynamoDB, S3, or ElastiCache for state; avoid storing state in memory.  
step_result:: Ensure durability and resilience across invocations.

step_description:: Minimize dependencies and package size.  
step_traceability:: Smaller packages reduce cold start latency; tree-shaking and lightweight libraries improve performance.  
step_result:: Faster startup and scaling.

step_description:: Implement structured logging and metrics.  
step_traceability:: CloudWatch logs and metrics provide visibility into execution and errors.  
step_result:: Enhanced observability and debugging.

step_description:: Reuse execution context for efficiency.  
step_traceability:: Connections and caches reused across invocations reduce repeated setup overhead.  
step_result:: Improved throughput and reduced latency.

---

### The Resolution (Strategic Retention)

insight:: Modular functions align with microservices principles.  
insight:: Stateless design ensures resilience and scalability.  
insight:: Minimizing dependencies reduces cold start latency.  

lessons:: Always separate business logic from handlers.  
lessons:: Externalize state to managed services.  
lessons:: Implement structured logging and metrics for observability.  

thought:: How can you restructure your functions to be more modular?  
thought:: What dependencies can be removed or optimized to reduce package size?  
thought:: How do you ensure state durability across invocations?  

---

### The Toolkit (Knowledge Application)

element:: [[Handler method]] - Entry point for Lambda functions.  
element:: [[Business logic separation]] - Core logic outside handler for portability.  
element:: [[Stateless design]] - Persistence handled by DynamoDB, S3, or ElastiCache.  
element:: [[Minimal dependencies]] - Smaller packages reduce cold starts.  
element:: [[Logging and metrics]] - CloudWatch integration for observability.  
element:: [[Execution context reuse]] - Connections and caches reused across invocations.  

best_practice:: Separate business logic from handler for easier testing.  
best_practice:: Keep functions stateless and externalize persistence.  
best_practice:: Minimize dependencies to reduce cold start latency.  

results:: Functions become portable, resilient, and efficient.  
results:: Observability improves debugging and monitoring.  
results:: Reduced latency and improved scalability.  

pitfall:: Coupling business logic tightly with handlers.  
pitfall:: Storing state in function memory.  
pitfall:: Bloated packages increasing cold start latency.  
pitfall:: Ignoring structured logging and metrics.  

---
