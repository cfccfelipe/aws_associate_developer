---
title: Spot Fleet orchestration
type: implementation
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
  - "#spot"
  - "#ec2"
  - "#automation"
audience:
  - cloud architect
  - devops engineer
moc: AWS Compute Economics
moc_reason: steps
moc_strength: core
previous: "[[Savings Plans vs RIs]]"
next: "[[Graviton migration playbook]]"
next_reason: prerequisite_for
created_date: 2025-09-13
created_time: 15:57
t_element:
  - Spot Fleet Request – Defines target capacity, instance pools, and allocation strategy.
  - Allocation Strategies – Lowest-price, capacity-optimized, diversified.
  - Instance Pools – Multiple types and sizes to improve availability.
  - Target Capacity – Total compute units (instances or vCPUs) to maintain.
  - On-Demand Integration – Combine with On-Demand for baseline stability.
  - Fleet Scaling – Adjust capacity dynamically via API or scheduled actions.
t_case_of_use:
  - Run large-scale data processing jobs at reduced cost.
  - Scale CI/CD build farms dynamically.
  - Support HPC workloads tolerant to interruptions.
t_choice: Select allocation strategy based on workload interruption tolerance.
t_judgment: Decide mix of Spot vs On-Demand for baseline and burst capacity.
t_alternative: Use EC2 Auto Scaling with mixed instances policy for simpler integration.
t_insight: Diversifying instance pools reduces interruption risk.
t_lesson: Capacity-optimized allocation improves stability during high Spot demand.
t_best_practice:
  - Use at least three instance types per AZ.
  - Monitor interruption notices and handle gracefully.
  - Tag fleet resources for cost tracking and automation.
t_pitfall:
  - Over-reliance on lowest-price strategy can cause frequent interruptions.
  - Not handling two-minute interruption notices in workloads.
  - Ignoring regional and AZ capacity differences.
t_results:
  - Significant compute cost savings.
  - Flexible scaling for bursty workloads.
  - Improved resilience through diversification.
t_challenge:
  - Managing workload state during interruptions.
  - Balancing cost savings with SLA requirements.
  - Coordinating fleet scaling with job scheduling.
t_step-name:
  - Define fleet configuration
  - Submit fleet request
  - Monitor and adjust
t_step-description:
  - Specify target capacity, instance pools, and allocation strategy.
  - Launch Spot Fleet via AWS CLI or API.
  - Track capacity, interruptions, and costs.
t_step-importance:
  - Establishes cost and availability parameters.
  - Starts provisioning Spot capacity.
  - Maintains performance and savings.
t_step-result:
  - Fleet request ready for submission.
  - Fleet instances running.
  - Optimized fleet operation.
t_step-pitfalls:
  - Too few pools reduces resilience.
  - Incorrect IAM role for fleet management.
  - Not replacing interrupted capacity quickly.
t_step-traceability:
  - Fleet config JSON.
  - Fleet request ID.
  - CloudWatch metrics, fleet history.
t_step-example:
  - "`aws ec2 request-spot-fleet --spot-fleet-request-config file://config.json`"
  - "`aws ec2 request-spot-fleet --spot-fleet-request-config file://config.json`"
  - Scale fleet to 150% during peak job load.
t_context: Spot Fleet orchestration automates the provisioning and management of EC2 Spot Instances across multiple instance types, AZs, and purchase options. It uses allocation strategies to balance cost savings with availability, and can integrate with Auto Scaling or custom schedulers for dynamic workloads. This is critical for cost optimization in compute-intensive, fault-tolerant workloads.
t_summary: Spot Fleet orchestration is like hiring extra workers only when they’re cheap and available. AWS automatically finds and launches the best mix of spare servers for your job, replacing them if they go away.
t_example: A rendering studio uses Spot Fleet with capacity-optimized allocation across six instance types, maintaining 500 vCPUs for rendering jobs at 70% lower cost.
---

### Context

context:: [[Spot Fleet orchestration]] automates the provisioning and management of EC2 Spot Instances across multiple instance types, AZs, and purchase options. It uses allocation strategies to balance cost savings with availability, and can integrate with Auto Scaling or custom schedulers for dynamic workloads. This is critical for cost optimization in compute-intensive, fault-tolerant workloads.

