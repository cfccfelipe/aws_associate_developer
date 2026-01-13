---
title: Elastic Fabric Adapter
type: concept
importance: high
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
  - "#efa"
  - "#hpc"
  - "#networking"
audience:
  - cloud architect
  - HPC engineer
  - scientific computing specialist
moc: AWS Compute Network
moc_reason: related_to
moc_strength: core
previous: "[[Compute Optimizer]]"
next: "[[SR-IOV and ENA tuning]]"
next_reason: implementation_of
created_date: 2025-09-13
created_time: 15:43
t_step-name:
  - Select compatible instances
  - Enable EFA
  - Install EFA software
t_step-description:
  - Choose EC2 types that support EFA.
  - Configure network interface with EFA in EC2 settings.
  - Install drivers and MPI libraries with EFA support.
t_step-importance:
  - Ensures hardware capability.
  - Activates low-latency networking.
  - Enables OS-bypass and MPI acceleration.
t_step-result:
  - EFA-ready infrastructure.
  - EFA interface attached to instance.
  - Workload ready for HPC execution.
t_step-pitfalls:
  - Selecting unsupported instance family.
  - Missing IAM permissions for EFA attachment.
  - Using incompatible MPI version.
t_step-traceability:
  - Instance type documentation.
  - EC2 network interface config.
  - Installation logs, MPI config.
t_step-example:
  - "`c5n.18xlarge` for CPU-bound HPC."
  - "`--interface-type efa` in CLI."
  - "`efa_installer.sh` from AWS EFA package."
t_context: Elastic Fabric Adapter (EFA) is a network interface for Amazon EC2 instances that enables low-latency, high-throughput communication between nodes in tightly coupled High Performance Computing (HPC) and machine learning workloads. It supports OS-bypass capabilities for Message Passing Interface (MPI) applications, allowing them to scale efficiently across thousands of cores.
t_summary: EFA is a special network card for EC2 that makes supercomputers in the cloud possible. It lets servers talk to each other very fast, with minimal delay, for scientific and AI workloads.
t_element:
  - OS-Bypass – Allows applications to communicate directly with the network interface, reducing latency.
  - High Throughput – Supports large-scale data transfer between nodes.
  - MPI Support – Optimized for HPC applications using MPI libraries.
  - Scalability – Enables scaling to thousands of EC2 instances.
  - Instance Compatibility – Available on specific instance families (e.g., c5n, p4d, hpc6a).
  - EFA Driver – Requires installation of EFA software package.
t_case_of_use:
  - Run tightly coupled HPC simulations like computational fluid dynamics.
  - Train large-scale deep learning models across multiple GPU instances.
  - Perform seismic analysis with massive parallel processing.
t_example: A research institution uses EFA-enabled c5n.18xlarge instances to run a climate simulation that requires microsecond-level latency between nodes.
t_choice: Use EFA when inter-node latency is a bottleneck for scaling.
t_judgment: Decide between EFA and standard ENA based on workload coupling.
t_alternative: Use standard networking for loosely coupled or embarrassingly parallel workloads.
t_insight: EFA unlocks HPC-class networking in the AWS cloud.
t_lesson: OS-bypass and MPI integration are key to achieving on-premises supercomputer performance in the cloud.
t_best_practice:
  - Use supported MPI libraries (e.g., OpenMPI, Intel MPI) with EFA integration.
  - Benchmark workloads with and without EFA to validate benefits.
  - Deploy in placement groups for optimal network locality.
t_pitfall:
  - Not all instance types support EFA.
  - Requires specific AMI and driver setup.
  - OS-bypass mode not supported for all workloads.
t_results:
  - Reduced inter-node latency and improved scaling efficiency.
  - Ability to run HPC workloads at cloud scale.
  - Comparable performance to on-premises HPC clusters.
t_challenge:
  - Configuring MPI libraries for EFA.
  - Managing large-scale deployments with placement and capacity constraints.
  - Ensuring driver and kernel compatibility.
---

### Context

