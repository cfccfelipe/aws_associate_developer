---
title: AWS Global Accelerator
type: concept
importance: high
complexity: medium
priority: NaN
urgency: medium
category: AWS Networking & Content Delivery
status:
  - open
  - done
phase: draft
version: 0.1
last_review: 2025-09-10
tags:
  - "#topic"
  - "#global"
  - "#latency"
  - "#routing"
audience:
  - CloudArchitect
  - NetworkEngineer
  - PerformanceEngineer
moc: Edge Networking Services
moc_reason: starter
moc_strength: core
previous: "[[CloudFront]]"
next: "[[AWS PrivateLink Deployment]]"
next_reason: applies_to
created_date: 2025-09-10
created_time: 17:57
t_step-name:
  - Define Global Access Requirements
  - Create Accelerator
  - Configure Endpoint Groups
  - Adjust Traffic Dials
  - Monitor and Optimize
t_step-description:
  - Identify regions, protocols, and availability goals.
  - Set up accelerator with static IPs.
  - Assign regional endpoints and health checks.
  - Control traffic distribution between regions.
  - Track latency, availability, and traffic patterns.
t_step-importance:
  - Aligns accelerator setup with workload needs.
  - Establishes global entry points.
  - Enables optimized routing.
  - Balances load and performance.
  - Maintains performance and resilience.
t_step-result:
  - Deployment plan.
  - Accelerator active.
  - Healthy endpoint groups.
  - Optimized user experience.
  - Tuned accelerator configuration.
t_step-pitfalls:
  - Overlooking non-HTTP workloads.
  - Not reserving IPs for long-term use.
  - Incorrect health check paths or ports.
  - Abrupt changes causing overload.
  - Ignoring CloudWatch metrics.
t_step-traceability:
  - Architecture decision record.
  - Deployment logs.
  - Endpoint group registry.
  - Traffic policy logs.
  - Monitoring dashboard.
t_step-example:
  - TCP-based trading app in us-east-1 and eu-west-1.
  - "`aws globalaccelerator create-accelerator`"
  - ALB in ap-southeast-1 with TCP health check.
  - 70% to us-east-1, 30% to eu-west-1.
  - Alert on latency > 200ms.
t_context: AWS Global Accelerator optimizes the path between users and AWS applications by routing traffic through the AWS global network instead of the public internet. It provides static IP addresses, health checks, and traffic dials to control traffic flow across multiple AWS Regions.
t_summary: AWS Global Accelerator speeds up global application access by using AWS’s private network. It gives you fixed IPs, checks endpoint health, and routes users to the best-performing region.
t_element:
  - "[[Static IP Addresses]] – Two fixed IPs for global entry points."
  - "[[Accelerator]] – The resource that directs traffic to endpoint groups."
  - "[[Endpoint Groups]] – Regional targets for traffic distribution."
  - "[[Traffic Dials]] – Control percentage of traffic sent to each region."
  - "[[Health Checks]] – Monitor endpoint availability and performance."
  - "[[AWS Global Network]] – Private backbone for optimized routing."
t_case_of_use:
  - Improving latency for a multi-region web application.
  - Providing static IPs for clients while distributing traffic globally.
  - Failing over between regions during outages.
t_example: A gaming company uses Global Accelerator to route players to the closest healthy game server region.
t_choice: Use Global Accelerator for TCP/UDP applications needing static IPs and low latency.
t_alternative: Use CloudFront for HTTP(S) content delivery with caching.
t_judgment: Human judgment needed to configure endpoint groups and traffic policies.
t_insight:
  - Global Accelerator is protocol-agnostic and works for both HTTP and non-HTTP workloads.
  - It improves availability by automatically routing around unhealthy endpoints.
t_best_practice:
  - Deploy endpoints in multiple regions for resilience.
  - Use health checks with low thresholds for quick failover.
  - Adjust traffic dials gradually to shift load.
t_pitfall:
  - Using only one region negates resilience benefits.
  - Misconfigured health checks causing false failovers.
t_results:
  - Lower latency and higher availability for global users.
  - Simplified client configuration with static IPs.
t_challenge:
  - Balancing traffic between regions with different capacities.
  - Managing costs for multi-region deployments.
---

### Context

context:: AWS Global Accelerator optimizes the path between users and AWS applications by routing traffic through the AWS global network instead of the public internet. It provides static IP addresses, health checks, and traffic dials to control traffic flow across multiple AWS Regions.

### Summary

