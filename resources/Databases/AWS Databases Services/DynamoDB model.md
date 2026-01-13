---
title: "[[DynamoDB model]]"
type: concept
category: "[[NoSQL systems]]"
status: open
tags:
  - "#topic"
  - "#aws"
  - "#dynamodb"
  - "#nosql"
audience:
  - Cloud Architect
  - Application Developer
  - Data Engineer
moc: "[[AWS databases]]"
moc_reason: summary
moc_strength: core
previous: "[[Redshift OLAP]]"
next: "[[DocumentDB overview]]"
next_reason: bridges_to
importance: high
urgency: high
complexity: medium
priority: NaN
phase: draft
version: 0.1
last_review: 2025-09-24
created_date: 2025-09-24
created_time: 11:40
t_step-description:
  - Define tables, items, and attributes.
  - Add indexes for query flexibility.
  - Select capacity mode.
  - Secure and monitor.
t_step-traceability:
  - Choose partition key for uniqueness, optional sort key for composite access.
  - Use up to 5 Local Secondary Indexes (LSIs) and 20 Global Secondary Indexes (GSIs).
  - Choose On-Demand for unpredictable workloads or Provisioned with auto scaling for predictable traffic.
  - Apply IAM for access, KMS for encryption, CloudWatch for monitoring.
t_step-result:
  - Efficient data distribution across storage nodes.
  - Support for multiple query patterns without duplicating data.
  - Balanced cost and performance.
  - Enterprise-grade security and observability.
t_alternative:
  - Normalize data like relational databases.
  - Denormalize and design for access patterns.
t_choice: Normalization increases flexibility but hurts performance; denormalization improves performance but requires careful design.
t_judgment: "The reflection is: do you optimize for flexibility or for predictable, high-performance queries?"
t_context: Imagine running a global e-commerce site where millions of shopping carts are updated every second. How do you guarantee millisecond response times without worrying about scaling servers?
t_summary: Amazon DynamoDB is a fully managed, serverless NoSQL database that delivers single-digit millisecond latency at any scale, supporting both key-value and document data models.
t_case_of_use: A gaming company needs to store player profiles, inventory, and real-time session data for millions of users.
t_challenge: The dilemma is designing the right data model for performance and scalability.
t_insight:
  - DynamoDB requires designing for access patterns, not normalization.
  - Indexes extend query flexibility but must be planned carefully.
  - Serverless scaling removes infrastructure concerns but not data modeling challenges.
t_results:
  - Success looks like millisecond responses at any scale with predictable costs.
  - Failure looks like hot partitions, throttled requests, or runaway costs.
t_thought:
  - What are your most critical access patterns?
  - How do you balance query flexibility with performance?
  - Are you monitoring partition key distribution to avoid hotspots?
t_element:
  - "[[Amazon DynamoDB]] - Serverless NoSQL database."
  - "[[Partition Key]] - Unique identifier for items."
  - "[[Sort Key]] - Enables composite primary keys."
  - "[[Local Secondary Index]] - Alternate sort key for same partition."
  - "[[Global Secondary Index]] - Alternate partition/sort key for flexible queries."
  - "[[AWS IAM]] - Access control."
  - "[[AWS KMS]] - Encryption."
  - "[[Amazon CloudWatch]] - Monitoring and metrics."
t_best_practice:
  - Design tables around access patterns.
  - Use On-Demand for unpredictable workloads.
  - Monitor and adjust indexes for performance.
t_pitfall:
  - Treating DynamoDB like a relational database.
  - Overusing indexes without cost awareness.
  - Ignoring partition key distribution.
---

### The Hook (Self-awareness)

context:: Imagine running a global e-commerce site where millions of shopping carts are updated every second. How do you guarantee millisecond response times without worrying about scaling servers?

summary:: Amazon DynamoDB is a fully managed, serverless NoSQL database that delivers single-digit millisecond latency at any scale, supporting both key-value and document data models.

---

### The Core Story (Structured Thinking)

case_of_use:: A gaming company needs to store player profiles, inventory, and real-time session data for millions of users.  
Reflection questions: How do we ensure low latency? How do we scale seamlessly? How do we model data for flexible queries?

- step-description:: Define tables, items, and attributes.  
  - step-traceability:: Choose partition key for uniqueness, optional sort key for composite access.  
  - step-result:: Efficient data distribution across storage nodes.

- step-description:: Add indexes for query flexibility.  
  - step-traceability:: Use up to 5 Local Secondary Indexes (LSIs) and 20 Global Secondary Indexes (GSIs).  
  - step-result:: Support for multiple query patterns without duplicating data.

- step-description:: Select capacity mode.  
  - step-traceability:: Choose On-Demand for unpredictable workloads or Provisioned with auto scaling for predictable traffic.  
  - step-result:: Balanced cost and performance.

- step-description:: Secure and monitor.  
  - step-traceability:: Apply IAM for access, KMS for encryption, CloudWatch for monitoring.  
  - step-result:: Enterprise-grade security and observability.

---

### The Challenge (Critical-Analytic Thinking)

challenge:: The dilemma is designing the right data model for performance and scalability.  

- alternative:: Normalize data like relational databases.  
- alternative:: Denormalize and design for access patterns.  

- choice:: Normalization increases flexibility but hurts performance; denormalization improves performance but requires careful design.  
- judgment:: The reflection is: do you optimize for flexibility or for predictable, high-performance queries?

---

### The Resolution (Strategic Retention)

insight:: DynamoDB requires designing for access patterns, not normalization.  
insight:: Indexes extend query flexibility but must be planned carefully.  
insight:: Serverless scaling removes infrastructure concerns but not data modeling challenges.  

results:: Success looks like millisecond responses at any scale with predictable costs.  
results:: Failure looks like hot partitions, throttled requests, or runaway costs.  

thought:: What are your most critical access patterns?  
thought:: How do you balance query flexibility with performance?  
thought:: Are you monitoring partition key distribution to avoid hotspots?

---

### The Toolkit (Knowledge Application)

element:: [[Amazon DynamoDB]] - Serverless NoSQL database.  
element:: [[Partition Key]] - Unique identifier for items.  
element:: [[Sort Key]] - Enables composite primary keys.  
element:: [[Local Secondary Index]] - Alternate sort key for same partition.  
element:: [[Global Secondary Index]] - Alternate partition/sort key for flexible queries.  
element:: [[AWS IAM]] - Access control.  
element:: [[AWS KMS]] - Encryption.  
element:: [[Amazon CloudWatch]] - Monitoring and metrics.  

best_practice:: Design tables around access patterns.  
best_practice:: Use On-Demand for unpredictable workloads.  
best_practice:: Monitor and adjust indexes for performance.  

pitfall:: Treating DynamoDB like a relational database.  
pitfall:: Overusing indexes without cost awareness.  
pitfall:: Ignoring partition key distribution.  

---

### The Knowledge Map (Synthetize)

[[DynamoDB model]]: Serverless NoSQL database for key-value and document workloads with millisecond latency at scale.  
- **Related to**: [[DocumentDB overview]] - [[API Gateway]] - [[AWS Lambda]] - [[Amazon CloudWatch]]  
- **Source**: [[AWS Training and Certification]] - [[AWS Well-Architected Framework]]