### Summary

summary:: Spot Fleet orchestration is like hiring extra workers only when they’re cheap and available. AWS automatically finds and launches the best mix of spare servers for your job, replacing them if they go away.

### Elements

- element:: Spot Fleet Request – Defines target capacity, instance pools, and allocation strategy.
- element:: Allocation Strategies – Lowest-price, capacity-optimized, diversified.
- element:: Instance Pools – Multiple types and sizes to improve availability.
- element:: Target Capacity – Total compute units (instances or vCPUs) to maintain.
- element:: On-Demand Integration – Combine with On-Demand for baseline stability.
- element:: Fleet Scaling – Adjust capacity dynamically via API or scheduled actions.

### Cases of Use

- case_of_use:: Run large-scale data processing jobs at reduced cost.
- case_of_use:: Scale CI/CD build farms dynamically.
- case_of_use:: Support HPC workloads tolerant to interruptions.

example:: A rendering studio uses Spot Fleet with capacity-optimized allocation across six instance types, maintaining 500 vCPUs for rendering jobs at 70% lower cost.

### Decision-Making

- choice:: Select allocation strategy based on workload interruption tolerance.
- judgment:: Decide mix of Spot vs On-Demand for baseline and burst capacity.
- alternative:: Use EC2 Auto Scaling with mixed instances policy for simpler integration.

### Takeaways

- insight:: Diversifying instance pools reduces interruption risk.
- lesson:: Capacity-optimized allocation improves stability during high Spot demand.

### Best Practices

- best_practice:: Use at least three instance types per AZ.
- best_practice:: Monitor interruption notices and handle gracefully.
- best_practice:: Tag fleet resources for cost tracking and automation.

### Pitfalls

- pitfall:: Over-reliance on lowest-price strategy can cause frequent interruptions.
- pitfall:: Not handling two-minute interruption notices in workloads.
- pitfall:: Ignoring regional and AZ capacity differences.

### Expected Results

- results:: Significant compute cost savings.
- results:: Flexible scaling for bursty workloads.
- results:: Improved resilience through diversification.

### Challenges

- challenge:: Managing workload state during interruptions.
- challenge:: Balancing cost savings with SLA requirements.
- challenge:: Coordinating fleet scaling with job scheduling.

### Steps Workflow

- step-name:: Define fleet configuration
  - step-description:: Specify target capacity, instance pools, and allocation strategy.
  - step-importance:: Establishes cost and availability parameters.
  - step-result:: Fleet request ready for submission.
  - step-pitfalls:: Too few pools reduces resilience.
  - step-traceability:: Fleet config JSON.
  - step-example:: `aws ec2 request-spot-fleet --spot-fleet-request-config file://config.json`

- step-name:: Submit fleet request
  - step-description:: Launch Spot Fleet via AWS CLI or API.
  - step-importance:: Starts provisioning Spot capacity.
  - step-result:: Fleet instances running.
  - step-pitfalls:: Incorrect IAM role for fleet management.
  - step-traceability:: Fleet request ID.
  - step-example:: `aws ec2 request-spot-fleet --spot-fleet-request-config file://config.json`

- step-name:: Monitor and adjust
  - step-description:: Track capacity, interruptions, and costs.
  - step-importance:: Maintains performance and savings.
  - step-result:: Optimized fleet operation.
  - step-pitfalls:: Not replacing interrupted capacity quickly.
  - step-traceability:: CloudWatch metrics, fleet history.
  - step-example:: Scale fleet to 150% during peak job load.

### Reference

[[AWS Docs]] - [[Spot Fleet User Guide]]

### Glossary

- [[Spot Fleet]]: Collection of Spot Instances managed as a single entity.
- [[Allocation strategy]]: Method for selecting instance pools.
- [[Interruption notice]]: Two-minute warning before Spot Instance termination.

### Concepts

[[Cost optimization]]  
[[Mixed instances policy]]  
[[Elastic capacity]]
___
