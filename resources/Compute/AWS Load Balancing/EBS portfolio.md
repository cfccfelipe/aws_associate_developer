---
title: EBS portfolio
type: concept
importance: high
complexity: medium
priority: NaN
urgency: medium
category: AWS Compute
status:
  - open
  - mark
  - memory
phase: draft
version: 0.1
last_review: 2025-09-13
tags:
  - "#topic"
  - "#ebs"
  - "#blockstorage"
  - "#volumes"
audience:
  - cloud architect
  - storage engineer
moc: AWS Load Balancing
moc_reason: part_of
moc_strength: core
previous: "[[GWLB overview]]"
next: "[[Instance store]]"
next_reason: contrasts_with
created_date: 2025-09-13
created_time: 15:30
t_step-name:
  - Choose volume type
  - Attach to EC2
  - Backup with snapshots
t_step-description:
  - Match workload requirements to EBS type.
  - Mount volume to instance in same AZ.
  - Create snapshots for point-in-time recovery.
t_step-importance:
  - Ensures optimal performance and cost.
  - Makes storage available to workload.
  - Protects against data loss.
t_step-result:
  - Correct volume provisioned.
  - Volume ready for use.
  - Backup stored in S3.
t_step-pitfalls:
  - Misaligned type leads to inefficiency.
  - AZ mismatch prevents attachment.
  - Infrequent backups risk data loss.
t_step-traceability:
  - Architecture decision log.
  - EC2 console, CLI logs.
  - Snapshot IDs, backup policy.
t_step-example:
  - gp3 for web app backend.
  - "`aws ec2 attach-volume --volume-id vol-123 --instance-id i-456`"
  - "`aws ec2 create-snapshot --volume-id vol-123`"
t_context: Amazon Elastic Block Store (EBS) provides persistent block storage volumes for EC2 instances. It offers multiple volume types optimized for performance, throughput, or cost, and supports features like snapshots, encryption, and resizing without downtime.
t_summary: EBS is like a hard drive for your cloud server that keeps data even when the server is turned off. You can choose faster or cheaper types depending on your needs.
t_element:
  - gp2/gp3 – General Purpose SSD volumes for balanced price/performance.
  - io1/io2 – Provisioned IOPS SSD volumes for high-performance workloads.
  - st1 – Throughput-optimized HDD for large, sequential workloads.
  - sc1 – Cold HDD for infrequently accessed data.
  - Snapshots – Point-in-time backups stored in S3.
  - Encryption – AES-256 encryption at rest, integrated with KMS.
  - AZ Scope – Volumes are tied to a single Availability Zone.
t_case_of_use:
  - Use gp3 for general workloads with configurable IOPS and throughput.
  - Use io2 for mission-critical databases requiring high IOPS.
  - Use st1 for big data analytics with large sequential reads/writes.
t_example: A SaaS provider uses io2 volumes for its production PostgreSQL database to ensure consistent low-latency performance.
t_choice: Select volume type based on performance, durability, and cost requirements.
t_judgment: Decide between SSD and HDD based on IOPS vs throughput needs.
t_alternative: Use Instance Store for ephemeral, high-speed temporary storage.
t_insight: EBS offers flexibility in performance and cost with persistent storage.
t_lesson: Matching volume type to workload is key for efficiency.
t_best_practice:
  - Use gp3 instead of gp2 for cost savings and performance tuning.
  - Enable encryption by default for compliance.
  - Take regular snapshots for backup and disaster recovery.
t_pitfall:
  - Using HDD volumes for random I/O workloads causes poor performance.
  - Forgetting to delete unused volumes incurs unnecessary costs.
  - Not monitoring burst credits on gp2 volumes can lead to throttling.
t_results:
  - Persistent, reliable storage for EC2 workloads.
  - Optimized cost/performance balance.
  - Simplified backup and restore processes.
t_challenge:
  - Migrating between volume types with minimal downtime.
  - Managing performance at scale across many volumes.
  - Balancing snapshot frequency with storage costs.
---

