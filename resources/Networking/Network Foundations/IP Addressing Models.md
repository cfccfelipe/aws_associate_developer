---
title: IP Addressing Models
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
  - "#ip"
  - "#routing"
  - "#cidr"
audience:
  - CloudArchitect
  - NetworkEngineer
  - SecurityEngineer
moc: Network Foundations
moc_reason: structure
moc_strength: core
previous: "[[Network Topologies]]"
next: "[[CIDR and Subnetting]]"
next_reason: prerequisite_for
created_date: 2025-09-10
created_time: 17:50
t_step-name:
  - Define IP Requirements
  - Select Addressing Scheme
  - Assign CIDR Blocks
  - Validate and Monitor
t_step-description:
  - Identify internal vs external communication needs.
  - Choose IPv4, IPv6, or dual-stack.
  - Allocate IP ranges per VPC and subnet.
  - Test routing and monitor IP usage.
t_step-importance:
  - Aligns IP model with workload type.
  - Determines routing and compatibility.
  - Prevents conflicts and supports scaling.
  - Ensures operational integrity.
t_step-result:
  - Documented IP strategy.
  - Addressing model selected.
  - CIDR map across environments.
  - Stable IP communication.
t_step-pitfalls:
  - Ignoring NAT or DNS implications.
  - Using IPv6 without DNS support.
  - Overlapping blocks across accounts.
  - Ignoring subnet exhaustion.
t_step-traceability:
  - IP plan linked to architecture record.
  - VPC configuration logs.
  - IPAM records.
  - VPC Flow Logs and CloudWatch.
t_step-example:
  - Internal-only EC2s use 10.0.0.0/24.
  - Dual-stack for public API gateway.
  - "VPC A: 10.0.0.0/16, VPC B: 10.1.0.0/16."
  - Alert on IP usage > 80%.
t_context: IP addressing models define how devices are identified and located in a network. In AWS, choosing between IPv4 and IPv6, and understanding private vs public ranges, is essential for routing, security, and scalability. CIDR notation and address classes shape subnetting and connectivity.
t_summary: IP addressing is how devices get unique numbers to communicate. IPv4 uses 32-bit numbers, often in dotted format. IPv6 uses longer 128-bit hexadecimal numbers. AWS uses private IP ranges to keep traffic secure and organized.
t_element:
  - "[[IPv4]] – 32-bit address format using dotted decimal notation."
  - "[[IPv6]] – 128-bit address format using hexadecimal and colons."
  - "[[RFC 1918 Private Ranges]] – Reserved IPv4 blocks for internal use."
  - "[[Public IP]] – Routable on the internet."
  - "[[Private IP]] – Used within internal networks."
  - "[[CIDR Notation]] – Format for defining IP blocks and subnet masks."
  - "[[IP Classes]] – Legacy classification (A, B, C) based on range."
t_case_of_use:
  - Assigning private IPs to EC2 instances in a VPC for internal communication.
  - Using IPv6 for scalable, internet-facing workloads with global reach.
t_example: A VPC uses 10.0.0.0/16 for internal services and assigns public IPs only to ALB endpoints.
t_choice: Use private IPv4 ranges for internal AWS resources.
t_alternative: Use IPv6 for public-facing, scalable workloads.
t_judgment: Human judgment needed to balance compatibility, routing, and address space.
t_insight:
  - IP models affect routing, security, and scalability.
  - AWS supports dual-stack deployments with both IPv4 and IPv6.
t_best_practice:
  - Use non-overlapping private ranges across VPCs.
  - Document IP plans and CIDR blocks for auditability.
  - Enable IPv6 only where needed to reduce complexity.
t_pitfall:
  - Overlapping CIDR blocks causing routing conflicts.
  - Misconfigured public IPs exposing sensitive resources.
t_results:
  - Clear, scalable IP plan supporting secure communication.
  - Reduced routing errors and improved audit traceability.
t_challenge:
  - Migrating legacy IPv4 systems to IPv6.
  - Managing IP space across multi-account environments.
---

### Context

context:: IP addressing models define how devices are identified and located in a network. In AWS, choosing between IPv4 and IPv6, and understanding private vs public ranges, is essential for routing, security, and scalability. CIDR notation and address classes shape subnetting and connectivity.

### Summary

