---
title: VPC Peering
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
  - "#peering"
  - "#routing"
  - "#connectivity"
audience:
  - CloudArchitect
  - NetworkEngineer
  - DevOpsEngineer
moc: VPC Connectivity Services
moc_reason: starter
moc_strength: core
previous: "[[Interface Endpoints]]"
next: "[[AWS Direct Connect]]"
next_reason: alternative_to
created_date: 2025-09-10
created_time: 17:43
t_step-name:
  - Plan CIDR Allocation
  - Create Peering Connection
  - Update Route Tables
  - Configure Security Groups
t_step-description:
  - Ensure VPCs have non-overlapping IP ranges.
  - Initiate peering via AWS Console or CLI.
  - Add routes to enable traffic between VPCs.
  - Allow traffic between peered resources.
t_step-importance:
  - Prevents routing conflicts.
  - Establishes the link.
  - Enables communication.
  - Enforces access control.
t_step-result:
  - Valid CIDR plan.
  - Peering connection active.
  - Functional routing.
  - Secure communication.
t_step-pitfalls:
  - Overlapping blocks block peering.
  - Wrong account or region selection.
  - Missing or incorrect route entries.
  - Overly permissive rules.
t_step-traceability:
  - IPAM documentation.
  - Peering request logs.
  - Route table audit logs.
  - SG change history.
t_step-example:
  - "VPC A: 10.0.0.0/16, VPC B: 10.1.0.0/16."
  - "`aws ec2 create-vpc-peering-connection`"
  - Route 10.1.0.0/16 via pcx-12345678.
  - Allow TCP 443 from peered CIDR.
t_context: VPC Peering enables private routing between two Virtual Private Clouds using AWS infrastructure. It allows resources in different VPCs to communicate securely without traversing the public internet. It’s ideal for simple, point-to-point connectivity across accounts or regions.
t_summary: VPC Peering is a way to link two AWS networks so they can talk to each other privately. It doesn’t use the internet and works across accounts or regions. It’s good for simple connections but doesn’t support transitive routing.
t_element:
  - "[[VPC Peering Connection]] – The link between two VPCs."
  - "[[Route Tables]] – Define traffic paths between VPCs."
  - "[[Security groups]] – Control traffic between peered resources."
  - "[[CIDR Blocks]] – Must not overlap between VPCs."
  - "[[Cross-Account Peering]] – Allows peering between different AWS accounts."
  - "[[Inter-Region Peering]] – Connects VPCs across AWS regions."
t_case_of_use:
  - Connecting a shared services VPC to multiple application VPCs.
  - Linking VPCs in different accounts for internal API communication.
t_example: A company peers its logging VPC with its analytics VPC to allow secure data transfer.
t_choice: Use peering for simple, direct VPC-to-VPC communication.
t_alternative: Use Transit Gateway for many-to-many or scalable routing.
t_judgment: Human judgment needed to manage route tables and avoid transitive routing assumptions.
t_insight:
  - VPC Peering is simple and cost-effective for direct links.
  - It does not support transitive routing or centralized control.
t_best_practice:
  - Use non-overlapping CIDR blocks to avoid routing conflicts.
  - Tag peering connections for audit and cost tracking.
  - Monitor traffic with VPC Flow Logs.
t_pitfall:
  - Assuming peering supports transitive routing.
  - Overlooking route table updates after peering setup.
t_results:
  - Secure, private communication between VPCs.
  - Reduced reliance on public internet or NAT gateways.
t_challenge:
  - Scaling peering connections across many VPCs.
  - Managing route propagation manually.
---

### Context

context:: VPC Peering enables private routing between two Virtual Private Clouds using AWS infrastructure. It allows resources in different VPCs to communicate securely without traversing the public internet. It’s ideal for simple, point-to-point connectivity across accounts or regions.

### Summary

summary:: VPC Peering is a way to link two AWS networks so they can talk to each other privately. It doesn’t use the internet and works across accounts or regions. It’s good for simple connections but doesn’t support transitive routing.

### Elements

element:: [[VPC Peering Connection]] – The link between two VPCs.  
element:: [[Route Tables]] – Define traffic paths between VPCs.  
element:: [[Security groups]] – Control traffic between peered resources.  
element:: [[CIDR Blocks]] – Must not overlap between VPCs.  
element:: [[Cross-Account Peering]] – Allows peering between different AWS accounts.  
element:: [[Inter-Region Peering]] – Connects VPCs across AWS regions.

### Cases of Use

case_of_use:: Connecting a shared services VPC to multiple application VPCs.  
case_of_use:: Linking VPCs in different accounts for internal API communication.

example:: A company peers its logging VPC with its analytics VPC to allow secure data transfer.

### Decision-Making

choice:: Use peering for simple, direct VPC-to-VPC communication.  
alternative:: Use Transit Gateway for many-to-many or scalable routing.  
judgment:: Human judgment needed to manage route tables and avoid transitive routing assumptions.

### Takeaways

insight:: VPC Peering is simple and cost-effective for direct links.  
insight:: It does not support transitive routing or centralized control.

### Best Practices

best_practice:: Use non-overlapping CIDR blocks to avoid routing conflicts.  
best_practice:: Tag peering connections for audit and cost tracking.  
best_practice:: Monitor traffic with VPC Flow Logs.

### Pitfalls

pitfall:: Assuming peering supports transitive routing.  
pitfall:: Overlooking route table updates after peering setup.

### Expected Results

results:: Secure, private communication between VPCs.  
results:: Reduced reliance on public internet or NAT gateways.

### Challenges

challenge:: Scaling peering connections across many VPCs.  
challenge:: Managing route propagation manually.

### Steps Workflow

- step-name:: Plan CIDR Allocation  
  - step-description:: Ensure VPCs have non-overlapping IP ranges.  
  - step-importance:: Prevents routing conflicts.  
  - step-result:: Valid CIDR plan.  
  - step-pitfalls:: Overlapping blocks block peering.  
  - step-traceability:: IPAM documentation.  
  - step-example:: VPC A: 10.0.0.0/16, VPC B: 10.1.0.0/16.

- step-name:: Create Peering Connection  
  - step-description:: Initiate peering via AWS Console or CLI.  
  - step-importance:: Establishes the link.  
  - step-result:: Peering connection active.  
  - step-pitfalls:: Wrong account or region selection.  
  - step-traceability:: Peering request logs.  
  - step-example:: `aws ec2 create-vpc-peering-connection`

- step-name:: Update Route Tables  
  - step-description:: Add routes to enable traffic between VPCs.  
  - step-importance:: Enables communication.  
  - step-result:: Functional routing.  
  - step-pitfalls:: Missing or incorrect route entries.  
  - step-traceability:: Route table audit logs.  
  - step-example:: Route 10.1.0.0/16 via pcx-12345678.

- step-name:: Configure Security Groups  
  - step-description:: Allow traffic between peered resources.  
  - step-importance:: Enforces access control.  
  - step-result:: Secure communication.  
  - step-pitfalls:: Overly permissive rules.  
  - step-traceability:: SG change history.  
  - step-example:: Allow TCP 443 from peered CIDR.

### Reference

[[AWS]] - [[VPC Peering Guide]]  
[[AWS]] - [[Inter-Region Peering Documentation]]

### Glossary

[[VPC Peering]]: A private connection between two VPCs.  
[[CIDR Block]]: IP range assigned to a VPC.  
[[Route Table]]: Defines traffic paths in a VPC.

### Concepts

[[AWS Direct Connect]]  
[[Transit Gateway]]  
[[PrivateLink]]  
[[Peering Connection Planning]]  
[[Security Controls in VPC]]
___
