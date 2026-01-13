---
title: AWS WAF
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
  - "#waf"
  - "#security"
  - "#httpfilter"
audience:
  - CloudArchitect
  - SecurityEngineer
  - DevOpsEngineer
moc: Network Security Services
moc_reason: starter
moc_strength: core
previous: "[[AWS Shield]]"
next: "[[AWS Network Firewall]]"
next_reason: alternative_to
created_date: 2025-09-10
created_time: 18:04
t_step-name:
  - Identify Threats and Requirements
  - Create Web ACL
  - Add Managed and Custom Rules
  - Monitor and Tune
t_step-description:
  - Determine attack vectors and compliance needs.
  - Define rules and associate with resources.
  - Combine AWS Managed Rules with tailored conditions.
  - Review logs, adjust rules, and test changes.
t_step-importance:
  - Aligns WAF configuration with risk profile.
  - Establishes filtering logic.
  - Balances quick protection with specificity.
  - Maintains effectiveness and reduces false positives.
t_step-result:
  - Threat model document.
  - Web ACL active.
  - Comprehensive rule set.
  - Optimized WAF configuration.
t_step-pitfalls:
  - Ignoring application-specific vulnerabilities.
  - Missing association with target resource.
  - Conflicting rules causing unexpected behavior.
  - Ignoring CloudWatch alarms.
t_step-traceability:
  - Security assessment report.
  - WAF configuration logs.
  - Rule change history.
  - Monitoring dashboard.
t_step-example:
  - API vulnerable to SQL injection.
  - Web ACL linked to CloudFront distribution.
  - Managed SQLi rule + custom IP block list.
  - Remove overly restrictive geo-block.
t_context: AWS Web Application Firewall (WAF) protects web applications from common exploits and unwanted traffic by filtering HTTP/S requests. It integrates with CloudFront, Application Load Balancer (ALB), API Gateway, and AppSync, allowing centralized rule management.
t_summary: AWS WAF is a firewall for your web apps. It blocks malicious requests, filters traffic, and protects against attacks like SQL injection or cross-site scripting.
t_element:
  - "[[Web ACL]] – Collection of rules applied to a resource."
  - "[[Rules and Rule Groups]] – Define conditions for allowing, blocking, or counting requests."
  - "[[Managed Rule Groups]] – Preconfigured rules from AWS or partners."
  - "[[Custom Rules]] – User-defined conditions for filtering."
  - "[[Rate-Based Rules]] – Limit requests from specific IPs."
  - "[[Integration Points]] – CloudFront, ALB, API Gateway, AppSync."
t_case_of_use:
  - Blocking SQL injection attempts on a public API.
  - Limiting requests from abusive IP addresses.
  - Filtering traffic by geographic location.
t_example: An e-commerce site uses AWS WAF with CloudFront to block malicious bots and prevent XSS attacks.
t_choice: Use AWS WAF for Layer 7 protection of HTTP/S workloads.
t_alternative: Use AWS Network Firewall for VPC-level traffic filtering.
t_judgment: Human judgment needed to design effective rule sets.
t_insight:
  - WAF provides fine-grained control over HTTP/S traffic.
  - Managed rules accelerate deployment and reduce maintenance.
t_best_practice:
  - Start with AWS Managed Rules and refine with custom rules.
  - Use rate-based rules to mitigate brute-force attacks.
  - Regularly review logs to adjust filtering.
t_pitfall:
  - Overly broad rules blocking legitimate traffic.
  - Not monitoring WAF logs for false positives.
t_results:
  - Reduced exposure to web exploits.
  - Improved application availability and security posture.
t_challenge:
  - Balancing security with user experience.
  - Managing complex rule sets across multiple applications.
---

### Context

context:: AWS Web Application Firewall (WAF) protects web applications from common exploits and unwanted traffic by filtering HTTP/S requests. It integrates with CloudFront, Application Load Balancer (ALB), API Gateway, and AppSync, allowing centralized rule management.

### Summary

