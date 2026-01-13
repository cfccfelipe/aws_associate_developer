---
title: "[[Migration drivers]]"
type: concept
category: "[[Migration strategy]]"
status:
  - open
  - close
tags:
  - "#topic"
  - "#aws"
  - "#migration"
  - "#drivers"
audience:
  - Cloud Architect
  - IT Strategist
  - CIO
moc: "[[Migration Playbook]]"
moc_reason: foundation
moc_strength: core
previous: "[[Migration Playbook]]"
next: "[[Twelve-step overview]]"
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
  - Modernization to cloud-ready or open-source engines.
  - Platform migration (on-premises to cloud).
  - Replication for availability and resilience.
t_step-traceability:
  - Replace proprietary systems with Aurora, PostgreSQL, or MySQL.
  - Shift workloads to AWS-managed services.
  - Use DMS with CDC for cross-region replication.
t_step-result:
  - Reduced licensing costs and increased flexibility.
  - Reduced operational overhead and improved scalability.
  - Enhanced business continuity and disaster recovery.
t_alternative:
  - Focus on cost reduction.
  - Focus on agility and scalability.
t_choice: Cost reduction may limit feature adoption; agility may increase short-term costs.
t_judgment: "The reflection is: which driver aligns best with long-term business strategy?"
t_context: Every migration begins with a "why." Without clear drivers, projects risk drifting into cost overruns or misaligned outcomes. What compels organizations to move their databases to AWS?
t_summary: Migration drivers define the motivations and goals behind database modernization, platform shifts, and replication strategies, shaping the scope and success of the migration journey.
t_case_of_use: A retail enterprise wants to migrate from Oracle on-premises to Aurora PostgreSQL.
t_challenge: The dilemma is prioritizing drivers when they conflict.
t_insight:
  - Migration is not just technical—it’s strategic.
  - Drivers must be explicit, prioritized, and communicated.
  - Aligning drivers with execution ensures measurable outcomes.
t_results:
  - Success looks like reduced costs, improved agility, and resilient systems.
  - Failure looks like migrations that meet technical goals but miss business value.
t_thought:
  - Which driver is most important for your organization today?
  - How do you measure success against that driver?
  - Are your migration goals aligned with executive strategy?
t_element:
  - "[[AWS DMS]] - Enables replication and migration."
  - "[[Aurora PostgreSQL]] - Open-source compatible modernization target."
  - "[[AWS SCT]] - Assesses schema convertibility."
  - "[[Multi-AZ & Cross-Region]] - Availability and resilience enablers."
t_best_practice:
  - Define and prioritize migration drivers before planning.
  - Align technical execution with business outcomes.
  - Use metrics (cost, agility, downtime) to measure success.
t_pitfall:
  - Starting migration without clear drivers.
  - Overemphasizing cost while ignoring agility.
  - Failing to communicate drivers across teams.
---

### The Hook (Self-awareness)

context:: Every migration begins with a "why." Without clear drivers, projects risk drifting into cost overruns or misaligned outcomes. What compels organizations to move their databases to AWS?

summary:: Migration drivers define the motivations and goals behind database modernization, platform shifts, and replication strategies, shaping the scope and success of the migration journey.

---

### The Core Story (Structured Thinking)

case_of_use:: A retail enterprise wants to migrate from Oracle on-premises to Aurora PostgreSQL.  
Reflection questions: What motivates the move? Is it cost, agility, or resilience? How do we align technical execution with business goals?

- step-description:: Modernization to cloud-ready or open-source engines.  
  - step-traceability:: Replace proprietary systems with Aurora, PostgreSQL, or MySQL.  
  - step-result:: Reduced licensing costs and increased flexibility.

- step-description:: Platform migration (on-premises to cloud).  
  - step-traceability:: Shift workloads to AWS-managed services.  
  - step-result:: Reduced operational overhead and improved scalability.

- step-description:: Replication for availability and resilience.  
  - step-traceability:: Use DMS with CDC for cross-region replication.  
  - step-result:: Enhanced business continuity and disaster recovery.

---

### The Challenge (Critical-Analytic Thinking)

challenge:: The dilemma is prioritizing drivers when they conflict.  

- alternative:: Focus on cost reduction.  
- alternative:: Focus on agility and scalability.  

- choice:: Cost reduction may limit feature adoption; agility may increase short-term costs.  
- judgment:: The reflection is: which driver aligns best with long-term business strategy?

---

### The Resolution (Strategic Retention)

insight:: Migration is not just technical—it’s strategic.  
insight:: Drivers must be explicit, prioritized, and communicated.  
insight:: Aligning drivers with execution ensures measurable outcomes.  

results:: Success looks like reduced costs, improved agility, and resilient systems.  
results:: Failure looks like migrations that meet technical goals but miss business value.  

thought:: Which driver is most important for your organization today?  
thought:: How do you measure success against that driver?  
thought:: Are your migration goals aligned with executive strategy?

---

### The Toolkit (Knowledge Application)

element:: [[AWS DMS]] - Enables replication and migration.  
element:: [[Aurora PostgreSQL]] - Open-source compatible modernization target.  
element:: [[AWS SCT]] - Assesses schema convertibility.  
element:: [[Multi-AZ & Cross-Region]] - Availability and resilience enablers.  

best_practice:: Define and prioritize migration drivers before planning.  
best_practice:: Align technical execution with business outcomes.  
best_practice:: Use metrics (cost, agility, downtime) to measure success.  

pitfall:: Starting migration without clear drivers.  
pitfall:: Overemphasizing cost while ignoring agility.  
pitfall:: Failing to communicate drivers across teams.  

---

### The Knowledge Map (Synthetize)

[[Migration drivers]]: Motivations for database migration—modernization, platform shift, and replication for resilience.  
- **Related to**: [[Twelve-step overview]] - [[SCT assessment]] - [[Cutover rollback]]  
- **Source**: [[AWS Training and Certification]] - [[AWS Well-Architected Framework]]