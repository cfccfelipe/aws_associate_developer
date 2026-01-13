---
title: ENI attributes
type: concept
importance: high
complexity: medium
priority: NaN
urgency: medium
category: AWS Compute
status:
  - open
  - mark
phase: draft
version: 0.1
last_review: 2025-09-13
tags:
  - "#topic"
  - "#eni"
  - "#network"
  - "#ec2"
audience:
  - cloud architect
  - network engineer
moc: AWS Compute Network
moc_reason: part_of
moc_strength: strong
previous: "[[Security groups]]"
next: "[[Session Manager]]"
next_reason: used_in
created_date: 2025-09-13
created_time: 15:15
t_step-name:
  - Define IP and access needs
  - Create and configure ENI
  - Attach ENI to instance
t_step-description:
  - Determine public/private IPs, Elastic IPs, and IPv6 requirements.
  - Use AWS Console or CLI to define attributes and attach security groups.
  - Bind ENI to EC2 instance and validate connectivity.
t_step-importance:
  - Aligns ENI to workload connectivity.
  - Establishes network identity and rules.
  - Activates network configuration.
t_step-result:
  - Clear ENI configuration.
  - ENI ready for attachment.
  - Instance reachable with defined IPs and rules.
t_step-pitfalls:
  - Overlooking dual-stack needs.
  - Missing security group or IP conflict.
  - Wrong device index or instance type mismatch.
t_step-traceability:
  - Network design doc.
  - ENI ID, creation logs.
  - Instance metadata, ENI logs.
t_step-example:
  - Assign Elastic IP to public-facing ENI.
  - "`aws ec2 create-network-interface --subnet-id subnet-123 --groups sg-456`"
  - Attach ENI to `i-abcdef123456` with device index 1.
t_context: Elastic Network Interfaces (ENIs) are the core networking components of EC2 instances. They define IP addressing, security groups, and connectivity behavior. Understanding ENI attributes is essential for configuring access, managing failover, and implementing scalable network architectures.
t_summary: ENIs are like network cards for your cloud computers. They decide what IP addresses and security rules your machine uses to talk to other systems.
t_element:
  - Primary IPv4 – Main IP address assigned at launch.
  - Secondary IPv4 – Additional IPs for multi-IP configurations.
  - Elastic IP – Static public IP mapped to ENI.
  - IPv6 – Optional address for dual-stack networking.
  - MAC Address – Unique hardware identifier for ENI.
  - Security Groups – Firewall rules attached to ENI.
  - Source/Destination Check – Flag that controls routing behavior.
  - Description – Metadata field for tagging and documentation.
t_case_of_use:
  - Assign multiple IPs to a single EC2 for hosting multiple services.
  - Use Elastic IP for consistent public access across instance stops.
  - Disable source/destination check for NAT or routing instances.
t_example: A NAT instance disables source/destination check and uses an ENI with Elastic IP to route traffic from private subnets.
t_choice: Define IP strategy based on public/private access needs.
t_judgment: Decide whether to use multiple ENIs for separation of traffic.
t_alternative: Use AWS PrivateLink or Transit Gateway for advanced routing.
t_insight: ENIs control how EC2 instances connect and are reached.
t_lesson: Proper ENI configuration improves security, scalability, and fault tolerance.
t_best_practice:
  - Use descriptive tags and metadata for ENI tracking.
  - Assign Elastic IPs to preserve public access across lifecycle events.
  - Audit security group associations regularly.
t_pitfall:
  - Misconfigured source/destination check breaks routing.
  - Overlapping IPs cause connectivity issues.
  - Unused ENIs may incur charges if attached to resources.
t_results:
  - EC2 instances have predictable and secure network behavior.
  - IP addressing aligns with architecture and access policies.
  - Easier troubleshooting and documentation via metadata.
t_challenge:
  - Managing ENI lifecycle across scaling events.
  - Coordinating IP assignments in multi-AZ deployments.
  - Ensuring security group consistency across interfaces.
---

### Context

