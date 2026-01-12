---
title: Mixed instances policy
type: concept
importance: high
complexity: medium
priority: NaN
urgency: high
category: AWS Compute
status:
  - open
  - done
phase: draft
version: 0.1
last_review: 2025-09-13
tags:
  - "#topic"
  - "#asg"
  - "#costoptimization"
  - "#resilience"
audience:
  - cloud architect
  - devops engineer
moc: AWS Elastic
moc_reason: steps
moc_strength: core
previous: "[[Launch templates best practices]]"
next: "[[Warm pools]]"
next_reason: prerequisite_for
created_date: 2025-09-13
created_time: 15:53
t_element:
  - Instance Types – Multiple sizes and families for flexibility.
  - Purchase Options – On-Demand for stability, Spot for cost savings.
  - Allocation Strategies – Prioritize lowest price or capacity-optimized pools.
  - Launch Template – Defines base configuration for all instances.
  - Overrides – Specify different instance types and weights.
  - Capacity Distribution – Percentage split between On-Demand and Spot.
t_case_of_use:
  - Maintain capacity during Spot interruptions by falling back to On-Demand.
  - Reduce costs for stateless workloads by using Spot for most capacity.
  - Increase availability by spreading across multiple instance families.
t_choice: Select allocation strategy based on workload tolerance for interruptions.
t_judgment: Decide On-Demand vs Spot percentage split according to SLA and budget.
t_alternative: Use single instance type for predictable performance but less resilience.
t_insight: Diversification reduces the risk of capacity shortages.
t_lesson: Capacity-optimized allocation improves stability during Spot market fluctuations.
t_best_practice:
  - Use at least three instance types per AZ for Spot resilience.
  - Monitor interruption rates and adjust allocation strategy.
  - Keep baseline On-Demand capacity for critical workloads.
t_pitfall:
  - Over-reliance on Spot for critical workloads without fallback.
  - Not updating instance type list as new generations become available.
  - Ignoring weight settings for heterogeneous instance sizes.
t_results:
  - Lower EC2 costs without sacrificing availability.
  - Improved scaling flexibility.
  - Reduced impact from Spot interruptions.
t_challenge:
  - Balancing cost savings with performance consistency.
  - Managing complexity of multiple instance types.
  - Keeping allocation strategies aligned with workload changes.
t_step-name:
  - Define baseline configuration
  - Add instance type overrides
  - Configure allocation strategy
t_step-description:
  - Create a launch template with common settings.
  - Specify multiple types and weights in ASG configuration.
  - Choose between lowest-price or capacity-optimized.
t_step-importance:
  - Ensures consistency across instance types.
  - Enables diversification.
  - Aligns with workload priorities.
t_step-result:
  - Base configuration ready for overrides.
  - ASG can launch from multiple pools.
  - Optimized cost or stability.
t_step-pitfalls:
  - Missing IAM role or security group.
  - Incorrect weight values skew capacity.
  - Wrong strategy for workload tolerance.
t_step-traceability:
  - Launch template version history.
  - ASG overrides config.
  - ASG policy settings.
t_step-example:
  - "`aws ec2 create-launch-template ...`"
  - "`--instance-types m5.large m5a.large c5.large`"
  - "`--spot-allocation-strategy capacity-optimized`"
t_context: In AWS Auto Scaling Groups (ASG), a Mixed instances policy allows combining multiple EC2 instance types and purchase options (On-Demand, Spot) within the same group. This increases resilience, optimizes cost, and improves capacity availability by diversifying across instance pools and AZs.
t_summary: A mixed instances policy is like having a backup plan for your servers. Instead of relying on one type or price, you mix different sizes and payment models so your system can keep running even if one option runs out or gets too expensive.
t_example: A video processing platform runs 70% of its ASG on Spot instances across four types, with 30% On-Demand to ensure baseline capacity.
---

### Context

