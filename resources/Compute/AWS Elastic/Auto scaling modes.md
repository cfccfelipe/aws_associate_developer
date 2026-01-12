---
title: Auto scaling modes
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
  - "#autoscaling"
  - "#capacity"
  - "#elasticity"
audience:
  - cloud architect
  - devops engineer
moc: AWS Elastic
moc_reason: related_to
moc_strength: core
previous: "[[Resizing procedure]]"
next: "[[Cost Explorer]]"
next_reason: related_to
created_date: 2025-09-13
created_time: 15:38
t_step-name:
  - Define scaling metrics
  - Configure scaling policies
  - Test and monitor
t_step-description:
  - Choose metrics like CPU utilization, request count, or custom CloudWatch metrics.
  - Set thresholds, cooldowns, and instance limits.
  - Simulate load and observe scaling behavior.
t_step-importance:
  - Ensures scaling responds to the right signals.
  - Controls scaling behavior.
  - Validates policy effectiveness.
t_step-result:
  - Metrics ready for policy configuration.
  - Predictable scaling actions.
  - Optimized scaling configuration.
t_step-pitfalls:
  - Using noisy or lagging metrics.
  - Missing cooldowns causing oscillations.
  - Not testing under realistic conditions.
t_step-traceability:
  - CloudWatch dashboards.
  - ASG policy configuration.
  - Load test reports, scaling activity logs.
t_step-example:
  - Target tracking at 60% CPU.
  - "Step scaling: add 2 instances when CPU > 80% for 5 minutes."
  - Use AWS FIS to generate load and trigger scaling.
t_context: Auto scaling modes in AWS describe the different ways to adjust compute capacity dynamically. They distinguish between scaling up/down (changing instance size) and scaling out/in (changing the number of instances). AWS Auto Scaling supports mixed instance types and purchasing options to optimize for cost, performance, or resilience.
t_summary: Auto scaling modes let your system grow or shrink automatically. You can add more servers, make them bigger, or both—depending on what your workload needs.
t_element:
  - Scale-Up – Increase instance size for more CPU, memory, or network capacity.
  - Scale-Down – Decrease instance size to save costs when demand drops.
  - Scale-Out – Add more instances to handle increased load.
  - Scale-In – Remove instances when demand decreases.
  - Mixed Instances – Combine different instance types and sizes in one ASG.
  - Scaling Policies – Target tracking, step scaling, or scheduled scaling.
t_case_of_use:
  - Handle traffic spikes by adding more instances (scale-out).
  - Reduce costs during off-peak hours by removing instances (scale-in).
  - Upgrade instance size for memory-intensive workloads (scale-up).
t_example: An online learning platform scales out during live class sessions and scales in overnight, while occasionally scaling up for large video processing jobs.
t_choice: Choose between vertical scaling (up/down) and horizontal scaling (out/in) based on workload architecture.
t_judgment: Use mixed instances for cost optimization and resilience.
t_alternative: Use serverless services for automatic scaling without managing instances.
t_insight: Combining scale-out with mixed instances improves both performance and cost efficiency.
t_lesson: Scaling policies should align with workload patterns and business goals.
t_best_practice:
  - Use target tracking policies for predictable scaling behavior.
  - Enable cooldown periods to prevent rapid oscillations.
  - Test scaling policies under simulated load.
t_pitfall:
  - Scaling too aggressively can cause instability.
  - Not accounting for warm-up time in scaling decisions.
  - Ignoring cross-AZ balancing when scaling out.
t_results:
  - Capacity matches demand in near real-time.
  - Optimized cost-performance balance.
  - Improved application availability during load changes.
t_challenge:
  - Designing scaling policies that avoid thrashing.
  - Balancing cost savings with performance SLAs.
  - Coordinating scaling across dependent services.
---

### Context

