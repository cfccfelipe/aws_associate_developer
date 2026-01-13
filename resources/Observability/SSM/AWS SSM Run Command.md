---
title: AWS SSM Run Command
type: "tool"
importance: "high"
complexity: "medium"
priority: NaN
urgency: "medium"
status: "open"
phase: "draft"
version: 0.1
last_review: 2025-09-08
tags: ["#aws","#operations","#automation","#ssm","#runcommand"]
audience: ["Cloud Architect","DevOps Engineer","Systems Administrator"]
moc: SSM
moc_reason: "used_in"
moc_strength: "core"
previous: "[[AWS SSM Documents]]"
next: "[[AWS SSM State Manager]]"
next_reason: "bridges_to"
created_date: 2025-09-05
created_time:  "16:40"
---

### Context
context:: AWS Systems Manager Run Command enables secure, remote execution of commands on managed instances without requiring SSH or RDP access, improving operational efficiency and security.

### Summary
summary:: Run Command executes shell scripts, PowerShell commands, or predefined SSM documents across one or many managed instances, supporting role-based access control, logging, and integration with automation workflows.

### Takeaways
insight:: Eliminates the need for direct network access to instances.
insight:: Supports parallel execution across multiple targets.
insight:: Integrates with CloudWatch Logs and S3 for output storage.
insight:: Uses IAM roles to enforce least privilege.

### Cases of Use
case_of_use:: Patch multiple EC2 instances without logging into each one.
case_of_use:: Collect system inventory data from a fleet of servers.
example:: Run Command executes a script to update application configuration files on all production instances.

### Elements
element:: Managed Instances – EC2 or on-premises servers with SSM Agent installed.
element:: SSM Documents – Define the actions Run Command will execute.
element:: Targets – Instances selected by ID, tag, or resource group.
element:: IAM Roles – Control permissions for command execution.
element:: Output Options – Store results in CloudWatch Logs or S3.

### Steps Workflow
- step-name:: Identify target instances
  - step-description:: Select instances by ID, tag, or resource group.
  - step-importance:: Ensures commands run on intended systems.
  - step-result:: Defined execution scope.
  - step-pitfalls:: Incorrect targeting causing unintended changes.
  - step-traceability:: Target selection logs.
  - step-example:: Selecting all instances with tag `Environment=Prod`.

- step-name:: Choose or create SSM document
  - step-description:: Select AWS-managed or custom document defining the command.
  - step-importance:: Provides the execution blueprint.
  - step-result:: Document ready for execution.
  - step-pitfalls:: Using outdated or incorrect document.
  - step-traceability:: Document version logs.
  - step-example:: Using `AWS-RunShellScript` to execute a bash script.

- step-name:: Configure execution parameters
  - step-description:: Set command parameters, concurrency, and error thresholds.
  - step-importance:: Controls execution behavior and safety.
  - step-result:: Optimized and safe execution.
  - step-pitfalls:: High concurrency causing resource contention.
  - step-traceability:: Execution parameter logs.
  - step-example:: Limiting concurrency to 5 instances at a time.

- step-name:: Assign IAM role
  - step-description:: Use a role with least privilege for execution.
  - step-importance:: Secures command execution.
  - step-result:: Authorized and controlled access.
  - step-pitfalls:: Overly broad permissions.
  - step-traceability:: IAM role change logs.
  - step-example:: Role allowing only `ssm:SendCommand` to specific instances.

- step-name:: Execute and monitor
  - step-description:: Run the command and track progress in the console.
  - step-importance:: Ensures visibility and control.
  - step-result:: Verified execution and captured output.
  - step-pitfalls:: Ignoring failed executions.
  - step-traceability:: Command execution logs.
  - step-example:: Monitoring patch installation progress.

- step-name:: Store and review output
  - step-description:: Save results to CloudWatch Logs or S3 for auditing.
  - step-importance:: Maintains operational records.
  - step-result:: Audit-ready execution history.
  - step-pitfalls:: Not enabling output storage.
  - step-traceability:: Output storage logs.
  - step-example:: Storing script output in S3 for compliance review.

### Best Practices
best_practice:: Use tags for dynamic targeting of instances.
best_practice:: Limit concurrency to reduce operational risk.
best_practice:: Store all outputs for auditing and troubleshooting.
best_practice:: Test commands in non-production before wide deployment.

### Decision-Making
choice:: Use Run Command for secure, scalable remote management.
judgment:: Human review of commands before execution in production.
alternative:: Use Session Manager for interactive troubleshooting.

### Pitfalls
pitfall:: Running commands on unintended instances due to poor targeting.
pitfall:: Over-permissive IAM roles.
pitfall:: Not monitoring execution results.

### Reference
[[AWS]] - [[SSM Run Command Documentation]]

### Glossary
[[Run Command]]: SSM feature for executing commands remotely on managed instances.
[[Managed Instance]]: EC2 or on-premises server with SSM Agent installed.
[[Concurrency]]: Number of instances executing the command simultaneously.

### Sparks
[[Remote Command Execution]]
[[Tag-Based Targeting]]
[[Audit Logging]]
[[Parallel Operations]]
title:: AWS SSM Run Command
moc:: SSM
title:: AWS SSM Run Command
moc:: SSM
title:: AWS SSM Run Command
moc:: SSM
title:: AWS SSM Run Command
moc:: SSM
title:: AWS SSM Run Command
moc:: SSM
moc:: SSM
title:: AWS SSM Run Command
moc:: SSM
title:: AWS SSM Run Command
moc:: SSM
title:: AWS SSM Run Command
moc:: SSM
title:: AWS SSM Run Command
