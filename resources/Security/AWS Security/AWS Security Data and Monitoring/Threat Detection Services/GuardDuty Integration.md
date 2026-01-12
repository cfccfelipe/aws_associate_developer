---
title: GuardDuty Integration
type: tool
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
  - "#aws"
  - "#guardduty"
  - "#integration"
  - "#security"
audience:
  - Cloud Security Architect
  - Security Operations Engineer
  - Incident Responder
moc: Threat Detection Services
moc_reason: part_of
moc_strength: core
previous: "[[Amazon Detective]]"
next: "[[Security Hub Integration]]"
next_reason: extends
created_date: 2025-09-06
created_time: 20:01
t_element:
  - "**GuardDuty Findings** – Threat detections from DNS logs, VPC Flow Logs, S3 data events, EKS audit logs."
  - "**Severity Levels** – High, medium, low classification for prioritization."
  - "**Security Hub Integration** – Centralizes findings in a standardized format (ASFF)."
  - "**EventBridge Rules** – Automates workflows based on finding attributes."
  - "**Partner Integrations** – SIEM, SOAR, chatbots, and incident management tools."
  - "**Malware Protection** – Detects and reports malicious files in workloads."
t_case_of_use:
  - "**Centralized Threat Visibility** – Aggregate GuardDuty findings in Security Hub for unified monitoring."
  - "**Automated Remediation** – Trigger Lambda to isolate compromised EC2 instances."
  - "**Incident Escalation** – Send high-severity findings to SOC ticketing system."
t_choice:
  - Determine which findings trigger automation vs. manual review.
  - Select integration targets (Security Hub, SIEM, SOAR).
t_judgment: Define severity thresholds for escalation.
t_insight:
  - Integration shortens detection-to-response time.
  - Standardized findings simplify multi-source correlation.
  - Automation reduces manual workload for SOC teams.
t_best_practice:
  - Enable GuardDuty in all AWS regions for full coverage.
  - Use EventBridge filters to target only relevant findings.
  - Encrypt findings stored in S3 with SSE-KMS.
t_pitfall:
  - Not enabling GuardDuty in all regions leaves blind spots.
  - Over-automation without review can cause service disruption.
  - Ignoring low-severity findings that may indicate larger attacks.
t_results:
  - Faster containment of security incidents.
  - Improved visibility into AWS threat landscape.
  - Reduced operational overhead for incident response.
t_challenge:
  - Managing integration complexity across multiple accounts.
  - Ensuring partner tools support ASFF format.
  - Balancing automation with human oversight.
t_step-name:
  - Enable GuardDuty
  - Integrate with Security Hub
  - Configure EventBridge Rules
  - Connect Partner Tools
  - Monitor and Optimize
t_step-description:
  - Activate GuardDuty in all accounts and regions.
  - Connect GuardDuty findings to Security Hub for centralized view.
  - Create rules to trigger remediation workflows based on finding attributes.
  - Integrate with SIEM, SOAR, and chat platforms for extended response.
  - Review integration performance and adjust workflows.
t_step-importance:
  - Ensures comprehensive threat detection.
  - Simplifies monitoring and correlation.
  - Automates incident response.
  - Enhances SOC capabilities.
  - Maintains effectiveness over time.
t_step-result:
  - GuardDuty actively monitoring AWS environment.
  - Findings visible in Security Hub dashboard.
  - Reduced MTTR for threats.
  - Findings routed to external tools for action.
  - Updated, efficient integration setup.
t_step-pitfalls:
  - Missing activation in some regions.
  - Not enabling integration in all accounts.
  - Overly broad rules causing unnecessary actions.
  - Incompatible partner integration.
  - Ignoring feedback from incident post-mortems.
t_step-traceability:
  - Linked to security architecture documentation.
  - Linked to integration records.
  - Linked to automation runbooks.
  - Linked to integration documentation.
  - Linked to continuous improvement logs.
t_step-example:
  - Enable via AWS Organizations for all member accounts.
  - Enable in Security Hub console under integrations.
  - Trigger Lambda to quarantine EC2 instance on critical finding.
  - Send findings to Splunk for correlation with on-prem logs.
  - Adjust EventBridge rule to exclude known benign findings.
t_context: GuardDuty Integration connects Amazon GuardDuty’s continuous threat detection with AWS Security Hub, EventBridge, and other security tools to centralize alerts, automate responses, and improve incident handling across AWS environments.
t_summary: GuardDuty Integration enables findings from GuardDuty—such as reconnaissance, instance compromise, account compromise, and malware detection—to be ingested into Security Hub or routed via EventBridge to trigger automated remediation workflows, ticketing systems, or partner SIEM/SOAR platforms.
t_example: GuardDuty detects unauthorized API calls; EventBridge triggers a Lambda to disable the affected IAM user and notify the security team via Slack.
---

### Context

context:: GuardDuty Integration connects Amazon GuardDuty’s continuous threat detection with AWS Security Hub, EventBridge, and other security tools to centralize alerts, automate responses, and improve incident handling across AWS environments.

### Summary

summary:: GuardDuty Integration enables findings from GuardDuty—such as reconnaissance, instance compromise, account compromise, and malware detection—to be ingested into Security Hub or routed via EventBridge to trigger automated remediation workflows, ticketing systems, or partner SIEM/SOAR platforms.

