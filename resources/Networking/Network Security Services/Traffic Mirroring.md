---
title: Traffic Mirroring
type: concept
importance: medium
complexity: medium
priority: NaN
urgency: medium
category: AWS Networking & Content Delivery
status:
  - open
phase: draft
version: 0.1
last_review: 2025-09-10
tags:
  - "#topic"
  - "#security"
  - "#monitoring"
  - "#analysis"
audience:
  - CloudArchitect
  - SecurityEngineer
  - NetworkEngineer
moc: Network Security Services
moc_reason: starter
moc_strength: core
previous: "[[AWS Firewall Manager]]"
next: "[[AWS Cloud Map]]"
next_reason: applies_to
created_date: 2025-09-10
created_time: 18:07
t_step-name:
  - Identify Monitoring Needs
  - Create Mirror Target
  - Create Mirror Filter
  - Create Mirror Session
  - Monitor and Adjust
t_step-description:
  - Determine which workloads require packet-level inspection.
  - Set up ENI or NLB to receive mirrored traffic.
  - Define rules for traffic capture.
  - Link source ENI, target, and filter.
  - Review mirrored traffic and adjust filters.
t_step-importance:
  - Focuses mirroring on critical assets.
  - Establishes destination for analysis.
  - Reduces unnecessary data capture.
  - Activates traffic mirroring.
  - Maintains relevance and performance.
t_step-result:
  - List of ENIs to monitor.
  - Target ready for sessions.
  - Filter applied to sessions.
  - Mirrored traffic flowing to target.
  - Optimized mirroring configuration.
t_step-pitfalls:
  - Over-monitoring non-critical resources.
  - Wrong target type for monitoring tool.
  - Overly broad filters capturing excess traffic.
  - Incorrect session priority causing conflicts.
  - Ignoring monitoring tool alerts.
t_step-traceability:
  - Security assessment report.
  - Target configuration logs.
  - Filter configuration records.
  - Session logs.
  - Monitoring dashboard.
t_step-example:
  - ENI for payment processing EC2 instance.
  - NLB forwarding to IDS appliance.
  - Capture TCP 443 traffic only.
  - Session priority 1 for payment ENI.
  - Remove port 80 from capture after migration to HTTPS.
t_context: Traffic Mirroring in AWS allows you to capture and inspect network traffic from Elastic Network Interfaces (ENIs) in your VPC. It is used for deep packet inspection, threat detection, troubleshooting, and compliance monitoring by sending mirrored traffic to monitoring appliances.
t_summary: Traffic Mirroring copies network traffic from AWS resources so you can analyze it with security or monitoring tools. It helps detect threats, troubleshoot issues, and meet compliance requirements.
t_element:
  - "[[Mirror Source]] – ENI from which traffic is captured."
  - "[[Mirror Target]] – ENI or Network Load Balancer that receives mirrored traffic."
  - "[[Mirror Filter]] – Rules defining which traffic to capture."
  - "[[Traffic Mirror Session]] – Configuration linking source, target, and filter."
  - "[[Monitoring Appliance]] – Tool or service analyzing mirrored traffic."
  - "[[VPC]] – Network environment where mirroring is configured."
t_case_of_use:
  - Capturing suspicious traffic for forensic analysis.
  - Monitoring application performance at the packet level.
  - Meeting compliance requirements for network visibility.
t_example: A security team mirrors traffic from a critical EC2 instance to an intrusion detection system for real-time threat analysis.
t_choice: Use Traffic Mirroring for detailed network visibility and security analysis.
t_alternative: Use VPC Flow Logs for metadata-level monitoring.
t_judgment: Human judgment needed to balance visibility with performance and cost.
t_insight:
  - Traffic Mirroring provides packet-level visibility, unlike Flow Logs.
  - It can impact performance and incur costs for high-volume traffic.
t_best_practice:
  - Apply filters to capture only relevant traffic.
  - Use dedicated monitoring appliances to avoid impacting production workloads.
  - Encrypt mirrored traffic in transit.
t_pitfall:
  - Mirroring too much traffic, leading to performance degradation.
  - Not securing mirrored traffic, risking data exposure.
t_results:
  - Enhanced network visibility for security and troubleshooting.
  - Improved detection of anomalies and threats.
t_challenge:
  - Managing mirrored traffic at scale.
  - Ensuring compliance with data privacy regulations.
---

### Context

context:: Traffic Mirroring in AWS allows you to capture and inspect network traffic from Elastic Network Interfaces (ENIs) in your VPC. It is used for deep packet inspection, threat detection, troubleshooting, and compliance monitoring by sending mirrored traffic to monitoring appliances.

