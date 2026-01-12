---
title: AWS Site-to-Site VPN
type: concept
importance: high
complexity: medium
priority: NaN
urgency: medium
category: AWS Networking & Content Delivery
status:
  - open
  - done
phase: draft
version: 0.1
last_review: 2025-09-10
tags:
  - "#topic"
  - "#vpn"
  - "#encryption"
  - "#hybrid"
audience:
  - CloudArchitect
  - NetworkEngineer
  - SecurityEngineer
moc: Hybrid Connectivity Services
moc_reason: starter
moc_strength: core
previous: "[[AWS Direct Connect]]"
next: "[[AWS Client VPN]]"
next_reason: alternative_to
created_date: 2025-09-10
created_time: 17:45
t_step-name:
  - Define Connectivity Requirements
  - Create Customer Gateway
  - Create Virtual Private Gateway
  - Configure VPN Connection
  - Monitor and Maintain
t_step-description:
  - Identify bandwidth, latency, and security needs.
  - Register on-premises device in AWS.
  - Attach VGW to target VPC.
  - Set up tunnels, routing, and encryption.
  - Track tunnel health and rotate keys.
t_step-importance:
  - Aligns VPN setup with business goals.
  - Establishes VPN endpoint.
  - Enables AWS-side termination.
  - Establishes secure communication.
  - Ensures reliability and security.
t_step-result:
  - Documented VPN strategy.
  - CGW resource created.
  - VGW attached and ready.
  - VPN connection active.
  - Stable VPN performance.
t_step-pitfalls:
  - Overlooking encryption standards.
  - Incorrect IP or ASN.
  - Attaching to wrong VPC.
  - Incorrect routing or key mismatch.
  - Ignoring CloudWatch alerts.
t_step-traceability:
  - Requirements matrix.
  - CGW config logs.
  - VPC config history.
  - VPN config file and logs.
  - Monitoring dashboard.
t_step-example:
  - 100 Mbps encrypted link for ERP access.
  - "`aws ec2 create-customer-gateway`"
  - "`aws ec2 attach-vpn-gateway`"
  - IPsec tunnel with BGP routing.
  - Alert on tunnel state change.
t_context: AWS Site-to-Site VPN establishes an encrypted IPsec tunnel between your on-premises network and AWS. It enables secure hybrid connectivity for workloads that require flexible, encrypted communication without dedicated infrastructure.
t_summary: AWS Site-to-Site VPN is a secure tunnel that connects your office or data center to AWS. It uses encryption to protect your data and works over the internet. It’s a fast way to set up hybrid cloud access.
t_element:
  - "[[Virtual Private Gateway (VGW)]] – AWS endpoint for VPN termination."
  - "[[Customer Gateway (CGW)]] – On-premises device initiating the VPN."
  - "[[IPsec Tunnel]] – Encrypted communication channel."
  - "[[Routing Options]] – Static or dynamic (BGP) routing."
  - "[[CloudWatch Metrics]] – Monitor tunnel health and performance."
  - "[[High Availability]] – Dual tunnels for redundancy."
t_case_of_use:
  - Connecting a branch office to AWS for secure access to cloud-hosted applications.
  - Enabling encrypted communication between legacy systems and AWS services.
t_example: A logistics company uses Site-to-Site VPN to connect warehouse systems to AWS-hosted inventory APIs.
t_choice: Use Site-to-Site VPN for quick, encrypted hybrid connectivity.
t_alternative: Use Direct Connect for dedicated, high-throughput workloads.
t_judgment: Human judgment needed to configure routing, encryption, and failover.
t_insight:
  - VPN is cost-effective and fast to deploy for hybrid access.
  - AWS supports both static and dynamic routing for flexibility.
t_best_practice:
  - Use dual tunnels for high availability.
  - Monitor tunnel status and latency with CloudWatch.
  - Rotate pre-shared keys periodically.
t_pitfall:
  - Misconfigured routing causing traffic drop.
  - Relying on a single tunnel without failover.
t_results:
  - Secure, encrypted communication between AWS and on-premises.
  - Flexible hybrid access without dedicated infrastructure.
t_challenge:
  - Diagnosing tunnel drops or degraded performance.
  - Managing VPN lifecycle across multiple environments.
---

### Context

context:: AWS Site-to-Site VPN establishes an encrypted IPsec tunnel between your on-premises network and AWS. It enables secure hybrid connectivity for workloads that require flexible, encrypted communication without dedicated infrastructure.

