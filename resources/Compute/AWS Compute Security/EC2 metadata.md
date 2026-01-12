---
title: EC2 metadata
type: implementation
importance: medium
complexity: medium
priority: NaN
urgency: medium
category: AWS Compute
status:
  - open
  - close
phase: draft
version: 0.1
last_review: 2025-09-13
tags:
  - "#topic"
  - "#metadata"
  - "#ec2"
  - "#bootstrap"
audience:
  - cloud architect
  - devops engineer
moc: AWS Compute Security
moc_reason: used_in
moc_strength: medium
previous: "[[Systems Manager]]"
next: "[[Nitro Enclaves]]"
next_reason: used_in
created_date: 2025-09-13
created_time: 15:18
t_step-name:
  - Enable IMDSv2
  - Access metadata
  - Use user data
t_step-description:
  - Configure instance to require session tokens for metadata access.
  - Use HTTP GET with token to retrieve metadata fields.
  - Pass script or config during instance launch.
t_step-importance:
  - Enhances security posture.
  - Enables dynamic configuration.
  - Automates bootstrapping.
t_step-result:
  - Metadata access protected.
  - Metadata retrieved securely.
  - Instance configured at startup.
t_step-pitfalls:
  - Incompatible legacy scripts.
  - Token expiration or missing headers.
  - Syntax errors or missing permissions.
t_step-traceability:
  - Launch template, instance settings.
  - Access logs, script output.
  - Cloud-init logs, EC2 console.
t_step-example:
  - "`http-token-required = true`"
  - '`curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/`'
  - Install Apache via user data script.
t_context: EC2 metadata provides instance-specific information and configuration at runtime. It supports bootstrapping, automation, and dynamic discovery of instance properties. Accessing metadata is essential for scripting, monitoring, and secure identity verification.
t_summary: EC2 metadata is a way for your cloud computer to learn about itself. It includes things like its IP address, ID, and startup instructions, which help it run properly and connect to other services.
t_element:
  - Instance Metadata Service (IMDS) – HTTP endpoint for retrieving metadata.
  - Static Metadata – Includes instance ID, AMI ID, launch index, and region.
  - Dynamic Metadata – Includes identity documents, PKCS7 signature, and monitoring status.
  - User Data – Custom script or configuration passed at launch.
  - IMDSv2 – Secure version requiring session token for access.
  - Metadata Categories – Network, storage, identity, tags, and autoscaling state.
t_case_of_use:
  - Retrieve instance ID and region for dynamic configuration.
  - Use user data to install packages or configure services at boot.
  - Validate instance identity using signed metadata for secure access.
t_example: A startup script uses metadata to tag the instance with its environment and role during launch.
t_choice: Use IMDSv2 for secure metadata access.
t_judgment: Decide which metadata fields are needed for automation or monitoring.
t_alternative: Use Systems Manager Parameter Store for external configuration.
t_insight: Metadata enables dynamic configuration and secure identity verification.
t_lesson: IMDSv2 improves security by requiring session tokens.
t_best_practice:
  - Always use IMDSv2 to prevent SSRF attacks.
  - Limit metadata access to trusted scripts and processes.
  - Validate metadata before using it in automation.
t_pitfall:
  - Using IMDSv1 exposes instance to potential SSRF vulnerabilities.
  - Overreliance on metadata for critical logic without fallback.
  - Misconfigured user data scripts can fail silently.
t_results:
  - Instance retrieves metadata securely and uses it for configuration.
  - Bootstrapping and automation workflows execute reliably.
  - Identity and environment context available for monitoring and tagging.
t_challenge:
  - Migrating legacy scripts to IMDSv2.
  - Securing metadata access in multi-user environments.
  - Debugging failed user data execution.
---

### Context

context:: EC2 metadata provides instance-specific information and configuration at runtime. It supports bootstrapping, automation, and dynamic discovery of instance properties. Accessing metadata is essential for scripting, monitoring, and secure identity verification.

### Summary

summary:: EC2 metadata is a way for your cloud computer to learn about itself. It includes things like its IP address, ID, and startup instructions, which help it run properly and connect to other services.

### Elements

element:: Instance Metadata Service (IMDS) – HTTP endpoint for retrieving metadata.
element:: Static Metadata – Includes instance ID, AMI ID, launch index, and region.
element:: Dynamic Metadata – Includes identity documents, PKCS7 signature, and monitoring status.
element:: User Data – Custom script or configuration passed at launch.
element:: IMDSv2 – Secure version requiring session token for access.
element:: Metadata Categories – Network, storage, identity, tags, and autoscaling state.

### Cases of Use

case_of_use:: Retrieve instance ID and region for dynamic configuration.
case_of_use:: Use user data to install packages or configure services at boot.
case_of_use:: Validate instance identity using signed metadata for secure access.

example:: A startup script uses metadata to tag the instance with its environment and role during launch.

### Decision-Making

choice:: Use IMDSv2 for secure metadata access.
judgment:: Decide which metadata fields are needed for automation or monitoring.
alternative:: Use Systems Manager Parameter Store for external configuration.

### Takeaways

insight:: Metadata enables dynamic configuration and secure identity verification.
lesson:: IMDSv2 improves security by requiring session tokens.

### Best Practices

best_practice:: Always use IMDSv2 to prevent SSRF attacks.
best_practice:: Limit metadata access to trusted scripts and processes.
best_practice:: Validate metadata before using it in automation.

### Pitfalls

pitfall:: Using IMDSv1 exposes instance to potential SSRF vulnerabilities.
pitfall:: Overreliance on metadata for critical logic without fallback.
pitfall:: Misconfigured user data scripts can fail silently.

### Expected Results

results:: Instance retrieves metadata securely and uses it for configuration.
results:: Bootstrapping and automation workflows execute reliably.
results:: Identity and environment context available for monitoring and tagging.

### Challenges

challenge:: Migrating legacy scripts to IMDSv2.
challenge:: Securing metadata access in multi-user environments.
challenge:: Debugging failed user data execution.

### Steps Workflow

- step-name:: Enable IMDSv2
  - step-description:: Configure instance to require session tokens for metadata access.
  - step-importance:: Enhances security posture.
  - step-result:: Metadata access protected.
  - step-pitfalls:: Incompatible legacy scripts.
  - step-traceability:: Launch template, instance settings.
  - step-example:: `http-token-required = true`

- step-name:: Access metadata
  - step-description:: Use HTTP GET with token to retrieve metadata fields.
  - step-importance:: Enables dynamic configuration.
  - step-result:: Metadata retrieved securely.
  - step-pitfalls:: Token expiration or missing headers.
  - step-traceability:: Access logs, script output.
  - step-example:: `curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/`

- step-name:: Use user data
  - step-description:: Pass script or config during instance launch.
  - step-importance:: Automates bootstrapping.
  - step-result:: Instance configured at startup.
  - step-pitfalls:: Syntax errors or missing permissions.
  - step-traceability:: Cloud-init logs, EC2 console.
  - step-example:: Install Apache via user data script.

### Reference

[[AWS Docs]] - [[Instance Metadata and User Data]]

### Glossary

[[IMDS]]: Instance Metadata Service, endpoint for EC2 metadata  
[[User Data]]: Script or configuration passed at launch  
[[PKCS7]]: Cryptographic signature format used in identity documents

### Concepts

[[Bootstrapping automation]]  
[[Secure identity verification]]  
[[Runtime configuration]]
