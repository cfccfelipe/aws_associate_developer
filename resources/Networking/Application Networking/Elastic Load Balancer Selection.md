---
title: Elastic Load Balancer Selection
type: concept
importance: high
complexity: medium
priority: NaN
urgency: medium
category: AWS Networking & Content Delivery
moc: Application Networking
moc_reason: starter
moc_strength: core
status:
  - open
  - mark
  - done
phase: draft
version: 0.1
last_review: 2025-09-10
tags:
  - "#topic"
  - "#elb"
  - "#loadbalancing"
  - "#architecture"
  - "#selection"
audience:
  - CloudArchitect
  - DevOpsEngineer
  - PlatformEngineer
previous: "[[Traffic Inspection Strategies]]"
next: "[[Route Table Design]]"
next_reason: used_in
created_date: 2025-09-10
created_time: 15:26
t_step-name:
  - Identify Traffic Profile
  - Configure Load Balancer
  - Attach Targets
  - Monitor and Optimize
t_step-description:
  - Determine protocols, ports, and performance needs.
  - Set up listeners, target groups, and security settings.
  - Register EC2 instances, IPs, or Lambda functions.
  - Track latency, request counts, and error rates.
t_step-importance:
  - Aligns ELB type with workload.
  - Establishes traffic distribution.
  - Enables traffic routing to resources.
  - Maintains performance and availability.
t_step-result:
  - ELB selection plan.
  - Operational ELB.
  - Healthy targets receiving traffic.
  - Tuned ELB configuration.
t_step-pitfalls:
  - Ignoring future scaling needs.
  - Wrong target group configuration.
  - Unhealthy targets due to failed health checks.
  - Ignoring CloudWatch alarms.
t_step-traceability:
  - Architecture decision record.
  - Deployment logs.
  - Target group health logs.
  - Monitoring dashboard.
t_step-example:
  - HTTP/HTTPS web app → ALB.
  - ALB with path-based routing rules.
  - ECS service tasks as ALB targets.
  - Alert on 5XX errors > 1%.
t_context: Elastic Load Balancer (ELB) selection in AWS involves choosing the right type of load balancer—Application (ALB), Network (NLB), Gateway (GLB), or Classic (CLB)—based on workload requirements, protocols, performance needs, and integration points.
t_summary: ELB selection is about matching the right load balancer type to your application’s traffic patterns, protocols, and performance goals.
t_element:
  - "[[Application Load Balancer (ALB)]] – Layer 7, HTTP/HTTPS, advanced routing, WebSockets, HTTP/2."
  - "[[Network Load Balancer (NLB)]] – Layer 4, TCP/UDP, ultra-low latency, static IPs."
  - "[[Gateway Load Balancer (GLB)]] – Layer 3, deploys and scales virtual appliances inline."
  - "[[Classic Load Balancer (CLB)]] – Legacy, supports Layer 4 and Layer 7, limited features."
  - "[[Target Groups]] – Logical grouping of endpoints for routing."
  - "[[Listeners]] – Define protocol and port for incoming traffic."
t_case_of_use:
  - Using ALB for microservices with path-based routing.
  - Using NLB for high-throughput TCP workloads.
  - Using GLB to insert security appliances into traffic flow.
t_example: A fintech API uses ALB for HTTP routing, NLB for database replication, and GLB for inline firewall appliances.
t_choice: Select ELB type based on OSI layer, protocol, and performance needs.
t_alternative: Use a single load balancer type for all workloads (less optimal).
t_judgment: Human judgment needed to balance cost, complexity, and performance.
t_insight:
  - Each ELB type is optimized for specific traffic patterns and protocols.
  - Target group health checks are critical for availability.
t_best_practice:
  - Match ELB type to workload protocol and routing needs.
  - Enable cross-zone load balancing for even traffic distribution.
  - Monitor ELB metrics in CloudWatch.
  - Use HTTPS listeners with TLS termination for security.
t_pitfall:
  - Using ALB for non-HTTP traffic, causing inefficiency.
  - Not configuring health checks correctly, leading to dropped traffic.
  - Overlooking GLB for appliance-based architectures.
t_results:
  - Improved application availability and scalability.
  - Optimized routing and performance for each workload type.
t_challenge:
  - Migrating from CLB to modern ELB types.
  - Balancing performance requirements with cost.
---

### Context

context:: Elastic Load Balancer (ELB) selection in AWS involves choosing the right type of load balancer—Application (ALB), Network (NLB), Gateway (GLB), or Classic (CLB)—based on workload requirements, protocols, performance needs, and integration points.

