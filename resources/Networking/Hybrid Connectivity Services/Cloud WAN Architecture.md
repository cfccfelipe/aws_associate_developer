---
title: Cloud WAN Architecture
type: concept
importance: high
complexity: high
priority: NaN
urgency: medium
category: AWS Networking & Content Delivery
moc: Hybrid Connectivity Services
moc_reason: starter
moc_strength: core
status:
  - open
  - mark
phase: draft
version: 0.1
last_review: 2025-09-10
tags:
  - "#topic"
  - "#cloudwan"
  - "#sdwan"
  - "#hybridconnectivity"
  - "#globalnetworking"
audience:
  - CloudArchitect
  - NetworkEngineer
  - HybridConnectivityLead
previous: "[[Performance Benchmarking]]"
next: "[[Service Discovery with Cloud Map]]"
next_reason: applies_to
created_date: 2025-09-10
created_time: 15:26
t_step-name:
  - Design Core Network and Segments
  - Create Core Network Policy
  - Attach Resources
  - Monitor and Optimize
t_step-description:
  - Define logical topology and isolation requirements.
  - Define routing, security, and attachment rules.
  - Connect VPCs, VPNs, and Direct Connect links.
  - Track performance and adjust policies.
t_step-importance:
  - Ensures secure and scalable architecture.
  - Centralizes control.
  - Establishes connectivity.
  - Maintains efficiency and security.
t_step-result:
  - Core network design document.
  - Policy ready for deployment.
  - Attached resources in core network.
  - Optimized global network.
t_step-pitfalls:
  - Overlapping CIDRs across segments.
  - Missing routes for critical services.
  - Incorrect attachment to wrong segment.
  - Ignoring traffic anomalies.
t_step-traceability:
  - Architecture repository.
  - Policy version history.
  - Attachment logs.
  - CloudWatch dashboards.
t_step-example:
  - Segments for prod, dev, and partner networks.
  - Allow prod segment to access shared services.
  - Attach us-east-1 VPC to prod segment.
  - Adjust routing to reduce latency for APAC users.
t_context: AWS Cloud WAN is a managed wide-area networking service that connects VPCs, on-premises data centers, and branch offices through a unified global network. It simplifies SD-WAN deployment, centralizes policy management, and integrates with AWS Transit Gateway and Direct Connect.
t_summary: Cloud WAN lets you design and operate a global SD-WAN with AWS as the backbone, combining multiple connectivity types into a single, centrally managed network.
t_element:
  - "[[Core Network]] – Logical representation of the global network."
  - "[[Core Network Policy]] – Defines routing, segmentation, and security rules."
  - "[[Attachments]] – Connections from VPCs, VPNs, or Direct Connect to the core network."
  - "[[Segments]] – Isolated routing domains for separating environments or tenants."
  - "[[Transit Gateway Integration]] – Connects existing TGWs into the Cloud WAN fabric."
  - "[[Monitoring and Logging]] – CloudWatch and VPC Flow Logs for visibility."
t_case_of_use:
  - Connecting multiple regional VPCs and on-premises sites into a unified network.
  - Enforcing consistent routing and security policies globally.
  - Simplifying hybrid connectivity for multinational enterprises.
t_example: A global retailer uses Cloud WAN to connect stores, regional data centers, and AWS workloads into a single, policy-driven network.
t_choice: Use Cloud WAN for centralized, scalable global networking.
t_alternative: Use standalone Transit Gateways for regional connectivity.
t_judgment: Human judgment needed to balance control, cost, and complexity.
t_insight:
  - Cloud WAN abstracts complex routing into a single policy-driven model.
  - Segmentation allows secure multi-tenant or multi-environment designs.
t_best_practice:
  - Plan segments and routing policies before deployment.
  - Use tags and naming conventions for attachments.
  - Integrate with Direct Connect for predictable performance.
  - Monitor traffic patterns to optimize routing.
t_pitfall:
  - Poor segmentation design leading to unintended traffic exposure.
  - Overcomplicating routing policies without clear need.
t_results:
  - Simplified global network operations.
  - Consistent security and routing across all locations.
t_challenge:
  - Migrating from existing TGW or VPN topologies.
  - Coordinating policy changes across global teams.
---

### Context