context:: In AWS Auto Scaling Groups (ASG), a [[Mixed instances policy]] allows combining multiple EC2 instance types and purchase options (On-Demand, Spot) within the same group. This increases resilience, optimizes cost, and improves capacity availability by diversifying across instance pools and AZs.

### Summary

summary:: A mixed instances policy is like having a backup plan for your servers. Instead of relying on one type or price, you mix different sizes and payment models so your system can keep running even if one option runs out or gets too expensive.

### Elements

- element:: Instance Types – Multiple sizes and families for flexibility.
- element:: Purchase Options – On-Demand for stability, Spot for cost savings.
- element:: Allocation Strategies – Prioritize lowest price or capacity-optimized pools.
- element:: Launch Template – Defines base configuration for all instances.
- element:: Overrides – Specify different instance types and weights.
- element:: Capacity Distribution – Percentage split between On-Demand and Spot.

### Cases of Use

- case_of_use:: Maintain capacity during Spot interruptions by falling back to On-Demand.
- case_of_use:: Reduce costs for stateless workloads by using Spot for most capacity.
- case_of_use:: Increase availability by spreading across multiple instance families.

example:: A video processing platform runs 70% of its ASG on Spot instances across four types, with 30% On-Demand to ensure baseline capacity.

### Decision-Making

- choice:: Select allocation strategy based on workload tolerance for interruptions.
- judgment:: Decide On-Demand vs Spot percentage split according to SLA and budget.
- alternative:: Use single instance type for predictable performance but less resilience.

### Takeaways

- insight:: Diversification reduces the risk of capacity shortages.
- lesson:: Capacity-optimized allocation improves stability during Spot market fluctuations.

### Best Practices

- best_practice:: Use at least three instance types per AZ for Spot resilience.
- best_practice:: Monitor interruption rates and adjust allocation strategy.
- best_practice:: Keep baseline On-Demand capacity for critical workloads.

### Pitfalls

- pitfall:: Over-reliance on Spot for critical workloads without fallback.
- pitfall:: Not updating instance type list as new generations become available.
- pitfall:: Ignoring weight settings for heterogeneous instance sizes.

### Expected Results

- results:: Lower EC2 costs without sacrificing availability.
- results:: Improved scaling flexibility.
- results:: Reduced impact from Spot interruptions.

### Challenges

- challenge:: Balancing cost savings with performance consistency.
- challenge:: Managing complexity of multiple instance types.
- challenge:: Keeping allocation strategies aligned with workload changes.

### Steps Workflow

- step-name:: Define baseline configuration
  - step-description:: Create a launch template with common settings.
  - step-importance:: Ensures consistency across instance types.
  - step-result:: Base configuration ready for overrides.
  - step-pitfalls:: Missing IAM role or security group.
  - step-traceability:: Launch template version history.
  - step-example:: `aws ec2 create-launch-template ...`

- step-name:: Add instance type overrides
  - step-description:: Specify multiple types and weights in ASG configuration.
  - step-importance:: Enables diversification.
  - step-result:: ASG can launch from multiple pools.
  - step-pitfalls:: Incorrect weight values skew capacity.
  - step-traceability:: ASG overrides config.
  - step-example:: `--instance-types m5.large m5a.large c5.large`

- step-name:: Configure allocation strategy
  - step-description:: Choose between lowest-price or capacity-optimized.
  - step-importance:: Aligns with workload priorities.
  - step-result:: Optimized cost or stability.
  - step-pitfalls:: Wrong strategy for workload tolerance.
  - step-traceability:: ASG policy settings.
  - step-example:: `--spot-allocation-strategy capacity-optimized`

### Reference

[[AWS Docs]] - [[Mixed Instances Policy Guide]]

### Glossary

- [[Mixed instances policy]]: ASG configuration mixing instance types and purchase options.
- [[Allocation strategy]]: Method for selecting instance pools.
- [[Capacity-optimized]]: Strategy prioritizing pools with available capacity.

### Concepts

[[Elastic capacity]]  
[[Spot Fleet orchestration]]  
[[Launch templates best practices]]
___
