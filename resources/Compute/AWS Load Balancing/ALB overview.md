---
title: ALB overview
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
  - "#alb"
  - "#loadbalancing"
  - "#l7"
audience:
  - cloud architect
  - application developer
moc: AWS Load Balancing
moc_reason: part_of
moc_strength: core
previous: "[[Outposts servers]]"
next: "[[NLB overview]]"
next_reason: contrasts_with
created_date: 2025-09-13
created_time: 15:27
t_step-name:
  - Create target groups
  - Configure ALB listeners
  - Integrate with WAF
t_step-description:
  - Define backend targets and health check settings.
  - Add HTTP/HTTPS listeners with routing rules.
  - Attach AWS WAF to ALB for security filtering.
t_step-importance:
  - Establishes routing destinations.
  - Directs traffic to correct targets.
  - Protects against common web attacks.
t_step-result:
  - Target groups ready for ALB association.
  - ALB routes requests based on rules.
  - Enhanced security posture.
t_step-pitfalls:
  - Incorrect health check path or protocol.
  - Overlapping or conflicting rules.
  - Overly restrictive rules blocking valid traffic.
t_step-traceability:
  - Target group ARN, health check logs.
  - Listener configuration, rule priority list.
  - WAF logs, blocked request metrics.
t_step-example:
  - "`/health` endpoint for API service."
  - Host-based rule for `api.example.com`.
  - Block SQL injection attempts via WAF rule.
t_context: Application Load Balancer (ALB) is an AWS-managed Layer 7 load balancer designed for HTTP/HTTPS traffic. It supports advanced routing, TLS termination, and integration with modern application protocols. ALB is ideal for microservices, containerized workloads, and serverless backends.
t_summary: ALB routes web traffic based on content, not just IP and port. It can send different requests to different services, handle secure connections, and work with modern web protocols.
t_element:
  - Layer 7 Routing – Routes requests based on URL path, host, headers, or query strings.
  - Target Groups – Logical grouping of EC2, ECS, Lambda, or IP targets.
  - TLS Termination – Offloads SSL/TLS encryption from backend services.
  - WebSocket & gRPC Support – Enables real-time and streaming communication.
  - WAF Integration – Protects applications from common web exploits.
  - Sticky Sessions – Maintains client-to-target affinity.
  - Health Checks – Monitors target availability and performance.
t_case_of_use:
  - Route API requests to different microservices based on path.
  - Terminate TLS at the load balancer to simplify backend configuration.
  - Serve both HTTP and WebSocket traffic from the same endpoint.
t_example: An e-commerce platform uses ALB to route `/checkout` requests to a payment service and `/catalog` requests to a product service.
t_choice: Use ALB for HTTP/HTTPS workloads requiring content-based routing.
t_judgment: Decide between ALB and NLB based on protocol and latency needs.
t_alternative: Use NLB for TCP/UDP or ultra-low latency requirements.
t_insight: ALB enables flexible, application-aware routing for modern architectures.
t_lesson: Layer 7 features simplify backend logic and improve scalability.
t_best_practice:
  - Use host and path-based routing to simplify service endpoints.
  - Enable HTTPS with managed ACM certificates.
  - Monitor target health and adjust scaling policies accordingly.
t_pitfall:
  - Using ALB for non-HTTP protocols leads to failures.
  - Misconfigured routing rules can cause unexpected traffic flows.
  - Overlooking idle timeout settings for long-lived connections.
t_results:
  - Efficient distribution of HTTP/HTTPS traffic to healthy targets.
  - Simplified backend services with centralized TLS management.
  - Improved application scalability and maintainability.
t_challenge:
  - Designing routing rules for complex microservice architectures.
  - Managing certificates and TLS policies.
  - Balancing performance with feature-rich Layer 7 processing.
---

### Context

context:: Application Load Balancer (ALB) is an AWS-managed Layer 7 load balancer designed for HTTP/HTTPS traffic. It supports advanced routing, TLS termination, and integration with modern application protocols. ALB is ideal for microservices, containerized workloads, and serverless backends.