### Summary

summary:: Traffic Mirroring copies network traffic from AWS resources so you can analyze it with security or monitoring tools. It helps detect threats, troubleshoot issues, and meet compliance requirements.

### Elements

element:: [[Mirror Source]] – ENI from which traffic is captured.  
element:: [[Mirror Target]] – ENI or Network Load Balancer that receives mirrored traffic.  
element:: [[Mirror Filter]] – Rules defining which traffic to capture.  
element:: [[Traffic Mirror Session]] – Configuration linking source, target, and filter.  
element:: [[Monitoring Appliance]] – Tool or service analyzing mirrored traffic.  
element:: [[VPC]] – Network environment where mirroring is configured.

### Cases of Use

case_of_use:: Capturing suspicious traffic for forensic analysis.  
case_of_use:: Monitoring application performance at the packet level.  
case_of_use:: Meeting compliance requirements for network visibility.

example:: A security team mirrors traffic from a critical EC2 instance to an intrusion detection system for real-time threat analysis.

### Decision-Making

choice:: Use Traffic Mirroring for detailed network visibility and security analysis.  
alternative:: Use VPC Flow Logs for metadata-level monitoring.  
judgment:: Human judgment needed to balance visibility with performance and cost.

### Takeaways

insight:: Traffic Mirroring provides packet-level visibility, unlike Flow Logs.  
insight:: It can impact performance and incur costs for high-volume traffic.

### Best Practices

best_practice:: Apply filters to capture only relevant traffic.  
best_practice:: Use dedicated monitoring appliances to avoid impacting production workloads.  
best_practice:: Encrypt mirrored traffic in transit.

### Pitfalls

pitfall:: Mirroring too much traffic, leading to performance degradation.  
pitfall:: Not securing mirrored traffic, risking data exposure.

### Expected Results

results:: Enhanced network visibility for security and troubleshooting.  
results:: Improved detection of anomalies and threats.

### Challenges

challenge:: Managing mirrored traffic at scale.  
challenge:: Ensuring compliance with data privacy regulations.

### Steps Workflow

- step-name:: Identify Monitoring Needs  
  - step-description:: Determine which workloads require packet-level inspection.  
  - step-importance:: Focuses mirroring on critical assets.  
  - step-result:: List of ENIs to monitor.  
  - step-pitfalls:: Over-monitoring non-critical resources.  
  - step-traceability:: Security assessment report.  
  - step-example:: ENI for payment processing EC2 instance.

- step-name:: Create Mirror Target  
  - step-description:: Set up ENI or NLB to receive mirrored traffic.  
  - step-importance:: Establishes destination for analysis.  
  - step-result:: Target ready for sessions.  
  - step-pitfalls:: Wrong target type for monitoring tool.  
  - step-traceability:: Target configuration logs.  
  - step-example:: NLB forwarding to IDS appliance.

- step-name:: Create Mirror Filter  
  - step-description:: Define rules for traffic capture.  
  - step-importance:: Reduces unnecessary data capture.  
  - step-result:: Filter applied to sessions.  
  - step-pitfalls:: Overly broad filters capturing excess traffic.  
  - step-traceability:: Filter configuration records.  
  - step-example:: Capture TCP 443 traffic only.

- step-name:: Create Mirror Session  
  - step-description:: Link source ENI, target, and filter.  
  - step-importance:: Activates traffic mirroring.  
  - step-result:: Mirrored traffic flowing to target.  
  - step-pitfalls:: Incorrect session priority causing conflicts.  
  - step-traceability:: Session logs.  
  - step-example:: Session priority 1 for payment ENI.

- step-name:: Monitor and Adjust  
  - step-description:: Review mirrored traffic and adjust filters.  
  - step-importance:: Maintains relevance and performance.  
  - step-result:: Optimized mirroring configuration.  
  - step-pitfalls:: Ignoring monitoring tool alerts.  
  - step-traceability:: Monitoring dashboard.  
  - step-example:: Remove port 80 from capture after migration to HTTPS.

### Reference

[[AWS]] - [[Traffic Mirroring Documentation]]  
[[AWS]] - [[VPC Security Best Practices]]

### Glossary

[[Mirror Source]]: ENI from which traffic is captured.  
[[Mirror Target]]: Destination for mirrored traffic.  
[[Mirror Filter]]: Rules defining captured traffic.

### Concepts

[[AWS Cloud Map]]  
[[Security Controls in VPC]]  
[[Governance and Monitoring]]  
[[Resilience Testing]]  
[[AWS Network Firewall]]
___
