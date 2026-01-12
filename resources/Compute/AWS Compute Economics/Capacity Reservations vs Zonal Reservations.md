---
title: Capacity Reservations vs Zonal Reservations
type: concept
importance: high
complexity: medium
priority: NaN
urgency: medium
category: AWS Compute
status:
  - open
  - done
phase: draft
version: 0.1
last_review: 2025-09-13
tags:
  - "#topic"
  - "#capacity"
  - "#ec2"
  - "#governance"
audience:
  - cloud architect
  - operations engineer
moc: AWS Compute Economics
moc_reason: steps
moc_strength: core
previous: "[[Cost anomaly detection]]"
next: "[[EC2 Image Builder pipelines]]"
next_reason: prerequisite_for
created_date: 2025-09-13
created_time: 16:00
t_element:
  - Capacity Reservation – Immediate capacity guarantee, no term commitment.
  - Zonal Reservation – Reserved Instance scoped to an AZ, includes capacity guarantee and discount.
  - Regional RI – Discount only, no capacity guarantee.
  - Instance Attributes – Type, size, platform, tenancy, and AZ.
  - Modification – Capacity Reservations can be canceled anytime; Zonal RIs are fixed for the term.
  - Billing – Capacity Reservations billed at On-Demand unless matched with an RI.
t_case_of_use:
  - Ensure capacity for disaster recovery failover.
  - Guarantee compute for scheduled high-demand events.
  - Lock in discounts for predictable, steady workloads in a specific AZ.
t_choice: Use Capacity Reservations for short-term or unpredictable needs.
t_judgment: Choose Zonal RIs when workload is fixed in AZ and term.
t_alternative: Use Regional RIs or Savings Plans for flexibility without capacity guarantee.
t_insight: Capacity Reservations provide flexibility; Zonal RIs maximize savings.
t_lesson: Match reservation type to workload predictability and SLA.
t_best_practice:
  - Pair Capacity Reservations with RIs to get both guarantee and discount.
  - Regularly review reservation utilization.
  - Align reservations with DR and HA strategies.
t_pitfall:
  - Paying for unused reserved capacity.
  - Forgetting to cancel Capacity Reservations after use.
  - Locking into Zonal RIs without considering future AZ changes.
t_results:
  - Guaranteed EC2 availability when needed.
  - Optimized cost for predictable workloads.
  - Reduced risk of capacity shortages during peak demand.
t_challenge:
  - Forecasting capacity needs accurately.
  - Managing reservations across multiple AZs and accounts.
  - Balancing flexibility with cost savings.
t_step-name:
  - Identify workload requirements
  - Select reservation type
  - Monitor and adjust
t_step-description:
  - Determine if workload needs guaranteed capacity and for how long.
  - Choose Capacity Reservation or Zonal RI based on term and flexibility.
  - Track utilization and modify or cancel as needed.
t_step-importance:
  - Guides reservation choice.
  - Aligns cost and availability goals.
  - Avoids waste and ensures readiness.
t_step-result:
  - Clear reservation strategy.
  - Reservation purchased or created.
  - Optimized reservation usage.
t_step-pitfalls:
  - Misjudging workload predictability.
  - Selecting wrong scope or AZ.
  - Letting unused reservations persist.
t_step-traceability:
  - Capacity planning docs.
  - AWS console/CLI logs.
  - CloudWatch metrics, Cost Explorer.
t_step-example:
  - DR failover requiring 50 m5.large in us-east-1a.
  - "`aws ec2 create-capacity-reservation ...`"
  - Cancel reservation after event ends.
t_context: In AWS, Capacity Reservations and Zonal Reservations are mechanisms to ensure EC2 instance availability. Capacity Reservations guarantee capacity for a specific instance type in a specific AZ without a long-term commitment, while Zonal Reservations (Reserved Instances scoped to an AZ) both reserve capacity and provide a billing discount for a 1- or 3-year term. Choosing between them is critical for workloads with strict availability or compliance requirements.
t_summary: Capacity Reservations are like holding a seat without buying a long-term ticket, while Zonal Reservations are like buying a season pass for that seat—guaranteeing it’s yours and at a discount.
t_example: A financial services firm uses Capacity Reservations for quarterly stress tests, and Zonal RIs for its always-on trading platform.
---

### Context

