---
title: Security Controls in VPC
type: concept
importance: high
complexity: medium
priority: NaN
urgency: medium
category: AWS Networking & Content Delivery
status:
  - open
  - mark
phase: draft
version: 0.1
last_review: 2025-09-10
tags:
  - "#topic"
  - "#vpc"
  - "#security"
  - "#networking"
audience:
  - CloudArchitect
  - SecurityEngineer
  - ComplianceOfficer
moc: Operational Excellence
moc_reason: starter
moc_strength: core
previous: "[[Latency Reduction Strategies]]"
next: "[[Governance and Monitoring]]"
next_reason: applies_to
created_date: 2025-09-10
created_time: 18:13
t_step-name:
  - Define Security Requirements
  - Implement Layered Controls
  - Enable Monitoring and Logging
  - Review and Audit Regularly
t_step-description:
  - Identify compliance, regulatory, and business needs.
  - Configure SGs, NACLs, firewalls, and endpoints.
  - Activate Flow Logs, CloudWatch alarms, and intrusion detection.
  - Periodically assess rules and logs.
t_step-importance:
  - Aligns controls with organizational goals.
  - Provides defense in depth.
  - Detects and responds to threats.
  - Maintains security effectiveness.
t_step-result:
  - Security requirements document.
  - Multi-layered security posture.
  - Visibility into network activity.
  - Updated and optimized controls.
t_step-pitfalls:
  - Ignoring specific workload risks.
  - Misconfigured rules allowing unintended access.
  - Not reviewing alerts promptly.
  - Allowing stale rules to persist.
t_step-traceability:
  - Security policy repository.
  - Change management logs.
  - Monitoring dashboard.
  - Audit reports.
t_step-example:
  - PCI DSS requirement for network segmentation.
  - SG allowing only ALB traffic to app servers.
  - Alert on outbound traffic to unknown IPs.
  - Remove unused SG rules after quarterly review.
t_context: Security controls in an AWS VPC are mechanisms that protect network resources from unauthorized access, data exfiltration, and malicious activity. They operate at multiple layers, including instance-level, subnet-level, and VPC perimeter, and integrate with AWS-native security services.
t_summary: VPC security controls combine AWS features like security groups, NACLs, firewalls, and monitoring tools to protect workloads from threats while enabling authorized communication.
t_element:
  - "[[Security Groups]] – Stateful, instance-level firewalls controlling inbound/outbound traffic."
  - "[[Network ACLs (NACLs)]] – Stateless, subnet-level traffic filters."
  - "[[VPC Endpoints]] – Private connections to AWS services without internet exposure."
  - "[[AWS Network Firewall]] – Stateful inspection and intrusion prevention at VPC perimeter."
  - "[[Traffic Mirroring]] – Packet-level visibility for analysis."
  - "[[Flow Logs]] – Capture metadata about network traffic for auditing."
t_case_of_use:
  - Restricting database access to only application servers.
  - Blocking outbound traffic to unauthorized IP ranges.
  - Monitoring for unusual traffic patterns.
t_example: A healthcare provider uses security groups to allow only HTTPS traffic from a specific ALB to its application servers, combined with NACLs to block all other inbound traffic.
t_choice: Use layered security controls for defense in depth.
t_alternative: Rely solely on security groups for simplicity in low-risk environments.
t_judgment: Human judgment needed to balance complexity, performance, and compliance.
t_insight:
  - Combining multiple security controls reduces the attack surface.
  - Monitoring and logging are as important as access restrictions.
t_best_practice:
  - Apply least privilege to all security group and NACL rules.
  - Use VPC endpoints for private AWS service access.
  - Enable Flow Logs for all VPCs and subnets.
  - Regularly review and prune unused rules.
  - Integrate with AWS Firewall Manager for multi-account governance.
t_pitfall:
  - Overlapping or conflicting rules causing unintended access.
  - Not monitoring logs for anomalies.
t_results:
  - Hardened VPC environment with reduced risk of unauthorized access.
  - Improved compliance with security standards.
t_challenge:
  - Managing rules at scale across multiple accounts and regions.
  - Keeping documentation and configurations in sync.
---

### Context

context:: Security controls in an AWS VPC are mechanisms that protect network resources from unauthorized access, data exfiltration, and malicious activity. They operate at multiple layers, including instance-level, subnet-level, and VPC perimeter, and integrate with AWS-native security services.

