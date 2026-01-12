---
title: NLB overview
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
  - "#nlb"
  - "#loadbalancing"
  - "#l4"
audience:
  - cloud architect
  - network engineer
moc: AWS Load Balancing
moc_reason: contrasts_with
moc_strength: core
previous: "[[ALB overview]]"
next: "[[GWLB overview]]"
next_reason: part_of
created_date: 2025-09-13
created_time: 15:28
t_step-name:
  - Create target groups
  - Configure NLB listeners
  - Assign static IPs
t_step-description:
  - Define backend targets and health check settings for TCP/UDP.
  - Add TCP/UDP listeners with target group mappings.
  - Allocate Elastic IPs for predictable client access.
t_step-importance:
  - Establishes routing destinations.
  - Directs traffic to correct targets.
  - Ensures consistent endpoints.
t_step-result:
  - Target groups ready for NLB association.
  - NLB routes requests based on protocol/port.
  - Clients connect via fixed IPs.
t_step-pitfalls:
  - Incorrect port or protocol configuration.
  - Listener misconfiguration causing dropped connections.
  - Not updating DNS records after IP changes.
t_step-traceability:
  - Target group ARN, health check logs.
  - Listener configuration, connection logs.
  - EIP allocation logs.
t_step-example:
  - TCP health check on port 443.
  - TCP listener on port 5000.
  - Assign EIP to NLB in each AZ.
t_context: Network Load Balancer (NLB) is an AWS-managed Layer 4 load balancer optimized for ultra-low latency and high throughput. It operates at the TCP/UDP level, supports static IP addresses, and can handle millions of requests per second while maintaining high performance.
t_summary: NLB routes traffic based on IP and port, not content. It’s built for speed, stability, and handling huge amounts of connections with minimal delay.
t_element:
  - Layer 4 Routing – Routes based on TCP/UDP protocol and port.
  - Static IPs – Assign fixed IP addresses for predictable endpoints.
  - TLS Termination – Offloads encryption at the transport layer.
  - Multi-Protocol Support – Handles TCP, UDP, and TLS.
  - Long-Lived Connections – Supports persistent TCP sessions.
  - Zonal Isolation – Each AZ has its own load balancer node.
  - DNS Failover – Automatic failover between healthy nodes.
t_case_of_use:
  - Distribute gaming traffic requiring low latency and high throughput.
  - Load balance IoT device connections over TCP/UDP.
  - Provide static IP endpoints for whitelisted client access.
t_example: A financial trading platform uses NLB to route FIX protocol traffic with sub-millisecond latency.
t_choice: Use NLB for non-HTTP workloads or when ultra-low latency is critical.
t_judgment: Decide between NLB and ALB based on protocol and routing needs.
t_alternative: Use ALB for HTTP/HTTPS with content-based routing.
t_insight: NLB delivers predictable performance for high-volume, low-latency workloads.
t_lesson: Ideal for protocols and applications that don’t require Layer 7 inspection.
t_best_practice:
  - Use cross-zone load balancing for even traffic distribution.
  - Enable access logs for auditing and troubleshooting.
  - Monitor connection metrics to adjust scaling policies.
t_pitfall:
  - Using NLB for HTTP routing limits application-layer features.
  - Misconfigured health checks can cause target deregistration.
  - Not enabling cross-zone balancing may overload specific AZs.
t_results:
  - Stable, low-latency traffic distribution at scale.
  - Predictable endpoints with static IPs.
  - High availability through zonal isolation and failover.
t_challenge:
  - Designing health checks for non-HTTP protocols.
  - Managing TLS certificates for transport-level termination.
  - Balancing cost with performance for large-scale deployments.
---

### Context

context:: Network Load Balancer (NLB) is an AWS-managed Layer 4 load balancer optimized for ultra-low latency and high throughput. It operates at the TCP/UDP level, supports static IP addresses, and can handle millions of requests per second while maintaining high performance.

### Summary

summary:: NLB routes traffic based on IP and port, not content. It’s built for speed, stability, and handling huge amounts of connections with minimal delay.

### Elements

element:: Layer 4 Routing – Routes based on TCP/UDP protocol and port.
element:: Static IPs – Assign fixed IP addresses for predictable endpoints.
element:: TLS Termination – Offloads encryption at the transport layer.
element:: Multi-Protocol Support – Handles TCP, UDP, and TLS.
element:: Long-Lived Connections – Supports persistent TCP sessions.
element:: Zonal Isolation – Each AZ has its own load balancer node.
element:: DNS Failover – Automatic failover between healthy nodes.

### Cases of Use

case_of_use:: Distribute gaming traffic requiring low latency and high throughput.
case_of_use:: Load balance IoT device connections over TCP/UDP.
case_of_use:: Provide static IP endpoints for whitelisted client access.

example:: A financial trading platform uses NLB to route FIX protocol traffic with sub-millisecond latency.

### Decision-Making

choice:: Use NLB for non-HTTP workloads or when ultra-low latency is critical.
judgment:: Decide between NLB and ALB based on protocol and routing needs.
alternative:: Use ALB for HTTP/HTTPS with content-based routing.

### Takeaways

insight:: NLB delivers predictable performance for high-volume, low-latency workloads.
lesson:: Ideal for protocols and applications that don’t require Layer 7 inspection.

### Best Practices

best_practice:: Use cross-zone load balancing for even traffic distribution.
best_practice:: Enable access logs for auditing and troubleshooting.
best_practice:: Monitor connection metrics to adjust scaling policies.

### Pitfalls

pitfall:: Using NLB for HTTP routing limits application-layer features.
pitfall:: Misconfigured health checks can cause target deregistration.
pitfall:: Not enabling cross-zone balancing may overload specific AZs.

### Expected Results

results:: Stable, low-latency traffic distribution at scale.
results:: Predictable endpoints with static IPs.
results:: High availability through zonal isolation and failover.

### Challenges

challenge:: Designing health checks for non-HTTP protocols.
challenge:: Managing TLS certificates for transport-level termination.
challenge:: Balancing cost with performance for large-scale deployments.

### Steps Workflow

- step-name:: Create target groups
  - step-description:: Define backend targets and health check settings for TCP/UDP.
  - step-importance:: Establishes routing destinations.
  - step-result:: Target groups ready for NLB association.
  - step-pitfalls:: Incorrect port or protocol configuration.
  - step-traceability:: Target group ARN, health check logs.
  - step-example:: TCP health check on port 443.

- step-name:: Configure NLB listeners
  - step-description:: Add TCP/UDP listeners with target group mappings.
  - step-importance:: Directs traffic to correct targets.
  - step-result:: NLB routes requests based on protocol/port.
  - step-pitfalls:: Listener misconfiguration causing dropped connections.
  - step-traceability:: Listener configuration, connection logs.
  - step-example:: TCP listener on port 5000.

- step-name:: Assign static IPs
  - step-description:: Allocate Elastic IPs for predictable client access.
  - step-importance:: Ensures consistent endpoints.
  - step-result:: Clients connect via fixed IPs.
  - step-pitfalls:: Not updating DNS records after IP changes.
  - step-traceability:: EIP allocation logs.
  - step-example:: Assign EIP to NLB in each AZ.

### Reference

[[AWS Docs]] - [[Network Load Balancer Overview]]

### Glossary

[[NLB]]: Network Load Balancer, Layer 4 AWS-managed load balancer  
[[Static IP]]: Fixed IP address assigned to a resource  
[[Listener]]: Process that checks for connection requests on a protocol/port

### Concepts

[[Transport layer routing]]  
[[Low-latency networking]]  
[[High-throughput architecture]]
