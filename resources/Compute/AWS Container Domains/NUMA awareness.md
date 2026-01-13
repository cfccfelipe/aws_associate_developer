---
title: NUMA awareness
type: concept
importance: medium
complexity: high
priority: NaN
urgency: medium
category: AWS Compute
status:
  - open
  - important
phase: draft
version: 0.1
last_review: 2025-09-13
tags:
  - "#topic"
  - "#numa"
  - "#performance"
  - "#compute"
audience:
  - cloud architect
  - HPC engineer
  - performance tuning specialist
moc: AWS Container Domains
moc_reason: related_to
moc_strength: core
previous: "[[SR-IOV and ENA tuning]]"
next: "[[ECS Anywhere]]"
next_reason: related_to
created_date: 2025-09-13
created_time: 15:45
t_step-name:
  - Inspect NUMA topology
  - Bind processes to NUMA nodes
  - Monitor and adjust
t_step-description:
  - Use `lscpu` or `numactl --hardware` to view CPU and memory layout.
  - Use `numactl` or taskset to pin workloads to specific nodes.
  - Track performance metrics and adjust bindings as needed.
t_step-importance:
  - Provides baseline for tuning.
  - Reduces remote memory access.
  - Ensures sustained optimization.
t_step-result:
  - Clear map of NUMA nodes and cores.
  - Improved memory locality.
  - Stable, optimized workload performance.
t_step-pitfalls:
  - Misinterpreting topology output.
  - Binding to overloaded nodes.
  - Not re-tuning after scaling or instance changes.
t_step-traceability:
  - System inspection logs.
  - Process affinity settings.
  - CloudWatch metrics, OS performance tools.
t_step-example:
  - "`numactl --hardware`"
  - "`numactl --cpunodebind=0 --membind=0 ./app`"
  - Monitor `numastat` output.
t_context: NUMA (Non-Uniform Memory Access) awareness is the practice of aligning compute workloads with the memory and CPU locality of large EC2 instances. On multi-socket or multi-NUMA-node systems, memory access times vary depending on whether the memory is local to the CPU core executing the thread. NUMA-aware applications can improve performance by binding processes and memory allocations to the same NUMA node.
t_summary: NUMA awareness means making sure your app’s CPU and memory are close together inside the server, so it runs faster and wastes less time waiting for data.
t_element:
  - NUMA Node – Group of CPU cores and directly attached memory.
  - Local vs Remote Memory – Local memory has lower latency; remote memory access is slower.
  - CPU Affinity – Binding threads to specific CPU cores or NUMA nodes.
  - Memory Binding – Allocating memory from the same NUMA node as the executing CPU.
  - Instance Types – Large EC2 instances (e.g., x2idn, u-24tb1) have multiple NUMA nodes.
  - OS Tools – `numactl`, `lscpu`, and `/sys/devices/system/node/` for inspection and control.
t_case_of_use:
  - Optimize in-memory databases on large-memory instances.
  - Improve HPC simulation performance by reducing remote memory access.
  - Tune JVM heap allocation for NUMA-aware garbage collection.
t_example: A financial analytics platform binds its risk calculation threads and memory to the same NUMA node on an x2idn.32xlarge instance, reducing latency by 20%.
t_choice: Apply NUMA tuning for workloads sensitive to memory latency.
t_judgment: Decide between manual binding and application-level NUMA awareness.
t_alternative: Use smaller instance sizes to avoid multi-NUMA complexity.
t_insight: NUMA-aware scheduling can significantly improve performance for memory-intensive workloads.
t_lesson: Without NUMA awareness, threads may suffer from unpredictable latency.
t_best_practice:
  - Profile workloads to identify NUMA-related bottlenecks.
  - Use `numactl` to bind processes and memory allocations.
  - Align container CPU pinning with NUMA topology in ECS/EKS.
t_pitfall:
  - Over-constraining CPU affinity can reduce flexibility for other workloads.
  - Ignoring NUMA topology on large instances can waste performance potential.
  - Misaligned memory allocation can cause cross-node traffic spikes.
t_results:
  - Lower memory access latency.
  - More predictable performance for memory-bound workloads.
  - Better scaling efficiency on large instances.
t_challenge:
  - Coordinating NUMA tuning across multiple nodes in a cluster.
  - Ensuring application compatibility with NUMA binding.
  - Balancing NUMA optimization with container orchestration scheduling.
---

### Context

