---
title: "[[AWS Snowmobile]]"
type: implementation
importance: high
complexity: high
priority: NaN
urgency: low
category: "[[AWS Edge Services]]"
status:
  - open
phase: draft
version: 0.1
last_review: 2025-09-19
tags:
  - "#topic"
  - "#aws"
  - "#snowmobile"
  - "#edge"
  - "#migration"
audience:
  - cloud-architects
  - data-migration-teams
  - compliance-officers
moc: "[[Edge Devices]]"
moc_reason: steps
moc_strength: core
previous: "[[AWS Snowball Edge]]"
next: "[[AWS Outposts]]"
next_reason: bridges_to
created_date: 2025-09-19
created_time: 09:18
t_element:
  - 45-foot Rugged Container – physically secure, tamper-resistant
  - Capacity – up to 100 PB per Snowmobile
  - Security – GPS tracking, escort vehicles, 24/7 monitoring
  - Transfer – offline bulk migration into AWS S3
  - Compliance – chain of custody and audit documentation
t_case_of_use:
  - Migrating entire data centers to AWS
  - Government or enterprise compliance-driven migrations
  - Disaster recovery for large-scale archives
t_challenge:
  - Physical logistics of scheduling and transporting container
  - Ensuring compliance and chain of custody
  - Long lead times compared to online transfers
t_alternative: Snowball Edge clusters for smaller-scale migrations
t_choice: Use Snowmobile only when data exceeds petabyte-scale thresholds
t_judgment: Human judgment is critical in evaluating cost, logistics, and compliance requirements
t_best_practice:
  - Plan migration timeline months in advance
  - Document chain of custody for compliance audits
  - Encrypt all data before loading into Snowmobile
t_insight:
  - Snowmobile is designed for exabyte-scale, not everyday workloads
  - Security and compliance are as critical as capacity
  - Offline migration avoids bandwidth bottlenecks
t_pitfall:
  - Underestimating lead time for scheduling Snowmobile
  - Ignoring compliance documentation requirements
  - Using Snowmobile for workloads that could be handled by Snowball Edge
t_results:
  - Secure, large-scale migration of entire data centers
  - Compliance-ready documentation of transfer process
  - Data available in AWS S3 at exabyte scale
t_step-name:
  - Schedule Snowmobile with AWS
  - Load data into Snowmobile
  - Transport and ingest into AWS
t_step-description:
  - Request service and define migration scope
  - Transfer data securely into container storage systems
  - Snowmobile delivered to AWS data center for ingestion
t_step-importance:
  - Ensures availability and planning
  - Core step for migration execution
  - Completes offline migration workflow
t_step-traceability:
  - Logged in AWS migration plan
  - Documented in chain of custody logs
  - Chain of custody and compliance reports generated
t_step-result:
  - Migration timeline confirmed
  - Data securely stored in Snowmobile
  - Data available in AWS S3
t_step-example:
  - How far in advance should I schedule a Snowmobile migration?
  - What encryption should I use before loading data?
  - When will my 50 PB archive appear in S3 after delivery?
t_context: AWS Snowmobile is an exabyte-scale offline data migration service. It uses a 45-foot ruggedized shipping container, capable of transferring up to 100 PB per Snowmobile. Decision zones include extreme-scale migration, compliance, and physical logistics.
t_summary: Snowmobile is like a massive data-moving truck—literally a container on wheels—that carries entire data centers’ worth of information into AWS.
---

### Context

context:: AWS Snowmobile is an exabyte-scale offline data migration service. It uses a 45-foot ruggedized shipping container, capable of transferring up to 100 PB per Snowmobile. Decision zones include extreme-scale migration, compliance, and physical logistics.

### Summary

summary:: Snowmobile is like a massive data-moving truck—literally a container on wheels—that carries entire data centers’ worth of information into AWS.

### Elements

- element:: 45-foot Rugged Container – physically secure, tamper-resistant  
- element:: Capacity – up to 100 PB per Snowmobile  
- element:: Security – GPS tracking, escort vehicles, 24/7 monitoring  
- element:: Transfer – offline bulk migration into AWS S3  
- element:: Compliance – chain of custody and audit documentation  

### Cases of Use

- case_of_use:: Migrating entire data centers to AWS  
- case_of_use:: Government or enterprise compliance-driven migrations  
- case_of_use:: Disaster recovery for large-scale archives  

### Challenges

- challenge:: Physical logistics of scheduling and transporting container  
- challenge:: Ensuring compliance and chain of custody  
- challenge:: Long lead times compared to online transfers  

### Decision-Making

- alternative:: Snowball Edge clusters for smaller-scale migrations  
- choice:: Use Snowmobile only when data exceeds petabyte-scale thresholds  
- judgment:: Human judgment is critical in evaluating cost, logistics, and compliance requirements  

### Best Practices

- best_practice:: Plan migration timeline months in advance  
- best_practice:: Document chain of custody for compliance audits  
- best_practice:: Encrypt all data before loading into Snowmobile  

### Takeaways

- insight:: Snowmobile is designed for exabyte-scale, not everyday workloads  
- insight:: Security and compliance are as critical as capacity  
- insight:: Offline migration avoids bandwidth bottlenecks  

### Pitfalls

- pitfall:: Underestimating lead time for scheduling Snowmobile  
- pitfall:: Ignoring compliance documentation requirements  
- pitfall:: Using Snowmobile for workloads that could be handled by Snowball Edge  

### Expected Results

- results:: Secure, large-scale migration of entire data centers  
- results:: Compliance-ready documentation of transfer process  
- results:: Data available in AWS S3 at exabyte scale  

### Steps Workflow

- step-name:: Schedule Snowmobile with AWS  
  - step-description:: Request service and define migration scope  
  - step-importance:: Ensures availability and planning  
  - step-traceability:: Logged in AWS migration plan  
  - step-result:: Migration timeline confirmed  
  - step-example:: "How far in advance should I schedule a Snowmobile migration?"  

- step-name:: Load data into Snowmobile  
  - step-description:: Transfer data securely into container storage systems  
  - step-importance:: Core step for migration execution  
  - step-traceability:: Documented in chain of custody logs  
  - step-result:: Data securely stored in Snowmobile  
  - step-example:: "What encryption should I use before loading data?"  

- step-name:: Transport and ingest into AWS  
  - step-description:: Snowmobile delivered to AWS data center for ingestion  
  - step-importance:: Completes offline migration workflow  
  - step-traceability:: Chain of custody and compliance reports generated  
  - step-result:: Data available in AWS S3  
  - step-example:: "When will my 50 PB archive appear in S3 after delivery?"  

### Reference

[[AWS Documentation]] - [[Snowmobile Overview]]

### Glossary

- [[Snowmobile]]: Exabyte-scale offline data migration container  
- [[Chain of Custody]]: Documentation ensuring secure handling of data  
- [[Exabyte]]: One billion gigabytes of data  

### Concepts

[[Offline Data Migration]], [[Compliance Audits]], [[Hybrid Migration Strategies]]
---
