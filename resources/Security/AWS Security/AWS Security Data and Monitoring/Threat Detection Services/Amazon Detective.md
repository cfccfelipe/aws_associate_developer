---
title: Amazon Detective
type: concept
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
  - "#detective"
  - "#securityinvestigation"
  - "#aws"
  - "#security"
audience:
  - Cloud Security Architect
  - Security Operations Lead
  - Compliance Officer
moc: Threat Detection Services
moc_reason: extends
moc_strength: core
previous: "[[Amazon Macie]]"
next: "[[GuardDuty Integration]]"
next_reason: extends
created_date: 2025-09-07
created_time: 10:32
t_element:
  - "**Behavior Graph** – A visual representation of entities and their interactions over time."
  - "**Data Sources** – CloudTrail logs, VPC Flow Logs, GuardDuty findings."
  - "**Finding Groups** – Related findings grouped to represent a single security event."
  - "**Entity Profiles** – Detailed timelines and activity summaries for AWS resources, accounts, and IPs."
  - "**Visual Investigation Tools** – Interactive charts and relationship maps."
  - "**Integration Points** – Security Hub, GuardDuty, partner security products."
  - "**Historical Data Retention** – Up to 12 months of event history."
t_case_of_use:
  - "**Incident Investigation** – Trace the sequence of events leading to a security incident."
  - "**Threat Verification** – Validate or disprove suspicious findings from GuardDuty or other tools."
  - "**Root Cause Analysis** – Identify the origin and propagation path of a compromise."
t_choice:
  - Determine which accounts and regions to enable Detective for.
  - Decide how to integrate Detective into the incident response workflow.
t_judgment: Balance the cost of data ingestion with the value of extended historical analysis.
t_insight:
  - Detective accelerates investigations by providing context-rich visualizations.
  - Grouping related findings reduces noise and focuses analysis.
  - Integration with Security Hub streamlines triage and investigation.
t_best_practice:
  - Enable Detective in all accounts that produce GuardDuty findings.
  - Train SOC analysts on using the behavior graph effectively.
  - Regularly review finding groups for patterns and recurring threats.
t_pitfall:
  - Not enabling Detective in all relevant accounts, missing critical context.
  - Overlooking integration with Security Hub, leading to fragmented investigations.
  - Ignoring medium-severity findings that could indicate early-stage attacks.
t_results:
  - Faster, more accurate root cause identification.
  - Reduced investigation time and effort.
  - Improved incident response effectiveness.
t_challenge:
  - Managing large, complex behavior graphs in multi-account environments.
  - Ensuring analysts interpret visualizations correctly.
  - Keeping investigation workflows aligned with evolving threats.
t_step-name:
  - Enable Amazon Detective
  - Integrate with Security Hub and GuardDuty
  - Investigate Findings
t_step-description:
  - Activate in the management or delegated admin account.
  - Connect to ingest findings and related telemetry.
  - Use behavior graph and finding groups to explore incidents.
t_step-importance:
  - Starts continuous data ingestion for investigation.
  - Provides context for security events.
  - Accelerates root cause analysis.
t_step-result:
  - Service operational and building behavior graphs.
  - Unified investigation dataset.
  - Clear understanding of incident scope and origin.
t_step-pitfalls:
  - Not enabling in all accounts producing relevant findings.
  - Missing integration reduces context.
  - Misinterpreting relationships without full context.
t_step-traceability:
  - Linked to AWS Organizations setup.
  - Linked to Security Hub config.
  - Linked to incident response plan.
t_step-example:
  - Enable via AWS Console or CLI.
  - Enable GuardDuty integration in Detective settings.
  - Trace IAM role misuse across multiple EC2 instances.
t_context: Amazon Detective is a managed security investigation service that helps analyze, investigate, and quickly identify the root cause of security findings or suspicious activities in AWS environments. It automatically collects and processes log data from AWS resources, then uses machine learning, statistical analysis, and graph theory to build interactive visualizations for faster, more efficient investigations.
t_summary: Amazon Detective ingests data from sources such as AWS CloudTrail, Amazon VPC Flow Logs, and Amazon GuardDuty findings. It organizes this data into a behavior graph that maps relationships and interactions between AWS resources, accounts, and IP addresses over time. Investigators can explore this graph to understand the scope, impact, and sequence of events in a security incident. Detective integrates with AWS Security Hub to provide context for findings and supports up to one year of historical data for deep-dive analysis.
t_example: A SOC analyst uses Detective to investigate a GuardDuty finding about unusual API calls, revealing that the activity originated from a compromised IAM role used by multiple EC2 instances.
---

### Context

context:: [[Amazon Detective]] is a managed security investigation service that helps analyze, investigate, and quickly identify the root cause of security findings or suspicious activities in AWS environments. It automatically collects and processes log data from AWS resources, then uses machine learning, statistical analysis, and graph theory to build interactive visualizations for faster, more efficient investigations.

### Summary

