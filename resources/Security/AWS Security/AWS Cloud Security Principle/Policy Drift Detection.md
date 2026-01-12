---
title: Policy Drift Detection
type: concept
importance: high
complexity: medium
priority: NaN
urgency: medium
status:
  - open
  - done
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#aws"
  - "#policy"
  - "#drift"
  - "#security"
  - "#compliance"
audience:
  - cloud_architect
  - security_engineer
  - platform_engineer
moc: AWS Cloud Security Principle
moc_reason: part_of
moc_strength: core
previous: "[[Infrastructure Compliance Testing]]"
next: "[[Automated Governance Deployment]]"
next_reason: leads_to
created_date: 2025-09-05
created_time: 08:42
t_step-name:
  - Define drift detection scope
  - Establish baselines
  - Configure detection tools
  - Alert and log drift events
  - Remediate detected drift
t_step-description:
  - Identify which policies and configurations require drift monitoring.
  - Define intended configurations in IaC templates or compliance documents.
  - Deploy AWS Config rules, drift detection APIs, or third-party scanners.
  - Use EventBridge and SNS to notify stakeholders of drift.
  - Trigger automated or manual remediation workflows.
t_step-importance:
  - Focuses detection on critical controls.
  - Provides reference for drift detection.
  - Enables automated drift identification.
  - Ensures timely awareness and response.
  - Restores compliance quickly.
t_step-result:
  - Documented drift detection policy.
  - Approved configuration baseline.
  - Active drift detection pipeline.
  - Operational alerting system.
  - Corrected configurations.
t_step-pitfalls:
  - Monitoring too many low-impact settings.
  - Outdated baselines causing false positives.
  - Not enabling in all accounts/regions.
  - Alert fatigue from excessive notifications.
  - Automation causing unintended changes.
t_step-traceability:
  - Drift detection scope document ID.
  - Baseline document ID.
  - Tool configuration ID.
  - Alert configuration ID.
  - Remediation action log ID.
t_step-example:
  - Monitoring IAM admin role permissions.
  - Terraform template for VPC configuration.
  - AWS Config rule for S3 encryption.
  - Email alert for SCP modification.
  - Auto-reverting IAM policy to baseline.
t_context: Policy Drift Detection ensures that AWS governance, security, and compliance policies remain aligned with their intended configurations over time. It addresses the risk of unauthorized changes, misconfigurations, or gradual deviations that weaken security posture and compliance adherence.
t_summary: Policy Drift Detection is the process of continuously monitoring AWS environments to identify deviations from established governance and compliance baselines. It uses AWS Config, drift detection tools, and automated alerts to detect changes in Service Control Policies (SCPs), IAM roles, resource configurations, and other critical settings. This enables timely remediation and maintains alignment with organizational and regulatory requirements.
t_insight:
  - Drift can occur gradually and go unnoticed without continuous monitoring.
  - Automated detection reduces manual oversight burden.
  - Drift detection is essential for long-lived resources and policies.
  - Integration with remediation workflows accelerates correction.
  - Drift detection complements compliance automation and validation.
t_case_of_use:
  - Detecting when an IAM policy gains new permissions outside of approved change processes.
  - Identifying changes to SCPs that weaken organization-wide restrictions.
t_example: AWS Config detects that an S3 bucket encryption setting has been disabled.
t_element:
  - AWS Config – Monitors resource configurations for changes.
  - Drift Detection Tools – Identify deviations from IaC templates or baselines.
  - Service Control Policies – Organization-wide permission boundaries to monitor.
  - IAM Policy Analyzer – Detects changes in permissions.
  - CloudTrail – Logs policy changes for traceability.
  - EventBridge – Routes drift events to alerting or remediation workflows.
  - Automated Remediation – Corrects detected drift.
t_best_practice:
  - Validate baselines regularly to avoid outdated references.
  - Prioritize drift detection for high-impact policies.
  - Integrate drift detection with compliance dashboards.
  - Test remediation workflows before enabling automation.
t_choice: Decide which drift events require immediate remediation versus scheduled review.
t_judgment: Determine acceptable drift thresholds for different policy types.
t_pitfall:
  - Ignoring low-severity drift that may indicate larger issues.
  - Not updating baselines after approved changes.
  - Over-monitoring leading to alert fatigue.
category: AWS Security
---

### Context
context:: Policy Drift Detection ensures that AWS governance, security, and compliance policies remain aligned with their intended configurations over time. It addresses the risk of unauthorized changes, misconfigurations, or gradual deviations that weaken security posture and compliance adherence.

### Summary
summary:: Policy Drift Detection is the process of continuously monitoring AWS environments to identify deviations from established governance and compliance baselines. It uses AWS Config, drift detection tools, and automated alerts to detect changes in Service Control Policies (SCPs), IAM roles, resource configurations, and other critical settings. This enables timely remediation and maintains alignment with organizational and regulatory requirements.

