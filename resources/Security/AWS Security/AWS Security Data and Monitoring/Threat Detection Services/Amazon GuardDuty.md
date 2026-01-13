---
title: Amazon GuardDuty
type: concept
importance: high
complexity: medium
priority: NaN
urgency: high
category: AWS Security Data and Monitoring
status:
  - open
  - done
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#guardduty"
  - "#threatdetection"
  - "#aws"
  - "#security"
audience:
  - Cloud Security Architect
  - Security Operations Lead
  - Compliance Officer
moc: Threat Detection Services
moc_reason: extends
moc_strength: core
previous: "[[Threat Detection Services]]"
next: "[[AWS CloudTrail]]"
next_reason: extends
created_date: 2025-09-07
created_time: 10:25
t_element:
  - "**Foundational Data Sources** – CloudTrail management events, VPC Flow Logs, DNS logs."
  - "**Extended Data Sources** – S3 data events, EKS audit logs, ECS/Fargate runtime events."
  - "**Threat Intelligence Feeds** – AWS-managed and third-party curated lists of malicious IPs, domains, and file hashes."
  - "**Machine Learning Models** – Behavioral baselines and anomaly detection."
  - "**Finding Types** – Categorized by resource type, threat family, and severity."
  - "**Multi-Account Management** – Organization-wide enablement via delegated administrator."
  - "**Integration Points** – Security Hub, EventBridge, Lambda, SIEM/SOAR platforms."
t_case_of_use:
  - "**Credential Compromise Detection** – Identify unauthorized use of IAM credentials."
  - "**Data Exfiltration Monitoring** – Detect unusual S3 access patterns."
  - "**Container Security** – Monitor EKS/ECS workloads for suspicious activity."
  - "**Cryptomining Prevention** – Detect CPU/network patterns consistent with mining."
t_choice:
  - Decide which extended data sources to enable based on workload types.
  - Determine thresholds for automated remediation vs. manual review.
t_judgment: Balance detection coverage with cost and operational impact.
t_insight:
  - GuardDuty provides agentless, continuous threat detection.
  - Extended data sources expand coverage to storage and container workloads.
  - Integration with Security Hub centralizes triage and reporting.
t_best_practice:
  - Enable GuardDuty in all AWS regions and accounts.
  - Activate relevant extended data sources (S3, EKS) for critical workloads.
  - Integrate with automated response workflows for high-severity findings.
  - Regularly review suppression rules to minimize false positives.
t_pitfall:
  - Not enabling in all regions, leaving blind spots.
  - Ignoring medium-severity findings that may indicate early-stage attacks.
  - Overlooking integration with Security Hub, losing centralized visibility.
t_results:
  - Faster detection of malicious activity.
  - Reduced dwell time for attackers.
  - Improved incident response efficiency.
t_challenge:
  - Managing alert volume and prioritization.
  - Keeping threat intelligence feeds current.
  - Avoiding automation errors in remediation workflows.
t_step-name:
  - Enable GuardDuty
  - Configure Data Sources
  - Integrate with Security Hub
  - Automate Response
t_step-description:
  - Activate in the management or delegated admin account.
  - Enable foundational and extended sources as needed.
  - Send findings for centralized triage.
  - Use EventBridge and Lambda for high-confidence remediation.
t_step-importance:
  - Starts continuous monitoring.
  - Expands detection coverage.
  - Simplifies incident management.
  - Reduces time to contain incidents.
t_step-result:
  - Service operational and ingesting data.
  - Comprehensive monitoring.
  - Unified threat view.
  - Automated containment actions.
t_step-pitfalls:
  - Not enabling in all regions.
  - Missing critical sources like S3 or EKS.
  - Not enabling integration in all regions.
  - Poorly tested automation causing disruption.
t_step-traceability:
  - Linked to AWS Organizations setup.
  - Linked to workload inventory.
  - Linked to Security Hub config.
  - Linked to incident response plan.
t_step-example:
  - Enable via AWS Console or CLI.
  - Enable S3 protection for sensitive data buckets.
  - Connect GuardDuty findings to Security Hub.
  - Disable IAM user on critical finding.
t_context: Amazon GuardDuty is a managed threat detection service that continuously monitors AWS accounts, workloads, and data for malicious or unauthorized activity. It uses threat intelligence feeds, anomaly detection, and machine learning to identify potential security issues without requiring additional infrastructure or agents.
t_summary: GuardDuty analyzes AWS data sources such as AWS CloudTrail management and data events, Amazon VPC Flow Logs, and DNS logs. It can extend detection to Amazon S3 data events, Amazon EKS audit logs, Amazon ECS tasks, and AWS Fargate workloads. GuardDuty detects threats like credential compromise, data exfiltration, ransomware indicators, cryptomining, malware, and anomalous API activity. Findings are categorized by severity and can be integrated with AWS Security Hub for centralized visibility and with Amazon EventBridge for automated response.
t_example: A SOC team enables GuardDuty across all accounts, detects API calls from a known malicious IP, and triggers an EventBridge rule to disable the compromised IAM user.
---

### Context

context:: [[Amazon GuardDuty]] is a managed threat detection service that continuously monitors AWS accounts, workloads, and data for malicious or unauthorized activity. It uses threat intelligence feeds, anomaly detection, and machine learning to identify potential security issues without requiring additional infrastructure or agents.

### Summary

