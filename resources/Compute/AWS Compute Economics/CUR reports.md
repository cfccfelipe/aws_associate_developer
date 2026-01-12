---
title: CUR reports
type: implementation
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
  - "#cur"
  - "#costandusage"
  - "#telemetry"
audience:
  - cloud architect
  - finops engineer
  - data analyst
moc: AWS Compute Economics
moc_reason: related_to
moc_strength: core
previous: "[[AWS Budgets]]"
next: "[[Compute Optimizer]]"
next_reason: related_to
created_date: 2025-09-13
created_time: 15:41
t_step-name:
  - Enable CUR
  - Prepare data
  - Analyze and integrate
t_step-description:
  - Configure in Billing console, choose S3 bucket, set refresh frequency.
  - Partition and catalog CUR data in AWS Glue.
  - Query CUR via Athena or load into BI tools.
t_step-importance:
  - Starts data collection.
  - Improves query performance.
  - Enables actionable insights.
t_step-result:
  - CUR files delivered to S3.
  - CUR ready for Athena/Redshift queries.
  - Cost and usage analytics available.
t_step-pitfalls:
  - Incorrect bucket policy prevents delivery.
  - Skipping partitioning leads to high query costs.
  - Not updating queries for schema changes.
t_step-traceability:
  - CUR configuration logs.
  - Glue Data Catalog entries.
  - Athena query logs, BI dashboards.
t_step-example:
  - Daily CUR with hourly granularity.
  - Partition by year, month, day.
  - Join CUR with tag data for project-level spend.
t_context: The AWS Cost and Usage Report (CUR) provides the most detailed view of AWS cost and usage data, down to the hour and resource level. It is stored in Amazon S3, can refresh up to three times daily, and is accessible via Athena, Redshift, QuickSight, or APIs for integration into analytics pipelines.
t_summary: CUR is AWS’s most detailed cost report. It logs every penny and every resource so you can slice, dice, and analyze your spending any way you want.
t_element:
  - Storage – Delivered to an S3 bucket you control.
  - Refresh Frequency – Up to three times daily.
  - Granularity – Hourly, daily, or monthly data.
  - Schema – Includes cost, usage, tags, and pricing details.
  - Access – Query via Athena, Redshift Spectrum, QuickSight, or APIs.
  - Integration – Supports pipelines for automated cost analytics.
t_case_of_use:
  - Build custom dashboards for cost and usage trends.
  - Feed ML models for cost forecasting.
  - Perform chargeback/showback reporting for business units.
t_example: A FinOps team uses CUR data in Athena to identify underutilized EC2 instances and feed recommendations into an internal optimization portal.
t_choice: Use CUR when detailed, resource-level cost data is required.
t_judgment: Decide between CUR and Cost Explorer based on analysis depth.
t_alternative: Use AWS Billing CSV exports for simpler, less granular needs.
t_insight: CUR is the foundation for deep cost analysis and automation.
t_lesson: Proper tagging and data partitioning make CUR far more valuable.
t_best_practice:
  - Enable resource-level tagging before generating CUR.
  - Partition CUR data in S3 for efficient Athena queries.
  - Automate CUR ingestion into analytics pipelines.
t_pitfall:
  - Large CUR files can be expensive to query without partitioning.
  - Not enabling all relevant tags limits attribution accuracy.
  - Ignoring data refresh schedule can lead to stale analysis.
t_results:
  - Granular visibility into AWS costs and usage.
  - Automated, repeatable cost analysis workflows.
  - Improved accuracy in chargeback and optimization efforts.
t_challenge:
  - Managing CUR file size and query performance.
  - Aligning CUR schema changes with downstream systems.
  - Ensuring data security and compliance for cost data.
---

### Context

context:: The AWS Cost and Usage Report (CUR) provides the most detailed view of AWS cost and usage data, down to the hour and resource level. It is stored in Amazon S3, can refresh up to three times daily, and is accessible via Athena, Redshift, QuickSight, or APIs for integration into analytics pipelines.

### Summary

summary:: CUR is AWS’s most detailed cost report. It logs every penny and every resource so you can slice, dice, and analyze your spending any way you want.

### Elements

element:: Storage – Delivered to an S3 bucket you control.
element:: Refresh Frequency – Up to three times daily.
element:: Granularity – Hourly, daily, or monthly data.
element:: Schema – Includes cost, usage, tags, and pricing details.
element:: Access – Query via Athena, Redshift Spectrum, QuickSight, or APIs.
element:: Integration – Supports pipelines for automated cost analytics.

### Cases of Use

case_of_use:: Build custom dashboards for cost and usage trends.
case_of_use:: Feed ML models for cost forecasting.
case_of_use:: Perform chargeback/showback reporting for business units.

example:: A FinOps team uses CUR data in Athena to identify underutilized EC2 instances and feed recommendations into an internal optimization portal.

### Decision-Making

choice:: Use CUR when detailed, resource-level cost data is required.
judgment:: Decide between CUR and Cost Explorer based on analysis depth.
alternative:: Use AWS Billing CSV exports for simpler, less granular needs.

### Takeaways

insight:: CUR is the foundation for deep cost analysis and automation.
lesson:: Proper tagging and data partitioning make CUR far more valuable.

### Best Practices

best_practice:: Enable resource-level tagging before generating CUR.
best_practice:: Partition CUR data in S3 for efficient Athena queries.
best_practice:: Automate CUR ingestion into analytics pipelines.

### Pitfalls

pitfall:: Large CUR files can be expensive to query without partitioning.
pitfall:: Not enabling all relevant tags limits attribution accuracy.
pitfall:: Ignoring data refresh schedule can lead to stale analysis.

### Expected Results

results:: Granular visibility into AWS costs and usage.
results:: Automated, repeatable cost analysis workflows.
results:: Improved accuracy in chargeback and optimization efforts.

### Challenges

challenge:: Managing CUR file size and query performance.
challenge:: Aligning CUR schema changes with downstream systems.
challenge:: Ensuring data security and compliance for cost data.

### Steps Workflow

- step-name:: Enable CUR
  - step-description:: Configure in Billing console, choose S3 bucket, set refresh frequency.
  - step-importance:: Starts data collection.
  - step-result:: CUR files delivered to S3.
  - step-pitfalls:: Incorrect bucket policy prevents delivery.
  - step-traceability:: CUR configuration logs.
  - step-example:: Daily CUR with hourly granularity.

- step-name:: Prepare data
  - step-description:: Partition and catalog CUR data in AWS Glue.
  - step-importance:: Improves query performance.
  - step-result:: CUR ready for Athena/Redshift queries.
  - step-pitfalls:: Skipping partitioning leads to high query costs.
  - step-traceability:: Glue Data Catalog entries.
  - step-example:: Partition by year, month, day.

- step-name:: Analyze and integrate
  - step-description:: Query CUR via Athena or load into BI tools.
  - step-importance:: Enables actionable insights.
  - step-result:: Cost and usage analytics available.
  - step-pitfalls:: Not updating queries for schema changes.
  - step-traceability:: Athena query logs, BI dashboards.
  - step-example:: Join CUR with tag data for project-level spend.

### Reference

[[AWS Docs]] - [[Cost and Usage Report Guide]]

### Glossary

[[CUR]]: Cost and Usage Report, detailed AWS billing dataset  
[[Partitioning]]: Organizing data into subsets for efficient querying  
[[Chargeback]]: Allocating cloud costs to business units

### Concepts

[[Cost telemetry]]  
[[FinOps automation]]  
[[Granular cost analysis]]