### Elements

- element:: **GuardDuty Findings** – Threat detections from DNS logs, VPC Flow Logs, S3 data events, EKS audit logs.
- element:: **Severity Levels** – High, medium, low classification for prioritization.
- element:: **Security Hub Integration** – Centralizes findings in a standardized format (ASFF).
- element:: **EventBridge Rules** – Automates workflows based on finding attributes.
- element:: **Partner Integrations** – SIEM, SOAR, chatbots, and incident management tools.
- element:: **Malware Protection** – Detects and reports malicious files in workloads.

### Cases of Use

- case_of_use:: **Centralized Threat Visibility** – Aggregate GuardDuty findings in Security Hub for unified monitoring.
- case_of_use:: **Automated Remediation** – Trigger Lambda to isolate compromised EC2 instances.
- case_of_use:: **Incident Escalation** – Send high-severity findings to SOC ticketing system.

example:: GuardDuty detects unauthorized API calls; EventBridge triggers a Lambda to disable the affected IAM user and notify the security team via Slack.

### Decision-Making

- choice:: Determine which findings trigger automation vs. manual review.
- choice:: Select integration targets (Security Hub, SIEM, SOAR).
- judgment:: Define severity thresholds for escalation.

### Takeaways

- insight:: Integration shortens detection-to-response time.
- insight:: Standardized findings simplify multi-source correlation.
- insight:: Automation reduces manual workload for SOC teams.

### Best Practices

- best_practice:: Enable GuardDuty in all AWS regions for full coverage.
- best_practice:: Use EventBridge filters to target only relevant findings.
- best_practice:: Encrypt findings stored in S3 with SSE-KMS.

### Pitfalls

- pitfall:: Not enabling GuardDuty in all regions leaves blind spots.
- pitfall:: Over-automation without review can cause service disruption.
- pitfall:: Ignoring low-severity findings that may indicate larger attacks.

### Expected Results

- results:: Faster containment of security incidents.
- results:: Improved visibility into AWS threat landscape.
- results:: Reduced operational overhead for incident response.

### Challenges

- challenge:: Managing integration complexity across multiple accounts.
- challenge:: Ensuring partner tools support ASFF format.
- challenge:: Balancing automation with human oversight.

### Steps Workflow

- step-name:: Enable GuardDuty
  - step-description:: Activate GuardDuty in all accounts and regions.
  - step-importance:: Ensures comprehensive threat detection.
  - step-result:: GuardDuty actively monitoring AWS environment.
  - step-pitfalls:: Missing activation in some regions.
  - step-traceability:: Linked to security architecture documentation.
  - step-example:: Enable via AWS Organizations for all member accounts.

- step-name:: Integrate with Security Hub
  - step-description:: Connect GuardDuty findings to Security Hub for centralized view.
  - step-importance:: Simplifies monitoring and correlation.
  - step-result:: Findings visible in Security Hub dashboard.
  - step-pitfalls:: Not enabling integration in all accounts.
  - step-traceability:: Linked to integration records.
  - step-example:: Enable in Security Hub console under integrations.

- step-name:: Configure EventBridge Rules
  - step-description:: Create rules to trigger remediation workflows based on finding attributes.
  - step-importance:: Automates incident response.
  - step-result:: Reduced MTTR for threats.
  - step-pitfalls:: Overly broad rules causing unnecessary actions.
  - step-traceability:: Linked to automation runbooks.
  - step-example:: Trigger Lambda to quarantine EC2 instance on critical finding.

- step-name:: Connect Partner Tools
  - step-description:: Integrate with SIEM, SOAR, and chat platforms for extended response.
  - step-importance:: Enhances SOC capabilities.
  - step-result:: Findings routed to external tools for action.
  - step-pitfalls:: Incompatible partner integration.
  - step-traceability:: Linked to integration documentation.
  - step-example:: Send findings to Splunk for correlation with on-prem logs.

- step-name:: Monitor and Optimize
  - step-description:: Review integration performance and adjust workflows.
  - step-importance:: Maintains effectiveness over time.
  - step-result:: Updated, efficient integration setup.
  - step-pitfalls:: Ignoring feedback from incident post-mortems.
  - step-traceability:: Linked to continuous improvement logs.
  - step-example:: Adjust EventBridge rule to exclude known benign findings.

### Reference

[[AWS]] - [[GuardDuty Documentation]]  
[[AWS]] - [[Security Hub Documentation]]

### Glossary

[[ASFF]]: AWS Security Finding Format, standardized JSON schema for findings.  
[[EventBridge]]: AWS event bus service for routing events between services.  
[[SIEM]]: Security Information and Event Management system.

### Concepts

[[Security Hub Integration]]  
[[Automated Threat Response]]  
[[Malware Protection]]  
[[Cross-Account Aggregation]]  
[[Incident Escalation]]
___



title:: GuardDuty Integration
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: GuardDuty Integration
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: GuardDuty Integration
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: GuardDuty Integration
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: GuardDuty Integration
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services

category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: GuardDuty Integration
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: GuardDuty Integration
category:: AWS Security Data and Monitoring
moc:: Threat Detection Services
title:: GuardDuty Integration