context:: Elastic Network Interfaces (ENIs) are the core networking components of EC2 instances. They define IP addressing, security groups, and connectivity behavior. Understanding ENI attributes is essential for configuring access, managing failover, and implementing scalable network architectures.

### Summary

summary:: ENIs are like network cards for your cloud computers. They decide what IP addresses and security rules your machine uses to talk to other systems.

### Elements

element:: Primary IPv4 – Main IP address assigned at launch.
element:: Secondary IPv4 – Additional IPs for multi-IP configurations.
element:: Elastic IP – Static public IP mapped to ENI.
element:: IPv6 – Optional address for dual-stack networking.
element:: MAC Address – Unique hardware identifier for ENI.
element:: Security Groups – Firewall rules attached to ENI.
element:: Source/Destination Check – Flag that controls routing behavior.
element:: Description – Metadata field for tagging and documentation.

### Cases of Use

case_of_use:: Assign multiple IPs to a single EC2 for hosting multiple services.
case_of_use:: Use Elastic IP for consistent public access across instance stops.
case_of_use:: Disable source/destination check for NAT or routing instances.

example:: A NAT instance disables source/destination check and uses an ENI with Elastic IP to route traffic from private subnets.

### Decision-Making

choice:: Define IP strategy based on public/private access needs.
judgment:: Decide whether to use multiple ENIs for separation of traffic.
alternative:: Use AWS PrivateLink or Transit Gateway for advanced routing.

### Takeaways

insight:: ENIs control how EC2 instances connect and are reached.
lesson:: Proper ENI configuration improves security, scalability, and fault tolerance.

### Best Practices

best_practice:: Use descriptive tags and metadata for ENI tracking.
best_practice:: Assign Elastic IPs to preserve public access across lifecycle events.
best_practice:: Audit security group associations regularly.

### Pitfalls

pitfall:: Misconfigured source/destination check breaks routing.
pitfall:: Overlapping IPs cause connectivity issues.
pitfall:: Unused ENIs may incur charges if attached to resources.

### Expected Results

results:: EC2 instances have predictable and secure network behavior.
results:: IP addressing aligns with architecture and access policies.
results:: Easier troubleshooting and documentation via metadata.

### Challenges

challenge:: Managing ENI lifecycle across scaling events.
challenge:: Coordinating IP assignments in multi-AZ deployments.
challenge:: Ensuring security group consistency across interfaces.

### Steps Workflow

- step-name:: Define IP and access needs
  - step-description:: Determine public/private IPs, Elastic IPs, and IPv6 requirements.
  - step-importance:: Aligns ENI to workload connectivity.
  - step-result:: Clear ENI configuration.
  - step-pitfalls:: Overlooking dual-stack needs.
  - step-traceability:: Network design doc.
  - step-example:: Assign Elastic IP to public-facing ENI.

- step-name:: Create and configure ENI
  - step-description:: Use AWS Console or CLI to define attributes and attach security groups.
  - step-importance:: Establishes network identity and rules.
  - step-result:: ENI ready for attachment.
  - step-pitfalls:: Missing security group or IP conflict.
  - step-traceability:: ENI ID, creation logs.
  - step-example:: `aws ec2 create-network-interface --subnet-id subnet-123 --groups sg-456`

- step-name:: Attach ENI to instance
  - step-description:: Bind ENI to EC2 instance and validate connectivity.
  - step-importance:: Activates network configuration.
  - step-result:: Instance reachable with defined IPs and rules.
  - step-pitfalls:: Wrong device index or instance type mismatch.
  - step-traceability:: Instance metadata, ENI logs.
  - step-example:: Attach ENI to `i-abcdef123456` with device index 1.

### Reference

[[AWS Docs]] - [[Elastic Network Interfaces Overview]]

### Glossary

[[ENI]]: Elastic Network Interface, defines IP and security group for EC2  
[[Elastic IP]]: Static public IP address in AWS  
[[Source/Destination Check]]: Routing control flag for EC2 instances

### Concepts

[[Network interface management]]  
[[IP addressing strategy]]  
[[Security group association]]