### Takeaways
insight:: Drift can occur gradually and go unnoticed without continuous monitoring.  
insight:: Automated detection reduces manual oversight burden.  
insight:: Drift detection is essential for long-lived resources and policies.  
insight:: Integration with remediation workflows accelerates correction.  
insight:: Drift detection complements compliance automation and validation.

### Cases of Use
case_of_use:: Detecting when an IAM policy gains new permissions outside of approved change processes.  
case_of_use:: Identifying changes to SCPs that weaken organization-wide restrictions.  

example:: AWS Config detects that an S3 bucket encryption setting has been disabled.

### Elements
element:: AWS Config – Monitors resource configurations for changes.  
element:: Drift Detection Tools – Identify deviations from IaC templates or baselines.  
element:: Service Control Policies – Organization-wide permission boundaries to monitor.  
element:: IAM Policy Analyzer – Detects changes in permissions.  
element:: CloudTrail – Logs policy changes for traceability.  
element:: EventBridge – Routes drift events to alerting or remediation workflows.  
element:: Automated Remediation – Corrects detected drift.

### Steps Workflow
- step-name:: Define drift detection scope  
  - step-description:: Identify which policies and configurations require drift monitoring.  
  - step-importance:: Focuses detection on critical controls.  
  - step-result:: Documented drift detection policy.  
  - step-pitfalls:: Monitoring too many low-impact settings.  
  - step-traceability:: Drift detection scope document ID.  
  - step-example:: Monitoring IAM admin role permissions.

- step-name:: Establish baselines  
  - step-description:: Define intended configurations in IaC templates or compliance documents.  
  - step-importance:: Provides reference for drift detection.  
  - step-result:: Approved configuration baseline.  
  - step-pitfalls:: Outdated baselines causing false positives.  
  - step-traceability:: Baseline document ID.  
  - step-example:: Terraform template for VPC configuration.

- step-name:: Configure detection tools  
  - step-description:: Deploy AWS Config rules, drift detection APIs, or third-party scanners.  
  - step-importance:: Enables automated drift identification.  
  - step-result:: Active drift detection pipeline.  
  - step-pitfalls:: Not enabling in all accounts/regions.  
  - step-traceability:: Tool configuration ID.  
  - step-example:: AWS Config rule for S3 encryption.

- step-name:: Alert and log drift events  
  - step-description:: Use EventBridge and SNS to notify stakeholders of drift.  
  - step-importance:: Ensures timely awareness and response.  
  - step-result:: Operational alerting system.  
  - step-pitfalls:: Alert fatigue from excessive notifications.  
  - step-traceability:: Alert configuration ID.  
  - step-example:: Email alert for SCP modification.

- step-name:: Remediate detected drift  
  - step-description:: Trigger automated or manual remediation workflows.  
  - step-importance:: Restores compliance quickly.  
  - step-result:: Corrected configurations.  
  - step-pitfalls:: Automation causing unintended changes.  
  - step-traceability:: Remediation action log ID.  
  - step-example:: Auto-reverting IAM policy to baseline.

### Best Practices
best_practice:: Validate baselines regularly to avoid outdated references.  
best_practice:: Prioritize drift detection for high-impact policies.  
best_practice:: Integrate drift detection with compliance dashboards.  
best_practice:: Test remediation workflows before enabling automation.

### Decision-Making
choice:: Decide which drift events require immediate remediation versus scheduled review.  
judgment:: Determine acceptable drift thresholds for different policy types.

### Pitfalls
pitfall:: Ignoring low-severity drift that may indicate larger issues.  
pitfall:: Not updating baselines after approved changes.  
pitfall:: Over-monitoring leading to alert fatigue.

### Reference
[[AWS Config Documentation]] - [[Terraform Drift Detection Guide]]

### Glossary
[[Policy Drift]]: Deviation from intended governance standards over time.  
[[Drift Detection]]: Process of identifying changes from expected configurations.  
[[Baseline]]: Approved configuration or policy standard.

### Sparks
[[Automated Governance Deployment]]  
[[Continuous Policy Validation]]  
[[Compliance Alert Policy]]  
[[Real-Time Compliance Alerts]]



title:: Policy Drift Detection
moc:: AWS Cloud Security Principle
title:: Policy Drift Detection
moc:: AWS Cloud Security Principle
title:: Policy Drift Detection
moc:: AWS Cloud Security Principle
title:: Policy Drift Detection
moc:: AWS Cloud Security Principle
title:: Policy Drift Detection
moc:: AWS Cloud Security Principle

moc:: AWS Cloud Security Principle
title:: Policy Drift Detection
moc:: AWS Cloud Security Principle
title:: Policy Drift Detection
moc:: AWS Cloud Security Principle
title:: Policy Drift Detection
