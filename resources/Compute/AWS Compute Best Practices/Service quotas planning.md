---
title: Service quotas planning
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
version: "0.1"
last_review: 2025-09-13
tags:
  - "#topic"
  - "#servicequotas"
  - "#limits"
  - "#capacityplanning"
audience:
  - cloud architect
  - operations engineer
  - finops engineer
moc: AWS Compute Best Practices
moc_reason: related_to
moc_strength: core
previous: "[[Compute-data integration]]"
next: "[[Launch templates best practices]]"
next_reason: related_to
created_date: 2025-09-13
created_time: 15:50
t_step-name:
  - Identify critical quotas
  - Monitor usage
  - Request increases
t_step-description:
  - List quotas relevant to workload scaling and operations.
  - Track current usage vs. quota in CloudWatch or Service Quotas console.
  - Submit requests via console or API with justification.
t_step-importance:
  - Focuses monitoring and planning efforts.
  - Detects approaching limits early.
  - Ensures capacity for planned growth.
t_step-result:
  - Quota inventory for workload.
  - Alerts before quota breaches.
  - Approved quota increase.
t_step-pitfalls:
  - Missing less obvious quotas like API rate limits.
  - Not setting alert thresholds below 100%.
  - Insufficient lead time for approval.
t_step-traceability:
  - Architecture documentation.
  - Monitoring dashboards.
  - Support case IDs.
t_step-example:
  - EC2 On-Demand vCPUs, Lambda concurrency.
  - Alert at 80% of EC2 vCPU quota.
  - Increase Lambda concurrency from 1,000 to 5,000.
t_context: Service quotas (formerly known as limits) define the maximum resources or operations allowed per AWS account, region, or service. Planning for quotas ensures workloads can scale without hitting hard limits that cause failures or delays. Quotas can be soft (adjustable) or hard (fixed).
t_summary: Service quotas are AWS’s guardrails on how much you can use. Planning for them means making sure you won’t hit a wall when scaling up.
t_element:
  - Soft Quotas – Adjustable limits (e.g., EC2 instance count per region).
  - Hard Quotas – Fixed limits that cannot be increased (e.g., S3 bucket count).
  - Regional Scope – Quotas often apply per region, not globally.
  - Request Process – Use Service Quotas console or API to request increases.
  - Monitoring – Track usage against quotas to avoid disruptions.
  - Automation – Integrate quota checks into CI/CD and scaling workflows.
t_case_of_use:
  - Ensure EC2 capacity for seasonal traffic spikes.
  - Plan VPC CIDR allocations without exceeding limits.
  - Avoid hitting API request rate limits during batch jobs.
t_example: A gaming company requests an EC2 vCPU quota increase before launching a new multiplayer region to prevent launch-day capacity issues.
t_choice: Identify critical quotas for each workload and monitor them proactively.
t_judgment: Decide between requesting quota increases vs. redesigning architecture to stay within limits.
t_alternative: Distribute workloads across multiple accounts or regions to bypass certain limits.
t_insight: Quota planning is as important as cost and performance planning for production readiness.
t_lesson: Many scaling failures are preventable with early quota reviews.
t_best_practice:
  - Review quotas during architecture design and before major launches.
  - Automate quota usage checks with CloudWatch and Service Quotas API.
  - Request increases well in advance of expected demand.
t_pitfall:
  - Assuming quotas are global when they are regional.
  - Waiting until a limit is reached before requesting an increase.
  - Overlooking API rate limits in automation scripts.
t_results:
  - Smooth scaling without service interruptions.
  - Predictable capacity for planned events.
  - Reduced risk of last-minute operational escalations.
t_challenge:
  - Coordinating quota increases across multiple services and regions.
  - Tracking changes in default quotas over time.
  - Managing quotas in multi-account AWS Organizations.
---

### Context

