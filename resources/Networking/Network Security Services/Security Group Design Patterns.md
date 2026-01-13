---
title: Security Group Design Patterns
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
  - "#securitygroups"
  - "#networksecurity"
  - "#patterns"
audience:
  - CloudArchitect
  - SecurityEngineer
  - DevOpsEngineer
moc: Network Security Services
moc_reason: extension
moc_strength: core
previous: "[[Route Table Design]]"
next: "[[NACL Best Practices]]"
next_reason: applies_to
created_date: 2025-09-10
created_time: 18:35
t_element:
  - "[[Inbound Rules]] – Define allowed incoming traffic by protocol, port, and source."
  - "[[Outbound Rules]] – Define allowed outgoing traffic by protocol, port, and destination."
  - "[[Self-Referencing SGs]] – Allow communication between resources using the same SG."
  - "[[Referenced SGs]] – Allow traffic from resources in another SG."
  - "[[Rule Evaluation]] – All rules are evaluated with an implicit deny for anything not explicitly allowed."
t_case_of_use:
  - Isolating database servers so they only accept traffic from application servers.
  - Allowing SSH access only from a bastion host SG.
t_choice: Use SG references instead of IP addresses for dynamic environments.
t_alternative: Use fixed IPs for static, tightly controlled access.
t_judgment: Human judgment needed to balance flexibility with security compliance.
t_insight:
  - SGs are stateful, so return traffic is automatically allowed.
  - Using SG references improves maintainability in dynamic scaling environments.
t_best_practice:
  - Apply least privilege—only open required ports and protocols.
  - Use descriptive names and tags for SGs.
  - Regularly audit and remove unused rules.
  - Group rules logically by function or tier.
t_pitfall:
  - Overly permissive 0.0.0.0/0 inbound rules.
  - Mixing unrelated rules in the same SG.
  - Forgetting that SGs are stateful, leading to unintended access.
t_results:
  - Clear, maintainable, and secure network access control.
  - Reduced attack surface and easier audits.
t_challenge:
  - Managing SG sprawl in large environments.
  - Coordinating SG changes across multiple teams.
t_step-name:
  - Identify Communication Requirements
  - Create SGs per Role or Tier
  - Apply Rules Using SG References
  - Audit and Optimize
t_step-description:
  - Map out which resources need to talk to each other and on which ports.
  - Define SGs for each functional group.
  - Reference SGs instead of IPs where possible.
  - Review SGs regularly for unused or overly permissive rules.
t_step-importance:
  - Ensures rules are purpose-driven.
  - Improves clarity and security.
  - Simplifies scaling and maintenance.
  - Maintains security posture.
t_step-result:
  - Communication matrix.
  - Segmented SGs.
  - Dynamic, maintainable rules.
  - Updated, secure SG configurations.
t_step-pitfalls:
  - Missing dependencies causing service failures.
  - Overloading a single SG with multiple roles.
  - Incorrect SG references causing blocked traffic.
  - Ignoring stale rules.
t_step-traceability:
  - Architecture diagrams.
  - IaC templates.
  - AWS console or CLI logs.
  - Security audit reports.
t_step-example:
  - Web tier needs HTTP/HTTPS from internet, DB tier needs MySQL from app tier.
  - SG-web, SG-app, SG-db.
  - SG-db allows inbound MySQL from SG-app.
  - Remove unused SSH rule from SG-web.
t_context: Security Group (SG) design patterns define reusable approaches for controlling inbound and outbound traffic at the instance or ENI level in AWS. They are stateful, meaning return traffic is automatically allowed, and are a primary layer of defense in VPC security architecture.
t_summary: A Security Group is like a virtual firewall for your cloud resources. It decides what kind of traffic can come in or go out, based on rules you set.
t_example: A three-tier app uses separate SGs for web, app, and DB tiers, with rules allowing only necessary inter-tier communication.
---

### Context

context:: Security Group (SG) design patterns define reusable approaches for controlling inbound and outbound traffic at the instance or ENI level in AWS. They are stateful, meaning return traffic is automatically allowed, and are a primary layer of defense in [[VPC]] security architecture.

