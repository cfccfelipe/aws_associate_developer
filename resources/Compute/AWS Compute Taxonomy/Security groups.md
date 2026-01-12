---
title: Security groups
type: concept
importance: high
complexity: medium
priority: NaN
urgency: high
category: AWS Compute
status:
  - open
  - done
phase: draft
version: 0.1
last_review: 2025-09-13
tags:
  - "#topic"
  - "#security"
  - "#network"
  - "#ec2"
audience:
  - cloud architect
  - security engineer
moc: AWS Compute Taxonomy
moc_reason: used_in
moc_strength: core
previous: "[[Bare metal vs host]]"
next: "[[ENI attributes]]"
next_reason: part_of
created_date: 2025-09-13
created_time: 15:14
t_step-name:
  - Define access requirements
  - Create security group
  - Attach to ENI
t_step-description:
  - Identify ports, protocols, and source/destination IPs needed.
  - Use AWS Console or CLI to define rules and tags.
  - Associate security group with EC2 network interface.
t_step-importance:
  - Aligns rules to application needs.
  - Establishes traffic control perimeter.
  - Activates rule enforcement.
t_step-result:
  - Clear rule set.
  - Security group ready for use.
  - Instance protected by defined rules.
t_step-pitfalls:
  - Overlooking internal service dependencies.
  - Misconfigured CIDR or protocol.
  - Wrong ENI or missing association.
t_step-traceability:
  - Architecture and security documentation.
  - Security group ID, creation logs.
  - ENI metadata, SG association logs.
t_step-example:
  - Allow TCP 443 from ALB CIDR block.
  - "`aws ec2 create-security-group --group-name web-sg`"
  - Attach `web-sg` to `eni-12345678`
t_context: Security groups are virtual firewalls attached to Elastic Network Interfaces (ENIs) in AWS. They define inbound and outbound traffic rules for EC2 instances and other resources. Understanding their configuration is essential for enforcing least privilege, securing workloads, and enabling controlled connectivity.
t_summary: Security groups are rules that decide what kind of internet traffic can go in and out of your cloud computers. They help keep your apps safe by only allowing the connections you want.
t_element:
  - Inbound Rules – Define allowed incoming traffic by protocol, port, and source.
  - Outbound Rules – Define allowed outgoing traffic by protocol, port, and destination.
  - ENI Association – Security groups are attached to network interfaces.
  - Stateful – Automatically allows return traffic for allowed requests.
  - Elastic IP – Public IPs can be controlled via security groups.
  - Source/Destination Check – Optional flag affecting routing behavior.
t_case_of_use:
  - Restrict SSH access to EC2 from specific IP ranges.
  - Allow HTTPS traffic to a web server while blocking other ports.
  - Enable internal communication between instances in a private subnet.
t_example: A backend EC2 instance only allows inbound traffic from an ALB on port 443 and blocks all other sources.
t_choice: Define rules based on application ports and trusted sources.
t_judgment: Decide whether to use security groups or NACLs for specific control needs.
t_alternative: Use NACLs for stateless, subnet-level control.
t_insight: Security groups enforce stateful, instance-level traffic control.
t_lesson: Misconfigured rules can expose services or block critical access.
t_best_practice:
  - Use least privilege—only open required ports and sources.
  - Group instances by function and assign shared security groups.
  - Document rule changes and review regularly.
t_pitfall:
  - Opening wide IP ranges (e.g., 0.0.0.0/0) without justification.
  - Forgetting to allow return traffic for outbound connections.
  - Overlapping rules causing unintended access.
t_results:
  - EC2 instances are reachable only through approved paths.
  - Reduced attack surface and improved compliance.
  - Easier troubleshooting via clear rule definitions.
t_challenge:
  - Managing rule sprawl across environments.
  - Balancing access needs with security posture.
  - Auditing changes and maintaining traceability.
---

### Context

context:: Security groups are virtual firewalls attached to Elastic Network Interfaces (ENIs) in AWS. They define inbound and outbound traffic rules for EC2 instances and other resources. Understanding their configuration is essential for enforcing least privilege, securing workloads, and enabling controlled connectivity.

### Summary

summary:: Security groups are rules that decide what kind of internet traffic can go in and out of your cloud computers. They help keep your apps safe by only allowing the connections you want.

### Elements

element:: Inbound Rules – Define allowed incoming traffic by protocol, port, and source.
element:: Outbound Rules – Define allowed outgoing traffic by protocol, port, and destination.
element:: ENI Association – Security groups are attached to network interfaces.
element:: Stateful – Automatically allows return traffic for allowed requests.
element:: Elastic IP – Public IPs can be controlled via security groups.
element:: Source/Destination Check – Optional flag affecting routing behavior.

### Cases of Use

case_of_use:: Restrict SSH access to EC2 from specific IP ranges.
case_of_use:: Allow HTTPS traffic to a web server while blocking other ports.
case_of_use:: Enable internal communication between instances in a private subnet.

example:: A backend EC2 instance only allows inbound traffic from an ALB on port 443 and blocks all other sources.

### Decision-Making

choice:: Define rules based on application ports and trusted sources.
judgment:: Decide whether to use security groups or NACLs for specific control needs.
alternative:: Use NACLs for stateless, subnet-level control.

### Takeaways

insight:: Security groups enforce stateful, instance-level traffic control.
lesson:: Misconfigured rules can expose services or block critical access.

### Best Practices

best_practice:: Use least privilege—only open required ports and sources.
best_practice:: Group instances by function and assign shared security groups.
best_practice:: Document rule changes and review regularly.

### Pitfalls

pitfall:: Opening wide IP ranges (e.g., 0.0.0.0/0) without justification.
pitfall:: Forgetting to allow return traffic for outbound connections.
pitfall:: Overlapping rules causing unintended access.

### Expected Results

results:: EC2 instances are reachable only through approved paths.
results:: Reduced attack surface and improved compliance.
results:: Easier troubleshooting via clear rule definitions.

### Challenges

challenge:: Managing rule sprawl across environments.
challenge:: Balancing access needs with security posture.
challenge:: Auditing changes and maintaining traceability.

### Steps Workflow

- step-name:: Define access requirements
  - step-description:: Identify ports, protocols, and source/destination IPs needed.
  - step-importance:: Aligns rules to application needs.
  - step-result:: Clear rule set.
  - step-pitfalls:: Overlooking internal service dependencies.
  - step-traceability:: Architecture and security documentation.
  - step-example:: Allow TCP 443 from ALB CIDR block.

- step-name:: Create security group
  - step-description:: Use AWS Console or CLI to define rules and tags.
  - step-importance:: Establishes traffic control perimeter.
  - step-result:: Security group ready for use.
  - step-pitfalls:: Misconfigured CIDR or protocol.
  - step-traceability:: Security group ID, creation logs.
  - step-example:: `aws ec2 create-security-group --group-name web-sg`

- step-name:: Attach to ENI
  - step-description:: Associate security group with EC2 network interface.
  - step-importance:: Activates rule enforcement.
  - step-result:: Instance protected by defined rules.
  - step-pitfalls:: Wrong ENI or missing association.
  - step-traceability:: ENI metadata, SG association logs.
  - step-example:: Attach `web-sg` to `eni-12345678`

### Reference

[[AWS Docs]] - [[Security Groups Overview]]

### Glossary

[[Security Group]]: Virtual firewall controlling traffic to AWS resources  
[[ENI]]: Elastic Network Interface, network identity for EC2  
[[Stateful]]: Automatically allows return traffic for allowed requests

### Concepts

[[Network segmentation]]  
[[Least privilege access]]  
[[Traffic control policies]]