summary:: AWS Global Accelerator speeds up global application access by using AWS’s private network. It gives you fixed IPs, checks endpoint health, and routes users to the best-performing region.

### Elements

element:: [[Static IP Addresses]] – Two fixed IPs for global entry points.  
element:: [[Accelerator]] – The resource that directs traffic to endpoint groups.  
element:: [[Endpoint Groups]] – Regional targets for traffic distribution.  
element:: [[Traffic Dials]] – Control percentage of traffic sent to each region.  
element:: [[Health Checks]] – Monitor endpoint availability and performance.  
element:: [[AWS Global Network]] – Private backbone for optimized routing.

### Cases of Use

case_of_use:: Improving latency for a multi-region web application.  
case_of_use:: Providing static IPs for clients while distributing traffic globally.  
case_of_use:: Failing over between regions during outages.

example:: A gaming company uses Global Accelerator to route players to the closest healthy game server region.

### Decision-Making

choice:: Use Global Accelerator for TCP/UDP applications needing static IPs and low latency.  
alternative:: Use CloudFront for HTTP(S) content delivery with caching.  
judgment:: Human judgment needed to configure endpoint groups and traffic policies.

### Takeaways

insight:: Global Accelerator is protocol-agnostic and works for both HTTP and non-HTTP workloads.  
insight:: It improves availability by automatically routing around unhealthy endpoints.

### Best Practices

best_practice:: Deploy endpoints in multiple regions for resilience.  
best_practice:: Use health checks with low thresholds for quick failover.  
best_practice:: Adjust traffic dials gradually to shift load.

### Pitfalls

pitfall:: Using only one region negates resilience benefits.  
pitfall:: Misconfigured health checks causing false failovers.

### Expected Results

results:: Lower latency and higher availability for global users.  
results:: Simplified client configuration with static IPs.

### Challenges

challenge:: Balancing traffic between regions with different capacities.  
challenge:: Managing costs for multi-region deployments.

### Steps Workflow

- step-name:: Define Global Access Requirements  
  - step-description:: Identify regions, protocols, and availability goals.  
  - step-importance:: Aligns accelerator setup with workload needs.  
  - step-result:: Deployment plan.  
  - step-pitfalls:: Overlooking non-HTTP workloads.  
  - step-traceability:: Architecture decision record.  
  - step-example:: TCP-based trading app in us-east-1 and eu-west-1.

- step-name:: Create Accelerator  
  - step-description:: Set up accelerator with static IPs.  
  - step-importance:: Establishes global entry points.  
  - step-result:: Accelerator active.  
  - step-pitfalls:: Not reserving IPs for long-term use.  
  - step-traceability:: Deployment logs.  
  - step-example:: `aws globalaccelerator create-accelerator`

- step-name:: Configure Endpoint Groups  
  - step-description:: Assign regional endpoints and health checks.  
  - step-importance:: Enables optimized routing.  
  - step-result:: Healthy endpoint groups.  
  - step-pitfalls:: Incorrect health check paths or ports.  
  - step-traceability:: Endpoint group registry.  
  - step-example:: ALB in ap-southeast-1 with TCP health check.

- step-name:: Adjust Traffic Dials  
  - step-description:: Control traffic distribution between regions.  
  - step-importance:: Balances load and performance.  
  - step-result:: Optimized user experience.  
  - step-pitfalls:: Abrupt changes causing overload.  
  - step-traceability:: Traffic policy logs.  
  - step-example:: 70% to us-east-1, 30% to eu-west-1.

- step-name:: Monitor and Optimize  
  - step-description:: Track latency, availability, and traffic patterns.  
  - step-importance:: Maintains performance and resilience.  
  - step-result:: Tuned accelerator configuration.  
  - step-pitfalls:: Ignoring CloudWatch metrics.  
  - step-traceability:: Monitoring dashboard.  
  - step-example:: Alert on latency > 200ms.

### Reference

[[AWS]] - [[Global Accelerator Documentation]]  
[[AWS]] - [[Well Architected Framework Networking Lens]]

### Glossary

[[Accelerator]]: AWS resource that directs traffic to endpoint groups.  
[[Endpoint Group]]: Regional set of endpoints for traffic distribution.  
[[Traffic Dial]]: Control for adjusting traffic percentage to a region.

### Concepts

[[AWS PrivateLink Deployment]]  
[[Latency Reduction Strategies]]  
[[CloudFront]]  
[[Amazon Route 53]]  
[[AWS Shield]]
___
