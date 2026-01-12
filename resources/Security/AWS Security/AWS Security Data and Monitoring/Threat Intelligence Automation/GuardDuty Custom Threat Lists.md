---
title: GuardDuty Custom Threat Lists
type: tool
importance: high
complexity: medium
priority: NaN
urgency: high
category: AWS Security Data and Monitoring
status:
  - open
  - mark
  - memory
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#guardduty"
  - "#threatintel"
  - "#security"
audience:
  - Cloud Security Architect
  - SOC Analyst
  - Threat Intelligence Engineer
moc: Threat Intelligence Automation
moc_reason: extends
moc_strength: core
previous: "[[Threat Intelligence Automation]]"
next: "[[WAF IP Set Management]]"
next_reason: applies_to
created_date: 2025-09-06
created_time: 20:20
t_element:
  - "**Threat List File** – CSV or TXT file containing IPs or domains."
  - "**S3 Bucket Storage** – Secure location for hosting the threat list."
  - "**GuardDuty Detector** – The active GuardDuty instance referencing the list."
  - "**Update Mechanism** – Manual upload or automated pipeline from threat feeds."
  - "**Validation** – Ensuring file format and data integrity."
  - "**Findings Generation** – GuardDuty alerts triggered by matches."
t_case_of_use:
  - "**Internal IOC Integration** – Add IPs from internal incident investigations."
  - "**Third-Party Feed Application** – Integrate commercial threat feeds for targeted detection."
  - "**Partner Network Monitoring** – Detect traffic to/from known risky partner infrastructure."
t_choice:
  - Select IOC sources (internal, OSINT, commercial) based on reliability and coverage.
  - Determine update frequency to balance freshness and operational load.
t_judgment: Decide whether to automate ingestion or manage manually based on SOC maturity.
t_insight:
  - Custom lists tailor GuardDuty to the organization’s unique threat landscape.
  - Automation ensures timely updates and reduces analyst workload.
  - Validation prevents ingestion of malformed or irrelevant data.
t_best_practice:
  - Use automation (Lambda, EventBridge) to refresh lists from trusted feeds.
  - Apply strict access controls to the S3 bucket hosting the list.
  - Regularly review and prune outdated IOCs.
t_pitfall:
  - Using low-quality feeds increases false positives.
  - Failing to update lists reduces detection effectiveness.
  - Misconfigured S3 permissions can expose sensitive IOC data.
t_results:
  - Enhanced detection of targeted threats.
  - Reduced dwell time for known malicious activity.
  - Improved SOC efficiency through focused alerts.
t_challenge:
  - Balancing feed volume with GuardDuty’s processing limits.
  - Ensuring IOC relevance to avoid alert fatigue.
  - Coordinating updates across multi-account environments.
t_step-name:
  - Prepare IOC List
  - Upload to S3
  - Configure GuardDuty
  - Automate Updates
  - Monitor Findings
t_step-description:
  - Compile IPs/domains in CSV/TXT format per AWS requirements.
  - Store the file in a secure, GuardDuty-accessible S3 bucket.
  - In the GuardDuty console, link the S3 object as a custom threat list.
  - Use Lambda/EventBridge to refresh the S3 file from feeds.
  - Review GuardDuty alerts triggered by the custom list.
t_step-importance:
  - Ensures GuardDuty can parse and use the list.
  - Provides GuardDuty with a retrievable source.
  - Activates IOC-based detection.
  - Maintains list freshness.
  - Validates list effectiveness.
t_step-result:
  - Valid IOC file ready for upload.
  - IOC file hosted securely.
  - GuardDuty begins monitoring against the list.
  - Up-to-date threat list without manual intervention.
  - Actionable alerts for SOC.
t_step-pitfalls:
  - Incorrect formatting causing ingestion errors.
  - Public bucket exposure.
  - Linking incorrect bucket path.
  - Automation failures going unnoticed.
  - Ignoring false positive trends.
