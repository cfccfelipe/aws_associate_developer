---
title: Compute Optimizer
type: concept
importance: high
complexity: medium
priority: NaN
urgency: medium
category: AWS Compute
status:
  - open
  - mark
phase: draft
version: 0.1
last_review: 2025-09-13
tags:
  - "#topic"
  - "#computeoptimizer"
  - "#rightsizing"
  - "#optimization"
audience:
  - cloud architect
  - finops engineer
  - devops engineer
moc: AWS Compute Economics
moc_reason: related_to
moc_strength: core
previous: "[[CUR reports]]"
next: "[[Elastic Fabric Adapter]]"
next_reason: related_to
created_date: 2025-09-13
created_time: 15:42
t_step-name:
  - Enable Compute Optimizer
  - Review recommendations
  - Implement and monitor
t_step-description:
  - Activate in the AWS Console and enable for all accounts if using Organizations.
  - Analyze suggested changes for EC2, EBS, and Lambda.
  - Apply changes and track performance and cost impact.
t_step-importance:
  - Starts data collection and analysis.
  - Identifies optimization opportunities.
  - Confirms effectiveness of optimization.
t_step-result:
  - Recommendations generated after data threshold met.
  - Action plan for rightsizing.
  - Verified savings and performance improvements.
t_step-pitfalls:
  - Not enabling memory metrics for EC2.
  - Blindly applying changes without validation.
  - Not rolling back if performance degrades.
t_step-traceability:
  - Service activation logs.
  - Recommendation reports.
  - CloudWatch metrics, cost reports.
t_step-example:
  - Enable in `Compute Optimizer > Settings`.
  - Switch from m5.4xlarge to m5.2xlarge.
  - Monitor CPU and latency after downsizing.
t_context: AWS Compute Optimizer uses machine learning to analyze historical utilization metrics and recommend optimal AWS resource configurations. It supports EC2 instances, Auto Scaling groups, EBS volumes, and Lambda functions. Recommendations are based on at least 30 hours of data, with a 14-day analysis window for accuracy.
t_summary: Compute Optimizer is AWS’s smart advisor for picking the right size and type of resources. It studies how you use them and suggests changes to save money or boost performance.
t_element:
  - Data Requirements – Needs at least 30 hours of utilization data.
  - Analysis Window – Uses up to 14 days of historical metrics.
  - Supported Metrics – CPU, memory, network, and I/O.
  - Recommendations – Rightsizing, instance family changes, and volume type adjustments.
  - Integration – Works with AWS Organizations for multi-account analysis.
  - Confidence Levels – Indicates certainty of each recommendation.
t_case_of_use:
  - Identify overprovisioned EC2 instances to reduce costs.
  - Detect underpowered instances causing performance bottlenecks.
  - Optimize EBS volumes for throughput or IOPS.
t_example: A media company uses Compute Optimizer to downsize 60% of its EC2 fleet, saving thousands monthly without impacting performance.
t_choice: Use Compute Optimizer for data-driven rightsizing decisions.
t_judgment: Combine with Cost Explorer and CUR for full cost-performance analysis.
t_alternative: Use manual CloudWatch analysis for custom metrics not supported by Compute Optimizer.
t_insight: Compute Optimizer turns raw metrics into actionable optimization steps.
t_lesson: Recommendations are only as good as the quality and representativeness of the data.
t_best_practice:
  - Enable Compute Optimizer across all accounts in AWS Organizations.
  - Review recommendations regularly and track savings.
  - Validate changes in staging before production rollout.
t_pitfall:
  - Short data collection periods lead to inaccurate recommendations.
  - Ignoring workload seasonality can cause underprovisioning.
  - Not enabling memory metrics for EC2 limits recommendation accuracy.
t_results:
  - Reduced AWS costs through rightsizing.
  - Improved workload performance and efficiency.
  - Clear, prioritized optimization actions.
t_challenge:
  - Aligning recommendations with business SLAs.
  - Managing changes across large, multi-account environments.
  - Balancing cost savings with performance headroom.
---

### Context

