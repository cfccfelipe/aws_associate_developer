---
title: Attribute suffixes
type: concept
importance: medium
complexity: low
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
  - "#ec2"
  - "#suffixes"
  - "#attributes"
audience:
  - cloud architect
  - infra engineer
moc: AWS Compute Taxonomy
moc_reason: explains
moc_strength: medium
previous: "[[Instance families]]"
next: "[[Nitro system]]"
next_reason: used_in
created_date: 2025-09-13
created_time: 15:10
t_step-name:
  - Identify workload enhancement needs
  - Match suffix to instance family
  - Validate regional availability
t_step-description:
  - Define whether storage, networking, CPU type, or memory needs optimization.
  - Combine suffix with appropriate family (e.g., `r6id`, `c7gn`).
  - Check if suffix variant is available in target region.
t_step-importance:
  - Aligns suffix to workload traits.
  - Ensures compatibility and performance.
  - Prevents provisioning failures.
t_step-result:
  - Clear suffix selection.
  - Instance type selected.
  - Deployable instance type.
t_step-pitfalls:
  - Overlooking hidden dependencies.
  - Invalid combinations or unsupported sizes.
  - Launch errors due to unavailability.
t_step-traceability:
  - Architecture decision log.
  - EC2 instance type matrix.
  - EC2 regional availability list.
t_step-example:
  - High IOPS → `i` or `d` suffix.
  - "`m7g.large` for general-purpose ARM workload."
  - "`c7gn.xlarge` available in us-east-1."
t_context: EC2 instance types often include suffixes that indicate specialized capabilities. These attributes help architects quickly identify performance traits, hardware configurations, and optimization features. Understanding suffixes improves selection accuracy and speeds up provisioning decisions.
t_summary: Attribute suffixes are short codes added to EC2 instance names that tell you what special features they have, like faster storage or better networking.
t_element:
  - a – AMD-based processors for cost-effective compute.
  - g – AWS Graviton processors (ARM-based) for energy efficiency.
  - i – Intel processors for legacy compatibility and high performance.
  - d – Instance store volumes for ephemeral high-speed storage.
  - n – Network optimization for high throughput and low latency.
  - b – Block storage optimization for EBS performance tuning.
  - e – Extra memory or storage beyond base configuration.
  - z – High frequency CPUs for latency-sensitive workloads.
t_case_of_use:
  - Use `c6gn` for compute-intensive workloads with enhanced networking.
  - Use `r6id` for memory-heavy applications with instance store.
  - Use `m7g` for general-purpose workloads on Graviton3.
t_example: A gaming backend uses `c7gn` instances to reduce latency and improve packet throughput during peak hours.
t_choice: Select suffix based on workload-specific enhancements needed.
t_judgment: Evaluate trade-offs between cost, compatibility, and performance.
t_alternative: Use base instance types if suffix features are not required.
t_insight: Suffixes encode valuable performance and hardware traits.
t_lesson: Choosing the right suffix improves workload alignment and cost efficiency.
t_best_practice:
  - Use suffix-aware filters when selecting instance types.
  - Benchmark suffix variants before production deployment.
  - Document suffix rationale in architecture decisions.
t_pitfall:
  - Misinterpreting suffixes can lead to underperformance.
  - Some suffixes may not be available in all regions or sizes.
  - Compatibility issues with legacy software on ARM (`g` suffix).
t_results:
  - Instance selected with optimal traits for workload.
  - Improved performance and cost alignment.
  - Faster provisioning and clearer documentation.
t_challenge:
  - Keeping up with new suffixes and generations.
  - Matching suffixes to nuanced workload needs.
  - Ensuring compatibility across suffix variants.
---

### Context

context:: EC2 instance types often include suffixes that indicate specialized capabilities. These attributes help architects quickly identify performance traits, hardware configurations, and optimization features. Understanding suffixes improves selection accuracy and speeds up provisioning decisions.

### Summary

summary:: Attribute suffixes are short codes added to EC2 instance names that tell you what special features they have, like faster storage or better networking.

### Elements

element:: a – AMD-based processors for cost-effective compute.
element:: g – AWS Graviton processors (ARM-based) for energy efficiency.
element:: i – Intel processors for legacy compatibility and high performance.
element:: d – Instance store volumes for ephemeral high-speed storage.
element:: n – Network optimization for high throughput and low latency.
element:: b – Block storage optimization for EBS performance tuning.
element:: e – Extra memory or storage beyond base configuration.
element:: z – High frequency CPUs for latency-sensitive workloads.

### Cases of Use

case_of_use:: Use `c6gn` for compute-intensive workloads with enhanced networking.
case_of_use:: Use `r6id` for memory-heavy applications with instance store.
case_of_use:: Use `m7g` for general-purpose workloads on Graviton3.

example:: A gaming backend uses `c7gn` instances to reduce latency and improve packet throughput during peak hours.

### Decision-Making

choice:: Select suffix based on workload-specific enhancements needed.
judgment:: Evaluate trade-offs between cost, compatibility, and performance.
alternative:: Use base instance types if suffix features are not required.

### Takeaways

insight:: Suffixes encode valuable performance and hardware traits.
lesson:: Choosing the right suffix improves workload alignment and cost efficiency.

### Best Practices

best_practice:: Use suffix-aware filters when selecting instance types.
best_practice:: Benchmark suffix variants before production deployment.
best_practice:: Document suffix rationale in architecture decisions.

### Pitfalls

pitfall:: Misinterpreting suffixes can lead to underperformance.
pitfall:: Some suffixes may not be available in all regions or sizes.
pitfall:: Compatibility issues with legacy software on ARM (`g` suffix).

### Expected Results

results:: Instance selected with optimal traits for workload.
results:: Improved performance and cost alignment.
results:: Faster provisioning and clearer documentation.

### Challenges

challenge:: Keeping up with new suffixes and generations.
challenge:: Matching suffixes to nuanced workload needs.
challenge:: Ensuring compatibility across suffix variants.

### Steps Workflow

- step-name:: Identify workload enhancement needs
  - step-description:: Define whether storage, networking, CPU type, or memory needs optimization.
  - step-importance:: Aligns suffix to workload traits.
  - step-result:: Clear suffix selection.
  - step-pitfalls:: Overlooking hidden dependencies.
  - step-traceability:: Architecture decision log.
  - step-example:: High IOPS → `i` or `d` suffix.

- step-name:: Match suffix to instance family
  - step-description:: Combine suffix with appropriate family (e.g., `r6id`, `c7gn`).
  - step-importance:: Ensures compatibility and performance.
  - step-result:: Instance type selected.
  - step-pitfalls:: Invalid combinations or unsupported sizes.
  - step-traceability:: EC2 instance type matrix.
  - step-example:: `m7g.large` for general-purpose ARM workload.

- step-name:: Validate regional availability
  - step-description:: Check if suffix variant is available in target region.
  - step-importance:: Prevents provisioning failures.
  - step-result:: Deployable instance type.
  - step-pitfalls:: Launch errors due to unavailability.
  - step-traceability:: EC2 regional availability list.
  - step-example:: `c7gn.xlarge` available in us-east-1.

### Reference

[[AWS Docs]] - [[EC2 Instance Type Naming]]

### Glossary

[[Suffix]]: Code added to EC2 instance type indicating special capability  
[[Instance store]]: Temporary disk storage physically attached to host  
[[Graviton]]: ARM-based processor designed by AWS

### Concepts

[[Instance type selection]]  
[[Hardware optimization]]  
[[Compute architecture]]
