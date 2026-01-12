---
title: Elastic Load Balancer Types
type: concept
importance: high
complexity: medium
priority: NaN
urgency: medium
category: AWS Networking & Content Delivery
status:
  - open
  - important
phase: draft
version: 0.1
last_review: 2025-09-10
tags:
  - "#topic"
  - "#elb"
  - "#loadbalancing"
  - "#scalability"
audience:
  - CloudArchitect
  - DevOpsEngineer
  - PlatformEngineer
moc: Application Networking
moc_reason: starter
moc_strength: core
previous: "[[AWS Cloud Map]]"
next: "[[VPC Best Practices]]"
next_reason: applies_to
created_date: 2025-09-10
created_time: 18:09
t_step-name:
  - Identify Traffic Profile
  - Create Load Balancer
  - Attach Targets
  - Monitor and Optimize
t_step-description:
  - Determine protocols, ports, and performance needs.
  - Configure listeners, target groups, and security settings.
  - Register EC2 instances, IPs, or Lambda functions.
  - Track latency, request counts, and error rates.
t_step-importance:
  - Aligns ELB type with workload.
  - Establishes traffic distribution.
  - Enables traffic routing to resources.
  - Maintains performance and availability.
t_step-result:
  - ELB selection plan.
  - ELB operational.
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
t_context: Elastic Load Balancing (ELB) automatically distributes incoming application or network traffic across multiple targets, such as EC2 instances, containers, and IP addresses. AWS offers multiple ELB types optimized for different protocols and use cases.
t_summary: "AWS ELB spreads traffic across resources to improve availability and scalability. There are different types for different needs: ALB for HTTP/HTTPS, NLB for TCP/UDP, GLB for Layer 3, and CLB as a legacy option."
t_element:
  - "[[Application Load Balancer (ALB)]] – Operates at Layer 7 (HTTP/HTTPS), supports advanced routing, WebSockets, and HTTP/2."
  - "[[Network Load Balancer (NLB)]] – Operates at Layer 4 (TCP/UDP), optimized for high performance and static IPs."
  - "[[Gateway Load Balancer (GLB)]] – Operates at Layer 3, designed for deploying, scaling, and managing virtual appliances."
  - "[[Classic Load Balancer (CLB)]] – Legacy option supporting Layer 4 and Layer 7, limited features."
  - "[[Target Groups]] – Logical groupings of targets for routing."
  - "[[Listeners]] – Define protocol and port for incoming connections."
t_case_of_use:
  - Using ALB to route API requests based on URL paths.
  - Using NLB for ultra-low latency TCP traffic.
  - Using GLB to insert security appliances into traffic flow.
t_example: A SaaS platform uses ALB for web traffic, NLB for database replication, and GLB for firewall appliances.
t_choice: Use ALB for HTTP/HTTPS with advanced routing.
t_alternative: Use NLB for high-performance TCP/UDP workloads.
t_judgment: Human judgment needed to match load balancer type to workload requirements.
t_insight:
  - Each ELB type is optimized for specific OSI layers and use cases.
  - Target group health checks are critical for availability.
t_best_practice:
  - Use the right ELB type for the protocol and performance needs.
  - Enable cross-zone load balancing for even traffic distribution.
  - Monitor ELB metrics in CloudWatch.
t_pitfall:
  - Using ALB for non-HTTP traffic, causing inefficiency.
  - Not configuring health checks correctly, leading to dropped traffic.
t_results:
  - Improved application availability and scalability.
  - Optimized routing and performance for specific workloads.
t_challenge:
  - Migrating from CLB to modern ELB types.
  - Balancing cost with performance requirements.
---

### Context

context:: Elastic Load Balancing (ELB) automatically distributes incoming application or network traffic across multiple targets, such as EC2 instances, containers, and IP addresses. AWS offers multiple ELB types optimized for different protocols and use cases.

### Summary

summary:: AWS ELB spreads traffic across resources to improve availability and scalability. There are different types for different needs: ALB for HTTP/HTTPS, NLB for TCP/UDP, GLB for Layer 3, and CLB as a legacy option.

### Elements

element:: [[Application Load Balancer (ALB)]] – Operates at Layer 7 (HTTP/HTTPS), supports advanced routing, WebSockets, and HTTP/2.  
element:: [[Network Load Balancer (NLB)]] – Operates at Layer 4 (TCP/UDP), optimized for high performance and static IPs.  
element:: [[Gateway Load Balancer (GLB)]] – Operates at Layer 3, designed for deploying, scaling, and managing virtual appliances.  
element:: [[Classic Load Balancer (CLB)]] – Legacy option supporting Layer 4 and Layer 7, limited features.  
element:: [[Target Groups]] – Logical groupings of targets for routing.  
element:: [[Listeners]] – Define protocol and port for incoming connections.

### Cases of Use

case_of_use:: Using ALB to route API requests based on URL paths.  
case_of_use:: Using NLB for ultra-low latency TCP traffic.  
case_of_use:: Using GLB to insert security appliances into traffic flow.

example:: A SaaS platform uses ALB for web traffic, NLB for database replication, and GLB for firewall appliances.

### Decision-Making

choice:: Use ALB for HTTP/HTTPS with advanced routing.  
alternative:: Use NLB for high-performance TCP/UDP workloads.  
judgment:: Human judgment needed to match load balancer type to workload requirements.

### Takeaways

insight:: Each ELB type is optimized for specific OSI layers and use cases.  
insight:: Target group health checks are critical for availability.

### Best Practices

best_practice:: Use the right ELB type for the protocol and performance needs.  
best_practice:: Enable cross-zone load balancing for even traffic distribution.  
best_practice:: Monitor ELB metrics in CloudWatch.

### Pitfalls

pitfall:: Using ALB for non-HTTP traffic, causing inefficiency.  
pitfall:: Not configuring health checks correctly, leading to dropped traffic.

### Expected Results

results:: Improved application availability and scalability.  
results:: Optimized routing and performance for specific workloads.

### Challenges

challenge:: Migrating from CLB to modern ELB types.  
challenge:: Balancing cost with performance requirements.

### Steps Workflow

- step-name:: Identify Traffic Profile  
  - step-description:: Determine protocols, ports, and performance needs.  
  - step-importance:: Aligns ELB type with workload.  
  - step-result:: ELB selection plan.  
  - step-pitfalls:: Ignoring future scaling needs.  
  - step-traceability:: Architecture decision record.  
  - step-example:: HTTP/HTTPS web app → ALB.

- step-name:: Create Load Balancer  
  - step-description:: Configure listeners, target groups, and security settings.  
  - step-importance:: Establishes traffic distribution.  
  - step-result:: ELB operational.  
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

[[VPC Best Practices]]  
[[Latency Reduction Strategies]]  
[[AWS Shield]]  
[[AWS WAF]]  
[[Governance and Monitoring]]
___
