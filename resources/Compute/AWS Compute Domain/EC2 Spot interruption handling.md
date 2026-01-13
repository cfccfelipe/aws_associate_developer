---
title: EC2 Spot interruption handling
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
  - "#interruption"
  - "#resilience"
audience:
  - cloud architect
  - devops engineer
moc: AWS Compute Domain
moc_reason: steps
moc_strength: core
previous: "[[FSx for Lustre integration with HPC]]"
next: "[[Bottlerocket OS adoption]]"
next_reason: prerequisite_for
created_date: 2025-09-13
created_time: 16:09
t_element:
  - Interruption Notice – Two-minute warning via instance metadata and CloudWatch Events.
  - Checkpointing – Saving application state for restart.
  - Load Balancer Draining – Removing instance from service before termination.
  - Diversified Pools – Multiple instance types/AZs to reduce interruptions.
  - Fallback Capacity – On-Demand or reserved capacity for critical workloads.
t_case_of_use:
  - Batch processing jobs that can resume from checkpoints.
  - Stateless web servers behind load balancers.
  - CI/CD runners that can restart builds.
t_choice: Implement checkpointing for stateful workloads.
t_judgment: Decide between replacing with Spot or On-Demand after interruption.
t_alternative: Use On-Demand for workloads with zero tolerance for downtime.
t_insight: Interruption handling is essential for reliable Spot usage.
t_lesson: Automation reduces manual recovery time.
t_best_practice:
  - Monitor interruption notices via IMDSv2 and EventBridge.
  - Use Auto Scaling with mixed instances policy for resilience.
  - Test interruption handling in staging.
t_pitfall:
  - Ignoring interruption notices leads to data loss.
  - Not diversifying instance pools increases interruption risk.
  - Overcomplicating recovery logic.
t_results:
  - Reduced downtime from Spot interruptions.
  - Preserved application state.
  - Higher Spot utilization without SLA breaches.
t_challenge:
  - Coordinating state save across distributed systems.
  - Balancing cost savings with recovery complexity.
  - Ensuring fallback capacity is available.
t_step-name:
  - Detect interruption
  - Initiate graceful shutdown
  - Replace capacity
t_step-description:
  - Poll IMDSv2 or subscribe to EventBridge for interruption notices.
  - Save state, drain from load balancer, stop accepting new work.
  - Launch replacement instance via ASG or script.
t_step-importance:
  - Triggers recovery workflow.
  - Prevents data loss.
  - Restores capacity quickly.
t_step-result:
  - Early warning received.
  - Workload safely paused or migrated.
  - Workload resumes.
t_step-pitfalls:
  - Not enabling IMDSv2.
  - Shutdown taking longer than two minutes.
  - No available capacity in target pools.
t_step-traceability:
  - Event logs.
  - Application logs.
  - ASG activity logs.
t_step-example:
  - "`curl http://169.254.169.254/latest/meta-data/spot/instance-action`"
  - "`aws elbv2 deregister-targets ...`"
  - Mixed instances
t_context: EC2 Spot interruption handling ensures workloads gracefully handle the two-minute warning before AWS reclaims Spot Instances. Strategies include checkpointing, draining from load balancers, and migrating workloads to On-Demand or other Spot pools.
t_summary: Spot interruption handling is like getting a two-minute warning before your server is taken away—you use that time to save your work and move somewhere else.
t_example: A video encoding pipeline checkpoints progress every minute and resumes on a new Spot instance after interruption.
---

### Context

context:: [[EC2 Spot interruption handling]] ensures workloads gracefully handle the two-minute warning before AWS reclaims Spot Instances. Strategies include checkpointing, draining from load balancers, and migrating workloads to On-Demand or other Spot pools.

### Summary

summary:: Spot interruption handling is like getting a two-minute warning before your server is taken away—you use that time to save your work and move somewhere else.

### Elements

- element:: Interruption Notice – Two-minute warning via instance metadata and CloudWatch Events.
- element:: Checkpointing – Saving application state for restart.
- element:: Load Balancer Draining – Removing instance from service before termination.
- element:: Diversified Pools – Multiple instance types/AZs to reduce interruptions.
- element:: Fallback Capacity – On-Demand or reserved capacity for critical workloads.

### Cases of Use

- case_of_use:: Batch processing jobs that can resume from checkpoints.
- case_of_use:: Stateless web servers behind load balancers.
- case_of_use:: CI/CD runners that can restart builds.

example:: A video encoding pipeline checkpoints progress every minute and resumes on a new Spot instance after interruption.

### Decision-Making

- choice:: Implement checkpointing for stateful workloads.
- judgment:: Decide between replacing with Spot or On-Demand after interruption.
- alternative:: Use On-Demand for workloads with zero tolerance for downtime.

### Takeaways

- insight:: Interruption handling is essential for reliable Spot usage.
- lesson:: Automation reduces manual recovery time.

### Best Practices

- best_practice:: Monitor interruption notices via IMDSv2 and EventBridge.
- best_practice:: Use Auto Scaling with mixed instances policy for resilience.
- best_practice:: Test interruption handling in staging.

### Pitfalls

- pitfall:: Ignoring interruption notices leads to data loss.
- pitfall:: Not diversifying instance pools increases interruption risk.
- pitfall:: Overcomplicating recovery logic.

### Expected Results

- results:: Reduced downtime from Spot interruptions.
- results:: Preserved application state.
- results:: Higher Spot utilization without SLA breaches.

### Challenges

- challenge:: Coordinating state save across distributed systems.
- challenge:: Balancing cost savings with recovery complexity.
- challenge:: Ensuring fallback capacity is available.

### Steps Workflow

- step-name:: Detect interruption
  - step-description:: Poll IMDSv2 or subscribe to EventBridge for interruption notices.
  - step-importance:: Triggers recovery workflow.
  - step-result:: Early warning received.
  - step-pitfalls:: Not enabling IMDSv2.
  - step-traceability:: Event logs.
  - step-example:: `curl http://169.254.169.254/latest/meta-data/spot/instance-action`

- step-name:: Initiate graceful shutdown
  - step-description:: Save state, drain from load balancer, stop accepting new work.
  - step-importance:: Prevents data loss.
  - step-result:: Workload safely paused or migrated.
  - step-pitfalls:: Shutdown taking longer than two minutes.
  - step-traceability:: Application logs.
  - step-example:: `aws elbv2 deregister-targets ...`

- step-name:: Replace capacity
  - step-description:: Launch replacement instance via ASG or script.
  - step-importance:: Restores capacity quickly.
  - step-result:: Workload resumes.
  - step-pitfalls:: No available capacity in target pools.
  - step-traceability:: ASG activity logs.
  - step-example:: Mixed instances