context:: Service quotas (formerly known as limits) define the maximum resources or operations allowed per AWS account, region, or service. Planning for quotas ensures workloads can scale without hitting hard limits that cause failures or delays. Quotas can be soft (adjustable) or hard (fixed).

### Summary

summary:: Service quotas are AWS’s guardrails on how much you can use. Planning for them means making sure you won’t hit a wall when scaling up.

### Elements

element:: Soft Quotas – Adjustable limits (e.g., EC2 instance count per region).
element:: Hard Quotas – Fixed limits that cannot be increased (e.g., S3 bucket count).
element:: Regional Scope – Quotas often apply per region, not globally.
element:: Request Process – Use Service Quotas console or API to request increases.
element:: Monitoring – Track usage against quotas to avoid disruptions.
element:: Automation – Integrate quota checks into CI/CD and scaling workflows.

### Cases of Use

case_of_use:: Ensure EC2 capacity for seasonal traffic spikes.
case_of_use:: Plan VPC CIDR allocations without exceeding limits.
case_of_use:: Avoid hitting API request rate limits during batch jobs.

example:: A gaming company requests an EC2 vCPU quota increase before launching a new multiplayer region to prevent launch-day capacity issues.

### Decision-Making

choice:: Identify critical quotas for each workload and monitor them proactively.
judgment:: Decide between requesting quota increases vs. redesigning architecture to stay within limits.
alternative:: Distribute workloads across multiple accounts or regions to bypass certain limits.

### Takeaways

insight:: Quota planning is as important as cost and performance planning for production readiness.
lesson:: Many scaling failures are preventable with early quota reviews.

### Best Practices

best_practice:: Review quotas during architecture design and before major launches.
best_practice:: Automate quota usage checks with CloudWatch and Service Quotas API.
best_practice:: Request increases well in advance of expected demand.

### Pitfalls

pitfall:: Assuming quotas are global when they are regional.
pitfall:: Waiting until a limit is reached before requesting an increase.
pitfall:: Overlooking API rate limits in automation scripts.

### Expected Results

results:: Smooth scaling without service interruptions.
results:: Predictable capacity for planned events.
results:: Reduced risk of last-minute operational escalations.

### Challenges

challenge:: Coordinating quota increases across multiple services and regions.
challenge:: Tracking changes in default quotas over time.
challenge:: Managing quotas in multi-account AWS Organizations.

### Steps Workflow

- step-name:: Identify critical quotas
  - step-description:: List quotas relevant to workload scaling and operations.
  - step-importance:: Focuses monitoring and planning efforts.
  - step-result:: Quota inventory for workload.
  - step-pitfalls:: Missing less obvious quotas like API rate limits.
  - step-traceability:: Architecture documentation.
  - step-example:: EC2 On-Demand vCPUs, Lambda concurrency.

- step-name:: Monitor usage
  - step-description:: Track current usage vs. quota in CloudWatch or Service Quotas console.
  - step-importance:: Detects approaching limits early.
  - step-result:: Alerts before quota breaches.
  - step-pitfalls:: Not setting alert thresholds below 100%.
  - step-traceability:: Monitoring dashboards.
  - step-example:: Alert at 80% of EC2 vCPU quota.

- step-name:: Request increases
  - step-description:: Submit requests via console or API with justification.
  - step-importance:: Ensures capacity for planned growth.
  - step-result:: Approved quota increase.
  - step-pitfalls:: Insufficient lead time for approval.
  - step-traceability:: Support case IDs.
  - step-example:: Increase Lambda concurrency from 1,000 to 5,000.

### Reference

[[AWS Docs]] - [[Service Quotas Overview]]

### Glossary

[[Service Quotas]]: Limits on AWS resource usage per account/region  
[[Soft Quota]]: Adjustable limit that can be increased  
[[Hard Quota]]: Fixed limit that cannot be changed

### Concepts

[[Capacity governance]]  
[[Scaling readiness]]  
[[Operational resilience]]