### Summary

summary:: AWS Site-to-Site VPN is a secure tunnel that connects your office or data center to AWS. It uses encryption to protect your data and works over the internet. It’s a fast way to set up hybrid cloud access.

### Elements

element:: [[Virtual Private Gateway (VGW)]] – AWS endpoint for VPN termination.  
element:: [[Customer Gateway (CGW)]] – On-premises device initiating the VPN.  
element:: [[IPsec Tunnel]] – Encrypted communication channel.  
element:: [[Routing Options]] – Static or dynamic (BGP) routing.  
element:: [[CloudWatch Metrics]] – Monitor tunnel health and performance.  
element:: [[High Availability]] – Dual tunnels for redundancy.

### Cases of Use

case_of_use:: Connecting a branch office to AWS for secure access to cloud-hosted applications.  
case_of_use:: Enabling encrypted communication between legacy systems and AWS services.

example:: A logistics company uses Site-to-Site VPN to connect warehouse systems to AWS-hosted inventory APIs.

### Decision-Making

choice:: Use Site-to-Site VPN for quick, encrypted hybrid connectivity.  
alternative:: Use Direct Connect for dedicated, high-throughput workloads.  
judgment:: Human judgment needed to configure routing, encryption, and failover.

### Takeaways

insight:: VPN is cost-effective and fast to deploy for hybrid access.  
insight:: AWS supports both static and dynamic routing for flexibility.

### Best Practices

best_practice:: Use dual tunnels for high availability.  
best_practice:: Monitor tunnel status and latency with CloudWatch.  
best_practice:: Rotate pre-shared keys periodically.

### Pitfalls

pitfall:: Misconfigured routing causing traffic drop.  
pitfall:: Relying on a single tunnel without failover.

### Expected Results

results:: Secure, encrypted communication between AWS and on-premises.  
results:: Flexible hybrid access without dedicated infrastructure.

### Challenges

challenge:: Diagnosing tunnel drops or degraded performance.  
challenge:: Managing VPN lifecycle across multiple environments.

### Steps Workflow

- step-name:: Define Connectivity Requirements  
  - step-description:: Identify bandwidth, latency, and security needs.  
  - step-importance:: Aligns VPN setup with business goals.  
  - step-result:: Documented VPN strategy.  
  - step-pitfalls:: Overlooking encryption standards.  
  - step-traceability:: Requirements matrix.  
  - step-example:: 100 Mbps encrypted link for ERP access.

- step-name:: Create Customer Gateway  
  - step-description:: Register on-premises device in AWS.  
  - step-importance:: Establishes VPN endpoint.  
  - step-result:: CGW resource created.  
  - step-pitfalls:: Incorrect IP or ASN.  
  - step-traceability:: CGW config logs.  
  - step-example:: `aws ec2 create-customer-gateway`

- step-name:: Create Virtual Private Gateway  
  - step-description:: Attach VGW to target VPC.  
  - step-importance:: Enables AWS-side termination.  
  - step-result:: VGW attached and ready.  
  - step-pitfalls:: Attaching to wrong VPC.  
  - step-traceability:: VPC config history.  
  - step-example:: `aws ec2 attach-vpn-gateway`

- step-name:: Configure VPN Connection  
  - step-description:: Set up tunnels, routing, and encryption.  
  - step-importance:: Establishes secure communication.  
  - step-result:: VPN connection active.  
  - step-pitfalls:: Incorrect routing or key mismatch.  
  - step-traceability:: VPN config file and logs.  
  - step-example:: IPsec tunnel with BGP routing.

- step-name:: Monitor and Maintain  
  - step-description:: Track tunnel health and rotate keys.  
  - step-importance:: Ensures reliability and security.  
  - step-result:: Stable VPN performance.  
  - step-pitfalls:: Ignoring CloudWatch alerts.  
  - step-traceability:: Monitoring dashboard.  
  - step-example:: Alert on tunnel state change.

### Reference

[[AWS]] - [[Site-to-Site VPN Documentation]]  
[[NIST]] - [[IPsec Security Guidelines]]

### Glossary

[[Virtual Private Gateway]]: AWS endpoint for VPN termination.  
[[Customer Gateway]]: On-premises device initiating VPN.  
[[IPsec Tunnel]]: Encrypted communication channel.

### Concepts

[[AWS Client VPN]]  
[[Hybrid Network]]  
[[Transit Gateway]]  
[[Cloud WAN]]  
[[Resilience Testing]]
___
