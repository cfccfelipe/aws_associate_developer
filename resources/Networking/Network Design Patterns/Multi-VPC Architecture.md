---
title: Multi-VPC Architecture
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
  - "#architecture"
  - "#isolation"
  - "#security"
audience:
  - CloudArchitect
  - NetworkEngineer
  - SecurityEngineer
moc: Network Design Patterns
moc_reason: structure
moc_strength: core
previous: "[[Multi-Tier Architecture]]"
next: "[[High Availability Models]]"
next_reason: applies_to
created_date: 2025-09-10
created_time: 17:36
t_step-name:
  - Define Isolation Requirements
  - Plan IP Addressing
  - Select Connectivity Method
  - Implement and Test
t_step-description:
  - Identify workloads, compliance needs, and operational boundaries.
  - Assign non-overlapping CIDR blocks to each VPC.
  - Choose between VPC Peering, Transit Gateway, or PrivateLink.
  - Deploy VPCs, configure routing, and validate connectivity.
t_step-importance:
  - Ensures VPC separation aligns with business goals.
  - Prevents routing conflicts.
  - Matches connectivity to performance and security needs.
  - Ensures design works as intended.
t_step-result:
  - Documented isolation strategy.
  - IP plan for all VPCs.
  - Connectivity design.
  - Functional multi-VPC environment.
t_step-pitfalls:
  - Ignoring shared service dependencies.
  - Overlapping ranges blocking peering.
  - Using peering for many-to-many connections instead of Transit Gateway.
  - Missing route table entries.
t_step-traceability:
  - Architecture decision record.
  - IPAM records.
  - Connectivity design document.
  - Test logs and diagrams.
t_step-example:
  - Mapping PCI workloads to a dedicated VPC.
  - Using 10.0.0.0/16 for VPC A, 10.1.0.0/16 for VPC B.
  - Transit Gateway for 10+ VPCs.
  - Ping tests between VPCs via Transit Gateway.
t_context: Multi-VPC Architecture uses multiple Virtual Private Clouds to isolate environments, workloads, or business units. It enhances security, compliance, and operational control by limiting blast radius and controlling inter-VPC connectivity.
t_summary: Multi-VPC Architecture is a way to split your cloud network into separate, isolated sections. Each VPC can host its own resources and security settings. This helps protect applications, control traffic, and meet compliance needs.
t_element:
  - "[[VPC]] – Isolated virtual network in AWS."
  - "[[VPC Peering]] – Direct private connection between two VPCs."
  - "[[AWS Transit Gateway]] – Central hub for connecting multiple VPCs."
  - "[[PrivateLink]] – Secure service access between VPCs without internet."
  - "[[Route Tables]] – Define allowed traffic paths between VPCs."
  - "[[Security Groups and NACLs]] – Control inbound/outbound traffic at instance and subnet levels."
t_case_of_use:
  - Isolating development, staging, and production environments into separate VPCs.
  - Hosting workloads for different business units in separate VPCs with controlled interconnectivity.
t_example: A company with sensitive financial data keeps it in a dedicated VPC, connected to other VPCs only via PrivateLink.
t_choice: Use separate VPCs for workloads with different compliance or security requirements.
t_alternative: Use a single VPC with subnet segmentation for simpler environments.
t_judgment: Human judgment needed to balance isolation benefits with management complexity.
t_insight:
  - Multi-VPC design reduces risk of lateral movement in case of compromise.
  - AWS offers multiple connectivity options to link VPCs securely.
t_best_practice:
  - Use non-overlapping CIDR blocks to avoid routing conflicts.
  - Centralize shared services in a dedicated VPC.
  - Monitor inter-VPC traffic with VPC Flow Logs.
t_pitfall:
  - Overlapping IP ranges preventing peering or routing.
  - Unnecessary complexity from too many VPCs without clear purpose.
t_results:
  - Improved security isolation and compliance alignment.
  - Flexible scaling and independent lifecycle management per VPC.
t_challenge:
  - Managing routing and security policies across many VPCs.
  - Controlling costs from inter-VPC data transfer.
---

### Context

context:: Multi-VPC Architecture uses multiple Virtual Private Clouds to isolate environments, workloads, or business units. It enhances security, compliance, and operational control by limiting blast radius and controlling inter-VPC connectivity.

### Summary

