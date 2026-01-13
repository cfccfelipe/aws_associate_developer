---
title: Cost anomaly detection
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
  - "#costgovernance"
  - "#finops"
  - "#anomalydetection"
audience:
  - cloud architect
  - finops engineer
moc: AWS Compute Economics
moc_reason: steps
moc_strength: core
previous: "[[Graviton migration playbook]]"
next: "[[Capacity Reservations vs Zonal Reservations]]"
next_reason: prerequisite_for
created_date: 2025-09-13
created_time: 15:59
t_element:
  - Anomaly Detection Models – ML-based baselines for expected spend.
  - Monitors – Define scope (linked accounts, services, tags).
  - Subscriptions – Configure alert recipients and channels.
  - Evaluation Frequency – Daily or hourly analysis.
  - Integration – Works with AWS Budgets, Cost Explorer, and SNS.
  - Historical Data – Uses past spend to train detection models.
t_case_of_use:
  - Detect sudden cost increases from misconfigured Auto Scaling.
  - Identify unplanned Spot-to-On-Demand fallbacks.
  - Catch resource leaks after failed cleanup scripts.
t_choice: Select monitoring granularity (service-level vs account-level).
t_judgment: Decide alert thresholds and recipients based on operational roles.
t_alternative: Use third-party anomaly detection tools for multi-cloud coverage.
t_insight: Early detection prevents budget overruns and operational surprises.
t_lesson: Tagging resources improves anomaly attribution.
t_best_practice:
  - Start with broad monitors, then refine scope.
  - Integrate alerts into incident response workflows.
  - Review anomalies regularly to improve detection accuracy.
t_pitfall:
  - Too narrow scope can miss anomalies.
  - Ignoring false positives without tuning models.
  - Not linking anomalies to root cause analysis.
t_results:
  - Faster detection of cost-impacting events.
  - Reduced unplanned spend.
  - Improved accountability for cost drivers.
t_challenge:
  - Balancing sensitivity with false positive rate.
  - Coordinating investigation across teams.
  - Maintaining model accuracy as workloads evolve.
t_step-name:
  - Create monitor
  - Create subscription
  - Review and tune
t_step-description:
  - Define scope for anomaly detection (accounts, services, tags).
  - Configure recipients and alert channels.
  - Analyze anomalies, adjust scope and sensitivity.
t_step-importance:
  - Establishes focus for analysis.
  - Ensures anomalies are acted upon.
  - Improves detection relevance.
t_step-result:
  - Active monitor tracking spend.
  - Alerts delivered to responsible teams.
  - Reduced false positives, better coverage.
t_step-pitfalls:
  - Overly broad scope causing noise.
  - Not including on-call rotation in recipients.
  - Ignoring recurring anomalies without resolution.
t_step-traceability:
  - Monitor configuration logs.
  - SNS topic configuration.
  - Anomaly history logs.
t_step-example:
  - Monitor EC2 spend for `Environment=Prod`.
  - Email alerts to FinOps team.
  - Narrow monitor to EC2 + S3 after initial tuning.
t_context: Cost anomaly detection in AWS uses machine learning to identify unusual spending patterns across accounts, services, or linked resources. It helps detect unexpected cost spikes early, enabling rapid investigation and mitigation. This is a key component of FinOps and cost governance for compute-heavy environments.
t_summary: Cost anomaly detection is like having a watchdog for your AWS bill. It learns what “normal” spending looks like and alerts you when something unusual happens.
t_example: A data analytics team receives an alert when EC2 costs spike 300% overnight due to a runaway job in a non-production account.
---

### Context

context:: [[Cost anomaly detection]] in AWS uses machine learning to identify unusual spending patterns across accounts, services, or linked resources. It helps detect unexpected cost spikes early, enabling rapid investigation and mitigation. This is a key component of FinOps and cost governance for compute-heavy environments.

### Summary

summary:: Cost anomaly detection is like having a watchdog for your AWS bill. It learns what “normal” spending looks like and alerts you when something unusual happens.

### Elements

- element:: Anomaly Detection Models – ML-based baselines for expected spend.
- element:: Monitors – Define scope (linked accounts, services, tags).
- element:: Subscriptions – Configure alert recipients and channels.
- element:: Evaluation Frequency – Daily or hourly analysis.
- element:: Integration – Works with AWS Budgets, Cost Explorer, and SNS.
- element:: Historical Data – Uses past spend to train detection models.

### Cases of Use

- case_of_use:: Detect sudden cost increases from misconfigured Auto Scaling.
- case_of_use:: Identify unplanned Spot-to-On-Demand fallbacks.
- case_of_use:: Catch resource leaks after failed cleanup scripts.

example:: A data analytics team receives an alert when EC2 costs spike 300% overnight due to a runaway job in a non-production account.

### Decision-Making

- choice:: Select monitoring granularity (service-level vs account-level).
- judgment:: Decide alert thresholds and recipients based on operational roles.
- alternative:: Use third-party anomaly detection tools for multi-cloud coverage.

### Takeaways

- insight:: Early detection prevents budget overruns and operational surprises.
- lesson:: Tagging resources improves anomaly attribution.

### Best Practices

- best_practice:: Start with broad monitors, then refine scope.
- best_practice:: Integrate alerts into incident response workflows.
- best_practice:: Review anomalies regularly to improve detection accuracy.

### Pitfalls

- pitfall:: Too narrow scope can miss anomalies.
- pitfall:: Ignoring false positives without tuning models.
- pitfall:: Not linking anomalies to root cause analysis.

### Expected Results

- results:: Faster detection of cost-impacting events.
- results:: Reduced unplanned spend.
- results:: Improved accountability for cost drivers.

### Challenges

- challenge:: Balancing sensitivity with false positive rate.
- challenge:: Coordinating investigation across teams.
- challenge:: Maintaining model accuracy as workloads evolve.

### Steps Workflow

- step-name:: Create monitor
  - step-description:: Define scope for anomaly detection (accounts, services, tags).
  - step-importance:: Establishes focus for analysis.
  - step-result:: Active monitor tracking spend.
  - step-pitfalls:: Overly broad scope causing noise.
  - step-traceability:: Monitor configuration logs.
  - step-example:: Monitor EC2 spend for `Environment=Prod`.

- step-name:: Create subscription
  - step-description:: Configure recipients and alert channels.
  - step-importance:: Ensures anomalies are acted upon.
  - step-result:: Alerts delivered to responsible teams.
  - step-pitfalls:: Not including on-call rotation in recipients.
  - step-traceability:: SNS topic configuration.
  - step-example:: Email alerts to FinOps team.

- step-name:: Review and tune
  - step-description:: Analyze anomalies, adjust scope and sensitivity.
  - step-importance:: Improves detection relevance.
  - step-result:: Reduced false positives, better coverage.
  - step-pitfalls:: Ignoring recurring anomalies without resolution.
  - step-traceability:: Anomaly history logs.
  - step-example:: Narrow monitor to EC2 + S3 after initial tuning.

### Reference

[[AWS Docs]] - [[Cost Anomaly Detection User Guide]]

### Glossary

- [[Anomaly detection model]]: ML-based baseline for expected spend.
- [[Monitor]]: Defines scope for anomaly detection.
- [[Subscription]]: Alert configuration for anomaly notifications.

### Concepts

[[Cost governance]]  
[[FinOps practices]]  
[[Budget alerting]]
___
