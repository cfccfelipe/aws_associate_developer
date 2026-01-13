---
title: Session Manager
type: concept
importance: high
complexity: medium
priority: NaN
urgency: high
category: AWS Compute
status:
  - open
  - done
phase: draft
version: 0.1
last_review: 2025-09-13
tags:
  - "#topic"
  - "#session"
  - "#access"
  - "#security"
audience:
  - cloud architect
  - security engineer
moc: AWS Compute Security
moc_reason: used_in
moc_strength: core
previous: "[[ENI attributes]]"
next: "[[Systems Manager]]"
next_reason: part_of
created_date: 2025-09-13
created_time: 15:16
t_step-name:
  - Attach IAM role
  - Verify SSM Agent
  - Start session
  - Enable logging
t_step-description:
  - Assign role with SSM permissions to EC2 instance.
  - Confirm agent is installed and running on instance.
  - Use AWS Console or CLI to initiate session.
  - Configure CloudWatch or S3 for session logs.
t_step-importance:
  - Enables session initiation.
  - Required for session connectivity.
  - Establishes secure connection.
  - Ensures auditability.
t_step-result:
  - Instance ready for Session Manager.
  - Agent operational.
  - Interactive shell access.
  - Session activity recorded.
t_step-pitfalls:
  - Missing `ssm:StartSession` permission.
  - Outdated agent blocks features.
  - IAM or agent misconfiguration.
  - Missing bucket or log group permissions.
t_step-traceability:
  - IAM policy and role logs.
  - Instance logs, agent version.
  - Session ID, CloudTrail logs.
  - Log destination config.
t_step-example:
  - Role with `AmazonSSMManagedInstanceCore`.
  - "`systemctl status amazon-ssm-agent`"
  - "`aws ssm start-session --target i-1234567890abcdef0`"
  - CloudWatch log group `/aws/ssm/session-logs`
t_context: AWS Session Manager provides secure, auditable access to EC2 instances without requiring open inbound ports, bastion hosts, or SSH keys. It centralizes access control and logging, supporting compliance, operational efficiency, and cross-platform management.
t_summary: Session Manager lets you connect to your cloud computers without opening any doors to the internet. It’s safer and easier than using SSH, and it keeps track of everything you do.
t_element:
  - SSM Agent – Installed on EC2 instances to enable Session Manager.
  - IAM Role – Grants permission to start sessions and access resources.
  - Session Logging – Records session activity to CloudWatch or S3.
  - Port Forwarding – Enables access to internal services via secure tunnel.
  - Cross-Platform Support – Works with Linux and Windows instances.
  - No Inbound Ports – Eliminates need for port 22 or bastion hosts.
t_case_of_use:
  - Connect to EC2 instances in private subnets without exposing SSH.
  - Audit administrator activity for compliance and security.
  - Forward ports securely to access internal web apps.
t_example: A DevOps team uses Session Manager to manage EC2 instances across multiple VPCs without maintaining SSH keys or bastion infrastructure.
t_choice: Enable Session Manager for secure access to EC2.
t_judgment: Decide whether to log sessions to CloudWatch or S3 based on audit needs.
t_alternative: Use SSH with bastion host if Session Manager is not supported.
t_insight: Session Manager simplifies access while improving security posture.
t_lesson: Eliminating open ports reduces attack surface and operational overhead.
t_best_practice:
  - Enable session logging for all administrative access.
  - Use IAM policies with least privilege for session initiation.
  - Validate SSM Agent installation and version regularly.
t_pitfall:
  - Missing IAM permissions prevent session initiation.
  - Uninstalled or outdated SSM Agent blocks access.
  - Not enabling logging loses audit trail.
t_results:
  - Secure, centralized access to EC2 instances.
  - Full auditability of user actions.
  - Reduced operational complexity and improved compliance.
t_challenge:
  - Ensuring consistent agent installation across fleets.
  - Managing IAM roles and session permissions.
  - Integrating port forwarding into workflows securely.
---

### Context

context:: AWS Session Manager provides secure, auditable access to EC2 instances without requiring open inbound ports, bastion hosts, or SSH keys. It centralizes access control and logging, supporting compliance, operational efficiency, and cross-platform management.