context:: NUMA (Non-Uniform Memory Access) awareness is the practice of aligning compute workloads with the memory and CPU locality of large EC2 instances. On multi-socket or multi-NUMA-node systems, memory access times vary depending on whether the memory is local to the CPU core executing the thread. NUMA-aware applications can improve performance by binding processes and memory allocations to the same NUMA node.

### Summary

summary:: NUMA awareness means making sure your app’s CPU and memory are close together inside the server, so it runs faster and wastes less time waiting for data.

### Elements

element:: NUMA Node – Group of CPU cores and directly attached memory.
element:: Local vs Remote Memory – Local memory has lower latency; remote memory access is slower.
element:: CPU Affinity – Binding threads to specific CPU cores or NUMA nodes.
element:: Memory Binding – Allocating memory from the same NUMA node as the executing CPU.
element:: Instance Types – Large EC2 instances (e.g., x2idn, u-24tb1) have multiple NUMA nodes.
element:: OS Tools – `numactl`, `lscpu`, and `/sys/devices/system/node/` for inspection and control.

### Cases of Use

case_of_use:: Optimize in-memory databases on large-memory instances.
case_of_use:: Improve HPC simulation performance by reducing remote memory access.
case_of_use:: Tune JVM heap allocation for NUMA-aware garbage collection.

example:: A financial analytics platform binds its risk calculation threads and memory to the same NUMA node on an x2idn.32xlarge instance, reducing latency by 20%.

### Decision-Making

choice:: Apply NUMA tuning for workloads sensitive to memory latency.
judgment:: Decide between manual binding and application-level NUMA awareness.
alternative:: Use smaller instance sizes to avoid multi-NUMA complexity.

### Takeaways

insight:: NUMA-aware scheduling can significantly improve performance for memory-intensive workloads.
lesson:: Without NUMA awareness, threads may suffer from unpredictable latency.

### Best Practices

best_practice:: Profile workloads to identify NUMA-related bottlenecks.
best_practice:: Use `numactl` to bind processes and memory allocations.
best_practice:: Align container CPU pinning with NUMA topology in ECS/EKS.

### Pitfalls

pitfall:: Over-constraining CPU affinity can reduce flexibility for other workloads.
pitfall:: Ignoring NUMA topology on large instances can waste performance potential.
pitfall:: Misaligned memory allocation can cause cross-node traffic spikes.

### Expected Results

results:: Lower memory access latency.
results:: More predictable performance for memory-bound workloads.
results:: Better scaling efficiency on large instances.

### Challenges

challenge:: Coordinating NUMA tuning across multiple nodes in a cluster.
challenge:: Ensuring application compatibility with NUMA binding.
challenge:: Balancing NUMA optimization with container orchestration scheduling.

### Steps Workflow

- step-name:: Inspect NUMA topology
  - step-description:: Use `lscpu` or `numactl --hardware` to view CPU and memory layout.
  - step-importance:: Provides baseline for tuning.
  - step-result:: Clear map of NUMA nodes and cores.
  - step-pitfalls:: Misinterpreting topology output.
  - step-traceability:: System inspection logs.
  - step-example:: `numactl --hardware`

- step-name:: Bind processes to NUMA nodes
  - step-description:: Use `numactl` or taskset to pin workloads to specific nodes.
  - step-importance:: Reduces remote memory access.
  - step-result:: Improved memory locality.
  - step-pitfalls:: Binding to overloaded nodes.
  - step-traceability:: Process affinity settings.
  - step-example:: `numactl --cpunodebind=0 --membind=0 ./app`

- step-name:: Monitor and adjust
  - step-description:: Track performance metrics and adjust bindings as needed.
  - step-importance:: Ensures sustained optimization.
  - step-result:: Stable, optimized workload performance.
  - step-pitfalls:: Not re-tuning after scaling or instance changes.
  - step-traceability:: CloudWatch metrics, OS performance tools.
  - step-example:: Monitor `numastat` output.

### Reference

[[AWS Docs]] - [[Optimizing for NUMA on EC2]]

### Glossary

[[NUMA]]: Non-Uniform Memory Access, architecture where memory access time depends on memory location relative to CPU  
[[CPU Affinity]]: Binding processes to specific CPU cores  
[[Memory Binding]]: Allocating memory from a specific NUMA node

### Concepts

[[Compute optimization]]  
[[Memory latency tuning]]  
[[High-performance computing]]
