---
title: Elastic Fabric Adapter tuning
type: implementation
importance: high
complexity: high
priority: NaN
urgency: medium
category: AWS Compute
status:
  - open
  - mark
phase: draft
version: 0.1
last_review: 2025-09-13
tags:
  - "#topic"
  - "#efa"
  - "#hpc"
  - "#networking"
  - "#lowlatency"
audience:
  - cloud architect
  - HPC engineer
  - scientific computing specialist
moc: AWS Compute Network
moc_reason: steps
moc_strength: core
previous: "[[Placement group capacity planning]]"
next: "[[SR-IOV and ENA tuning]]"
next_reason: prerequisite_for
created_date: 2025-09-13
created_time: 16:04
t_element:
  - EFA Driver – AWS-provided software enabling EFA functionality.
  - MPI Libraries – EFA-optimized versions of OpenMPI, Intel MPI, or MVAPICH2.
  - OS-Bypass Mode – Direct application-to-network communication bypassing kernel.
  - Placement Groups – Cluster strategy for optimal network locality.
  - IRQ Affinity – Assigning interrupts to specific CPU cores for performance.
  - Jumbo Frames – MTU set to 9001 for reduced packet overhead.
t_case_of_use:
  - Large-scale CFD simulations requiring microsecond latency.
  - Distributed AI training across multiple GPU nodes.
  - Seismic modeling with thousands of tightly coupled cores.
t_choice: Enable OS-bypass for MPI workloads needing ultra-low latency.
t_judgment: Decide between EFA-enabled and standard ENA instances based on workload coupling.
t_alternative: Use SR-IOV/ENA tuning for loosely coupled or network-bound workloads without MPI.
t_insight: EFA performance gains depend heavily on MPI and OS tuning.
t_lesson: Placement group locality is critical for consistent low latency.
t_best_practice:
  - Use AWS-provided EFA installer to ensure driver compatibility.
  - Align IRQ affinity with NUMA topology.
  - Benchmark with representative workloads before production.
t_pitfall:
  - Running unsupported MPI versions can degrade performance.
  - Not enabling jumbo frames across the entire network path.
  - Ignoring NUMA alignment for network interrupts.
t_results:
  - Lower inter-node latency and higher throughput.
  - Improved scaling efficiency for HPC workloads.
  - Stable performance across large cluster sizes.
t_challenge:
  - Coordinating tuning across hundreds or thousands of nodes.
  - Maintaining driver and library compatibility during updates.
  - Diagnosing performance regressions in complex HPC stacks.
t_step-name:
  - Enable EFA on instance
  - Install EFA driver and libraries
t_step-description:
  - Attach EFA network interface during instance launch.
  - Use AWS EFA installer to deploy drivers and MPI libraries.
t_step-importance:
  - Activates EFA capabilities.
  - Ensures compatibility and performance.
t_step-result:
  - Instance ready for EFA tuning.
  - EFA stack installed.
t_step-pitfalls:
  - Selecting unsupported instance type.
  - Skipping reboot after installation.
t_step-traceability:
  - Launch template config.
  - Installation logs.
t_step-example:
  - "`--network-interface-type efa`"
  - "`efa_installer.sh --yes`"
t_context: Elastic Fabric Adapter tuning focuses on optimizing AWS EFA-enabled EC2 instances for high-performance computing (HPC) and tightly coupled workloads. EFA provides low-latency, high-throughput networking with OS-bypass capabilities for MPI applications. Proper tuning ensures maximum performance, stability, and scalability across large node counts.
t_summary: EFA tuning is like fine-tuning a race car’s engine for maximum speed on a specific track—adjusting drivers, libraries, and network settings so your HPC jobs run as fast and efficiently as possible.
t_example: A weather modeling team tunes EFA-enabled c6gn instances with optimized MPI settings, reducing simulation runtime by 18%.
---

### Context

context:: [[Elastic Fabric Adapter tuning]] focuses on optimizing AWS EFA-enabled EC2 instances for high-performance computing (HPC) and tightly coupled workloads. EFA provides low-latency, high-throughput networking with OS-bypass capabilities for MPI applications. Proper tuning ensures maximum performance, stability, and scalability across large node counts.

### Summary

summary:: EFA tuning is like fine-tuning a race car’s engine for maximum speed on a specific track—adjusting drivers, libraries, and network settings so your HPC jobs run as fast and efficiently as possible.

### Elements

- element:: EFA Driver – AWS-provided software enabling EFA functionality.
- element:: MPI Libraries – EFA-optimized versions of OpenMPI, Intel MPI, or MVAPICH2.
- element:: OS-Bypass Mode – Direct application-to-network communication bypassing kernel.
- element:: Placement Groups – Cluster strategy for optimal network locality.
- element:: IRQ Affinity – Assigning interrupts to specific CPU cores for performance.
- element:: Jumbo Frames – MTU set to 9001 for reduced packet overhead.

### Cases of Use

- case_of_use:: Large-scale CFD simulations requiring microsecond latency.
- case_of_use:: Distributed AI training across multiple GPU nodes.
- case_of_use:: Seismic modeling with thousands of tightly coupled cores.

example:: A weather modeling team tunes EFA-enabled c6gn instances with optimized MPI settings, reducing simulation runtime by 18%.

### Decision-Making

- choice:: Enable OS-bypass for MPI workloads needing ultra-low latency.
- judgment:: Decide between EFA-enabled and standard ENA instances based on workload coupling.
- alternative:: Use SR-IOV/ENA tuning for loosely coupled or network-bound workloads without MPI.

### Takeaways

- insight:: EFA performance gains depend heavily on MPI and OS tuning.
- lesson:: Placement group locality is critical for consistent low latency.

### Best Practices

- best_practice:: Use AWS-provided EFA installer to ensure driver compatibility.
- best_practice:: Align IRQ affinity with NUMA topology.
- best_practice:: Benchmark with representative workloads before production.

### Pitfalls

- pitfall:: Running unsupported MPI versions can degrade performance.
- pitfall:: Not enabling jumbo frames across the entire network path.
- pitfall:: Ignoring NUMA alignment for network interrupts.

### Expected Results

- results:: Lower inter-node latency and higher throughput.
- results:: Improved scaling efficiency for HPC workloads.
- results:: Stable performance across large cluster sizes.

### Challenges

- challenge:: Coordinating tuning across hundreds or thousands of nodes.
- challenge:: Maintaining driver and library compatibility during updates.
- challenge:: Diagnosing performance regressions in complex HPC stacks.

### Steps Workflow

- step-name:: Enable EFA on instance
  - step-description:: Attach EFA network interface during instance launch.
  - step-importance:: Activates EFA capabilities.
  - step-result:: Instance ready for EFA tuning.
  - step-pitfalls:: Selecting unsupported instance type.
  - step-traceability:: Launch template config.
  - step-example:: `--network-interface-type efa`

- step-name:: Install EFA driver and libraries
  - step-description:: Use AWS EFA installer to deploy drivers and MPI libraries.
  - step-importance:: Ensures compatibility and performance.
  - step-result:: EFA stack installed.
  - step-pitfalls:: Skipping reboot after installation.
  - step-traceability:: Installation logs.
  - step-example:: `efa_installer.sh --yes`

- step