---
title: AWS Systems Manager Automation
type: "tool"
importance: "high"
complexity: "medium"
priority: NaN
urgency: "medium"
status: "open"
phase: "draft"
version: 0.1
last_review: 2025-09-08
tags: ["#aws","#operations","#automation","#ssm","#remediation"]
audience: ["Cloud Architect","DevOps Engineer","Security Engineer"]
moc: SSM
moc_reason: "used_in"
moc_strength: "core"
previous: "[[AWS Config Remediation]]"
next: "[[AWS SSM Documents]]"
next_reason: "bridges_to"
created_date: 2025-09-05
created_time:  "16:38"
---

### Context
context:: AWS Systems Manager Automation enables the creation and execution of runbooks (SSM documents) to automate operational tasks, incident response, and compliance remediations across AWS resources.

### Summary
summary:: Systems Manager Automation orchestrates predefined or custom workflows to manage AWS resources at scale, integrating with AWS Config, EventBridge, and Security Hub for event-driven operations and governance enforcement.

### Takeaways
insight:: Reduces manual intervention by automating repetitive operational tasks.
insight:: Supports both AWS-managed and custom automation documents.
insight:: Integrates with monitoring and compliance tools for proactive remediation.
insight:: Provides execution history for auditing and troubleshooting.

### Cases of Use
case_of_use:: Automatically restart EC2 instances that fail health checks.
case_of_use:: Apply security patches to a fleet of instances on a schedule.
example:: An EventBridge rule triggers an automation document to remediate non-compliant S3 bucket policies detected by AWS Config.

### Elements
element:: SSM Document (Automation) – Defines the steps and actions in the workflow.
element:: Execution Role – IAM role granting permissions for automation tasks.
element:: Parameters – Inputs required for automation execution.
element:: Targets – AWS resources affected by the automation.
element:: Integration – EventBridge, Config, Security Hub, Lambda.

### Steps Workflow
- step-name:: Define automation requirements
  - step-description:: Identify operational tasks suitable for automation.
  - step-importance:: Ensures automation aligns with business and compliance goals.
  - step-result:: Clear automation scope and objectives.
  - step-pitfalls:: Automating tasks without proper validation.
  - step-traceability:: Requirements documentation.
  - step-example:: Automating EBS snapshot creation.

- step-name:: Select or create SSM document
  - step-description:: Use AWS-managed runbooks or develop custom automation documents.
  - step-importance:: Provides the blueprint for automation.
  - step-result:: Document ready for execution.
  - step-pitfalls:: Syntax errors or unsupported actions.
  - step-traceability:: Document version control.
  - step-example:: Using `AWS-StopEC2Instance` managed document.

- step-name:: Assign execution role
  - step-description:: Create IAM role with least privilege for automation.
  - step-importance:: Secures automation execution.
  - step-result:: Authorized automation runs.
  - step-pitfalls:: Overly broad permissions.
  - step-traceability:: IAM policy change logs.
  - step-example:: Role allowing only `ec2:StopInstances` for stop-instance automation.

- step-name:: Execute automation
  - step-description:: Run manually, on schedule, or triggered by events.
  - step-importance:: Enables flexible execution models.
  - step-result:: Task completed without manual intervention.
  - step-pitfalls:: Running in production without testing.
  - step-traceability:: Automation execution logs.
  - step-example:: EventBridge triggers automation on EC2 health check failure.

- step-name:: Monitor and audit
  - step-description:: Review execution history and outputs.
  - step-importance:: Ensures accountability and continuous improvement.
  - step-result:: Audit-ready operational records.
  - step-pitfalls:: Ignoring failed executions.
  - step-traceability:: Automation execution reports.
  - step-example:: Reviewing monthly automation success rates.

### Best Practices
best_practice:: Test automation in non-production before deployment.
best_practice:: Use AWS-managed documents for common tasks.
best_practice:: Apply least privilege to execution roles.
best_practice:: Monitor automation metrics and logs.

### Decision-Making
choice:: Use event-driven automation for rapid incident response.
judgment:: Human review for automation affecting critical workloads.
alternative:: Manual execution for low-frequency or high-risk tasks.

### Pitfalls
pitfall:: Over-automation leading to unintended changes.
pitfall:: Not monitoring failed executions.
pitfall:: Using untested custom documents in production.

### Reference
[[AWS]] - [[Systems Manager Automation Documentation]]

### Glossary
[[SSM Document]]: JSON or YAML file defining automation steps.
[[Execution Role]]: IAM role granting permissions for automation tasks.
[[Runbook]]: Documented procedure for operational tasks.

### Sparks
[[Event-Driven Automation]]
[[Operational Runbooks]]
[[Least Privilege Execution]]
[[Compliance Remediation]]
title:: AWS Systems Manager Automation
moc:: SSM
title:: AWS Systems Manager Automation
moc:: SSM
title:: AWS Systems Manager Automation
moc:: SSM
title:: AWS Systems Manager Automation
moc:: SSM
title:: AWS Systems Manager Automation
moc:: SSM
moc:: SSM
title:: AWS Systems Manager Automation
moc:: SSM
title:: AWS Systems Manager Automation
moc:: SSM
title:: AWS Systems Manager Automation
moc:: SSM
title:: AWS Systems Manager Automation
