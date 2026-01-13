---
title: Compute-data integration
type: concept
importance: high
complexity: medium
priority: NaN
urgency: medium
category: AWS Compute
status:
  - open
  - mark
  - done
phase: draft
version: "0.1"
last_review: 2025-09-13
tags:
  - "#topic"
  - "#compute"
  - "#data"
  - "#integration"
  - "#performance"
audience:
  - cloud architect
  - data engineer
  - HPC engineer
moc: AWS Event Architectures
moc_reason: related_to
moc_strength: core
previous: "[[Advanced serverless orchestration]]"
next: "[[Service quotas planning]]"
next_reason: related_to
created_date: 2025-09-13
created_time: 15:49
t_step-name:
  - Profile workload I/O
  - Select storage service
  - Optimize integration
t_step-description:
  - Measure read/write patterns, throughput, and latency needs.
  - Choose FSx, EFS, or S3 based on profile.
  - Configure network, mount points, and caching.
t_step-importance:
  - Guides storage selection and tuning.
  - Ensures optimal performance and cost.
  - Maximizes throughput and minimizes latency.
t_step-result:
  - I/O profile documented.
  - Storage provisioned for workload.
  - Compute and storage operate in sync.
t_step-pitfalls:
  - Skipping profiling leads to mismatched resources.
  - Using object storage for low-latency transactional workloads.
  - Not enabling enhanced networking on EC2.
t_step-traceability:
  - Benchmark reports.
  - Architecture decision log.
  - System config scripts.
t_step-example:
  - Sequential read-heavy workload for analytics.
  - FSx for Lustre for HPC scratch space.
  - Mount FSx via high-throughput ENA-enabled interface.
t_context: Compute-data integration aligns compute resources (EC2, ECS, EKS, Lambda) with high-performance storage services (FSx, EFS, S3) to optimize large-scale data processing. It ensures that compute nodes have the right bandwidth, latency, and throughput to match the data source and workload requirements.
t_summary: Compute-data integration is about making sure your processing power and your storage work in sync—so data flows fast enough to keep CPUs and GPUs busy without bottlenecks.
t_element:
  - EC2/ECS/EKS – Compute platforms for batch, streaming, or interactive processing.
  - FSx – High-performance file systems (Lustre, NetApp ONTAP) for HPC and analytics.
  - EFS – Managed NFS for shared, scalable storage.
  - S3 – Object storage for large datasets, staging, and archival.
  - Data Locality – Placing compute close to data to reduce latency.
  - Throughput Tuning – Matching network and storage performance to workload needs.
t_case_of_use:
  - Run HPC simulations with FSx for Lustre as the scratch file system.
  - Process large datasets in parallel using ECS tasks reading from S3.
  - Train ML models with EFS for shared dataset access across GPU nodes.
t_example: A genomics company uses FSx for Lustre linked to S3 to feed terabytes of sequencing data into an EC2-based analysis cluster without I/O bottlenecks.
t_choice: Select storage type based on access pattern (sequential vs random, shared vs exclusive).
t_judgment: Decide between colocating compute and storage in the same AZ or using cross-AZ replication.
t_alternative: Use data caching layers (e.g., Amazon ElastiCache) for ultra-low-latency access.
t_insight: Aligning compute and storage performance prevents idle compute resources and accelerates time-to-results.
t_lesson: Data locality and throughput tuning are as critical as compute sizing.
t_best_practice:
  - Benchmark storage throughput before scaling compute.
  - Use FSx for Lustre for HPC workloads needing POSIX compliance and high IOPS.
  - Optimize S3 access with multipart uploads and Transfer Acceleration for large objects.
t_pitfall:
  - Overprovisioning compute without matching storage performance.
  - Ignoring network bandwidth limits between compute and storage.
  - Using inappropriate storage type for workload access patterns.
t_results:
  - Balanced compute and storage performance.
  - Reduced job runtimes and improved cost efficiency.
  - Scalable architecture for data-intensive workloads.
t_challenge:
  - Coordinating scaling of compute and storage independently.
  - Managing data transfer costs across regions or AZs.
  - Ensuring security and compliance for data in transit and at rest.
---

### Context

