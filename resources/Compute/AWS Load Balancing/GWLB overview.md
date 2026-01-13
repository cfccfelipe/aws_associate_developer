---
title: GWLB overview
type: concept
importance: medium
complexity: medium
priority: NaN
urgency: medium
category: AWS Compute
status:
  - open
  - important
phase: draft
version: 0.1
last_review: 2025-09-13
tags:
  - "#topic"
  - "#gwlb"
  - "#loadbalancing"
  - "#networkappliances"
audience:
  - cloud architect
  - network security engineer
moc: AWS Load Balancing
moc_reason: part_of
moc_strength: medium
previous: "[[NLB overview]]"
next: "[[EBS portfolio]]"
next_reason: part_of
created_date: 2025-09-13
created_time: 15:29
t_step-name:
  - Deploy appliance fleet
  - Create GWLB and target groups
  - Integrate with VPC endpoints
t_step-description:
  - Launch EC2 instances with supported network appliance software.
  - Define target groups for appliances and configure GWLB listeners.
  - Use AWS PrivateLink to connect GWLB to other VPCs.
t_step-importance:
  - Provides inspection capability.
  - Establishes traffic inspection path.
  - Enables centralized inspection across accounts.
t_step-result:
  - Appliances ready for traffic processing.
  - GWLB routes traffic to appliances.
  - Traffic from multiple VPCs inspected centrally.
t_step-pitfalls:
  - Incorrect AMI or instance type selection.
  - Health check misconfiguration.
  - Endpoint policy misconfiguration.
t_step-traceability:
  - Appliance AMI ID, instance logs.
  - Target group ARN, GWLB config.
  - VPC endpoint ID, flow logs.
t_step-example:
  - Deploy firewall AMI in each AZ.
  - TCP listener with GENEVE port 6081.
  - Create GWLB endpoint in spoke VPCs.
t_context: Gateway Load Balancer (GWLB) is an AWS-managed service designed to deploy, scale, and manage third-party virtual network appliances inline with traffic flows. It uses GENEVE encapsulation to transparently insert appliances like firewalls, intrusion detection systems, and deep packet inspection tools into network paths.
t_summary: GWLB acts like a traffic checkpoint in the cloud. It sends network traffic through security or monitoring tools before letting it reach its destination, without changing how the network is set up.
t_element:
  - GENEVE Encapsulation – Wraps traffic for transport to appliances without altering headers.
  - Target Groups – Contain virtual appliances (EC2 instances) for inspection or processing.
  - Elasticity – Scales appliances automatically based on demand.
  - Health Checks – Monitors appliance availability.
  - Integration with VPC Endpoints – Uses AWS PrivateLink for cross-VPC traffic inspection.
  - GLCU – Gateway Load Balancer Capacity Units measure throughput and processing.
t_case_of_use:
  - Deploy virtual firewalls for centralized security inspection.
  - Insert IDS/IPS appliances into multi-VPC architectures.
  - Perform deep packet inspection for compliance or monitoring.
t_example: A financial services company uses GWLB to route all inter-VPC traffic through a fleet of intrusion detection appliances before allowing it to reach sensitive workloads.
t_choice: Use GWLB when inline network inspection or processing is required.
t_judgment: Decide between GWLB and NLB based on need for appliance insertion vs direct routing.
t_alternative: Use Transit Gateway with route table inspection for simpler routing without inline appliances.
t_insight: GWLB enables transparent, scalable insertion of network appliances into traffic flows.
t_lesson: GENEVE encapsulation preserves packet integrity while enabling inspection.
t_best_practice:
  - Use multiple AZs for appliance redundancy.
  - Monitor GLCU usage to right-size appliance fleets.
  - Integrate with AWS Firewall Manager for centralized policy control.
t_pitfall:
  - Misconfigured routing can bypass appliances.
  - Unsupported appliance types may not handle GENEVE encapsulation.
  - Overlooking GLCU limits can cause performance bottlenecks.
t_results:
  - Centralized, scalable network inspection.
  - Improved security posture without complex network changes.
  - Transparent integration with existing VPC architectures.
t_challenge:
  - Ensuring appliance compatibility with GENEVE.
  - Designing routing to avoid traffic loops.
  - Balancing inspection depth with latency requirements.
---

### Context

