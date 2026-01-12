---
title: CIDR and Subnetting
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
  - "#cidr"
  - "#subnet"
  - "#routing"
audience:
  - CloudArchitect
  - NetworkEngineer
  - SecurityEngineer
moc: Network Foundations
moc_reason: structure
moc_strength: core
previous: "[[IP Addressing Models]]"
next: "[[OSI and TCP and IP Models]]"
next_reason: prerequisite_for
created_date: 2025-09-10
created_time: 17:51
t_step-name:
  - Define IP Strategy
  - Allocate CIDR Blocks
  - Create Subnets
  - Monitor and Adjust
t_step-description:
  - Identify total IP needs and segmentation goals.
  - Assign non-overlapping ranges to VPCs and subnets.
  - Define public/private subnets with routing and security.
  - Track IP usage and adjust subnet sizes if needed.
t_step-importance:
  - Aligns CIDR with business and technical requirements.
  - Prevents routing conflicts.
  - Enables tiered architecture.
  - Maintains scalability and auditability.
t_step-result:
  - Documented IP plan.
  - CIDR map across environments.
  - Functional subnet layout.
  - Tuned IP allocation.
t_step-pitfalls:
  - Underestimating future needs.
  - Overlapping blocks blocking peering.
  - Misconfigured route tables or NACLs.
  - Ignoring subnet exhaustion.
t_step-traceability:
  - Architecture decision record.
  - IPAM records.
  - Terraform/CloudFormation templates.
  - CloudWatch metrics and IPAM dashboard.
t_step-example:
  - Reserve /16 for VPC, /24 for each tier.
  - "VPC A: 10.0.0.0/16, Subnet A1: 10.0.1.0/24."
  - Public subnet with IGW, private with NAT.
  - Alert on subnet usage > 80%.
t_context: CIDR and subnetting are foundational to IP planning and routing in AWS. CIDR allows flexible IP block allocation, while subnetting divides networks into logical segments for isolation, control, and performance. These concepts are essential for scalable, secure cloud architectures.
t_summary: CIDR is a way to define IP ranges using a slash and number. It replaces old IP classes and lets you control how many addresses you use. Subnetting breaks a network into smaller parts to organize devices and improve routing.
t_element:
  - "[[CIDR Notation]] – Format like 10.0.0.0/16 that defines IP block size."
  - "[[Subnet]] – Logical division of a network for grouping hosts."
  - "[[Subnet Mask]] – Determines which part of IP is network vs host."
  - "[[Routing Table]] – Directs traffic between subnets and networks."
  - "[[VPC]] – AWS container for subnets and CIDR blocks."
  - "[[IP Address Manager (IPAM)]] – AWS service for tracking IP allocations."
t_case_of_use:
  - Creating public and private subnets in a VPC for tiered architecture.
  - Allocating CIDR blocks across multiple VPCs to avoid overlap.
t_example: A VPC uses 10.0.0.0/16 and defines subnets like 10.0.1.0/24 for public and 10.0.2.0/24 for private workloads.
t_choice: Use CIDR blocks that allow future subnet expansion.
t_alternative: Use smaller CIDR blocks for tightly scoped environments.
t_judgment: Human judgment needed to balance IP space, routing simplicity, and auditability.
t_insight:
  - CIDR enables flexible IP planning beyond legacy classes.
  - Subnetting improves routing efficiency and security isolation.
t_best_practice:
  - Use /24 subnets for clear segmentation and compatibility.
  - Reserve IP ranges for future growth and peering.
  - Document subnet purpose and routing rules.
t_pitfall:
  - Overlapping CIDR blocks across VPCs or accounts.
  - Using overly large subnets that waste IP space.
t_results:
  - Organized, scalable IP structure with clear routing paths.
  - Improved security and performance through subnet isolation.
t_challenge:
  - Managing IP space across multi-account environments.
  - Migrating legacy IP plans to CIDR-based models.
---

### Context

context:: CIDR and subnetting are foundational to IP planning and routing in AWS. CIDR allows flexible IP block allocation, while subnetting divides networks into logical segments for isolation, control, and performance. These concepts are essential for scalable, secure cloud architectures.

### Summary