context:: Elastic Fabric Adapter (EFA) is a network interface for Amazon EC2 instances that enables low-latency, high-throughput communication between nodes in tightly coupled High Performance Computing (HPC) and machine learning workloads. It supports OS-bypass capabilities for Message Passing Interface (MPI) applications, allowing them to scale efficiently across thousands of cores.

### Summary

summary:: EFA is a special network card for EC2 that makes supercomputers in the cloud possible. It lets servers talk to each other very fast, with minimal delay, for scientific and AI workloads.

### Elements

element:: OS-Bypass – Allows applications to communicate directly with the network interface, reducing latency.
element:: High Throughput – Supports large-scale data transfer between nodes.
element:: MPI Support – Optimized for HPC applications using MPI libraries.
element:: Scalability – Enables scaling to thousands of EC2 instances.
element:: Instance Compatibility – Available on specific instance families (e.g., c5n, p4d, hpc6a).
element:: EFA Driver – Requires installation of EFA software package.

### Cases of Use

case_of_use:: Run tightly coupled HPC simulations like computational fluid dynamics.
case_of_use:: Train large-scale deep learning models across multiple GPU instances.
case_of_use:: Perform seismic analysis with massive parallel processing.

example:: A research institution uses EFA-enabled c5n.18xlarge instances to run a climate simulation that requires microsecond-level latency between nodes.

### Decision-Making

choice:: Use EFA when inter-node latency is a bottleneck for scaling.
judgment:: Decide between EFA and standard ENA based on workload coupling.
alternative:: Use standard networking for loosely coupled or embarrassingly parallel workloads.

### Takeaways

insight:: EFA unlocks HPC-class networking in the AWS cloud.
lesson:: OS-bypass and MPI integration are key to achieving on-premises supercomputer performance in the cloud.

### Best Practices

best_practice:: Use supported MPI libraries (e.g., OpenMPI, Intel MPI) with EFA integration.
best_practice:: Benchmark workloads with and without EFA to validate benefits.
best_practice:: Deploy in placement groups for optimal network locality.

### Pitfalls

pitfall:: Not all instance types support EFA.
pitfall:: Requires specific AMI and driver setup.
pitfall:: OS-bypass mode not supported for all workloads.

### Expected Results

results:: Reduced inter-node latency and improved scaling efficiency.
results:: Ability to run HPC workloads at cloud scale.
results:: Comparable performance to on-premises HPC clusters.

### Challenges

challenge:: Configuring MPI libraries for EFA.
challenge:: Managing large-scale deployments with placement and capacity constraints.
challenge:: Ensuring driver and kernel compatibility.

### Steps Workflow

- step-name:: Select compatible instances
  - step-description:: Choose EC2 types that support EFA.
  - step-importance:: Ensures hardware capability.
  - step-result:: EFA-ready infrastructure.
  - step-pitfalls:: Selecting unsupported instance family.
  - step-traceability:: Instance type documentation.
  - step-example:: `c5n.18xlarge` for CPU-bound HPC.

- step-name:: Enable EFA
  - step-description:: Configure network interface with EFA in EC2 settings.
  - step-importance:: Activates low-latency networking.
  - step-result:: EFA interface attached to instance.
  - step-pitfalls:: Missing IAM permissions for EFA attachment.
  - step-traceability:: EC2 network interface config.
  - step-example:: `--interface-type efa` in CLI.

- step-name:: Install EFA software
  - step-description:: Install drivers and MPI libraries with EFA support.
  - step-importance:: Enables OS-bypass and MPI acceleration.
  - step-result:: Workload ready for HPC execution.
  - step-pitfalls:: Using incompatible MPI version.
  - step-traceability:: Installation logs, MPI config.
  - step-example:: `efa_installer.sh` from AWS EFA package.

### Reference

[[AWS Docs]] - [[Elastic Fabric Adapter Overview]]

### Glossary

[[EFA]]: Elastic Fabric Adapter, AWS network interface for HPC workloads  
[[OS-Bypass]]: Direct application-to-network communication bypassing OS kernel  
[[MPI]]: Message Passing Interface, standard for parallel computing

### Concepts

[[HPC networking]]  
[[Low-latency communication]]  
[[Parallel computing optimization]]