summary:: AWS WAF is a firewall for your web apps. It blocks malicious requests, filters traffic, and protects against attacks like SQL injection or cross-site scripting.

### Elements

element:: [[Web ACL]] – Collection of rules applied to a resource.  
element:: [[Rules and Rule Groups]] – Define conditions for allowing, blocking, or counting requests.  
element:: [[Managed Rule Groups]] – Preconfigured rules from AWS or partners.  
element:: [[Custom Rules]] – User-defined conditions for filtering.  
element:: [[Rate-Based Rules]] – Limit requests from specific IPs.  
element:: [[Integration Points]] – CloudFront, ALB, API Gateway, AppSync.

### Cases of Use

case_of_use:: Blocking SQL injection attempts on a public API.  
case_of_use:: Limiting requests from abusive IP addresses.  
case_of_use:: Filtering traffic by geographic location.

example:: An e-commerce site uses AWS WAF with CloudFront to block malicious bots and prevent XSS attacks.

### Decision-Making

choice:: Use AWS WAF for Layer 7 protection of HTTP/S workloads.  
alternative:: Use AWS Network Firewall for VPC-level traffic filtering.  
judgment:: Human judgment needed to design effective rule sets.

### Takeaways

insight:: WAF provides fine-grained control over HTTP/S traffic.  
insight:: Managed rules accelerate deployment and reduce maintenance.

### Best Practices

best_practice:: Start with AWS Managed Rules and refine with custom rules.  
best_practice:: Use rate-based rules to mitigate brute-force attacks.  
best_practice:: Regularly review logs to adjust filtering.

### Pitfalls

pitfall:: Overly broad rules blocking legitimate traffic.  
pitfall:: Not monitoring WAF logs for false positives.

### Expected Results

results:: Reduced exposure to web exploits.  
results:: Improved application availability and security posture.

### Challenges

challenge:: Balancing security with user experience.  
challenge:: Managing complex rule sets across multiple applications.

### Steps Workflow

- step-name:: Identify Threats and Requirements  
  - step-description:: Determine attack vectors and compliance needs.  
  - step-importance:: Aligns WAF configuration with risk profile.  
  - step-result:: Threat model document.  
  - step-pitfalls:: Ignoring application-specific vulnerabilities.  
  - step-traceability:: Security assessment report.  
  - step-example:: API vulnerable to SQL injection.

- step-name:: Create Web ACL  
  - step-description:: Define rules and associate with resources.  
  - step-importance:: Establishes filtering logic.  
  - step-result:: Web ACL active.  
  - step-pitfalls:: Missing association with target resource.  
  - step-traceability:: WAF configuration logs.  
  - step-example:: Web ACL linked to CloudFront distribution.

- step-name:: Add Managed and Custom Rules  
  - step-description:: Combine AWS Managed Rules with tailored conditions.  
  - step-importance:: Balances quick protection with specificity.  
  - step-result:: Comprehensive rule set.  
  - step-pitfalls:: Conflicting rules causing unexpected behavior.  
  - step-traceability:: Rule change history.  
  - step-example:: Managed SQLi rule + custom IP block list.

- step-name:: Monitor and Tune  
  - step-description:: Review logs, adjust rules, and test changes.  
  - step-importance:: Maintains effectiveness and reduces false positives.  
  - step-result:: Optimized WAF configuration.  
  - step-pitfalls:: Ignoring CloudWatch alarms.  
  - step-traceability:: Monitoring dashboard.  
  - step-example:: Remove overly restrictive geo-block.

### Reference

[[AWS]] - [[WAF Documentation]]  
[[AWS]] - [[Security Best Practices for Web Applications]]

### Glossary

[[Web ACL]]: Access control list for web traffic.  
[[Managed Rule Group]]: Prebuilt set of WAF rules.  
[[Rate-Based Rule]]: Limits requests from a source.

### Concepts

[[AWS Network Firewall]]  
[[AWS Shield]]  
[[CloudFront]]  
[[Amazon Route 53]]  
[[Traffic Mirroring]]
___