summary:: CIDR is a way to define IP ranges using a slash and number. It replaces old IP classes and lets you control how many addresses you use. Subnetting breaks a network into smaller parts to organize devices and improve routing.

### Elements

element:: [[CIDR Notation]] – Format like 10.0.0.0/16 that defines IP block size.  
element:: [[Subnet]] – Logical division of a network for grouping hosts.  
element:: [[Subnet Mask]] – Determines which part of IP is network vs host.  
element:: [[Routing Table]] – Directs traffic between subnets and networks.  
element:: [[VPC]] – AWS container for subnets and CIDR blocks.  
element:: [[IP Address Manager (IPAM)]] – AWS service for tracking IP allocations.

### Cases of Use

case_of_use:: Creating public and private subnets in a VPC for tiered architecture.  
case_of_use:: Allocating CIDR blocks across multiple VPCs to avoid overlap.

example:: A VPC uses 10.0.0.0/16 and defines subnets like 10.0.1.0/24 for public and 10.0.2.0/24 for private workloads.

### Decision-Making

choice:: Use CIDR blocks that allow future subnet expansion.  
alternative:: Use smaller CIDR blocks for tightly scoped environments.  
judgment:: Human judgment needed to balance IP space, routing simplicity, and auditability.

### Takeaways

insight:: CIDR enables flexible IP planning beyond legacy classes.  
insight:: Subnetting improves routing efficiency and security isolation.

### Best Practices

best_practice:: Use /24 subnets for clear segmentation and compatibility.  
best_practice:: Reserve IP ranges for future growth and peering.  
best_practice:: Document subnet purpose and routing rules.

### Pitfalls

pitfall:: Overlapping CIDR blocks across VPCs or accounts.  
pitfall:: Using overly large subnets that waste IP space.

### Expected Results

results:: Organized, scalable IP structure with clear routing paths.  
results:: Improved security and performance through subnet isolation.

### Challenges

challenge:: Managing IP space across multi-account environments.  
challenge:: Migrating legacy IP plans to CIDR-based models.

### Steps Workflow

- step-name:: Define IP Strategy  
  - step-description:: Identify total IP needs and segmentation goals.  
  - step-importance:: Aligns CIDR with business and technical requirements.  
  - step-result:: Documented IP plan.  
  - step-pitfalls:: Underestimating future needs.  
  - step-traceability:: Architecture decision record.  
  - step-example:: Reserve /16 for VPC, /24 for each tier.

- step-name:: Allocate CIDR Blocks  
  - step-description:: Assign non-overlapping ranges to VPCs and subnets.  
  - step-importance:: Prevents routing conflicts.  
  - step-result:: CIDR map across environments.  
  - step-pitfalls:: Overlapping blocks blocking peering.  
  - step-traceability:: IPAM records.  
  - step-example:: VPC A: 10.0.0.0/16, Subnet A1: 10.0.1.0/24.

- step-name:: Create Subnets  
  - step-description:: Define public/private subnets with routing and security.  
  - step-importance:: Enables tiered architecture.  
  - step-result:: Functional subnet layout.  
  - step-pitfalls:: Misconfigured route tables or NACLs.  
  - step-traceability:: Terraform/CloudFormation templates.  
  - step-example:: Public subnet with IGW, private with NAT.

- step-name:: Monitor and Adjust  
  - step-description:: Track IP usage and adjust subnet sizes if needed.  
  - step-importance:: Maintains scalability and auditability.  
  - step-result:: Tuned IP allocation.  
  - step-pitfalls:: Ignoring subnet exhaustion.  
  - step-traceability:: CloudWatch metrics and IPAM dashboard.  
  - step-example:: Alert on subnet usage > 80%.

### Reference

[[AWS]] - [[VPC and Subnet Documentation]]  
[[IETF]] - [[CIDR RFC 4632]]

### Glossary

[[CIDR]]: Classless Inter-Domain Routing notation for IP blocks.  
[[Subnet]]: Logical division of a network.  
[[Subnet Mask]]: Defines network vs host portion of IP.

### Concepts

[[OSI and TCP/IP Models]]  
[[Security Controls in VPC]]  
[[Governance and Monitoring]]  
[[Peering Connection Planning]]  
[[Resilience Testing]]
___
