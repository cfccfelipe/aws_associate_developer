---
title: Arm and accelerators
type: concept
importance: high
complexity: high
priority: NaN
urgency: high
category: AWS Compute
status:
  - open
  - mark
phase: draft
version: 0.1
last_review: 2025-09-13
tags:
  - "#topic"
  - "#graviton"
  - "#gpu"
  - "#accelerators"
audience:
  - cloud architect
  - machine learning engineer
moc: AWS Compute Taxonomy
moc_reason: part_of
moc_strength: core
previous: "[[Nitro system]]"
next: "[[Spot instances]]"
next_reason: alternative_to
created_date: 2025-09-13
created_time: 15:12
t_step-name:
  - Identify workload type
  - Validate software compatibility
  - Benchmark and monitor
t_step-description:
  - Classify workload as general-purpose, ML inference, or ML training.
  - Ensure app or framework supports ARM or ML chip.
  - Run performance tests and monitor accelerator usage.
t_step-importance:
  - Aligns processor to workload.
  - Prevents runtime errors.
  - Confirms ROI and scaling efficiency.
t_step-result:
  - Clear processor selection.
  - Compatible deployment.
  - Optimized resource allocation.
t_step-pitfalls:
  - Misclassification leads to inefficiency.
  - Unsupported libraries or drivers.
  - Overprovisioning or idle accelerators.
t_step-traceability:
  - Architecture decision matrix.
  - Dependency list, AMI config.
  - CloudWatch metrics, cost reports.
t_step-example:
  - ML training → Trainium.
  - TensorFlow with Neuron SDK for Inferentia.
  - Compare Graviton vs Intel for same workload.
t_context: AWS offers specialized processors and accelerators to optimize compute performance and cost. These include Graviton (ARM), Inferentia (ML inference), and Trainium (ML training), each designed for specific workloads. Understanding these options is critical for performance tuning, energy efficiency, and machine learning scalability.
t_summary: AWS has special chips that make your apps run faster or cheaper. Some are great for machine learning, others save energy, and some help with big calculations.
t_element:
  - Graviton – ARM-based processor designed by AWS for general-purpose and compute-optimized workloads.
  - Inferentia – Custom chip for high-performance machine learning inference.
  - Trainium – Specialized chip for deep learning model training.
  - GPU (P/G families) – Graphics processors for ML, rendering, and scientific computing.
  - FPGA (F family) – Field-programmable gate arrays for custom hardware logic.
  - VT – Video transcoding optimized instances.
t_case_of_use:
  - Use Graviton3 for web servers and containerized workloads with up to 25% better performance.
  - Use Inferentia for real-time ML inference at lower cost.
  - Use Trainium for training deep learning models with high throughput.
t_example: A biotech firm uses Trainium instances to train genomics models, reducing training time by 40% compared to GPU-based setups.
t_choice: "Select processor based on workload type: general, inference, or training."
t_judgment: Evaluate compatibility with ARM architecture and ML frameworks.
t_alternative: Use GPU-based instances if custom ML chips are not supported by your stack.
t_insight: Specialized processors improve performance and reduce cost for targeted workloads.
t_lesson: Graviton offers energy efficiency; Inferentia and Trainium optimize ML pipelines.
t_best_practice:
  - Benchmark workloads on Graviton before migrating from x86.
  - Use AWS Deep Learning AMIs for Inferentia and Trainium compatibility.
  - Monitor accelerator utilization to avoid overprovisioning.
t_pitfall:
  - ML frameworks may require updates to support Inferentia or Trainium.
  - ARM-based Graviton may not support legacy binaries.
  - Accelerators can be costly if underutilized.
t_results:
  - Improved workload performance and reduced compute cost.
  - Faster ML training and inference cycles.
  - Lower energy consumption with ARM-based instances.
t_challenge:
  - Migrating workloads to ARM architecture.
  - Ensuring software stack compatibility with custom chips.
  - Balancing cost vs performance across accelerator types.
---

### Context