summary:: Multi-VPC Architecture is a way to split your cloud network into separate, isolated sections. Each VPC can host its own resources and security settings. This helps protect applications, control traffic, and meet compliance needs.

### Elements

element:: [[VPC]] – Isolated virtual network in AWS.  
element:: [[VPC Peering]] – Direct private connection between two VPCs.  
element:: [[AWS Transit Gateway]] – Central hub for connecting multiple VPCs.  
element:: [[PrivateLink]] – Secure service access between VPCs without internet.  
element:: [[Route Tables]] – Define allowed traffic paths between VPCs.  
element:: [[Security Groups and NACLs]] – Control inbound/outbound traffic at instance and subnet levels.

### Cases of Use

case_of_use:: Isolating development, staging, and production environments into separate VPCs.  
case_of_use:: Hosting workloads for different business units in separate VPCs with controlled interconnectivity.

example:: A company with sensitive financial data keeps it in a dedicated VPC, connected to other VPCs only via PrivateLink.

### Decision-Making

choice:: Use separate VPCs for workloads with different compliance or security requirements.  
alternative:: Use a single VPC with subnet segmentation for simpler environments.  
judgment:: Human judgment needed to balance isolation benefits with management complexity.

### Takeaways

insight:: Multi-VPC design reduces risk of lateral movement in case of compromise.  
insight:: AWS offers multiple connectivity options to link VPCs securely.

### Best Practices

best_practice:: Use non-overlapping CIDR blocks to avoid routing conflicts.  
best_practice:: Centralize shared services in a dedicated VPC.  
best_practice:: Monitor inter-VPC traffic with VPC Flow Logs.

### Pitfalls

pitfall:: Overlapping IP ranges preventing peering or routing.  
pitfall:: Unnecessary complexity from too many VPCs without clear purpose.

### Expected Results

results:: Improved security isolation and compliance alignment.  
results:: Flexible scaling and independent lifecycle management per VPC.

### Challenges

challenge:: Managing routing and security policies across many VPCs.  
challenge:: Controlling costs from inter-VPC data transfer.

### Steps Workflow

- step-name:: Define Isolation Requirements  
  - step-description:: Identify workloads, compliance needs, and operational boundaries.  
  - step-importance:: Ensures VPC separation aligns with business goals.  
  - step-result:: Documented isolation strategy.  
  - step-pitfalls:: Ignoring shared service dependencies.  
  - step-traceability:: Architecture decision record.  
  - step-example:: Mapping PCI workloads to a dedicated VPC.

- step-name:: Plan IP Addressing  
  - step-description:: Assign non-overlapping CIDR blocks to each VPC.  
  - step-importance:: Prevents routing conflicts.  
  - step-result:: IP plan for all VPCs.  
  - step-pitfalls:: Overlapping ranges blocking peering.  
  - step-traceability:: IPAM records.  
  - step-example:: Using 10.0.0.0/16 for VPC A, 10.1.0.0/16 for VPC B.

- step-name:: Select Connectivity Method  
  - step-description:: Choose between VPC Peering, Transit Gateway, or PrivateLink.  
  - step-importance:: Matches connectivity to performance and security needs.  
  - step-result:: Connectivity design.  
  - step-pitfalls:: Using peering for many-to-many connections instead of Transit Gateway.  
  - step-traceability:: Connectivity design document.  
  - step-example:: Transit Gateway for 10+ VPCs.

- step-name:: Implement and Test  
  - step-description:: Deploy VPCs, configure routing, and validate connectivity.  
  - step-importance:: Ensures design works as intended.  
  - step-result:: Functional multi-VPC environment.  
  - step-pitfalls:: Missing route table entries.  
  - step-traceability:: Test logs and diagrams.  
  - step-example:: Ping tests between VPCs via Transit Gateway.

### Reference

[[AWS]] - [[VPC Peering Guide]]  
[[AWS]] - [[Transit Gateway Documentation]]

### Glossary

[[VPC]]: A logically isolated section of the AWS cloud.  
[[VPC Peering]]: A private connection between two VPCs.  
[[Transit Gateway]]: A hub for connecting multiple VPCs and networks.  
[[PrivateLink]]: A secure way to connect services across VPCs.

### Concepts

[[High Availability Models]]  
[[Hybrid Network]]  
[[VPC Connectivity Services]]  
[[Resilience Strategies]]  
[[Network Foundations]]
___