t_step-traceability:
  - Linked to threat intel repository.
  - Linked to S3 configuration records.
  - Linked to GuardDuty detector settings.
  - Linked to automation runbooks.
  - Linked to SOC incident tracking.
t_step-example:
  - "`malicious-ip,192.0.2.1`"
  - "`s3://org-threatlists/guardduty/custom_iocs.csv`"
  - Add threat list in GuardDuty > Settings > Lists.
  - Lambda pulls daily feed and overwrites S3 object.
  - Alert for EC2 instance contacting listed IP.
t_context: AWS GuardDuty Custom Threat Lists enable organizations to integrate their own Indicators of Compromise (IOCs) into GuardDuty’s continuous monitoring. This allows detection of threats specific to the organization’s environment by leveraging internal intelligence or trusted third-party feeds, enhancing detection relevance and reducing blind spots.
t_summary: A GuardDuty Custom Threat List is a user-defined set of IP addresses or domains stored in an S3 bucket and referenced by GuardDuty. When GuardDuty detects activity involving these IOCs, it generates findings. This extends GuardDuty’s native detection capabilities with organization-specific intelligence.
t_example: Uploading a CSV of malicious IPs from a recent phishing campaign to GuardDuty to detect compromised EC2 instances communicating with them.
---

### Context

context:: AWS [[GuardDuty Custom Threat Lists]] enable organizations to integrate their own Indicators of Compromise (IOCs) into GuardDuty’s continuous monitoring. This allows detection of threats specific to the organization’s environment by leveraging internal intelligence or trusted third-party feeds, enhancing detection relevance and reducing blind spots.

### Summary

summary:: A [[GuardDuty Custom Threat List]] is a user-defined set of IP addresses or domains stored in an S3 bucket and referenced by GuardDuty. When GuardDuty detects activity involving these IOCs, it generates findings. This extends GuardDuty’s native detection capabilities with organization-specific intelligence.

### Elements

- element:: **Threat List File** – CSV or TXT file containing IPs or domains.
- element:: **S3 Bucket Storage** – Secure location for hosting the threat list.
- element:: **GuardDuty Detector** – The active GuardDuty instance referencing the list.
- element:: **Update Mechanism** – Manual upload or automated pipeline from threat feeds.
- element:: **Validation** – Ensuring file format and data integrity.
- element:: **Findings Generation** – GuardDuty alerts triggered by matches.

### Cases of Use

- case_of_use:: **Internal IOC Integration** – Add IPs from internal incident investigations.
- case_of_use:: **Third-Party Feed Application** – Integrate commercial threat feeds for targeted detection.
- case_of_use:: **Partner Network Monitoring** – Detect traffic to/from known risky partner infrastructure.

example:: Uploading a CSV of malicious IPs from a recent phishing campaign to GuardDuty to detect compromised EC2 instances communicating with them.

### Decision-Making

- choice:: Select IOC sources (internal, OSINT, commercial) based on reliability and coverage.
- choice:: Determine update frequency to balance freshness and operational load.
- judgment:: Decide whether to automate ingestion or manage manually based on SOC maturity.

### Takeaways

- insight:: Custom lists tailor GuardDuty to the organization’s unique threat landscape.
- insight:: Automation ensures timely updates and reduces analyst workload.
- insight:: Validation prevents ingestion of malformed or irrelevant data.

### Best Practices

- best_practice:: Use automation (Lambda, EventBridge) to refresh lists from trusted feeds.
- best_practice:: Apply strict access controls to the S3 bucket hosting the list.
- best_practice:: Regularly review and prune outdated IOCs.

### Pitfalls

- pitfall:: Using low-quality feeds increases false positives.
- pitfall:: Failing to update lists reduces detection effectiveness.
- pitfall:: Misconfigured S3 permissions can expose sensitive IOC data.

### Expected Results

- results:: Enhanced detection of targeted threats.
- results:: Reduced dwell time for known malicious activity.
- results:: Improved SOC efficiency through focused alerts.

### Challenges