context:: AWS offers specialized processors and accelerators to optimize compute performance and cost. These include Graviton (ARM), Inferentia (ML inference), and Trainium (ML training), each designed for specific workloads. Understanding these options is critical for performance tuning, energy efficiency, and machine learning scalability.

### Summary

summary:: AWS has special chips that make your apps run faster or cheaper. Some are great for machine learning, others save energy, and some help with big calculations.

### Elements

element:: Graviton – ARM-based processor designed by AWS for general-purpose and compute-optimized workloads.
element:: Inferentia – Custom chip for high-performance machine learning inference.
element:: Trainium – Specialized chip for deep learning model training.
element:: GPU (P/G families) – Graphics processors for ML, rendering, and scientific computing.
element:: FPGA (F family) – Field-programmable gate arrays for custom hardware logic.
element:: VT – Video transcoding optimized instances.

### Cases of Use

case_of_use:: Use Graviton3 for web servers and containerized workloads with up to 25% better performance.
case_of_use:: Use Inferentia for real-time ML inference at lower cost.
case_of_use:: Use Trainium for training deep learning models with high throughput.

example:: A biotech firm uses Trainium instances to train genomics models, reducing training time by 40% compared to GPU-based setups.

### Decision-Making

choice:: Select processor based on workload type: general, inference, or training.
judgment:: Evaluate compatibility with ARM architecture and ML frameworks.
alternative:: Use GPU-based instances if custom ML chips are not supported by your stack.

### Takeaways

insight:: Specialized processors improve performance and reduce cost for targeted workloads.
lesson:: Graviton offers energy efficiency; Inferentia and Trainium optimize ML pipelines.

### Best Practices

best_practice:: Benchmark workloads on Graviton before migrating from x86.
best_practice:: Use AWS Deep Learning AMIs for Inferentia and Trainium compatibility.
best_practice:: Monitor accelerator utilization to avoid overprovisioning.

### Pitfalls

pitfall:: ML frameworks may require updates to support Inferentia or Trainium.
pitfall:: ARM-based Graviton may not support legacy binaries.
pitfall:: Accelerators can be costly if underutilized.

### Expected Results

results:: Improved workload performance and reduced compute cost.
results:: Faster ML training and inference cycles.
results:: Lower energy consumption with ARM-based instances.

### Challenges

challenge:: Migrating workloads to ARM architecture.
challenge:: Ensuring software stack compatibility with custom chips.
challenge:: Balancing cost vs performance across accelerator types.

### Steps Workflow

- step-name:: Identify workload type
  - step-description:: Classify workload as general-purpose, ML inference, or ML training.
  - step-importance:: Aligns processor to workload.
  - step-result:: Clear processor selection.
  - step-pitfalls:: Misclassification leads to inefficiency.
  - step-traceability:: Architecture decision matrix.
  - step-example:: ML training → Trainium.

- step-name:: Validate software compatibility
  - step-description:: Ensure app or framework supports ARM or ML chip.
  - step-importance:: Prevents runtime errors.
  - step-result:: Compatible deployment.
  - step-pitfalls:: Unsupported libraries or drivers.
  - step-traceability:: Dependency list, AMI config.
  - step-example:: TensorFlow with Neuron SDK for Inferentia.

- step-name:: Benchmark and monitor
  - step-description:: Run performance tests and monitor accelerator usage.
  - step-importance:: Confirms ROI and scaling efficiency.
  - step-result:: Optimized resource allocation.
  - step-pitfalls:: Overprovisioning or idle accelerators.
  - step-traceability:: CloudWatch metrics, cost reports.
  - step-example:: Compare Graviton vs Intel for same workload.

### Reference

[[AWS Docs]] - [[Accelerated Computing Options]]

### Glossary

[[Graviton]]: ARM-based processor designed by AWS  
[[Inferentia]]: ML inference chip optimized for performance and cost  
[[Trainium]]: ML training chip for deep learning workloads

### Concepts

[[Accelerated computing]]  
[[ARM architecture]]  
[[Machine learning infrastructure]]