summary:: Amazon Detective ingests data from sources such as AWS CloudTrail, Amazon VPC Flow Logs, and [[Amazon GuardDuty]] findings. It organizes this data into a behavior graph that maps relationships and interactions between AWS resources, accounts, and IP addresses over time. Investigators can explore this graph to understand the scope, impact, and sequence of events in a security incident. Detective integrates with [[AWS Security Hub]] to provide context for findings and supports up to one year of historical data for deep-dive analysis.

### Elements

- element:: **Behavior Graph** – A visual representation of entities and their interactions over time.
- element:: **Data Sources** – CloudTrail logs, VPC Flow Logs, GuardDuty findings.
- element:: **Finding Groups** – Related findings grouped to represent a single security event.
- element:: **Entity Profiles** – Detailed timelines and activity summaries for AWS resources, accounts, and IPs.
- element:: **Visual Investigation Tools** – Interactive charts and relationship maps.
- element:: **Integration Points** – Security Hub, GuardDuty, partner security products.
- element:: **Historical Data Retention** – Up to 12 months of event history.

### Cases of Use

- case_of_use:: **Incident Investigation** – Trace the sequence of events leading to a security incident.
- case_of_use:: **Threat Verification** – Validate or disprove suspicious findings from GuardDuty or other tools.
- case_of_use:: **Root Cause Analysis** – Identify the origin and propagation path of a compromise.

example:: A SOC analyst uses Detective to investigate a GuardDuty finding about unusual API calls, revealing that the activity originated from a compromised IAM role used by multiple EC2 instances.

### Decision-Making

- choice:: Determine which accounts and regions to enable Detective for.
- choice:: Decide how to integrate Detective into the incident response workflow.
- judgment:: Balance the cost of data ingestion with the value of extended historical analysis.

### Takeaways

- insight:: Detective accelerates investigations by providing context-rich visualizations.
- insight:: Grouping related findings reduces noise and focuses analysis.
- insight:: Integration with Security Hub streamlines triage and investigation.

### Best Practices

- best_practice:: Enable Detective in all accounts that produce GuardDuty findings.
- best_practice:: Train SOC analysts on using the behavior graph effectively.
- best_practice:: Regularly review finding groups for patterns and recurring threats.

### Pitfalls

- pitfall:: Not enabling Detective in all relevant accounts, missing critical context.
- pitfall:: Overlooking integration with Security Hub, leading to fragmented investigations.
- pitfall:: Ignoring medium-severity findings that could indicate early-stage attacks.

### Expected Results

- results:: Faster, more accurate root cause identification.
- results:: Reduced investigation time and effort.
- results:: Improved incident response effectiveness.

### Challenges

- challenge:: Managing large, complex behavior graphs in multi-account environments.
- challenge:: Ensuring analysts interpret visualizations correctly.
- challenge:: Keeping investigation workflows aligned with evolving threats.

### Steps Workflow

- step-name:: Enable Amazon Detective
  - step-description:: Activate in the management or delegated admin account.
  - step-importance:: Starts continuous data ingestion for investigation.
  - step-result:: Service operational and building behavior graphs.
  - step-pitfalls:: Not enabling in all accounts producing relevant findings.
  - step-traceability:: Linked to AWS Organizations setup.
  - step-example:: Enable via AWS Console or CLI.

- step-name:: Integrate with Security Hub and GuardDuty
  - step-description:: Connect to ingest findings and related telemetry.
  - step-importance:: Provides context for security events.
  - step-result:: Unified investigation dataset.
  - step-pitfalls:: Missing integration reduces context.
  - step-traceability:: Linked to Security Hub config.
  - step-example:: Enable GuardDuty integration in Detective settings.

- step-name:: Investigate Findings
  - step-description:: Use behavior graph and finding groups to explore incidents.
  - step-importance:: Accelerates root cause analysis.
  - step-result:: Clear understanding of incident scope and origin.
  - step-pitfalls:: Misinterpreting relationships without full context.
  - step-traceability:: Linked to incident response plan.
  - step-example:: Trace IAM role misuse across multiple EC2 instances.

### Reference

[Amazon Detective Documentation](https://docs.aws.amazon.com/detective/latest/userguide/what-is-detective.html)  
[Amazon Detective Overview](https://aws.amazon.com/detective/)

### Glossary

[[Behavior Graph]]: A data model mapping relationships and interactions between AWS entities over time.  
[[Finding Group]]: A collection of related findings representing a single security event.  
[[Entity Profile]]: Detailed view of an AWS resource's activity and relationships.

### Concepts

[[Threat Detection Services]]  
[[AWS Security Hub]]  
[[Amazon GuardDuty]]  
[[Amazon Inspector]]  
[[Amazon Macie]]
___



title:: Amazon Detective
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: Amazon Detective
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: Amazon Detective
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: Amazon Detective
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: Amazon Detective
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services

category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: Amazon Detective
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: Amazon Detective
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: Amazon Detective