summary:: IP addressing is how devices get unique numbers to communicate. IPv4 uses 32-bit numbers, often in dotted format. IPv6 uses longer 128-bit hexadecimal numbers. AWS uses private IP ranges to keep traffic secure and organized.

### Elements

element:: [[IPv4]] – 32-bit address format using dotted decimal notation.  
element:: [[IPv6]] – 128-bit address format using hexadecimal and colons.  
element:: [[RFC 1918 Private Ranges]] – Reserved IPv4 blocks for internal use.  
element:: [[Public IP]] – Routable on the internet.  
element:: [[Private IP]] – Used within internal networks.  
element:: [[CIDR Notation]] – Format for defining IP blocks and subnet masks.  
element:: [[IP Classes]] – Legacy classification (A, B, C) based on range.

### Cases of Use

case_of_use:: Assigning private IPs to EC2 instances in a VPC for internal communication.  
case_of_use:: Using IPv6 for scalable, internet-facing workloads with global reach.

example:: A VPC uses 10.0.0.0/16 for internal services and assigns public IPs only to ALB endpoints.

### Decision-Making

choice:: Use private IPv4 ranges for internal AWS resources.  
alternative:: Use IPv6 for public-facing, scalable workloads.  
judgment:: Human judgment needed to balance compatibility, routing, and address space.

### Takeaways

insight:: IP models affect routing, security, and scalability.  
insight:: AWS supports dual-stack deployments with both IPv4 and IPv6.

### Best Practices

best_practice:: Use non-overlapping private ranges across VPCs.  
best_practice:: Document IP plans and CIDR blocks for auditability.  
best_practice:: Enable IPv6 only where needed to reduce complexity.

### Pitfalls

pitfall:: Overlapping CIDR blocks causing routing conflicts.  
pitfall:: Misconfigured public IPs exposing sensitive resources.

### Expected Results

results:: Clear, scalable IP plan supporting secure communication.  
results:: Reduced routing errors and improved audit traceability.

### Challenges

challenge:: Migrating legacy IPv4 systems to IPv6.  
challenge:: Managing IP space across multi-account environments.

### Steps Workflow

- step-name:: Define IP Requirements  
  - step-description:: Identify internal vs external communication needs.  
  - step-importance:: Aligns IP model with workload type.  
  - step-result:: Documented IP strategy.  
  - step-pitfalls:: Ignoring NAT or DNS implications.  
  - step-traceability:: IP plan linked to architecture record.  
  - step-example:: Internal-only EC2s use 10.0.0.0/24.

- step-name:: Select Addressing Scheme  
  - step-description:: Choose IPv4, IPv6, or dual-stack.  
  - step-importance:: Determines routing and compatibility.  
  - step-result:: Addressing model selected.  
  - step-pitfalls:: Using IPv6 without DNS support.  
  - step-traceability:: VPC configuration logs.  
  - step-example:: Dual-stack for public API gateway.

- step-name:: Assign CIDR Blocks  
  - step-description:: Allocate IP ranges per VPC and subnet.  
  - step-importance:: Prevents conflicts and supports scaling.  
  - step-result:: CIDR map across environments.  
  - step-pitfalls:: Overlapping blocks across accounts.  
  - step-traceability:: IPAM records.  
  - step-example:: VPC A: 10.0.0.0/16, VPC B: 10.1.0.0/16.

- step-name:: Validate and Monitor  
  - step-description:: Test routing and monitor IP usage.  
  - step-importance:: Ensures operational integrity.  
  - step-result:: Stable IP communication.  
  - step-pitfalls:: Ignoring subnet exhaustion.  
  - step-traceability:: VPC Flow Logs and CloudWatch.  
  - step-example:: Alert on IP usage > 80%.

### Reference

[[AWS]] - [[VPC and IP Addressing Guide]]  
[[IETF]] - [[RFC 1918]]

### Glossary

[[IPv4]]: 32-bit address format using dotted decimal.  
[[IPv6]]: 128-bit address format using hexadecimal.  
[[CIDR]]: Classless Inter-Domain Routing notation for IP blocks.

### Concepts

[[CIDR and Subnetting]]  
[[Security Controls in VPC]]  
[[Governance and Monitoring]]  
[[Resilience Testing]]  
[[Peering Connection Planning]]
___