### Context

context:: Amazon Elastic Block Store (EBS) provides persistent block storage volumes for EC2 instances. It offers multiple volume types optimized for performance, throughput, or cost, and supports features like snapshots, encryption, and resizing without downtime.

### Summary

summary:: EBS is like a hard drive for your cloud server that keeps data even when the server is turned off. You can choose faster or cheaper types depending on your needs.

### Elements

element:: gp2/gp3 – General Purpose SSD volumes for balanced price/performance.
element:: io1/io2 – Provisioned IOPS SSD volumes for high-performance workloads.
element:: st1 – Throughput-optimized HDD for large, sequential workloads.
element:: sc1 – Cold HDD for infrequently accessed data.
element:: Snapshots – Point-in-time backups stored in S3.
element:: Encryption – AES-256 encryption at rest, integrated with KMS.
element:: AZ Scope – Volumes are tied to a single Availability Zone.

### Cases of Use

case_of_use:: Use gp3 for general workloads with configurable IOPS and throughput.
case_of_use:: Use io2 for mission-critical databases requiring high IOPS.
case_of_use:: Use st1 for big data analytics with large sequential reads/writes.

example:: A SaaS provider uses io2 volumes for its production PostgreSQL database to ensure consistent low-latency performance.

### Decision-Making

choice:: Select volume type based on performance, durability, and cost requirements.
judgment:: Decide between SSD and HDD based on IOPS vs throughput needs.
alternative:: Use Instance Store for ephemeral, high-speed temporary storage.

### Takeaways

insight:: EBS offers flexibility in performance and cost with persistent storage.
lesson:: Matching volume type to workload is key for efficiency.

### Best Practices

best_practice:: Use gp3 instead of gp2 for cost savings and performance tuning.
best_practice:: Enable encryption by default for compliance.
best_practice:: Take regular snapshots for backup and disaster recovery.

### Pitfalls

pitfall:: Using HDD volumes for random I/O workloads causes poor performance.
pitfall:: Forgetting to delete unused volumes incurs unnecessary costs.
pitfall:: Not monitoring burst credits on gp2 volumes can lead to throttling.

### Expected Results

results:: Persistent, reliable storage for EC2 workloads.
results:: Optimized cost/performance balance.
results:: Simplified backup and restore processes.

### Challenges

challenge:: Migrating between volume types with minimal downtime.
challenge:: Managing performance at scale across many volumes.
challenge:: Balancing snapshot frequency with storage costs.

### Steps Workflow

- step-name:: Choose volume type
  - step-description:: Match workload requirements to EBS type.
  - step-importance:: Ensures optimal performance and cost.
  - step-result:: Correct volume provisioned.
  - step-pitfalls:: Misaligned type leads to inefficiency.
  - step-traceability:: Architecture decision log.
  - step-example:: gp3 for web app backend.

- step-name:: Attach to EC2
  - step-description:: Mount volume to instance in same AZ.
  - step-importance:: Makes storage available to workload.
  - step-result:: Volume ready for use.
  - step-pitfalls:: AZ mismatch prevents attachment.
  - step-traceability:: EC2 console, CLI logs.
  - step-example:: `aws ec2 attach-volume --volume-id vol-123 --instance-id i-456`

- step-name:: Backup with snapshots
  - step-description:: Create snapshots for point-in-time recovery.
  - step-importance:: Protects against data loss.
  - step-result:: Backup stored in S3.
  - step-pitfalls:: Infrequent backups risk data loss.
  - step-traceability:: Snapshot IDs, backup policy.
  - step-example:: `aws ec2 create-snapshot --volume-id vol-123`

### Reference

[[AWS Docs]] - [[EBS Volume Types]]

### Glossary

[[EBS]]: Elastic Block Store, persistent block storage for EC2  
[[IOPS]]: Input/Output Operations Per Second  
[[Snapshot]]: Point-in-time backup of an EBS volume

### Concepts

[[Persistent storage]]  
[[Block storage optimization]]  
[[Backup and recovery]]
