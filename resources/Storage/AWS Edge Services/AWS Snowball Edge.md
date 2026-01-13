---
title: "[[AWS Snowball Edge]]"
type: implementation
importance: high
complexity: medium
priority: NaN
urgency: medium
category: "[[AWS Edge Services]]"
status:
  - open
phase: draft
version: 0.1
last_review: 2025-09-19
tags:
  - "#topic"
  - "#aws"
  - "#snowball"
  - "#edge"
audience:
  - cloud-engineers
  - data-migration-teams
  - edge-architects
moc: "[[Edge Devices]]"
moc_reason: steps
moc_strength: core
previous: "[[AWS Snowcone]]"
next: "[[AWS Snowmobile]]"
next_reason: prerequisite_for
created_date: 2025-09-19
created_time: 09:18
t_element:
  - Storage-Optimized Model – up to petabytes of storage
  - Compute-Optimized Model – includes GPU/EC2-like compute power
  - Clustering – multiple devices combined for scale-out workloads
  - OpsHub – GUI for managing Snow devices
  - Encryption – integrated with AWS KMS for secure transfers
t_case_of_use:
  - Large-scale data migration to AWS (hundreds of TBs to PBs)
  - Edge compute for analytics in disconnected environments
  - Disaster recovery and temporary on-premises workloads
t_challenge:
  - Physical logistics of shipping and handling devices
  - Managing clustering and workload distribution
  - Ensuring secure chain of custody for sensitive data
t_alternative: Direct Connect or high-speed online transfer
t_choice: Use online transfer when bandwidth and time allow
t_judgment: Human judgment is critical in choosing between offline migration vs. network transfer
t_best_practice:
  - Use OpsHub for simplified device management
  - Encrypt all data with KMS before transfer
  - Document chain of custody for compliance audits
t_insight:
  - Snowball Edge bridges offline migration and edge compute
  - Clustering extends capacity and compute at the edge
  - OpsHub simplifies management for non-CLI users
t_pitfall:
  - Underestimating shipping time in migration planning
  - Not clustering devices when workloads exceed single-device limits
  - Ignoring compliance documentation for sensitive data transfers
t_results:
  - Secure, large-scale data migration to AWS
  - Edge compute capability in disconnected or hybrid environments
  - Auditable, compliant transfer process
t_step-name:
  - Order and receive Snowball Edge device
  - Configure and load data
  - Ship back and ingest into AWS
t_step-description:
  - Request device via AWS console, shipped to site
  - Use OpsHub or CLI to configure storage/compute and load data
  - Return device to AWS for ingestion into S3 or other services
t_step-importance:
  - Ensures physical availability for migration
  - Ensures correct setup for workload or migration
  - Completes migration workflow
t_step-traceability:
  - Logged in AWS order history
  - Documented in migration plan
  - Chain of custody documented
t_step-result:
  - Device arrives at customer site
  - Data securely stored on device
  - Data available in AWS cloud
t_step-example:
  - How long does it take to receive a Snowball Edge device?
  - How do I encrypt data before loading onto Snowball Edge?
  - When will my data appear in S3 after AWS receives the device?
t_context: AWS Snowball Edge is a petabyte-scale edge device for data migration and edge computing. It comes in storage-optimized and compute-optimized models, supports clustering, and integrates with OpsHub for management. Decision zones include capacity, compute needs, and migration strategy.
t_summary: Snowball Edge is like a rugged shipping container full of servers and storage that you can roll into your data center to move or process huge amounts of data.
---

### Context

context:: AWS Snowball Edge is a petabyte-scale edge device for data migration and edge computing. It comes in storage-optimized and compute-optimized models, supports clustering, and integrates with OpsHub for management. Decision zones include capacity, compute needs, and migration strategy.

### Summary

summary:: Snowball Edge is like a rugged shipping container full of servers and storage that you can roll into your data center to move or process huge amounts of data.

### Elements

- element:: Storage-Optimized Model – up to petabytes of storage  
- element:: Compute-Optimized Model – includes GPU/EC2-like compute power  
- element:: Clustering – multiple devices combined for scale-out workloads  
- element:: OpsHub – GUI for managing Snow devices  
- element:: Encryption – integrated with AWS KMS for secure transfers  

### Cases of Use

- case_of_use:: Large-scale data migration to AWS (hundreds of TBs to PBs)  
- case_of_use:: Edge compute for analytics in disconnected environments  
- case_of_use:: Disaster recovery and temporary on-premises workloads  

### Challenges

- challenge:: Physical logistics of shipping and handling devices  
- challenge:: Managing clustering and workload distribution  
- challenge:: Ensuring secure chain of custody for sensitive data  

### Decision-Making

- alternative:: Direct Connect or high-speed online transfer  
- choice:: Use online transfer when bandwidth and time allow  
- judgment:: Human judgment is critical in choosing between offline migration vs. network transfer  

### Best Practices

- best_practice:: Use OpsHub for simplified device management  
- best_practice:: Encrypt all data with KMS before transfer  
- best_practice:: Document chain of custody for compliance audits  

### Takeaways

- insight:: Snowball Edge bridges offline migration and edge compute  
- insight:: Clustering extends capacity and compute at the edge  
- insight:: OpsHub simplifies management for non-CLI users  

### Pitfalls

- pitfall:: Underestimating shipping time in migration planning  
- pitfall:: Not clustering devices when workloads exceed single-device limits  
- pitfall:: Ignoring compliance documentation for sensitive data transfers  

### Expected Results

- results:: Secure, large-scale data migration to AWS  
- results:: Edge compute capability in disconnected or hybrid environments  
- results:: Auditable, compliant transfer process  

### Steps Workflow

- step-name:: Order and receive Snowball Edge device  
  - step-description:: Request device via AWS console, shipped to site  
  - step-importance:: Ensures physical availability for migration  
  - step-traceability:: Logged in AWS order history  
  - step-result:: Device arrives at customer site  
  - step-example:: "How long does it take to receive a Snowball Edge device?"  

- step-name:: Configure and load data  
  - step-description:: Use OpsHub or CLI to configure storage/compute and load data  
  - step-importance:: Ensures correct setup for workload or migration  
  - step-traceability:: Documented in migration plan  
  - step-result:: Data securely stored on device  
  - step-example:: "How do I encrypt data before loading onto Snowball Edge?"  

- step-name:: Ship back and ingest into AWS  
  - step-description:: Return device to AWS for ingestion into S3 or other services  
  - step-importance:: Completes migration workflow  
  - step-traceability:: Chain of custody documented  
  - step-result:: Data available in AWS cloud  
  - step-example:: "When will my data appear in S3 after AWS receives the device?"  

### Reference

[[AWS Documentation]] - [[Snowball Edge Overview]]

### Glossary

- [[OpsHub]]: AWS GUI for managing Snow devices  
- [[Clustering]]: Combining multiple devices for scale-out workloads  
- [[KMS Encryption]]: AWS Key Management Service for securing data  

### Concepts

[[Offline Data Migration]], [[Edge Compute]], [[Hybrid Cloud Workflows]]
---
