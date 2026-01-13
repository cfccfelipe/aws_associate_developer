---
title: "[[App code conversion]]"
type: implementation
category: "[[Migration tools]]"
status: open
tags:
  - "#topic"
  - "#aws"
  - "#sct"
  - "#appcode"
audience:
  - Application Developer
  - Cloud Architect
  - Migration Specialist
moc: "[[Migration Playbook]]"
moc_reason: steps
moc_strength: core
previous: "[[DB object conversion]]"
next: "[[Script conversion]]"
next_reason: bridges_to
importance: high
urgency: medium
complexity: high
priority: NaN
phase: draft
version: 0.1
last_review: 2025-09-24
created_date: 2025-09-24
created_time: 11:40
t_step-description:
  - Extract embedded SQL.
  - Convert SQL syntax.
  - Rebuild applications.
  - Test thoroughly.
t_step-traceability:
  - SCT scans Java, C, and other supported languages.
  - Translate Oracle-specific constructs to PostgreSQL or Aurora equivalents.
  - Replace legacy SQL with converted queries.
  - Validate functional equivalence and performance.
t_step-result:
  - Comprehensive inventory of SQL statements.
  - Target-compatible queries.
  - Applications compile and run against target DB.
  - Confidence in production readiness.
t_alternative:
  - Rely heavily on SCT auto-conversion.
  - Manually review and optimize critical SQL.
t_choice: Automation accelerates migration but may miss performance nuances; manual review ensures optimization but increases effort.
t_judgment: "The reflection is: do you prioritize speed or long-term performance?"
t_context: Database migrations don’t stop at schemas—applications often embed SQL deep in their code. How do you ensure every query, join, and stored procedure call works in the new engine?
t_summary: Application code conversion extracts embedded SQL from source code, modernizes it for the target engine, and rebuilds applications to preserve functionality and performance.
t_case_of_use: A financial services firm has Java and C applications with thousands of embedded Oracle SQL statements.
t_challenge: The dilemma is balancing automated conversion with manual optimization.
t_insight:
  - Application code is often the hidden complexity in migrations.
  - Automated tools accelerate discovery but cannot replace human judgment.
  - Testing is the safeguard against subtle regressions.
t_results:
  - Success looks like applications running seamlessly on the new engine.
  - Failure looks like runtime errors, degraded performance, or missed queries.
t_thought:
  - How much embedded SQL exists in your applications?
  - Are you using migration as a chance to modernize code?
  - Which queries are performance-critical and need manual tuning?
t_element:
  - "[[AWS SCT]] - Extracts and converts embedded SQL."
  - "[[Aurora PostgreSQL]] - Common migration target."
  - "[[Java/C Applications]] - Typical sources of embedded SQL."
  - "[[Testing Frameworks]] - Validate functional equivalence."
t_best_practice:
  - Inventory all embedded SQL before migration.
  - Use SCT for conversion, then manually optimize critical queries.
  - Test applications end-to-end before cutover.
t_pitfall:
  - Assuming all SQL will convert automatically.
  - Skipping performance validation.
  - Overlooking legacy or nonstandard SQL features.
---

### The Hook (Self-awareness)

context:: Database migrations don’t stop at schemas—applications often embed SQL deep in their code. How do you ensure every query, join, and stored procedure call works in the new engine?

summary:: Application code conversion extracts embedded SQL from source code, modernizes it for the target engine, and rebuilds applications to preserve functionality and performance.

---

### The Core Story (Structured Thinking)

case_of_use:: A financial services firm has Java and C applications with thousands of embedded Oracle SQL statements.  
Reflection questions: How do we locate all SQL? How do we modernize syntax? How do we validate behavior?

- step-description:: Extract embedded SQL.  
  - step-traceability:: SCT scans Java, C, and other supported languages.  
  - step-result:: Comprehensive inventory of SQL statements.

- step-description:: Convert SQL syntax.  
  - step-traceability:: Translate Oracle-specific constructs to PostgreSQL or Aurora equivalents.  
  - step-result:: Target-compatible queries.

- step-description:: Rebuild applications.  
  - step-traceability:: Replace legacy SQL with converted queries.  
  - step-result:: Applications compile and run against target DB.

- step-description:: Test thoroughly.  
  - step-traceability:: Validate functional equivalence and performance.  
  - step-result:: Confidence in production readiness.

---

### The Challenge (Critical-Analytic Thinking)

challenge:: The dilemma is balancing automated conversion with manual optimization.  

- alternative:: Rely heavily on SCT auto-conversion.  
- alternative:: Manually review and optimize critical SQL.  

- choice:: Automation accelerates migration but may miss performance nuances; manual review ensures optimization but increases effort.  
- judgment:: The reflection is: do you prioritize speed or long-term performance?

---

### The Resolution (Strategic Retention)

insight:: Application code is often the hidden complexity in migrations.  
insight:: Automated tools accelerate discovery but cannot replace human judgment.  
insight:: Testing is the safeguard against subtle regressions.  

results:: Success looks like applications running seamlessly on the new engine.  
results:: Failure looks like runtime errors, degraded performance, or missed queries.  

thought:: How much embedded SQL exists in your applications?  
thought:: Are you using migration as a chance to modernize code?  
thought:: Which queries are performance-critical and need manual tuning?

---

### The Toolkit (Knowledge Application)

element:: [[AWS SCT]] - Extracts and converts embedded SQL.  
element:: [[Aurora PostgreSQL]] - Common migration target.  
element:: [[Java/C Applications]] - Typical sources of embedded SQL.  
element:: [[Testing Frameworks]] - Validate functional equivalence.  

best_practice:: Inventory all embedded SQL before migration.  
best_practice:: Use SCT for conversion, then manually optimize critical queries.  
best_practice:: Test applications end-to-end before cutover.  

pitfall:: Assuming all SQL will convert automatically.  
pitfall:: Skipping performance validation.  
pitfall:: Overlooking legacy or nonstandard SQL features.  

---

### The Knowledge Map (Synthetize)

[[App code conversion]]: Process of extracting, converting, and validating embedded SQL in applications during migration.  
- **Related to**: [[DB object conversion]] - [[Script conversion]] - [[Testing performance]]  
- **Source**: [[AWS Training and Certification]] - [[AWS Well-Architected Framework]]