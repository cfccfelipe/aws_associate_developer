---
title: SR-IOV and ENA tuning
type: implementation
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
  - "#sriov"
  - "#ena"
  - "#networking"
  - "#performance"
audience:
  - cloud architect
  - network engineer
  - HPC engineer
moc: AWS Compute Network
moc_reason: implementation_of
moc_strength: core
previous: "[[Elastic Fabric Adapter]]"
next: "[[NUMA awareness]]"
next_reason: related_to
created_date: 2025-09-13
created_time: 15:44
t_step-name:
  - Enable enhanced networking
  - Configure IRQ affinity
  - Adjust queue settings
  - Enable jumbo frames
t_step-description:
  - Activate ENA or Intel VF in instance settings.
  - Bind NIC interrupts to specific CPU cores.
  - Set number of RX/TX queues based on vCPU count and workload.
  - Increase MTU to 9001 for large packet efficiency.
t_step-importance:
  - Unlocks high-performance networking features.
  - Reduces CPU contention and improves cache locality.
  - Improves parallel packet processing.
  - Reduces per-packet overhead.
t_step-result:
  - Instance ready for tuning.
  - Optimized interrupt handling.
  - Balanced network load across cores.
  - Higher throughput for large transfers.
t_step-pitfalls:
  - AMI not supporting ENA drivers.
  - Binding to overloaded cores.
  - Too many queues increasing context switching.
  - Path MTU mismatch causing fragmentation.
t_step-traceability:
  - Instance attribute settings.
  - "`/proc/interrupts` output."
  - "`ethtool -l eth0` output."
  - "`ip link show` output."
t_step-example:
  - "`aws ec2 modify-instance-attribute --instance-id i-123 --ena-support`"
  - Use `irqbalance` or manual `smp_affinity` settings.
  - "`ethtool -L eth0 combined 8`"
  - "`ip link set dev eth0 mtu 9001`"
t_context: SR-IOV (Single Root I/O Virtualization) and ENA (Elastic Network Adapter) tuning are advanced techniques for maximizing packet rate and throughput in AWS EC2 instances. SR-IOV allows direct assignment of network interface resources to virtual machines, reducing CPU overhead, while ENA provides high-performance networking with low latency and high PPS (packets per second) capacity.
t_summary: SR-IOV and ENA tuning are ways to squeeze the most speed out of AWS networking. They reduce delays, boost throughput, and make sure your instance’s network card works at full potential.
t_element:
  - SR-IOV – Hardware virtualization for network interfaces, reducing hypervisor overhead.
  - ENA – AWS high-performance network interface supporting up to 400 Gbps on select instances.
  - IRQ Affinity – Binding interrupts to specific CPU cores to reduce contention.
  - Queue Configuration – Adjusting number of receive/transmit queues for parallelism.
  - Jumbo Frames – Increasing MTU to 9001 bytes for reduced packet overhead.
  - Driver Tuning – Adjusting ENA driver parameters for workload patterns.
t_case_of_use:
  - Optimize HPC workloads with high East-West traffic.
  - Improve packet processing for network appliances.
  - Reduce latency for real-time trading platforms.
t_example: A fintech company tunes ENA queues and IRQ affinity on c6gn instances to handle millions of packets per second for market data ingestion.
t_choice: Use SR-IOV and ENA tuning for network-bound workloads.
t_judgment: Decide between default ENA settings and custom tuning based on packet size and rate.
t_alternative: Use EFA for tightly coupled HPC workloads needing OS-bypass.
t_insight: Proper tuning can significantly increase network throughput and reduce latency.
t_lesson: Network optimization requires balancing CPU, memory, and NIC settings.
t_best_practice:
  - Enable enhanced networking (ENA or Intel VF) in the AMI.
  - Match IRQ affinity to NUMA topology for large instances.
  - Test jumbo frames end-to-end before enabling in production.
t_pitfall:
  - Misconfigured IRQ affinity can degrade performance.
  - Enabling jumbo frames without full path support causes fragmentation.
  - Over-allocating queues can waste CPU cycles.
t_results:
  - Higher packets-per-second capacity.
  - Lower network latency and jitter.
  - Improved CPU efficiency for network processing.
t_challenge:
  - Coordinating tuning across multi-AZ or multi-region deployments.
  - Maintaining settings after instance replacement or scaling events.
  - Measuring performance gains accurately.
---

### Context

context:: SR-IOV (Single Root I/O Virtualization) and ENA (Elastic Network Adapter) tuning are advanced techniques for maximizing packet rate and throughput in AWS EC2 instances. SR-IOV allows direct assignment of network interface resources to virtual machines, reducing CPU overhead, while ENA provides high-performance networking with low latency and high PPS (packets per second) capacity.