context:: Compute-data integration aligns compute resources (EC2, ECS, EKS, Lambda) with high-performance storage services (FSx, EFS, S3) to optimize large-scale data processing. It ensures that compute nodes have the right bandwidth, latency, and throughput to match the data source and workload requirements.

### Summary

summary:: Compute-data integration is about making sure your processing power and your storage work in sync—so data flows fast enough to keep CPUs and GPUs busy without bottlenecks.

### Elements

element:: EC2/ECS/EKS – Compute platforms for batch, streaming, or interactive processing.
element:: FSx – High-performance file systems (Lustre, NetApp ONTAP) for HPC and analytics.
element:: EFS – Managed NFS for shared, scalable storage.
element:: S3 – Object storage for large datasets, staging, and archival.
element:: Data Locality – Placing compute close to data to reduce latency.
element:: Throughput Tuning – Matching network and storage performance to workload needs.

### Cases of Use

case_of_use:: Run HPC simulations with FSx for Lustre as the scratch file system.
case_of_use:: Process large datasets in parallel using ECS tasks reading from S3.
case_of_use:: Train ML models with EFS for shared dataset access across GPU nodes.

example:: A genomics company uses FSx for Lustre linked to S3 to feed terabytes of sequencing data into an EC2-based analysis cluster without I/O bottlenecks.

### Decision-Making

choice:: Select storage type based on access pattern (sequential vs random, shared vs exclusive).
judgment:: Decide between colocating compute and storage in the same AZ or using cross-AZ replication.
alternative:: Use data caching layers (e.g., Amazon ElastiCache) for ultra-low-latency access.

### Takeaways

insight:: Aligning compute and storage performance prevents idle compute resources and accelerates time-to-results.
lesson:: Data locality and throughput tuning are as critical as compute sizing.

### Best Practices

best_practice:: Benchmark storage throughput before scaling compute.
best_practice:: Use FSx for Lustre for HPC workloads needing POSIX compliance and high IOPS.
best_practice:: Optimize S3 access with multipart uploads and Transfer Acceleration for large objects.

### Pitfalls

pitfall:: Overprovisioning compute without matching storage performance.
pitfall:: Ignoring network bandwidth limits between compute and storage.
pitfall:: Using inappropriate storage type for workload access patterns.

### Expected Results

results:: Balanced compute and storage performance.
results:: Reduced job runtimes and improved cost efficiency.
results:: Scalable architecture for data-intensive workloads.

### Challenges

challenge:: Coordinating scaling of compute and storage independently.
challenge:: Managing data transfer costs across regions or AZs.
challenge:: Ensuring security and compliance for data in transit and at rest.

### Steps Workflow

- step-name:: Profile workload I/O
  - step-description:: Measure read/write patterns, throughput, and latency needs.
  - step-importance:: Guides storage selection and tuning.
  - step-result:: I/O profile documented.
  - step-pitfalls:: Skipping profiling leads to mismatched resources.
  - step-traceability:: Benchmark reports.
  - step-example:: Sequential read-heavy workload for analytics.

- step-name:: Select storage service
  - step-description:: Choose FSx, EFS, or S3 based on profile.
  - step-importance:: Ensures optimal performance and cost.
  - step-result:: Storage provisioned for workload.
  - step-pitfalls:: Using object storage for low-latency transactional workloads.
  - step-traceability:: Architecture decision log.
  - step-example:: FSx for Lustre for HPC scratch space.

- step-name:: Optimize integration
  - step-description:: Configure network, mount points, and caching.
  - step-importance:: Maximizes throughput and minimizes latency.
  - step-result:: Compute and storage operate in sync.
  - step-pitfalls:: Not enabling enhanced networking on EC2.
  - step-traceability:: System config scripts.
  - step-example:: Mount FSx via high-throughput ENA-enabled interface.

### Reference

[[AWS Docs]] - [[Compute and Storage Integration Patterns]]

### Glossary

[[FSx for Lustre]]: High-performance file system for HPC workloads  
[[Data Locality]]: Placing compute close to data to reduce latency  
[[Throughput Tuning]]: Adjusting network/storage settings to match workload needs

### Concepts

[[Data pipelines]]  
[[HPC storage integration]]  
[[Performance optimization]]