- challenge:: Balancing feed volume with GuardDuty’s processing limits.
- challenge:: Ensuring IOC relevance to avoid alert fatigue.
- challenge:: Coordinating updates across multi-account environments.

### Steps Workflow

- step-name:: Prepare IOC List
  - step-description:: Compile IPs/domains in CSV/TXT format per AWS requirements.
  - step-importance:: Ensures GuardDuty can parse and use the list.
  - step-result:: Valid IOC file ready for upload.
  - step-pitfalls:: Incorrect formatting causing ingestion errors.
  - step-traceability:: Linked to threat intel repository.
  - step-example:: `malicious-ip,192.0.2.1`

- step-name:: Upload to S3
  - step-description:: Store the file in a secure, GuardDuty-accessible S3 bucket.
  - step-importance:: Provides GuardDuty with a retrievable source.
  - step-result:: IOC file hosted securely.
  - step-pitfalls:: Public bucket exposure.
  - step-traceability:: Linked to S3 configuration records.
  - step-example:: `s3://org-threatlists/guardduty/custom_iocs.csv`

- step-name:: Configure GuardDuty
  - step-description:: In the GuardDuty console, link the S3 object as a custom threat list.
  - step-importance:: Activates IOC-based detection.
  - step-result:: GuardDuty begins monitoring against the list.
  - step-pitfalls:: Linking incorrect bucket path.
  - step-traceability:: Linked to GuardDuty detector settings.
  - step-example:: Add threat list in GuardDuty > Settings > Lists.

- step-name:: Automate Updates
  - step-description:: Use Lambda/EventBridge to refresh the S3 file from feeds.
  - step-importance:: Maintains list freshness.
  - step-result:: Up-to-date threat list without manual intervention.
  - step-pitfalls:: Automation failures going unnoticed.
  - step-traceability:: Linked to automation runbooks.
  - step-example:: Lambda pulls daily feed and overwrites S3 object.

- step-name:: Monitor Findings
  - step-description:: Review GuardDuty alerts triggered by the custom list.
  - step-importance:: Validates list effectiveness.
  - step-result:: Actionable alerts for SOC.
  - step-pitfalls:: Ignoring false positive trends.
  - step-traceability:: Linked to SOC incident tracking.
  - step-example:: Alert for EC2 instance contacting listed IP.

### Reference

[[AWS]] - [[GuardDuty Custom Threat Lists Documentation]]

### Glossary

[[IOC]]: Indicator of Compromise, data point linked to malicious activity.  
[[S3 Bucket]]: AWS object storage service used to host files.  
[[GuardDuty Detector]]: The active GuardDuty instance analyzing AWS activity.

### Concepts

[[Threat Intelligence Feeds]]  
[[Threat Intelligence Automation]]  
[[WAF IP Set Management]]  
[[Automated Threat Response]]



title:: GuardDuty Custom Threat Lists
category:: AWS Security Data and Monitoring
moc:: Threat Intelligence Automation
title:: GuardDuty Custom Threat Lists
category:: AWS Security Data and Monitoring
moc:: Threat Intelligence Automation
title:: GuardDuty Custom Threat Lists
category:: AWS Security Data and Monitoring
moc:: Threat Intelligence Automation
title:: GuardDuty Custom Threat Lists
category:: AWS Security Data and Monitoring
moc:: Threat Intelligence Automation
title:: GuardDuty Custom Threat Lists
category:: AWS Security Data and Monitoring
moc:: Threat Intelligence Automation

category:: AWS Security Data and Monitoring
moc:: Threat Intelligence Automation
title:: GuardDuty Custom Threat Lists
category:: AWS Security Data and Monitoring
moc:: Threat Intelligence Automation
title:: GuardDuty Custom Threat Lists
category:: AWS Security Data and Monitoring
moc:: Threat Intelligence Automation
title:: GuardDuty Custom Threat Lists
category:: AWS Security Data and Monitoring
moc:: Threat Intelligence Automation
title:: GuardDuty Custom Threat Lists