summary:: GuardDuty analyzes AWS data sources such as AWS CloudTrail management and data events, Amazon VPC Flow Logs, and DNS logs. It can extend detection to Amazon S3 data events, Amazon EKS audit logs, Amazon ECS tasks, and AWS Fargate workloads. GuardDuty detects threats like credential compromise, data exfiltration, ransomware indicators, cryptomining, malware, and anomalous API activity. Findings are categorized by severity and can be integrated with [[AWS Security Hub]] for centralized visibility and with [[Amazon EventBridge]] for automated response.

### Elements

- element:: **Foundational Data Sources** – CloudTrail management events, VPC Flow Logs, DNS logs.
- element:: **Extended Data Sources** – S3 data events, EKS audit logs, ECS/Fargate runtime events.
- element:: **Threat Intelligence Feeds** – AWS-managed and third-party curated lists of malicious IPs, domains, and file hashes.
- element:: **Machine Learning Models** – Behavioral baselines and anomaly detection.
- element:: **Finding Types** – Categorized by resource type, threat family, and severity.
- element:: **Multi-Account Management** – Organization-wide enablement via delegated administrator.
- element:: **Integration Points** – Security Hub, EventBridge, Lambda, SIEM/SOAR platforms.

### Cases of Use

- case_of_use:: **Credential Compromise Detection** – Identify unauthorized use of IAM credentials.
- case_of_use:: **Data Exfiltration Monitoring** – Detect unusual S3 access patterns.
- case_of_use:: **Container Security** – Monitor EKS/ECS workloads for suspicious activity.
- case_of_use:: **Cryptomining Prevention** – Detect CPU/network patterns consistent with mining.

example:: A SOC team enables GuardDuty across all accounts, detects API calls from a known malicious IP, and triggers an EventBridge rule to disable the compromised IAM user.

### Decision-Making

- choice:: Decide which extended data sources to enable based on workload types.
- choice:: Determine thresholds for automated remediation vs. manual review.
- judgment:: Balance detection coverage with cost and operational impact.

### Takeaways

- insight:: GuardDuty provides agentless, continuous threat detection.
- insight:: Extended data sources expand coverage to storage and container workloads.
- insight:: Integration with Security Hub centralizes triage and reporting.

### Best Practices

- best_practice:: Enable GuardDuty in all AWS regions and accounts.
- best_practice:: Activate relevant extended data sources (S3, EKS) for critical workloads.
- best_practice:: Integrate with automated response workflows for high-severity findings.
- best_practice:: Regularly review suppression rules to minimize false positives.

### Pitfalls

- pitfall:: Not enabling in all regions, leaving blind spots.
- pitfall:: Ignoring medium-severity findings that may indicate early-stage attacks.
- pitfall:: Overlooking integration with Security Hub, losing centralized visibility.

### Expected Results

- results:: Faster detection of malicious activity.
- results:: Reduced dwell time for attackers.
- results:: Improved incident response efficiency.

### Challenges

- challenge:: Managing alert volume and prioritization.
- challenge:: Keeping threat intelligence feeds current.
- challenge:: Avoiding automation errors in remediation workflows.

### Steps Workflow

- step-name:: Enable GuardDuty
  - step-description:: Activate in the management or delegated admin account.
  - step-importance:: Starts continuous monitoring.
  - step-result:: Service operational and ingesting data.
  - step-pitfalls:: Not enabling in all regions.
  - step-traceability:: Linked to AWS Organizations setup.
  - step-example:: Enable via AWS Console or CLI.

- step-name:: Configure Data Sources
  - step-description:: Enable foundational and extended sources as needed.
  - step-importance:: Expands detection coverage.
  - step-result:: Comprehensive monitoring.
  - step-pitfalls:: Missing critical sources like S3 or EKS.
  - step-traceability:: Linked to workload inventory.
  - step-example:: Enable S3 protection for sensitive data buckets.

- step-name:: Integrate with Security Hub
  - step-description:: Send findings for centralized triage.
  - step-importance:: Simplifies incident management.
  - step-result:: Unified threat view.
  - step-pitfalls:: Not enabling integration in all regions.
  - step-traceability:: Linked to Security Hub config.
  - step-example:: Connect GuardDuty findings to Security Hub.

- step-name:: Automate Response
  - step-description:: Use EventBridge and Lambda for high-confidence remediation.
  - step-importance:: Reduces time to contain incidents.
  - step-result:: Automated containment actions.
  - step-pitfalls:: Poorly tested automation causing disruption.
  - step-traceability:: Linked to incident response plan.
  - step-example:: Disable IAM user on critical finding.

### Reference

[Amazon GuardDuty Documentation](https://docs.aws.amazon.com/guardduty/latest/ug/what-is-guardduty.html)  
[Amazon GuardDuty Overview](https://aws.amazon.com/es/guardduty/)

### Glossary

[[ASFF]]: AWS Security Finding Format.  
[[Delegated Administrator]]: Account authorized to manage GuardDuty organization-wide.  
[[Threat Intelligence]]: Curated data on malicious actors, infrastructure, and tactics.

### Concepts

[[Threat Detection Services]]  
[[AWS Security Hub]]  
[[Amazon Inspector]]  
[[Amazon Macie]]  
[[Amazon Detective]]
___



title:: Amazon GuardDuty
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: Amazon GuardDuty
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: Amazon GuardDuty
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: Amazon GuardDuty
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: Amazon GuardDuty
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services

category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: Amazon GuardDuty
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: Amazon GuardDuty
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: Amazon GuardDuty