context:: AWS Compute Optimizer uses machine learning to analyze historical utilization metrics and recommend optimal AWS resource configurations. It supports EC2 instances, Auto Scaling groups, EBS volumes, and Lambda functions. Recommendations are based on at least 30 hours of data, with a 14-day analysis window for accuracy.

### Summary

summary:: Compute Optimizer is AWS’s smart advisor for picking the right size and type of resources. It studies how you use them and suggests changes to save money or boost performance.

### Elements

element:: Data Requirements – Needs at least 30 hours of utilization data.
element:: Analysis Window – Uses up to 14 days of historical metrics.
element:: Supported Metrics – CPU, memory, network, and I/O.
element:: Recommendations – Rightsizing, instance family changes, and volume type adjustments.
element:: Integration – Works with AWS Organizations for multi-account analysis.
element:: Confidence Levels – Indicates certainty of each recommendation.

### Cases of Use

case_of_use:: Identify overprovisioned EC2 instances to reduce costs.
case_of_use:: Detect underpowered instances causing performance bottlenecks.
case_of_use:: Optimize EBS volumes for throughput or IOPS.

example:: A media company uses Compute Optimizer to downsize 60% of its EC2 fleet, saving thousands monthly without impacting performance.

### Decision-Making

choice:: Use Compute Optimizer for data-driven rightsizing decisions.
judgment:: Combine with Cost Explorer and CUR for full cost-performance analysis.
alternative:: Use manual CloudWatch analysis for custom metrics not supported by Compute Optimizer.

### Takeaways

insight:: Compute Optimizer turns raw metrics into actionable optimization steps.
lesson:: Recommendations are only as good as the quality and representativeness of the data.

### Best Practices

best_practice:: Enable Compute Optimizer across all accounts in AWS Organizations.
best_practice:: Review recommendations regularly and track savings.
best_practice:: Validate changes in staging before production rollout.

### Pitfalls

pitfall:: Short data collection periods lead to inaccurate recommendations.
pitfall:: Ignoring workload seasonality can cause underprovisioning.
pitfall:: Not enabling memory metrics for EC2 limits recommendation accuracy.

### Expected Results

results:: Reduced AWS costs through rightsizing.
results:: Improved workload performance and efficiency.
results:: Clear, prioritized optimization actions.

### Challenges

challenge:: Aligning recommendations with business SLAs.
challenge:: Managing changes across large, multi-account environments.
challenge:: Balancing cost savings with performance headroom.

### Steps Workflow

- step-name:: Enable Compute Optimizer
  - step-description:: Activate in the AWS Console and enable for all accounts if using Organizations.
  - step-importance:: Starts data collection and analysis.
  - step-result:: Recommendations generated after data threshold met.
  - step-pitfalls:: Not enabling memory metrics for EC2.
  - step-traceability:: Service activation logs.
  - step-example:: Enable in `Compute Optimizer > Settings`.

- step-name:: Review recommendations
  - step-description:: Analyze suggested changes for EC2, EBS, and Lambda.
  - step-importance:: Identifies optimization opportunities.
  - step-result:: Action plan for rightsizing.
  - step-pitfalls:: Blindly applying changes without validation.
  - step-traceability:: Recommendation reports.
  - step-example:: Switch from m5.4xlarge to m5.2xlarge.

- step-name:: Implement and monitor
  - step-description:: Apply changes and track performance and cost impact.
  - step-importance:: Confirms effectiveness of optimization.
  - step-result:: Verified savings and performance improvements.
  - step-pitfalls:: Not rolling back if performance degrades.
  - step-traceability:: CloudWatch metrics, cost reports.
  - step-example:: Monitor CPU and latency after downsizing.

### Reference

[[AWS Docs]] - [[Compute Optimizer User Guide]]

### Glossary

[[Compute Optimizer]]: AWS service for ML-based resource optimization  
[[Rightsizing]]: Adjusting resource capacity to match workload needs  
[[Confidence Level]]: Indicator of recommendation reliability

### Concepts

[[Resource tuning]]  
[[Cost optimization]]  
[[Performance optimization]]
