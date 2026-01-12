---
title: NAT Gateway and Instance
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
  - "#nat"
  - "#connectivity"
  - "#vpc"
audience:
  - CloudArchitect
  - NetworkEngineer
  - SecurityEngineer
moc: VPC Connectivity Services
moc_reason: starter
moc_strength: core
previous: "[[AWS Client VPN]]"
next: "[[AWS Transit Gateway]]"
next_reason: alternative_to
created_date: 2025-09-10
created_time: 17:54
t_step-name:
  - Identify Outbound Access Needs
  - Choose NAT Type
  - Deploy NAT
  - Update Route Tables
  - Monitor and Optimize
t_step-description:
  - Determine which private resources require internet access.
  - Select between NAT Gateway and NAT Instance.
  - Create NAT in public subnet with Elastic IP.
  - Point private subnet default route to NAT.
  - Track usage, latency, and costs.
t_step-importance:
  - Ensures NAT deployment is justified.
  - Aligns solution with operational and cost goals.
  - Enables outbound routing.
  - Directs outbound traffic correctly.
  - Maintains performance and budget control.
t_step-result:
  - Access requirement list.
  - NAT type decision.
  - NAT operational.
  - Functional outbound access.
  - Tuned NAT configuration.
t_step-pitfalls:
  - Over-provisioning NAT capacity.
  - Choosing NAT Instance without operational support.
  - Wrong subnet or missing IGW.
  - Missing route entries.
  - Ignoring CloudWatch alarms.
t_step-traceability:
  - Architecture decision record.
  - Decision log.
  - Terraform/CloudFormation template.
  - Route table audit logs.
  - Monitoring dashboard.
t_step-example:
  - Private EC2s needing OS updates.
  - NAT Gateway for production, NAT Instance for dev.
  - "`aws ec2 create-nat-gateway`"
  - Route 0.0.0.0/0 → NAT Gateway ID.
  - Alert on high connection count.
t_context: NAT (Network Address Translation) Gateways and NAT Instances allow resources in private subnets to access the internet or other AWS services without exposing their private IP addresses. They are essential for patching, updates, and outbound communication from isolated workloads.
t_summary: A NAT Gateway or NAT Instance lets private AWS resources connect out to the internet while staying hidden from incoming connections. The Gateway is managed by AWS and scales automatically; the Instance is self-managed and customizable.
t_element:
  - "[[NAT Gateway]] – AWS-managed, highly available, and scalable NAT service."
  - "[[NAT Instance]] – EC2 instance configured to perform NAT functions."
  - "[[Elastic IP]] – Public IP assigned to NAT for outbound traffic."
  - "[[Route Table]] – Directs private subnet traffic to NAT."
  - "[[Security Groups/NACLs]] – Control traffic to and from NAT."
  - "[[High Availability]] – Multi-AZ deployment for resilience."
t_case_of_use:
  - Allowing private EC2 instances to download updates from the internet.
  - Enabling private workloads to call external APIs securely.
t_example: A private subnet routes 0.0.0.0/0 traffic to a NAT Gateway in a public subnet for outbound internet access.
t_choice: Use NAT Gateway for managed scalability and minimal maintenance.
t_alternative: Use NAT Instance for custom routing, logging, or firewall integration.
t_judgment: Human judgment needed to balance cost, customization, and operational overhead.
t_insight:
  - NAT Gateways are simpler to operate but cost more at scale.
  - NAT Instances offer flexibility but require patching and scaling management.
t_best_practice:
  - Place NAT in a public subnet with an Elastic IP.
  - Use multiple NAT Gateways for multi-AZ resilience.
  - Monitor traffic and costs with VPC Flow Logs and CloudWatch.
t_pitfall:
  - Single NAT Gateway in one AZ creates a single point of failure.
  - Misconfigured route tables preventing outbound access.
t_results:
  - Secure outbound internet access for private subnets.
  - Reduced attack surface compared to public-facing resources.
t_challenge:
  - Managing NAT Instance lifecycle and performance tuning.
  - Controlling costs for high-volume NAT Gateway traffic.
---

### Context

context:: NAT (Network Address Translation) Gateways and NAT Instances allow resources in private subnets to access the internet or other AWS services without exposing their private IP addresses. They are essential for patching, updates, and outbound communication from isolated workloads.

### Summary

summary:: A NAT Gateway or NAT Instance lets private AWS resources connect out to the internet while staying hidden from incoming connections. The Gateway is managed by AWS and scales automatically; the Instance is self-managed and customizable.