context:: AWS Cloud WAN is a managed wide-area networking service that connects VPCs, on-premises data centers, and branch offices through a unified global network. It simplifies SD-WAN deployment, centralizes policy management, and integrates with AWS Transit Gateway and Direct Connect.

### Summary

summary:: Cloud WAN lets you design and operate a global SD-WAN with AWS as the backbone, combining multiple connectivity types into a single, centrally managed network.

### Elements

element:: [[Core Network]] – Logical representation of the global network.  
element:: [[Core Network Policy]] – Defines routing, segmentation, and security rules.  
element:: [[Attachments]] – Connections from VPCs, VPNs, or Direct Connect to the core network.  
element:: [[Segments]] – Isolated routing domains for separating environments or tenants.  
element:: [[Transit Gateway Integration]] – Connects existing TGWs into the Cloud WAN fabric.  
element:: [[Monitoring and Logging]] – CloudWatch and VPC Flow Logs for visibility.

### Cases of Use

case_of_use:: Connecting multiple regional VPCs and on-premises sites into a unified network.  
case_of_use:: Enforcing consistent routing and security policies globally.  
case_of_use:: Simplifying hybrid connectivity for multinational enterprises.

example:: A global retailer uses Cloud WAN to connect stores, regional data centers, and AWS workloads into a single, policy-driven network.

### Decision-Making

choice:: Use Cloud WAN for centralized, scalable global networking.  
alternative:: Use standalone Transit Gateways for regional connectivity.  
judgment:: Human judgment needed to balance control, cost, and complexity.

### Takeaways

insight:: Cloud WAN abstracts complex routing into a single policy-driven model.  
insight:: Segmentation allows secure multi-tenant or multi-environment designs.

### Best Practices

best_practice:: Plan segments and routing policies before deployment.  
best_practice:: Use tags and naming conventions for attachments.  
best_practice:: Integrate with Direct Connect for predictable performance.  
best_practice:: Monitor traffic patterns to optimize routing.

### Pitfalls

pitfall:: Poor segmentation design leading to unintended traffic exposure.  
pitfall:: Overcomplicating routing policies without clear need.

### Expected Results

results:: Simplified global network operations.  
results:: Consistent security and routing across all locations.

### Challenges

challenge:: Migrating from existing TGW or VPN topologies.  
challenge:: Coordinating policy changes across global teams.

### Steps Workflow

- step-name:: Design Core Network and Segments  
  - step-description:: Define logical topology and isolation requirements.  
  - step-importance:: Ensures secure and scalable architecture.  
  - step-result:: Core network design document.  
  - step-pitfalls:: Overlapping CIDRs across segments.  
  - step-traceability:: Architecture repository.  
  - step-example:: Segments for prod, dev, and partner networks.

- step-name:: Create Core Network Policy  
  - step-description:: Define routing, security, and attachment rules.  
  - step-importance:: Centralizes control.  
  - step-result:: Policy ready for deployment.  
  - step-pitfalls:: Missing routes for critical services.  
  - step-traceability:: Policy version history.  
  - step-example:: Allow prod segment to access shared services.

- step-name:: Attach Resources  
  - step-description:: Connect VPCs, VPNs, and Direct Connect links.  
  - step-importance:: Establishes connectivity.  
  - step-result:: Attached resources in core network.  
  - step-pitfalls:: Incorrect attachment to wrong segment.  
  - step-traceability:: Attachment logs.  
  - step-example:: Attach us-east-1 VPC to prod segment.

- step-name:: Monitor and Optimize  
  - step-description:: Track performance and adjust policies.  
  - step-importance:: Maintains efficiency and security.  
  - step-result:: Optimized global network.  
  - step-pitfalls:: Ignoring traffic anomalies.  
  - step-traceability:: CloudWatch dashboards.  
  - step-example:: Adjust routing to reduce latency for APAC users.

### Reference

[[AWS]] - [[Cloud WAN Documentation]]  
[[AWS]] - [[Hybrid Connectivity Whitepaper]]

### Glossary

[[Core Network]]: Logical representation of the AWS Cloud WAN global network.  
[[Segment]]: Isolated routing domain within Cloud WAN.  
[[Attachment]]: Connection from a resource to the core network.

### Concepts

[[Service Discovery with Cloud Map]]  
[[Transit Gateway]]  
[[Direct Connect]]  
[[Hybrid Connectivity Services]]  
[[Network Optimization]]
___