### Summary

summary:: SR-IOV and ENA tuning are ways to squeeze the most speed out of AWS networking. They reduce delays, boost throughput, and make sure your instance’s network card works at full potential.

### Elements

element:: SR-IOV – Hardware virtualization for network interfaces, reducing hypervisor overhead.
element:: ENA – AWS high-performance network interface supporting up to 400 Gbps on select instances.
element:: IRQ Affinity – Binding interrupts to specific CPU cores to reduce contention.
element:: Queue Configuration – Adjusting number of receive/transmit queues for parallelism.
element:: Jumbo Frames – Increasing MTU to 9001 bytes for reduced packet overhead.
element:: Driver Tuning – Adjusting ENA driver parameters for workload patterns.

### Cases of Use

case_of_use:: Optimize HPC workloads with high East-West traffic.
case_of_use:: Improve packet processing for network appliances.
case_of_use:: Reduce latency for real-time trading platforms.

example:: A fintech company tunes ENA queues and IRQ affinity on c6gn instances to handle millions of packets per second for market data ingestion.

### Decision-Making

choice:: Use SR-IOV and ENA tuning for network-bound workloads.
judgment:: Decide between default ENA settings and custom tuning based on packet size and rate.
alternative:: Use EFA for tightly coupled HPC workloads needing OS-bypass.

### Takeaways

insight:: Proper tuning can significantly increase network throughput and reduce latency.
lesson:: Network optimization requires balancing CPU, memory, and NIC settings.

### Best Practices

best_practice:: Enable enhanced networking (ENA or Intel VF) in the AMI.
best_practice:: Match IRQ affinity to NUMA topology for large instances.
best_practice:: Test jumbo frames end-to-end before enabling in production.

### Pitfalls

pitfall:: Misconfigured IRQ affinity can degrade performance.
pitfall:: Enabling jumbo frames without full path support causes fragmentation.
pitfall:: Over-allocating queues can waste CPU cycles.

### Expected Results

results:: Higher packets-per-second capacity.
results:: Lower network latency and jitter.
results:: Improved CPU efficiency for network processing.

### Challenges

challenge:: Coordinating tuning across multi-AZ or multi-region deployments.
challenge:: Maintaining settings after instance replacement or scaling events.
challenge:: Measuring performance gains accurately.

### Steps Workflow

- step-name:: Enable enhanced networking
  - step-description:: Activate ENA or Intel VF in instance settings.
  - step-importance:: Unlocks high-performance networking features.
  - step-result:: Instance ready for tuning.
  - step-pitfalls:: AMI not supporting ENA drivers.
  - step-traceability:: Instance attribute settings.
  - step-example:: `aws ec2 modify-instance-attribute --instance-id i-123 --ena-support`

- step-name:: Configure IRQ affinity
  - step-description:: Bind NIC interrupts to specific CPU cores.
  - step-importance:: Reduces CPU contention and improves cache locality.
  - step-result:: Optimized interrupt handling.
  - step-pitfalls:: Binding to overloaded cores.
  - step-traceability:: `/proc/interrupts` output.
  - step-example:: Use `irqbalance` or manual `smp_affinity` settings.

- step-name:: Adjust queue settings
  - step-description:: Set number of RX/TX queues based on vCPU count and workload.
  - step-importance:: Improves parallel packet processing.
  - step-result:: Balanced network load across cores.
  - step-pitfalls:: Too many queues increasing context switching.
  - step-traceability:: `ethtool -l eth0` output.
  - step-example:: `ethtool -L eth0 combined 8`

- step-name:: Enable jumbo frames
  - step-description:: Increase MTU to 9001 for large packet efficiency.
  - step-importance:: Reduces per-packet overhead.
  - step-result:: Higher throughput for large transfers.
  - step-pitfalls:: Path MTU mismatch causing fragmentation.
  - step-traceability:: `ip link show` output.
  - step-example:: `ip link set dev eth0 mtu 9001`

### Reference

[[AWS Docs]] - [[Enhanced Networking on Linux]]

### Glossary

[[SR-IOV]]: Single Root I/O Virtualization, direct NIC access for VMs  
[[ENA]]: Elastic Network Adapter, AWS high-performance network interface  
[[IRQ Affinity]]: Assigning hardware interrupts to specific CPU cores

### Concepts

[[Network optimization]]  
[[High-performance networking]]  
[[Packet processing efficiency]]
