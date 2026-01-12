---
title: Savings Plans vs RIs
type: concept
importance: high
complexity: medium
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
  - "#costoptimization"
  - "#savingsplans"
  - "#reservedinstances"
audience:
  - cloud architect
  - finops engineer
moc: AWS Compute Economics
moc_reason: steps
moc_strength: core
previous: "[[Elastic IP strategies]]"
next: "[[Spot Fleet orchestration]]"
next_reason: prerequisite_for
created_date: 2025-09-13
created_time: 15:56
t_element:
  - Savings Plans – Flexible pricing model applying to EC2, Fargate, and Lambda usage.
  - Compute Savings Plans – Apply to any instance family, size, region, OS, or tenancy.
  - EC2 Instance Savings Plans – Apply to a specific instance family in a region.
  - Reserved Instances – Apply to specific instance type, region, OS, and tenancy.
  - Convertible RIs – Allow changing instance attributes during the term.
  - Standard RIs – Highest discount, least flexibility.
  - Payment Options – All upfront, partial upfront, or no upfront.
t_case_of_use:
  - Use Compute Savings Plans for dynamic workloads across multiple services.
  - Use EC2 Instance Savings Plans or Convertible RIs for predictable workloads with some flexibility.
  - Use Standard RIs for highly predictable, stable workloads.
t_choice: Select Savings Plans for service and instance flexibility.
t_judgment: Choose RIs when workload is fixed and predictable for maximum discount.
t_alternative: Use On-Demand for short-term or unpredictable workloads.
t_insight: Savings Plans offer broader flexibility than RIs.
t_lesson: RIs can yield higher discounts if workload parameters are stable.
t_best_practice:
  - Analyze historical usage before committing.
  - Mix Savings Plans and RIs to balance flexibility and savings.
  - Use AWS Cost Explorer to model commitment scenarios.
t_pitfall:
  - Overcommitting leads to unused capacity and wasted spend.
  - Choosing Standard RIs for workloads that may change.
  - Ignoring regional scope when purchasing commitments.
t_results:
  - Reduced compute costs by up to 72% compared to On-Demand.
  - Predictable billing for committed workloads.
  - Optimized balance between flexibility and savings.
t_challenge:
  - Forecasting usage accurately over 1–3 years.
  - Managing multiple overlapping commitments.
  - Adjusting commitments as workloads evolve.
t_step-name:
  - Analyze usage patterns
  - Model commitment scenarios
  - Purchase and monitor
t_step-description:
  - Review past 12 months of compute usage.
  - Compare Savings Plans and RIs for cost and flexibility.
  - Commit via AWS console or API, track utilization.
t_step-importance:
  - Ensures accurate commitment sizing.
  - Quantifies trade-offs.
  - Ensures savings are realized.
t_step-result:
  - Baseline for purchase decision.
  - Selected model aligned with workload.
  - Active commitment with monitored coverage.
t_step-pitfalls:
  - Using incomplete or seasonal data.
  - Ignoring multi-service applicability of Savings Plans.
  - Not adjusting for workload changes.
t_step-traceability:
  - Cost Explorer reports.
  - Commitment modeling spreadsheet.
  - Commitment utilization reports.
t_step-example:
  - Identify steady 500 vCPU baseline.
  - 3-year Compute Savings Plan vs 3-year Standard RI.
  - Alert if utilization drops below 90%.
t_context: In AWS, Savings Plans and Reserved Instances (RIs) are commitment-based pricing models that reduce compute costs in exchange for a one- or three-year usage commitment. Both apply discounts compared to On-Demand pricing, but differ in flexibility, scope, and application. Choosing between them is a key decision in cost optimization strategies.
t_summary: Savings Plans and Reserved Instances are like subscription deals for AWS servers. You commit to using a certain amount or type of compute for 1–3 years, and AWS gives you a big discount.
t_example: A SaaS company with steady EC2 usage in multiple regions chooses Compute Savings Plans for flexibility, while locking in Standard RIs for a fixed production cluster.
---

### Context

context:: In AWS, [[Savings Plans]] and [[Reserved Instances]] (RIs) are commitment-based pricing models that reduce compute costs in exchange for a one- or three-year usage commitment. Both apply discounts compared to On-Demand pricing, but differ in flexibility, scope, and application. Choosing between them is a key decision in cost optimization strategies.