### Summary

summary:: VPC security controls combine AWS features like security groups, NACLs, firewalls, and monitoring tools to protect workloads from threats while enabling authorized communication.

### Elements

element:: [[Security groups]] – Stateful, instance-level firewalls controlling inbound/outbound traffic.  
element:: [[Network ACLs (NACLs)]] – Stateless, subnet-level traffic filters.  
element:: [[VPC Endpoints]] – Private connections to AWS services without internet exposure.  
element:: [[AWS Network Firewall]] – Stateful inspection and intrusion prevention at VPC perimeter.  
element:: [[Traffic Mirroring]] – Packet-level visibility for analysis.  
element:: [[Flow Logs]] – Capture metadata about network traffic for auditing.

### Cases of Use

case_of_use:: Restricting database access to only application servers.  
case_of_use:: Blocking outbound traffic to unauthorized IP ranges.  
case_of_use:: Monitoring for unusual traffic patterns.

example:: A healthcare provider uses security groups to allow only HTTPS traffic from a specific ALB to its application servers, combined with NACLs to block all other inbound traffic.

### Decision-Making

choice:: Use layered security controls for defense in depth.  
alternative:: Rely solely on security groups for simplicity in low-risk environments.  
judgment:: Human judgment needed to balance complexity, performance, and compliance.

### Takeaways

insight:: Combining multiple security controls reduces the attack surface.  
insight:: Monitoring and logging are as important as access restrictions.

### Best Practices

best_practice:: Apply least privilege to all security group and NACL rules.  
best_practice:: Use VPC endpoints for private AWS service access.  
best_practice:: Enable Flow Logs for all VPCs and subnets.  
best_practice:: Regularly review and prune unused rules.  
best_practice:: Integrate with AWS Firewall Manager for multi-account governance.

### Pitfalls

pitfall:: Overlapping or conflicting rules causing unintended access.  
pitfall:: Not monitoring logs for anomalies.

### Expected Results

results:: Hardened VPC environment with reduced risk of unauthorized access.  
results:: Improved compliance with security standards.

### Challenges

challenge:: Managing rules at scale across multiple accounts and regions.  
challenge:: Keeping documentation and configurations in sync.

### Steps Workflow

- step-name:: Define Security Requirements  
  - step-description:: Identify compliance, regulatory, and business needs.  
  - step-importance:: Aligns controls with organizational goals.  
  - step-result:: Security requirements document.  
  - step-pitfalls:: Ignoring specific workload risks.  
  - step-traceability:: Security policy repository.  
  - step-example:: PCI DSS requirement for network segmentation.

- step-name:: Implement Layered Controls  
  - step-description:: Configure SGs, NACLs, firewalls, and endpoints.  
  - step-importance:: Provides defense in depth.  
  - step-result:: Multi-layered security posture.  
  - step-pitfalls:: Misconfigured rules allowing unintended access.  
  - step-traceability:: Change management logs.  
  - step-example:: SG allowing only ALB traffic to app servers.

- step-name:: Enable Monitoring and Logging  
  - step-description:: Activate Flow Logs, CloudWatch alarms, and intrusion detection.  
  - step-importance:: Detects and responds to threats.  
  - step-result:: Visibility into network activity.  
  - step-pitfalls:: Not reviewing alerts promptly.  
  - step-traceability:: Monitoring dashboard.  
  - step-example:: Alert on outbound traffic to unknown IPs.

- step-name:: Review and Audit Regularly  
  - step-description:: Periodically assess rules and logs.  
  - step-importance:: Maintains security effectiveness.  
  - step-result:: Updated and optimized controls.  
  - step-pitfalls:: Allowing stale rules to persist.  
  - step-traceability:: Audit reports.  
  - step-example:: Remove unused SG rules after quarterly review.

### Reference

[[AWS]] - [[VPC Security Best Practices]]  
[[AWS]] - [[Well-Architected Framework Security Pillar]]

### Glossary

[[Security Group]]: Stateful firewall for AWS resources.  
[[NACL]]: Stateless subnet-level traffic filter.  
[[Flow Log]]: Record of IP traffic metadata in a VPC.

### Concepts

[[Governance and Monitoring]]  
[[AWS Network Firewall]]  
[[AWS Firewall Manager]]  
[[Traffic Mirroring]]  
[[Resilience Testing]]
___
