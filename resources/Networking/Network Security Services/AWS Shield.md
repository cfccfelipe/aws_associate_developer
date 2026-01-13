---
title: AWS Shield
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
  - "#ddos"
  - "#security"
  - "#protection"
audience:
  - CloudArchitect
  - SecurityEngineer
  - DevOpsEngineer
moc: Network Security Services
moc_reason: starter
moc_strength: core
previous: "[[Amazon Route 53]]"
next: "[[AWS WAF]]"
next_reason: applies_to
created_date: 2025-09-10
created_time: 18:03
t_step-name:
  - Assess Risk Profile
  - Enable Shield
  - Integrate with WAF and Monitoring
  - Test and Review
t_step-description:
  - Evaluate exposure to DDoS threats.
  - Activate Shield Standard (automatic) or subscribe to Advanced.
  - Add WAF rules and set up CloudWatch alarms.
  - Simulate attack scenarios and review response.
t_step-importance:
  - Aligns protection level with business needs.
  - Establishes baseline or enhanced protection.
  - Enhances detection and mitigation.
  - Validates readiness.
t_step-result:
  - Risk assessment document.
  - Shield active on resources.
  - Multi-layered defense.
  - Updated incident response plan.
t_step-pitfalls:
  - Underestimating attack likelihood.
  - Not enabling Advanced on all critical resources.
  - Overly broad WAF rules blocking legitimate traffic.
  - Skipping periodic testing.
t_step-traceability:
  - Security risk register.
  - AWS console subscription logs.
  - WAF policy repository.
  - Incident drill reports.
t_step-example:
  - Public API with global user base.
  - Shield Advanced on CloudFront and ALB.
  - Rate-based rule for API endpoints.
  - Tabletop exercise with security team.
t_context: "AWS Shield is a managed Distributed Denial of Service (DDoS) protection service that safeguards applications running on AWS. It offers two tiers: Standard (automatic, free) and Advanced (paid, with enhanced detection, mitigation, and response capabilities). It integrates with CloudFront, Route 53, and Elastic Load Balancing."
t_summary: AWS Shield protects AWS applications from DDoS attacks. The Standard tier is always on and free, while Advanced adds more detection, mitigation, and 24/7 response support.
t_element:
  - "[[Shield Standard]] – Automatic protection against common network and transport layer DDoS attacks."
  - "[[Shield Advanced]] – Enhanced detection, mitigation, cost protection, and DDoS Response Team (DRT) access."
  - "[[Integration Points]] – Works with CloudFront, Route 53, ALB/NLB, and Global Accelerator."
  - "[[Attack Vectors]] – SYN/ACK floods, UDP reflection, HTTP floods."
  - "[[Metrics and Reports]] – CloudWatch metrics and detailed attack diagnostics."
t_case_of_use:
  - Protecting a public-facing API from volumetric DDoS attacks.
  - Safeguarding a global e-commerce site during peak sales events.
t_example: An online ticketing platform uses Shield Advanced to mitigate large-scale HTTP floods during high-demand ticket releases.
t_choice: Use Shield Standard for baseline protection.
t_alternative: Use Shield Advanced for mission-critical workloads requiring rapid response and cost protection.
t_judgment: Human judgment needed to assess risk tolerance and compliance needs.
t_insight:
  - Shield Standard is sufficient for many workloads, but Advanced is valuable for high-risk, high-visibility applications.
  - Integration with AWS WAF enhances Layer 7 protection.
t_best_practice:
  - Combine Shield with AWS WAF for multi-layer defense.
  - Enable CloudWatch alarms for DDoS metrics.
  - Use Shield Advanced for workloads with strict uptime SLAs.
t_pitfall:
  - Assuming Shield protects against all application-layer attacks without WAF.
  - Not configuring health checks for failover during attacks.
t_results:
  - Reduced downtime and impact from DDoS events.
  - Improved resilience for internet-facing applications.
t_challenge:
  - Balancing cost of Shield Advanced with perceived risk.
  - Coordinating incident response with AWS DRT.
---

### Context

context:: AWS Shield is a managed Distributed Denial of Service (DDoS) protection service that safeguards applications running on AWS. It offers two tiers: Standard (automatic, free) and Advanced (paid, with enhanced detection, mitigation, and response capabilities). It integrates with CloudFront, Route 53, and Elastic Load Balancing.