### Summary

summary:: Savings Plans and Reserved Instances are like subscription deals for AWS servers. You commit to using a certain amount or type of compute for 1–3 years, and AWS gives you a big discount.

### Elements

- element:: Savings Plans – Flexible pricing model applying to EC2, Fargate, and Lambda usage.
- element:: Compute Savings Plans – Apply to any instance family, size, region, OS, or tenancy.
- element:: EC2 Instance Savings Plans – Apply to a specific instance family in a region.
- element:: Reserved Instances – Apply to specific instance type, region, OS, and tenancy.
- element:: Convertible RIs – Allow changing instance attributes during the term.
- element:: Standard RIs – Highest discount, least flexibility.
- element:: Payment Options – All upfront, partial upfront, or no upfront.

### Cases of Use

- case_of_use:: Use Compute Savings Plans for dynamic workloads across multiple services.
- case_of_use:: Use EC2 Instance Savings Plans or Convertible RIs for predictable workloads with some flexibility.
- case_of_use:: Use Standard RIs for highly predictable, stable workloads.

example:: A SaaS company with steady EC2 usage in multiple regions chooses Compute Savings Plans for flexibility, while locking in Standard RIs for a fixed production cluster.

### Decision-Making

- choice:: Select Savings Plans for service and instance flexibility.
- judgment:: Choose RIs when workload is fixed and predictable for maximum discount.
- alternative:: Use On-Demand for short-term or unpredictable workloads.

### Takeaways

- insight:: Savings Plans offer broader flexibility than RIs.
- lesson:: RIs can yield higher discounts if workload parameters are stable.

### Best Practices

- best_practice:: Analyze historical usage before committing.
- best_practice:: Mix Savings Plans and RIs to balance flexibility and savings.
- best_practice:: Use AWS Cost Explorer to model commitment scenarios.

### Pitfalls

- pitfall:: Overcommitting leads to unused capacity and wasted spend.
- pitfall:: Choosing Standard RIs for workloads that may change.
- pitfall:: Ignoring regional scope when purchasing commitments.

### Expected Results

- results:: Reduced compute costs by up to 72% compared to On-Demand.
- results:: Predictable billing for committed workloads.
- results:: Optimized balance between flexibility and savings.

### Challenges

- challenge:: Forecasting usage accurately over 1–3 years.
- challenge:: Managing multiple overlapping commitments.
- challenge:: Adjusting commitments as workloads evolve.

### Steps Workflow

- step-name:: Analyze usage patterns
  - step-description:: Review past 12 months of compute usage.
  - step-importance:: Ensures accurate commitment sizing.
  - step-result:: Baseline for purchase decision.
  - step-pitfalls:: Using incomplete or seasonal data.
  - step-traceability:: Cost Explorer reports.
  - step-example:: Identify steady 500 vCPU baseline.

- step-name:: Model commitment scenarios
  - step-description:: Compare Savings Plans and RIs for cost and flexibility.
  - step-importance:: Quantifies trade-offs.
  - step-result:: Selected model aligned with workload.
  - step-pitfalls:: Ignoring multi-service applicability of Savings Plans.
  - step-traceability:: Commitment modeling spreadsheet.
  - step-example:: 3-year Compute Savings Plan vs 3-year Standard RI.

- step-name:: Purchase and monitor
  - step-description:: Commit via AWS console or API, track utilization.
  - step-importance:: Ensures savings are realized.
  - step-result:: Active commitment with monitored coverage.
  - step-pitfalls:: Not adjusting for workload changes.
  - step-traceability:: Commitment utilization reports.
  - step-example:: Alert if utilization drops below 90%.

### Reference

[[AWS Docs]] - [[Savings Plans Overview]]  
[[AWS Docs]] - [[Reserved Instances Overview]]

### Glossary

- [[Savings Plans]]: Flexible commitment-based pricing model for AWS compute.
- [[Reserved Instance]]: Commitment to a specific EC2 configuration for discounted pricing.
- [[Convertible RI]]: RI type allowing attribute changes during term.

### Concepts

[[Cost optimization]]  
[[Commitment management]]  
[[Cost governance]]
___
