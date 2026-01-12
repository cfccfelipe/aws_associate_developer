---
title: Spot instances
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
  - "#spot"
  - "#interruptible"
  - "#cost"
audience:
  - cloud architect
  - devops engineer
moc: AWS Compute Economics
moc_reason: alternative_to
moc_strength: strong
previous: "[[Arm and accelerators]]"
next: "[[Bare metal vs host]]"
next_reason: contrasts_with
created_date: 2025-09-13
created_time: 15:13
t_step-name:
  - Identify interruptible workloads
  - Submit spot request
  - Handle interruptions
t_step-description:
  - Classify jobs that can restart or resume without loss.
  - Use EC2 console or CLI to request spot instance.
  - Implement checkpointing and external state storage.
t_step-importance:
  - Ensures spot suitability.
  - Acquires discounted capacity.
  - Preserves progress and data.
t_step-result:
  - Workload mapped to spot strategy.
  - Instance launched at market price.
  - Resilient workload execution.
t_step-pitfalls:
  - Misclassifying critical jobs.
  - Request fails due to pool exhaustion.
  - No recovery logic leads to job failure.
t_step-traceability:
  - Job classification matrix.
  - Spot request ID, pricing logs.
  - CloudWatch events, termination logs.
t_step-example:
  - Image rendering → spot eligible.
  - "`aws ec2 request-spot-instances --instance-type c6g.large`"
  - Save job state to S3 every 10 minutes.
t_context: Spot Instances are EC2 instances offered at discounted prices in exchange for flexibility. They are ideal for fault-tolerant, stateless, or batch workloads that can handle interruptions. Spot pricing enables cost optimization strategies in scalable architectures.
t_summary: Spot Instances are cheaper virtual machines that can be stopped at any time. They’re great for jobs that don’t need to run all the time or can restart easily.
t_element:
  - Spot Price – Dynamic market-driven cost based on supply and demand.
  - Interruption Notice – Two-minute warning before instance termination.
  - Spot Fleet – Collection of spot instances managed with allocation strategies.
  - Spot Request – Manual or automated request for spot capacity.
  - Spot Capacity Pools – Groups of instances with similar characteristics.
  - Interruption Handling – Strategies to checkpoint, retry, or migrate workloads.
t_case_of_use:
  - Run large-scale data processing jobs with checkpointing.
  - Deploy stateless web crawlers or batch analytics.
  - Train ML models with distributed retry logic.
t_example: A genomics lab uses Spot Instances to run thousands of DNA sequence comparisons, saving 70% on compute costs.
t_choice: Select spot for workloads that tolerate interruptions.
t_judgment: Evaluate whether job can resume or restart without data loss.
t_alternative: Use on-demand or reserved instances for critical, long-running tasks.
t_insight: Spot Instances offer massive cost savings for flexible workloads.
t_lesson: Proper interruption handling is key to reliability.
t_best_practice:
  - Use Spot Fleet with diversified allocation strategy.
  - Monitor interruption rates and adjust pool selection.
  - Store state externally (e.g., S3, EFS) to survive termination.
t_pitfall:
  - Assuming spot is suitable for all workloads.
  - Ignoring interruption notice leads to data loss.
  - Over-reliance on a single capacity pool increases risk.
t_results:
  - Reduced compute cost with acceptable reliability trade-offs.
  - Scalable architecture using mixed instance types.
  - Improved resource utilization in batch or stateless systems.
t_challenge:
  - Designing fault-tolerant workflows.
  - Managing spot availability fluctuations.
  - Balancing cost savings with SLA requirements.
---

### Context

context:: Spot Instances are EC2 instances offered at discounted prices in exchange for flexibility. They are ideal for fault-tolerant, stateless, or batch workloads that can handle interruptions. Spot pricing enables cost optimization strategies in scalable architectures.

### Summary

summary:: Spot Instances are cheaper virtual machines that can be stopped at any time. They’re great for jobs that don’t need to run all the time or can restart easily.

### Elements

element:: Spot Price – Dynamic market-driven cost based on supply and demand.
element:: Interruption Notice – Two-minute warning before instance termination.
element:: Spot Fleet – Collection of spot instances managed with allocation strategies.
element:: Spot Request – Manual or automated request for spot capacity.
element:: Spot Capacity Pools – Groups of instances with similar characteristics.
element:: Interruption Handling – Strategies to checkpoint, retry, or migrate workloads.

### Cases of Use

case_of_use:: Run large-scale data processing jobs with checkpointing.
case_of_use:: Deploy stateless web crawlers or batch analytics.
case_of_use:: Train ML models with distributed retry logic.

example:: A genomics lab uses Spot Instances to run thousands of DNA sequence comparisons, saving 70% on compute costs.

### Decision-Making

choice:: Select spot for workloads that tolerate interruptions.
judgment:: Evaluate whether job can resume or restart without data loss.
alternative:: Use on-demand or reserved instances for critical, long-running tasks.

### Takeaways

insight:: Spot Instances offer massive cost savings for flexible workloads.
lesson:: Proper interruption handling is key to reliability.

### Best Practices

best_practice:: Use Spot Fleet with diversified allocation strategy.
best_practice:: Monitor interruption rates and adjust pool selection.
best_practice:: Store state externally (e.g., S3, EFS) to survive termination.

### Pitfalls

pitfall:: Assuming spot is suitable for all workloads.
pitfall:: Ignoring interruption notice leads to data loss.
pitfall:: Over-reliance on a single capacity pool increases risk.

### Expected Results

results:: Reduced compute cost with acceptable reliability trade-offs.
results:: Scalable architecture using mixed instance types.
results:: Improved resource utilization in batch or stateless systems.

### Challenges

challenge:: Designing fault-tolerant workflows.
challenge:: Managing spot availability fluctuations.
challenge:: Balancing cost savings with SLA requirements.

### Steps Workflow

- step-name:: Identify interruptible workloads
  - step-description:: Classify jobs that can restart or resume without loss.
  - step-importance:: Ensures spot suitability.
  - step-result:: Workload mapped to spot strategy.
  - step-pitfalls:: Misclassifying critical jobs.
  - step-traceability:: Job classification matrix.
  - step-example:: Image rendering → spot eligible.

- step-name:: Submit spot request
  - step-description:: Use EC2 console or CLI to request spot instance.
  - step-importance:: Acquires discounted capacity.
  - step-result:: Instance launched at market price.
  - step-pitfalls:: Request fails due to pool exhaustion.
  - step-traceability:: Spot request ID, pricing logs.
  - step-example:: `aws ec2 request-spot-instances --instance-type c6g.large`

- step-name:: Handle interruptions
  - step-description:: Implement checkpointing and external state storage.
  - step-importance:: Preserves progress and data.
  - step-result:: Resilient workload execution.
  - step-pitfalls:: No recovery logic leads to job failure.
  - step-traceability:: CloudWatch events, termination logs.
  - step-example:: Save job state to S3 every 10 minutes.

### Reference

[[AWS Docs]] - [[Spot Instances Overview]]

### Glossary

[[Spot Instance]]: EC2 offered at discount with interruption risk  
[[Spot Fleet]]: Managed group of spot instances with allocation strategy  
[[Interruption Notice]]: Two-minute warning before termination

### Concepts

[[Fault-tolerant architecture]]  
[[Compute cost optimization]]  
[[Interruptible workloads]]