context:: Auto scaling modes in AWS describe the different ways to adjust compute capacity dynamically. They distinguish between scaling up/down (changing instance size) and scaling out/in (changing the number of instances). AWS Auto Scaling supports mixed instance types and purchasing options to optimize for cost, performance, or resilience.

### Summary

summary:: Auto scaling modes let your system grow or shrink automatically. You can add more servers, make them bigger, or both—depending on what your workload needs.

### Elements

element:: Scale-Up – Increase instance size for more CPU, memory, or network capacity.
element:: Scale-Down – Decrease instance size to save costs when demand drops.
element:: Scale-Out – Add more instances to handle increased load.
element:: Scale-In – Remove instances when demand decreases.
element:: Mixed Instances – Combine different instance types and sizes in one ASG.
element:: Scaling Policies – Target tracking, step scaling, or scheduled scaling.

### Cases of Use

case_of_use:: Handle traffic spikes by adding more instances (scale-out).
case_of_use:: Reduce costs during off-peak hours by removing instances (scale-in).
case_of_use:: Upgrade instance size for memory-intensive workloads (scale-up).

example:: An online learning platform scales out during live class sessions and scales in overnight, while occasionally scaling up for large video processing jobs.

### Decision-Making

choice:: Choose between vertical scaling (up/down) and horizontal scaling (out/in) based on workload architecture.
judgment:: Use mixed instances for cost optimization and resilience.
alternative:: Use serverless services for automatic scaling without managing instances.

### Takeaways

insight:: Combining scale-out with mixed instances improves both performance and cost efficiency.
lesson:: Scaling policies should align with workload patterns and business goals.

### Best Practices

best_practice:: Use target tracking policies for predictable scaling behavior.
best_practice:: Enable cooldown periods to prevent rapid oscillations.
best_practice:: Test scaling policies under simulated load.

### Pitfalls

pitfall:: Scaling too aggressively can cause instability.
pitfall:: Not accounting for warm-up time in scaling decisions.
pitfall:: Ignoring cross-AZ balancing when scaling out.

### Expected Results

results:: Capacity matches demand in near real-time.
results:: Optimized cost-performance balance.
results:: Improved application availability during load changes.

### Challenges

challenge:: Designing scaling policies that avoid thrashing.
challenge:: Balancing cost savings with performance SLAs.
challenge:: Coordinating scaling across dependent services.

### Steps Workflow

- step-name:: Define scaling metrics
  - step-description:: Choose metrics like CPU utilization, request count, or custom CloudWatch metrics.
  - step-importance:: Ensures scaling responds to the right signals.
  - step-result:: Metrics ready for policy configuration.
  - step-pitfalls:: Using noisy or lagging metrics.
  - step-traceability:: CloudWatch dashboards.
  - step-example:: Target tracking at 60% CPU.

- step-name:: Configure scaling policies
  - step-description:: Set thresholds, cooldowns, and instance limits.
  - step-importance:: Controls scaling behavior.
  - step-result:: Predictable scaling actions.
  - step-pitfalls:: Missing cooldowns causing oscillations.
  - step-traceability:: ASG policy configuration.
  - step-example:: Step scaling: add 2 instances when CPU > 80% for 5 minutes.

- step-name:: Test and monitor
  - step-description:: Simulate load and observe scaling behavior.
  - step-importance:: Validates policy effectiveness.
  - step-result:: Optimized scaling configuration.
  - step-pitfalls:: Not testing under realistic conditions.
  - step-traceability:: Load test reports, scaling activity logs.
  - step-example:: Use AWS FIS to generate load and trigger scaling.

### Reference

[[AWS Docs]] - [[Auto Scaling Concepts]]

### Glossary

[[Scale-Out]]: Adding more instances to increase capacity  
[[Scale-Up]]: Increasing the size of existing instances  
[[Mixed instances policy]]: Combining multiple instance types and purchase options in an ASG

### Concepts

[[Elastic capacity]]  
[[Scaling policies]]  
[[Capacity optimization]]
