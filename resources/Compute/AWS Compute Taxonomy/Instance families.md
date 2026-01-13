---
title: Instance families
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
  - "#ec2"
  - "#families"
  - "#taxonomy"
audience:
  - cloud architect
  - infra engineer
moc: AWS Compute Taxonomy
moc_reason: structure
moc_strength: core
previous: "[[EC2 fundamentals]]"
next: "[[Attribute suffixes]]"
next_reason: explains
created_date: 2025-09-13
created_time: 15:09
t_step-name:
  - Identify workload characteristics
  - Select generation
  - Size instance
t_step-description:
  - Define CPU, memory, storage, and acceleration needs.
  - Choose latest supported generation for performance and Nitro features.
  - Pick size (e.g., large, xlarge) based on expected load.
t_step-importance:
  - Aligns instance family to workload.
  - Ensures optimal efficiency and security.
  - Prevents over/underprovisioning.
t_step-result:
  - Clear family selection.
  - Instance with modern hardware.
  - Right-sized instance.
t_step-pitfalls:
  - Misjudging resource bottlenecks.
  - Compatibility issues with legacy software.
  - Ignoring scaling patterns.
t_step-traceability:
  - Architecture decision log.
  - Instance type matrix.
  - Cost Explorer trends.
t_step-example:
  - ML training → P family.
  - C7g for ARM workloads.
  - R6i.2xlarge for analytics.
t_context: EC2 instance families categorize virtual machines based on their performance characteristics. This taxonomy helps architects select the right compute resources for specific workloads, balancing CPU, memory, storage, and acceleration needs. It’s essential for cost optimization, performance tuning, and workload alignment.
t_summary: Instance families are groups of virtual machines that are built for different types of jobs. Some are better for fast computing, others for storing lots of data, and some for memory-heavy tasks.
t_element:
  - "M/T – General purpose: balanced CPU, memory, and networking."
  - "C – Compute optimized: high-performance processors for compute-intensive tasks."
  - "R/X/Z – Memory optimized: large RAM for in-memory databases and analytics."
  - "I/D/H – Storage optimized: high IOPS and throughput for large datasets."
  - "P/G/F/VT – Accelerated computing: GPUs, FPGAs, and specialized processors."
  - Size – Defines resource allocation (e.g., large, xlarge, 2xlarge).
  - Generation – Indicates hardware version (e.g., C6i, M7g).
t_case_of_use:
  - Use C family for scientific simulations or batch processing.
  - Use R family for SAP HANA or Redis in-memory databases.
  - Use P family for machine learning training with GPU acceleration.
t_example: A media company uses I3 instances to process and store high-resolution video files with fast disk access.
t_choice:
  - Match workload profile to family traits (CPU, memory, storage).
  - Select generation for latest performance and Nitro features.
t_judgment: Choose between general purpose and specialized families based on cost-performance tradeoff.
t_alternative: Use burstable T family for low baseline workloads with occasional spikes.
t_insight: Instance families simplify workload alignment and performance tuning.
t_lesson: Choosing the wrong family can lead to underperformance or overspending.
t_best_practice:
  - Benchmark workload before selecting instance family.
  - Use latest generation for Nitro benefits and efficiency.
  - Tag instances by family for cost tracking and governance.
t_pitfall:
  - Assuming newer generation always improves performance for all workloads.
  - Ignoring storage or network needs when selecting family.
  - Overlooking licensing implications with accelerated families.
t_results:
  - Workload runs on optimized infrastructure with predictable performance.
  - Cost aligned with resource utilization.
  - Easier scaling and automation using consistent family traits.
t_challenge:
  - Balancing cost vs performance across families.
  - Migrating workloads between families with different architectures.
  - Understanding subtle differences between similar families (e.g., R vs X).
---

### Context

context:: EC2 instance families categorize virtual machines based on their performance characteristics. This taxonomy helps architects select the right compute resources for specific workloads, balancing CPU, memory, storage, and acceleration needs. It’s essential for cost optimization, performance tuning, and workload alignment.

### Summary

summary:: Instance families are groups of virtual machines that are built for different types of jobs. Some are better for fast computing, others for storing lots of data, and some for memory-heavy tasks.

### Elements

element:: M/T – General purpose: balanced CPU, memory, and networking.
element:: C – Compute optimized: high-performance processors for compute-intensive tasks.
element:: R/X/Z – Memory optimized: large RAM for in-memory databases and analytics.
element:: I/D/H – Storage optimized: high IOPS and throughput for large datasets.
element:: P/G/F/VT – Accelerated computing: GPUs, FPGAs, and specialized processors.
element:: Size – Defines resource allocation (e.g., large, xlarge, 2xlarge).
element:: Generation – Indicates hardware version (e.g., C6i, M7g).

### Cases of Use

case_of_use:: Use C family for scientific simulations or batch processing.
case_of_use:: Use R family for SAP HANA or Redis in-memory databases.
case_of_use:: Use P family for machine learning training with GPU acceleration.

example:: A media company uses I3 instances to process and store high-resolution video files with fast disk access.

### Decision-Making

choice:: Match workload profile to family traits (CPU, memory, storage).
choice:: Select generation for latest performance and Nitro features.
judgment:: Choose between general purpose and specialized families based on cost-performance tradeoff.
alternative:: Use burstable T family for low baseline workloads with occasional spikes.

### Takeaways

insight:: Instance families simplify workload alignment and performance tuning.
lesson:: Choosing the wrong family can lead to underperformance or overspending.

### Best Practices

best_practice:: Benchmark workload before selecting instance family.
best_practice:: Use latest generation for Nitro benefits and efficiency.
best_practice:: Tag instances by family for cost tracking and governance.

### Pitfalls

pitfall:: Assuming newer generation always improves performance for all workloads.
pitfall:: Ignoring storage or network needs when selecting family.
pitfall:: Overlooking licensing implications with accelerated families.

### Expected Results

results:: Workload runs on optimized infrastructure with predictable performance.
results:: Cost aligned with resource utilization.
results:: Easier scaling and automation using consistent family traits.

### Challenges

challenge:: Balancing cost vs performance across families.
challenge:: Migrating workloads between families with different architectures.
challenge:: Understanding subtle differences between similar families (e.g., R vs X).

### Steps Workflow

- step-name:: Identify workload characteristics
  - step-description:: Define CPU, memory, storage, and acceleration needs.
  - step-importance:: Aligns instance family to workload.
  - step-result:: Clear family selection.
  - step-pitfalls:: Misjudging resource bottlenecks.
  - step-traceability:: Architecture decision log.
  - step-example:: ML training → P family.

- step-name:: Select generation
  - step-description:: Choose latest supported generation for performance and Nitro features.
  - step-importance:: Ensures optimal efficiency and security.
  - step-result:: Instance with modern hardware.
  - step-pitfalls:: Compatibility issues with legacy software.
  - step-traceability:: Instance type matrix.
  - step-example:: C7g for ARM workloads.

- step-name:: Size instance
  - step-description:: Pick size (e.g., large, xlarge) based on expected load.
  - step-importance:: Prevents over/underprovisioning.
  - step-result:: Right-sized instance.
  - step-pitfalls:: Ignoring scaling patterns.
  - step-traceability:: Cost Explorer trends.
  - step-example:: R6i.2xlarge for analytics.

### Reference

[[AWS Docs]] - [[EC2 Instance Types]]

### Glossary

[[Instance family]]: Group of EC2 types with shared performance traits  
[[Generation]]: Hardware version of EC2 instance  
[[Size]]: Resource allocation level within a family

### Concepts

[[Workload profiling]]  
[[Compute optimization]]  
[[Resource alignment]]