### Summary

summary:: AWS Shield protects AWS applications from DDoS attacks. The Standard tier is always on and free, while Advanced adds more detection, mitigation, and 24/7 response support.

### Elements

element:: [[Shield Standard]] – Automatic protection against common network and transport layer DDoS attacks.  
element:: [[Shield Advanced]] – Enhanced detection, mitigation, cost protection, and DDoS Response Team (DRT) access.  
element:: [[Integration Points]] – Works with CloudFront, Route 53, ALB/NLB, and Global Accelerator.  
element:: [[Attack Vectors]] – SYN/ACK floods, UDP reflection, HTTP floods.  
element:: [[Metrics and Reports]] – CloudWatch metrics and detailed attack diagnostics.

### Cases of Use

case_of_use:: Protecting a public-facing API from volumetric DDoS attacks.  
case_of_use:: Safeguarding a global e-commerce site during peak sales events.

example:: An online ticketing platform uses Shield Advanced to mitigate large-scale HTTP floods during high-demand ticket releases.

### Decision-Making

choice:: Use Shield Standard for baseline protection.  
alternative:: Use Shield Advanced for mission-critical workloads requiring rapid response and cost protection.  
judgment:: Human judgment needed to assess risk tolerance and compliance needs.

### Takeaways

insight:: Shield Standard is sufficient for many workloads, but Advanced is valuable for high-risk, high-visibility applications.  
insight:: Integration with AWS WAF enhances Layer 7 protection.

### Best Practices

best_practice:: Combine Shield with AWS WAF for multi-layer defense.  
best_practice:: Enable CloudWatch alarms for DDoS metrics.  
best_practice:: Use Shield Advanced for workloads with strict uptime SLAs.

### Pitfalls

pitfall:: Assuming Shield protects against all application-layer attacks without WAF.  
pitfall:: Not configuring health checks for failover during attacks.

### Expected Results

results:: Reduced downtime and impact from DDoS events.  
results:: Improved resilience for internet-facing applications.

### Challenges

challenge:: Balancing cost of Shield Advanced with perceived risk.  
challenge:: Coordinating incident response with AWS DRT.

### Steps Workflow

- step-name:: Assess Risk Profile  
  - step-description:: Evaluate exposure to DDoS threats.  
  - step-importance:: Aligns protection level with business needs.  
  - step-result:: Risk assessment document.  
  - step-pitfalls:: Underestimating attack likelihood.  
  - step-traceability:: Security risk register.  
  - step-example:: Public API with global user base.

- step-name:: Enable Shield  
  - step-description:: Activate Shield Standard (automatic) or subscribe to Advanced.  
  - step-importance:: Establishes baseline or enhanced protection.  
  - step-result:: Shield active on resources.  
  - step-pitfalls:: Not enabling Advanced on all critical resources.  
  - step-traceability:: AWS console subscription logs.  
  - step-example:: Shield Advanced on CloudFront and ALB.

- step-name:: Integrate with WAF and Monitoring  
  - step-description:: Add WAF rules and set up CloudWatch alarms.  
  - step-importance:: Enhances detection and mitigation.  
  - step-result:: Multi-layered defense.  
  - step-pitfalls:: Overly broad WAF rules blocking legitimate traffic.  
  - step-traceability:: WAF policy repository.  
  - step-example:: Rate-based rule for API endpoints.

- step-name:: Test and Review  
  - step-description:: Simulate attack scenarios and review response.  
  - step-importance:: Validates readiness.  
  - step-result:: Updated incident response plan.  
  - step-pitfalls:: Skipping periodic testing.  
  - step-traceability:: Incident drill reports.  
  - step-example:: Tabletop exercise with security team.

### Reference

[[AWS]] - [[Shield Documentation]]  
[[AWS]] - [[DDoS Best Practices]]

### Glossary

[[DDoS]]: Distributed Denial of Service attack.  
[[Shield Standard]]: Baseline AWS DDoS protection.  
[[Shield Advanced]]: Enhanced AWS DDoS protection with extra features.

### Concepts

[[AWS WAF]]  
[[CloudFront]]  
[[Amazon Route 53]]  
[[AWS Network Firewall]]  
[[Traffic Mirroring]]
___