### Summary

summary:: ALB routes web traffic based on content, not just IP and port. It can send different requests to different services, handle secure connections, and work with modern web protocols.

### Elements

element:: Layer 7 Routing – Routes requests based on URL path, host, headers, or query strings.
element:: Target Groups – Logical grouping of EC2, ECS, Lambda, or IP targets.
element:: TLS Termination – Offloads SSL/TLS encryption from backend services.
element:: WebSocket & gRPC Support – Enables real-time and streaming communication.
element:: WAF Integration – Protects applications from common web exploits.
element:: Sticky Sessions – Maintains client-to-target affinity.
element:: Health Checks – Monitors target availability and performance.

### Cases of Use

case_of_use:: Route API requests to different microservices based on path.
case_of_use:: Terminate TLS at the load balancer to simplify backend configuration.
case_of_use:: Serve both HTTP and WebSocket traffic from the same endpoint.

example:: An e-commerce platform uses ALB to route `/checkout` requests to a payment service and `/catalog` requests to a product service.

### Decision-Making

choice:: Use ALB for HTTP/HTTPS workloads requiring content-based routing.
judgment:: Decide between ALB and NLB based on protocol and latency needs.
alternative:: Use NLB for TCP/UDP or ultra-low latency requirements.

### Takeaways

insight:: ALB enables flexible, application-aware routing for modern architectures.
lesson:: Layer 7 features simplify backend logic and improve scalability.

### Best Practices

best_practice:: Use host and path-based routing to simplify service endpoints.
best_practice:: Enable HTTPS with managed ACM certificates.
best_practice:: Monitor target health and adjust scaling policies accordingly.

### Pitfalls

pitfall:: Using ALB for non-HTTP protocols leads to failures.
pitfall:: Misconfigured routing rules can cause unexpected traffic flows.
pitfall:: Overlooking idle timeout settings for long-lived connections.

### Expected Results

results:: Efficient distribution of HTTP/HTTPS traffic to healthy targets.
results:: Simplified backend services with centralized TLS management.
results:: Improved application scalability and maintainability.

### Challenges

challenge:: Designing routing rules for complex microservice architectures.
challenge:: Managing certificates and TLS policies.
challenge:: Balancing performance with feature-rich Layer 7 processing.

### Steps Workflow

- step-name:: Create target groups
  - step-description:: Define backend targets and health check settings.
  - step-importance:: Establishes routing destinations.
  - step-result:: Target groups ready for ALB association.
  - step-pitfalls:: Incorrect health check path or protocol.
  - step-traceability:: Target group ARN, health check logs.
  - step-example:: `/health` endpoint for API service.

- step-name:: Configure ALB listeners
  - step-description:: Add HTTP/HTTPS listeners with routing rules.
  - step-importance:: Directs traffic to correct targets.
  - step-result:: ALB routes requests based on rules.
  - step-pitfalls:: Overlapping or conflicting rules.
  - step-traceability:: Listener configuration, rule priority list.
  - step-example:: Host-based rule for `api.example.com`.

- step-name:: Integrate with WAF
  - step-description:: Attach AWS WAF to ALB for security filtering.
  - step-importance:: Protects against common web attacks.
  - step-result:: Enhanced security posture.
  - step-pitfalls:: Overly restrictive rules blocking valid traffic.
  - step-traceability:: WAF logs, blocked request metrics.
  - step-example:: Block SQL injection attempts via WAF rule.

### Reference

[[AWS Docs]] - [[Application Load Balancer Overview]]

### Glossary

[[ALB]]: Application Load Balancer, Layer 7 AWS-managed load balancer  
[[Target Group]]: Logical grouping of backend resources for routing  
[[Listener]]: Process that checks for connection requests using configured protocol/port

### Concepts

[[Content-based routing]]  
[[TLS termination]]  
[[Web application security]]