### Summary

summary:: ELB selection is about matching the right load balancer type to your application’s traffic patterns, protocols, and performance goals.

### Elements

element:: [[Application Load Balancer (ALB)]] – Layer 7, HTTP/HTTPS, advanced routing, WebSockets, HTTP/2.  
element:: [[Network Load Balancer (NLB)]] – Layer 4, TCP/UDP, ultra-low latency, static IPs.  
element:: [[Gateway Load Balancer (GLB)]] – Layer 3, deploys and scales virtual appliances inline.  
element:: [[Classic Load Balancer (CLB)]] – Legacy, supports Layer 4 and Layer 7, limited features.  
element:: [[Target Groups]] – Logical grouping of endpoints for routing.  
element:: [[Listeners]] – Define protocol and port for incoming traffic.

### Cases of Use

case_of_use:: Using ALB for microservices with path-based routing.  
case_of_use:: Using NLB for high-throughput TCP workloads.  
case_of_use:: Using GLB to insert security appliances into traffic flow.

example:: A fintech API uses ALB for HTTP routing, NLB for database replication, and GLB for inline firewall appliances.

### Decision-Making

choice:: Select ELB type based on OSI layer, protocol, and performance needs.  
alternative:: Use a single load balancer type for all workloads (less optimal).  
judgment:: Human judgment needed to balance cost, complexity, and performance.

### Takeaways

insight:: Each ELB type is optimized for specific traffic patterns and protocols.  
insight:: Target group health checks are critical for availability.

### Best Practices

best_practice:: Match ELB type to workload protocol and routing needs.  
best_practice:: Enable cross-zone load balancing for even traffic distribution.  
best_practice:: Monitor ELB metrics in CloudWatch.  
best_practice:: Use HTTPS listeners with TLS termination for security.

### Pitfalls

pitfall:: Using ALB for non-HTTP traffic, causing inefficiency.  
pitfall:: Not configuring health checks correctly, leading to dropped traffic.  
pitfall:: Overlooking GLB for appliance-based architectures.

### Expected Results

results:: Improved application availability and scalability.  
results:: Optimized routing and performance for each workload type.

### Challenges

challenge:: Migrating from CLB to modern ELB types.  
challenge:: Balancing performance requirements with cost.

### Steps Workflow

- step-name:: Identify Traffic Profile  
  - step-description:: Determine protocols, ports, and performance needs.  
  - step-importance:: Aligns ELB type with workload.  
  - step-result:: ELB selection plan.  
  - step-pitfalls:: Ignoring future scaling needs.  
  - step-traceability:: Architecture decision record.  
  - step-example:: HTTP/HTTPS web app → ALB.

- step-name:: Configure Load Balancer  
  - step-description:: Set up listeners, target groups, and security settings.  
  - step-importance:: Establishes traffic distribution.  
  - step-result:: Operational ELB.  
  - step-pitfalls:: Wrong target group configuration.  
  - step-traceability:: Deployment logs.  
  - step-example:: ALB with path-based routing rules.

- step-name:: Attach Targets  
  - step-description:: Register EC2 instances, IPs, or Lambda functions.  
  - step-importance:: Enables traffic routing to resources.  
  - step-result:: Healthy targets receiving traffic.  
  - step-pitfalls:: Unhealthy targets due to failed health checks.  
  - step-traceability:: Target group health logs.  
  - step-example:: ECS service tasks as ALB targets.

- step-name:: Monitor and Optimize  
  - step-description:: Track latency, request counts, and error rates.  
  - step-importance:: Maintains performance and availability.  
  - step-result:: Tuned ELB configuration.  
  - step-pitfalls:: Ignoring CloudWatch alarms.  
  - step-traceability:: Monitoring dashboard.  
  - step-example:: Alert on 5XX errors > 1%.

### Reference

[[AWS]] - [[Elastic Load Balancing Documentation]]  
[[AWS]] - [[Choosing a Load Balancer]]

### Glossary

[[ALB]]: Application Load Balancer for HTTP/HTTPS traffic.  
[[NLB]]: Network Load Balancer for TCP/UDP traffic.  
[[GLB]]: Gateway Load Balancer for Layer 3 appliances.  
[[CLB]]: Classic Load Balancer, legacy option.

### Concepts

[[Traffic Inspection Strategies]]  
[[VPC Best Practices]]  
[[AWS Shield]]  
[[AWS WAF]]  
[[Governance and Monitoring]]
___