### Summary

summary:: Session Manager lets you connect to your cloud computers without opening any doors to the internet. It’s safer and easier than using SSH, and it keeps track of everything you do.

### Elements

element:: SSM Agent – Installed on EC2 instances to enable Session Manager.
element:: IAM Role – Grants permission to start sessions and access resources.
element:: Session Logging – Records session activity to CloudWatch or S3.
element:: Port Forwarding – Enables access to internal services via secure tunnel.
element:: Cross-Platform Support – Works with Linux and Windows instances.
element:: No Inbound Ports – Eliminates need for port 22 or bastion hosts.

### Cases of Use

case_of_use:: Connect to EC2 instances in private subnets without exposing SSH.
case_of_use:: Audit administrator activity for compliance and security.
case_of_use:: Forward ports securely to access internal web apps.

example:: A DevOps team uses Session Manager to manage EC2 instances across multiple VPCs without maintaining SSH keys or bastion infrastructure.

### Decision-Making

choice:: Enable Session Manager for secure access to EC2.
<!--SR:!2025-11-15,4,270-->
judgment:: Decide whether to log sessions to CloudWatch or S3 based on audit needs.
alternative:: Use SSH with bastion host if Session Manager is not supported.

### Takeaways

insight:: Session Manager simplifies access while improving security posture.
lesson:: Eliminating open ports reduces attack surface and operational overhead.

### Best Practices

best_practice:: Enable session logging for all administrative access.
best_practice:: Use IAM policies with least privilege for session initiation.
best_practice:: Validate SSM Agent installation and version regularly.

### Pitfalls

pitfall:: Missing IAM permissions prevent session initiation.
pitfall:: Uninstalled or outdated SSM Agent blocks access.
pitfall:: Not enabling logging loses audit trail.

### Expected Results

results:: Secure, centralized access to EC2 instances.
results:: Full auditability of user actions.
results:: Reduced operational complexity and improved compliance.

### Challenges

challenge:: Ensuring consistent agent installation across fleets.
challenge:: Managing IAM roles and session permissions.
challenge:: Integrating port forwarding into workflows securely.

### Steps Workflow

- step-name:: Attach IAM role
  - step-description:: Assign role with SSM permissions to EC2 instance.
  - step-importance:: Enables session initiation.
  - step-result:: Instance ready for Session Manager.
  - step-pitfalls:: Missing `ssm:StartSession` permission.
  - step-traceability:: IAM policy and role logs.
  - step-example:: Role with `AmazonSSMManagedInstanceCore`.

- step-name:: Verify SSM Agent
  - step-description:: Confirm agent is installed and running on instance.
  - step-importance:: Required for session connectivity.
  - step-result:: Agent operational.
  - step-pitfalls:: Outdated agent blocks features.
  - step-traceability:: Instance logs, agent version.
  - step-example:: `systemctl status amazon-ssm-agent`

- step-name:: Start session
  - step-description:: Use AWS Console or CLI to initiate session.
  - step-importance:: Establishes secure connection.
  - step-result:: Interactive shell access.
  - step-pitfalls:: IAM or agent misconfiguration.
  - step-traceability:: Session ID, CloudTrail logs.
  - step-example:: `aws ssm start-session --target i-1234567890abcdef0`

- step-name:: Enable logging
  - step-description:: Configure CloudWatch or S3 for session logs.
  - step-importance:: Ensures auditability.
  - step-result:: Session activity recorded.
  - step-pitfalls:: Missing bucket or log group permissions.
  - step-traceability:: Log destination config.
  - step-example:: CloudWatch log group `/aws/ssm/session-logs`

### Reference

[[AWS Docs]] - [[Session Manager Overview]]

### Glossary

[[Session Manager]]: Secure access tool for EC2 without open ports  
[[SSM Agent]]: Software enabling AWS Systems Manager features  
[[Port Forwarding]]: Secure tunnel to access internal services

### Concepts

[[Secure remote access]]  
[[Audit logging]]  
[[IAM-based control]]