### Elements

element:: [[NAT Gateway]] – AWS-managed, highly available, and scalable NAT service.  
element:: [[NAT Instance]] – EC2 instance configured to perform NAT functions.  
element:: [[Elastic IP]] – Public IP assigned to NAT for outbound traffic.  
element:: [[Route Table]] – Directs private subnet traffic to NAT.  
element:: [[Security Groups/NACLs]] – Control traffic to and from NAT.  
element:: [[High Availability]] – Multi-AZ deployment for resilience.

### Cases of Use

case_of_use:: Allowing private EC2 instances to download updates from the internet.  
case_of_use:: Enabling private workloads to call external APIs securely.

example:: A private subnet routes 0.0.0.0/0 traffic to a NAT Gateway in a public subnet for outbound internet access.

### Decision-Making

choice:: Use NAT Gateway for managed scalability and minimal maintenance.  
alternative:: Use NAT Instance for custom routing, logging, or firewall integration.  
judgment:: Human judgment needed to balance cost, customization, and operational overhead.

### Takeaways

insight:: NAT Gateways are simpler to operate but cost more at scale.  
insight:: NAT Instances offer flexibility but require patching and scaling management.

### Best Practices

best_practice:: Place NAT in a public subnet with an Elastic IP.  
best_practice:: Use multiple NAT Gateways for multi-AZ resilience.  
best_practice:: Monitor traffic and costs with VPC Flow Logs and CloudWatch.

### Pitfalls

pitfall:: Single NAT Gateway in one AZ creates a single point of failure.  
pitfall:: Misconfigured route tables preventing outbound access.

### Expected Results

results:: Secure outbound internet access for private subnets.  
results:: Reduced attack surface compared to public-facing resources.

### Challenges

challenge:: Managing NAT Instance lifecycle and performance tuning.  
challenge:: Controlling costs for high-volume NAT Gateway traffic.

### Steps Workflow

- step-name:: Identify Outbound Access Needs  
  - step-description:: Determine which private resources require internet access.  
  - step-importance:: Ensures NAT deployment is justified.  
  - step-result:: Access requirement list.  
  - step-pitfalls:: Over-provisioning NAT capacity.  
  - step-traceability:: Architecture decision record.  
  - step-example:: Private EC2s needing OS updates.

- step-name:: Choose NAT Type  
  - step-description:: Select between NAT Gateway and NAT Instance.  
  - step-importance:: Aligns solution with operational and cost goals.  
  - step-result:: NAT type decision.  
  - step-pitfalls:: Choosing NAT Instance without operational support.  
  - step-traceability:: Decision log.  
  - step-example:: NAT Gateway for production, NAT Instance for dev.

- step-name:: Deploy NAT  
  - step-description:: Create NAT in public subnet with Elastic IP.  
  - step-importance:: Enables outbound routing.  
  - step-result:: NAT operational.  
  - step-pitfalls:: Wrong subnet or missing IGW.  
  - step-traceability:: Terraform/CloudFormation template.  
  - step-example:: `aws ec2 create-nat-gateway`

- step-name:: Update Route Tables  
  - step-description:: Point private subnet default route to NAT.  
  - step-importance:: Directs outbound traffic correctly.  
  - step-result:: Functional outbound access.  
  - step-pitfalls:: Missing route entries.  
  - step-traceability:: Route table audit logs.  
  - step-example:: Route 0.0.0.0/0 → NAT Gateway ID.

- step-name:: Monitor and Optimize  
  - step-description:: Track usage, latency, and costs.  
  - step-importance:: Maintains performance and budget control.  
  - step-result:: Tuned NAT configuration.  
  - step-pitfalls:: Ignoring CloudWatch alarms.  
  - step-traceability:: Monitoring dashboard.  
  - step-example:: Alert on high connection count.

### Reference

[[AWS]] - [[NAT Gateway Documentation]]  
[[AWS]] - [[VPC Routing Guide]]

### Glossary

[[NAT Gateway]]: AWS-managed service for outbound internet access from private subnets.  
[[NAT Instance]]: EC2 instance configured to perform NAT functions.  
[[Elastic IP]]: Static public IP for AWS resources.

### Concepts

[[AWS Transit Gateway]]  
[[VPC Connectivity Services]]  
[[Security Controls in VPC]]  
[[Governance and Monitoring]]  
[[Cost Optimization]]
___
