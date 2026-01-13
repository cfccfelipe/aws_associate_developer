---
title: "[[DMS modes CDC]]"
type: implementation
category: "[[Migration tools]]"
status: open
tags:
  - "#topic"
  - "#aws"
  - "#dms"
  - "#cdc"
  - "#migration"
audience:
  - Database Administrator
  - Cloud Architect
  - Migration Specialist
moc: "[[Migration Playbook]]"
moc_reason: steps
moc_strength: core
previous: "[[Third-party validation]]"
next: "[[Cutover rollback]]"
next_reason: bridges_to
importance: high
urgency: high
complexity: high
priority: NaN
phase: draft
version: 0.1
last_review: 2025-09-24
created_date: 2025-09-24
created_time: 11:40
t_step-description:
  - Perform full-load migration.
  - Enable Change Data Capture (CDC).
  - Combine full-load + CDC.
  - Monitor and validate.
t_step-traceability:
  - Bulk copy of existing data.
  - Capture inserts, updates, deletes from source.
  - Load historical data, then apply ongoing changes.
  - Use DMS console for row-level stats, logs, and validation.
t_step-result:
  - Target initialized with source dataset.
  - Continuous sync between source and target.
  - Target remains up to date until cutover.
  - Confidence in data integrity.
t_alternative:
  - Full-load only.
  - Full-load + CDC.
t_choice: Full-load only is simpler but requires downtime; full-load + CDC minimizes downtime but adds complexity.
t_judgment: "The reflection is: what is the acceptable downtime window for your business?"
t_context: Migrating data isn’t just about moving rows once—it’s about keeping source and target in sync until the moment of cutover. How do you ensure zero data loss and minimal downtime?
t_summary: AWS Database Migration Service (DMS) supports full-load, ongoing replication (CDC), or both, enabling near-zero downtime migrations with monitoring and validation.
t_case_of_use: A global e-commerce platform must migrate from on-premises Oracle to Aurora PostgreSQL with minimal downtime.
t_challenge: The dilemma is choosing the right DMS mode for workload needs.
t_insight:
  - CDC is essential for near-zero downtime migrations.
  - Validation ensures confidence in cutover.
  - Monitoring replication health is critical for success.
t_results:
  - Success looks like seamless cutover with no data loss.
  - Failure looks like missed changes, data drift, or extended downtime.
t_thought:
  - What is your tolerance for downtime?
  - Are you validating source-target parity continuously?
  - How do you monitor replication lag and errors?
t_element:
  - "[[AWS DMS]] - Database Migration Service."
  - "[[CDC]] - Change Data Capture for ongoing replication."
  - "[[DMS Console]] - Monitoring and validation."
  - "[[Aurora PostgreSQL]] - Common migration target."
  - "[[Oracle]] - Common source system."
t_best_practice:
  - Use full-load + CDC for minimal downtime.
  - Continuously monitor replication lag.
  - Validate data integrity before cutover.
t_pitfall:
  - Assuming full-load alone is sufficient.
  - Ignoring replication lag or errors.
  - Skipping validation before cutover.
---

### The Hook (Self-awareness)

context:: Migrating data isn’t just about moving rows once—it’s about keeping source and target in sync until the moment of cutover. How do you ensure zero data loss and minimal downtime?

summary:: AWS Database Migration Service (DMS) supports full-load, ongoing replication (CDC), or both, enabling near-zero downtime migrations with monitoring and validation.

---

### The Core Story (Structured Thinking)

case_of_use:: A global e-commerce platform must migrate from on-premises Oracle to Aurora PostgreSQL with minimal downtime.  
Reflection questions: Which mode ensures continuity? How do we validate parity? How do we monitor replication?

- step-description:: Perform full-load migration.  
  - step-traceability:: Bulk copy of existing data.  
  - step-result:: Target initialized with source dataset.

- step-description:: Enable Change Data Capture (CDC).  
  - step-traceability:: Capture inserts, updates, deletes from source.  
  - step-result:: Continuous sync between source and target.

- step-description:: Combine full-load + CDC.  
  - step-traceability:: Load historical data, then apply ongoing changes.  
  - step-result:: Target remains up to date until cutover.

- step-description:: Monitor and validate.  
  - step-traceability:: Use DMS console for row-level stats, logs, and validation.  
  - step-result:: Confidence in data integrity.

---

### The Challenge (Critical-Analytic Thinking)

challenge:: The dilemma is choosing the right DMS mode for workload needs.  

- alternative:: Full-load only.  
- alternative:: Full-load + CDC.  

- choice:: Full-load only is simpler but requires downtime; full-load + CDC minimizes downtime but adds complexity.  
- judgment:: The reflection is: what is the acceptable downtime window for your business?

---

### The Resolution (Strategic Retention)

insight:: CDC is essential for near-zero downtime migrations.  
insight:: Validation ensures confidence in cutover.  
insight:: Monitoring replication health is critical for success.  

results:: Success looks like seamless cutover with no data loss.  
results:: Failure looks like missed changes, data drift, or extended downtime.  

thought:: What is your tolerance for downtime?  
thought:: Are you validating source-target parity continuously?  
thought:: How do you monitor replication lag and errors?

---

### The Toolkit (Knowledge Application)

element:: [[AWS DMS]] - Database Migration Service.  
element:: [[CDC]] - Change Data Capture for ongoing replication.  
element:: [[DMS Console]] - Monitoring and validation.  
element:: [[Aurora PostgreSQL]] - Common migration target.  
element:: [[Oracle]] - Common source system.  

best_practice:: Use full-load + CDC for minimal downtime.  
best_practice:: Continuously monitor replication lag.  
best_practice:: Validate data integrity before cutover.  

pitfall:: Assuming full-load alone is sufficient.  
pitfall:: Ignoring replication lag or errors.  
pitfall:: Skipping validation before cutover.  

---

### The Knowledge Map (Synthetize)

[[DMS modes CDC]]: Migration modes in AWS DMS—full-load, CDC, or both—for minimal downtime and data integrity.  
- **Related to**: [[Third-party validation]] - [[Cutover rollback]] - [[Testing performance]]  
- **Source**: [[AWS Training and Certification]] - [[AWS Well-Architected Framework]]