context:: Gateway Load Balancer (GWLB) is an AWS-managed service designed to deploy, scale, and manage third-party virtual network appliances inline with traffic flows. It uses GENEVE encapsulation to transparently insert appliances like firewalls, intrusion detection systems, and deep packet inspection tools into network paths.

### Summary

summary:: GWLB acts like a traffic checkpoint in the cloud. It sends network traffic through security or monitoring tools before letting it reach its destination, without changing how the network is set up.

### Elements

element:: GENEVE Encapsulation – Wraps traffic for transport to appliances without altering headers.
element:: Target Groups – Contain virtual appliances (EC2 instances) for inspection or processing.
element:: Elasticity – Scales appliances automatically based on demand.
element:: Health Checks – Monitors appliance availability.
element:: Integration with VPC Endpoints – Uses AWS PrivateLink for cross-VPC traffic inspection.
element:: GLCU – Gateway Load Balancer Capacity Units measure throughput and processing.

### Cases of Use

case_of_use:: Deploy virtual firewalls for centralized security inspection.
case_of_use:: Insert IDS/IPS appliances into multi-VPC architectures.
case_of_use:: Perform deep packet inspection for compliance or monitoring.

example:: A financial services company uses GWLB to route all inter-VPC traffic through a fleet of intrusion detection appliances before allowing it to reach sensitive workloads.

### Decision-Making

choice:: Use GWLB when inline network inspection or processing is required.
judgment:: Decide between GWLB and NLB based on need for appliance insertion vs direct routing.
alternative:: Use Transit Gateway with route table inspection for simpler routing without inline appliances.

### Takeaways

insight:: GWLB enables transparent, scalable insertion of network appliances into traffic flows.
lesson:: GENEVE encapsulation preserves packet integrity while enabling inspection.

### Best Practices

best_practice:: Use multiple AZs for appliance redundancy.
best_practice:: Monitor GLCU usage to right-size appliance fleets.
best_practice:: Integrate with AWS Firewall Manager for centralized policy control.

### Pitfalls

pitfall:: Misconfigured routing can bypass appliances.
pitfall:: Unsupported appliance types may not handle GENEVE encapsulation.
pitfall:: Overlooking GLCU limits can cause performance bottlenecks.

### Expected Results

results:: Centralized, scalable network inspection.
results:: Improved security posture without complex network changes.
results:: Transparent integration with existing VPC architectures.

### Challenges

challenge:: Ensuring appliance compatibility with GENEVE.
challenge:: Designing routing to avoid traffic loops.
challenge:: Balancing inspection depth with latency requirements.

### Steps Workflow

- step-name:: Deploy appliance fleet
  - step-description:: Launch EC2 instances with supported network appliance software.
  - step-importance:: Provides inspection capability.
  - step-result:: Appliances ready for traffic processing.
  - step-pitfalls:: Incorrect AMI or instance type selection.
  - step-traceability:: Appliance AMI ID, instance logs.
  - step-example:: Deploy firewall AMI in each AZ.

- step-name:: Create GWLB and target groups
  - step-description:: Define target groups for appliances and configure GWLB listeners.
  - step-importance:: Establishes traffic inspection path.
  - step-result:: GWLB routes traffic to appliances.
  - step-pitfalls:: Health check misconfiguration.
  - step-traceability:: Target group ARN, GWLB config.
  - step-example:: TCP listener with GENEVE port 6081.

- step-name:: Integrate with VPC endpoints
  - step-description:: Use AWS PrivateLink to connect GWLB to other VPCs.
  - step-importance:: Enables centralized inspection across accounts.
  - step-result:: Traffic from multiple VPCs inspected centrally.
  - step-pitfalls:: Endpoint policy misconfiguration.
  - step-traceability:: VPC endpoint ID, flow logs.
  - step-example:: Create GWLB endpoint in spoke VPCs.

### Reference

[[AWS Docs]] - [[Gateway Load Balancer Overview]]

### Glossary

[[GWLB]]: Gateway Load Balancer for inline network appliance scaling  
[[GENEVE]]: Generic Network Virtualization Encapsulation protocol  
[[GLCU]]: Gateway Load Balancer Capacity Unit, throughput measurement

### Concepts

[[Inline traffic inspection]]  
[[Network appliance scaling]]  
[[Hybrid security architectures]]