context:: In AWS, [[Capacity Reservations]] and [[Zonal Reservations]] are mechanisms to ensure EC2 instance availability. Capacity Reservations guarantee capacity for a specific instance type in a specific AZ without a long-term commitment, while Zonal Reservations (Reserved Instances scoped to an AZ) both reserve capacity and provide a billing discount for a 1- or 3-year term. Choosing between them is critical for workloads with strict availability or compliance requirements.

### Summary

summary:: Capacity Reservations are like holding a seat without buying a long-term ticket, while Zonal Reservations are like buying a season pass for that seat—guaranteeing it’s yours and at a discount.

### Elements

- element:: Capacity Reservation – Immediate capacity guarantee, no term commitment.
- element:: Zonal Reservation – Reserved Instance scoped to an AZ, includes capacity guarantee and discount.
- element:: Regional RI – Discount only, no capacity guarantee.
- element:: Instance Attributes – Type, size, platform, tenancy, and AZ.
- element:: Modification – Capacity Reservations can be canceled anytime; Zonal RIs are fixed for the term.
- element:: Billing – Capacity Reservations billed at On-Demand unless matched with an RI.

### Cases of Use

- case_of_use:: Ensure capacity for disaster recovery failover.
- case_of_use:: Guarantee compute for scheduled high-demand events.
- case_of_use:: Lock in discounts for predictable, steady workloads in a specific AZ.

example:: A financial services firm uses Capacity Reservations for quarterly stress tests, and Zonal RIs for its always-on trading platform.

### Decision-Making

- choice:: Use Capacity Reservations for short-term or unpredictable needs.
- judgment:: Choose Zonal RIs when workload is fixed in AZ and term.
- alternative:: Use Regional RIs or Savings Plans for flexibility without capacity guarantee.

### Takeaways

- insight:: Capacity Reservations provide flexibility; Zonal RIs maximize savings.
- lesson:: Match reservation type to workload predictability and SLA.

### Best Practices

- best_practice:: Pair Capacity Reservations with RIs to get both guarantee and discount.
- best_practice:: Regularly review reservation utilization.
- best_practice:: Align reservations with DR and HA strategies.

### Pitfalls

- pitfall:: Paying for unused reserved capacity.
- pitfall:: Forgetting to cancel Capacity Reservations after use.
- pitfall:: Locking into Zonal RIs without considering future AZ changes.

### Expected Results

- results:: Guaranteed EC2 availability when needed.
- results:: Optimized cost for predictable workloads.
- results:: Reduced risk of capacity shortages during peak demand.

### Challenges

- challenge:: Forecasting capacity needs accurately.
- challenge:: Managing reservations across multiple AZs and accounts.
- challenge:: Balancing flexibility with cost savings.

### Steps Workflow

- step-name:: Identify workload requirements
  - step-description:: Determine if workload needs guaranteed capacity and for how long.
  - step-importance:: Guides reservation choice.
  - step-result:: Clear reservation strategy.
  - step-pitfalls:: Misjudging workload predictability.
  - step-traceability:: Capacity planning docs.
  - step-example:: DR failover requiring 50 m5.large in us-east-1a.

- step-name:: Select reservation type
  - step-description:: Choose Capacity Reservation or Zonal RI based on term and flexibility.
  - step-importance:: Aligns cost and availability goals.
  - step-result:: Reservation purchased or created.
  - step-pitfalls:: Selecting wrong scope or AZ.
  - step-traceability:: AWS console/CLI logs.
  - step-example:: `aws ec2 create-capacity-reservation ...`

- step-name:: Monitor and adjust
  - step-description:: Track utilization and modify or cancel as needed.
  - step-importance:: Avoids waste and ensures readiness.
  - step-result:: Optimized reservation usage.
  - step-pitfalls:: Letting unused reservations persist.
  - step-traceability:: CloudWatch metrics, Cost Explorer.
  - step-example:: Cancel reservation after event ends.

### Reference

[[AWS Docs]] - [[Capacity Reservations Guide]]  
[[AWS Docs]] - [[Reserved Instances Guide]]

### Glossary

- [[Capacity Reservation]]: On-demand capacity guarantee in a specific AZ.
- [[Zonal Reservation]]: Reserved Instance scoped to an AZ with capacity guarantee and discount.
- [[Regional RI]]: Reserved Instance scoped to a region without capacity guarantee.

### Concepts

[[Capacity governance]]  
[[Service quotas planning]]  
[[Commitment management]]
___