### Summary

summary:: A Security Group is like a virtual firewall for your cloud resources. It decides what kind of traffic can come in or go out, based on rules you set.

### Elements

- element:: [[Inbound Rules]] – Define allowed incoming traffic by protocol, port, and source.
- element:: [[Outbound Rules]] – Define allowed outgoing traffic by protocol, port, and destination.
- element:: [[Self-Referencing SGs]] – Allow communication between resources using the same SG.
- element:: [[Referenced SGs]] – Allow traffic from resources in another SG.
- element:: [[Rule Evaluation]] – All rules are evaluated with an implicit deny for anything not explicitly allowed.

### Cases of Use

- case_of_use:: Isolating database servers so they only accept traffic from application servers.
- case_of_use:: Allowing SSH access only from a bastion host SG.

example:: A three-tier app uses separate SGs for web, app, and DB tiers, with rules allowing only necessary inter-tier communication.

### Decision-Making

- choice:: Use SG references instead of IP addresses for dynamic environments.
- alternative:: Use fixed IPs for static, tightly controlled access.
- judgment:: Human judgment needed to balance flexibility with security compliance.

### Takeaways

- insight:: SGs are stateful, so return traffic is automatically allowed.
- insight:: Using SG references improves maintainability in dynamic scaling environments.

### Best Practices

- best_practice:: Apply least privilege—only open required ports and protocols.
- best_practice:: Use descriptive names and tags for SGs.
- best_practice:: Regularly audit and remove unused rules.
- best_practice:: Group rules logically by function or tier.

### Pitfalls

- pitfall:: Overly permissive 0.0.0.0/0 inbound rules.
- pitfall:: Mixing unrelated rules in the same SG.
- pitfall:: Forgetting that SGs are stateful, leading to unintended access.

### Expected Results

- results:: Clear, maintainable, and secure network access control.
- results:: Reduced attack surface and easier audits.

### Challenges

- challenge:: Managing SG sprawl in large environments.
- challenge:: Coordinating SG changes across multiple teams.

### Steps Workflow

- step-name:: Identify Communication Requirements
  - step-description:: Map out which resources need to talk to each other and on which ports.
  - step-importance:: Ensures rules are purpose-driven.
  - step-result:: Communication matrix.
  - step-pitfalls:: Missing dependencies causing service failures.
  - step-traceability:: Architecture diagrams.
  - step-example:: Web tier needs HTTP/HTTPS from internet, DB tier needs MySQL from app tier.

- step-name:: Create SGs per Role or Tier
  - step-description:: Define SGs for each functional group.
  - step-importance:: Improves clarity and security.
  - step-result:: Segmented SGs.
  - step-pitfalls:: Overloading a single SG with multiple roles.
  - step-traceability:: IaC templates.
  - step-example:: SG-web, SG-app, SG-db.

- step-name:: Apply Rules Using SG References
  - step-description:: Reference SGs instead of IPs where possible.
  - step-importance:: Simplifies scaling and maintenance.
  - step-result:: Dynamic, maintainable rules.
  - step-pitfalls:: Incorrect SG references causing blocked traffic.
  - step-traceability:: AWS console or CLI logs.
  - step-example:: SG-db allows inbound MySQL from SG-app.

- step-name:: Audit and Optimize
  - step-description:: Review SGs regularly for unused or overly permissive rules.
  - step-importance:: Maintains security posture.
  - step-result:: Updated, secure SG configurations.
  - step-pitfalls:: Ignoring stale rules.
  - step-traceability:: Security audit reports.
  - step-example:: Remove unused SSH rule from SG-web.

### Reference

[[AWS]] - [[Security Groups for Your VPC]]

### Glossary

- [[Security Group]]: A virtual firewall controlling inbound and outbound traffic for AWS resources.
- [[Stateful]]: Property where return traffic is automatically allowed.

### Concepts

[[NACL Best Practices]]  
[[Security Controls in VPC]]  
[[Zero Trust Networking]]
___
