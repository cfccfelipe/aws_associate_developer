---
title: "[[Athena querying]]"
type: concept
category: "[[Analytics systems]]"
status:
  - open
  - close
tags:
  - "#topic"
  - "#aws"
  - "#athena"
  - "#analytics"
audience:
  - Data Analyst
  - Cloud Architect
  - BI Engineer
moc: "[[AWS databases]]"
moc_reason: summary
moc_strength: core
previous: "[[QLDB ledger]]"
next: "[[RDS disaster recovery]]"
next_reason: bridges_to
importance: high
urgency: medium
complexity: low
priority: NaN
phase: draft
version: 0.1
last_review: 2025-09-24
created_date: 2025-09-24
created_time: 11:40
t_step-description:
  - Connect Athena to S3 data lake.
  - Run SQL queries with Presto engine.
  - Optimize cost and performance.
  - Extend with federated queries.
t_step-traceability:
  - Define schema on read using Glue Data Catalog.
  - ANSI SQL support for CSV, JSON, ORC, Avro, Parquet.
  - Partition, compress, and use columnar formats.
  - Use Lambda connectors for DynamoDB, DocumentDB, Redshift, CloudWatch, JDBC.
t_step-result:
  - Query-ready datasets without ETL.
  - Flexible analytics across multiple formats.
  - Reduced scan size and faster queries.
  - Unified analytics across multiple data sources.
t_alternative:
  - Query raw, unoptimized data directly.
  - Preprocess and optimize data with partitions and formats.
t_choice: Raw queries are flexible but costly; optimized queries reduce cost but require upfront design.
t_judgment: "The reflection is: do you prioritize agility or long-term efficiency?"
t_context: Imagine querying terabytes of log files stored in S3 without moving them into a database. What if you could run SQL queries directly on your data lake and pay only for the data you scan?
t_summary: Amazon Athena is a serverless, interactive query service that analyzes data directly in S3 using SQL, enabling fast, cost-efficient analytics without infrastructure management.
t_case_of_use: A media company needs to analyze clickstream logs stored in S3 to understand user behavior.
t_challenge: The dilemma is balancing flexibility with cost efficiency.
t_insight:
  - Athena democratizes analytics by removing infrastructure barriers.
  - Cost efficiency depends on data optimization, not just query design.
  - Federated queries extend Athena beyond S3.
t_results:
  - Success looks like fast, low-cost queries across diverse data sources.
  - Failure looks like high bills from scanning unoptimized data.
t_thought:
  - How optimized is your S3 data for query efficiency?
  - Which external sources could benefit from federated queries?
  - How do you balance agility with governance in analytics?
t_element:
  - "[[Amazon Athena]] - Serverless query service."
  - "[[AWS Glue Data Catalog]] - Schema management."
  - "[[Presto Engine]] - SQL query execution."
  - "[[AWS Lambda Connectors]] - Federated query integration."
  - "[[Amazon S3]] - Data lake storage."
  - "[[Amazon QuickSight]] - Visualization and BI."
t_best_practice:
  - Partition and compress data to reduce scan costs.
  - Use columnar formats like Parquet or ORC.
  - Integrate with Glue for schema management.
t_pitfall:
  - Querying raw, unpartitioned data leading to high costs.
  - Ignoring schema evolution and governance.
  - Overlooking federated query opportunities.
---

### The Hook (Self-awareness)

context:: Imagine querying terabytes of log files stored in S3 without moving them into a database. What if you could run SQL queries directly on your data lake and pay only for the data you scan?

summary:: Amazon Athena is a serverless, interactive query service that analyzes data directly in S3 using SQL, enabling fast, cost-efficient analytics without infrastructure management.

---

### The Core Story (Structured Thinking)

case_of_use:: A media company needs to analyze clickstream logs stored in S3 to understand user behavior.  
Reflection questions: How do we query raw data efficiently? How do we minimize costs? How do we integrate with other AWS services?

- step-description:: Connect Athena to S3 data lake.  
  - step-traceability:: Define schema on read using Glue Data Catalog.  
  - step-result:: Query-ready datasets without ETL.

- step-description:: Run SQL queries with Presto engine.  
  - step-traceability:: ANSI SQL support for CSV, JSON, ORC, Avro, Parquet.  
  - step-result:: Flexible analytics across multiple formats.

- step-description:: Optimize cost and performance.  
  - step-traceability:: Partition, compress, and use columnar formats.  
  - step-result:: Reduced scan size and faster queries.

- step-description:: Extend with federated queries.  
  - step-traceability:: Use Lambda connectors for DynamoDB, DocumentDB, Redshift, CloudWatch, JDBC.  
  - step-result:: Unified analytics across multiple data sources.

---

### The Challenge (Critical-Analytic Thinking)

challenge:: The dilemma is balancing flexibility with cost efficiency.  

- alternative:: Query raw, unoptimized data directly.  
- alternative:: Preprocess and optimize data with partitions and formats.  

- choice:: Raw queries are flexible but costly; optimized queries reduce cost but require upfront design.  
- judgment:: The reflection is: do you prioritize agility or long-term efficiency?

---

### The Resolution (Strategic Retention)

insight:: Athena democratizes analytics by removing infrastructure barriers.  
insight:: Cost efficiency depends on data optimization, not just query design.  
insight:: Federated queries extend Athena beyond S3.  

results:: Success looks like fast, low-cost queries across diverse data sources.  
results:: Failure looks like high bills from scanning unoptimized data.  

thought:: How optimized is your S3 data for query efficiency?  
thought:: Which external sources could benefit from federated queries?  
thought:: How do you balance agility with governance in analytics?

---

### The Toolkit (Knowledge Application)

element:: [[Amazon Athena]] - Serverless query service.  
element:: [[AWS Glue Data Catalog]] - Schema management.  
element:: [[Presto Engine]] - SQL query execution.  
element:: [[AWS Lambda Connectors]] - Federated query integration.  
element:: [[Amazon S3]] - Data lake storage.  
element:: [[Amazon QuickSight]] - Visualization and BI.  

best_practice:: Partition and compress data to reduce scan costs.  
best_practice:: Use columnar formats like Parquet or ORC.  
best_practice:: Integrate with Glue for schema management.  

pitfall:: Querying raw, unpartitioned data leading to high costs.  
pitfall:: Ignoring schema evolution and governance.  
pitfall:: Overlooking federated query opportunities.  

---

### The Knowledge Map (Synthetize)

[[Athena querying]]: Serverless SQL query service for analyzing S3 and federated data sources.  
- **Related to**: [[QLDB ledger]] - [[Architecture Patterns]] - [[AWS Glue Data Catalog]] - [[Amazon QuickSight]]  
- **Source**: [[AWS Training and Certification]] - [[AWS Well-Architected Framework]]