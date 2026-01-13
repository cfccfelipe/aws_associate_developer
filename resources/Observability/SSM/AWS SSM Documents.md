---
title: AWS SSM Documents
type: "tool"
importance: "high"
complexity: "medium"
priority: NaN
urgency: "medium"
status: "open"
phase: "draft"
version: 0.1
last_review: 2025-09-08
tags: ["#aws","#operations","#automation","#ssm","#documents"]
audience: ["Cloud Architect","DevOps Engineer","Security Engineer"]
moc: SSM
moc_reason: "part_of"
moc_strength: "core"
previous: "[[AWS Systems Manager Automation]]"
next: "[[AWS SSM Run Command]]"
next_reason: "bridges_to"
created_date: 2025-09-05
created_time:  "16:39"
---

### Context
context:: AWS SSM Documents (SSM docs) define the actions that AWS Systems Manager performs on managed instances and resources, supporting automation, configuration, and operational tasks in JSON or YAML format.

### Summary
summary:: SSM Documents are reusable, version-controlled blueprints for executing tasks via Systems Manager, including Automation runbooks, Run Command instructions, and State Manager configurations, enabling consistent, repeatable operations at scale.

### Takeaways
insight:: Provide a standardized way to define operational procedures.
insight:: Support AWS-managed and custom documents.
insight:: Can be versioned and shared across accounts.
insight:: Enable automation for compliance, patching, and incident response.

### Cases of Use
case_of_use:: Automate patch installation across a fleet of EC2 instances.
case_of_use:: Enforce configuration baselines using State Manager.
example:: An SSM document defines steps to back up an EBS volume before applying updates.

### Elements
element:: Document Types – Automation, Command, Policy, Session, Package.
element:: Schema Versions – Define supported features and syntax.
element:: Parameters – Inputs required for document execution.
element:: Steps – Ordered actions such as AWS API calls or scripts.
element:: Permissions – IAM policies controlling document usage.
element:: Versioning – Maintain multiple versions for testing and production.

### Steps Workflow
- step-name:: Choose document type
  - step-description:: Select Automation, Command, or other type based on task.
  - step-importance:: Aligns document capabilities with operational needs.
  - step-result:: Appropriate document structure.
  - step-pitfalls:: Using wrong type limits functionality.
  - step-traceability:: Document metadata.
  - step-example:: Automation document for multi-step remediation.

- step-name:: Define schema and parameters
  - step-description:: Specify schema version and required inputs.
  - step-importance:: Ensures compatibility and flexibility.
  - step-result:: Document ready for execution with dynamic inputs.
  - step-pitfalls:: Missing parameters causing execution failure.
  - step-traceability:: Document definition logs.
  - step-example:: Parameter for target instance IDs.

- step-name:: Add steps
  - step-description:: Define ordered actions using AWS API calls or scripts.
  - step-importance:: Implements the operational workflow.
  - step-result:: Executable procedure.
  - step-pitfalls:: Incorrect step order causing errors.
  - step-traceability:: Step execution logs.
  - step-example:: Stop instance → Create snapshot → Start instance.

- step-name:: Assign permissions
  - step-description:: Grant IAM roles least privilege to execute the document.
  - step-importance:: Secures execution.
  - step-result:: Controlled document usage.
  - step-pitfalls:: Overly broad permissions.
  - step-traceability:: IAM policy change logs.
  - step-example:: Role allowing only `ssm:StartAutomationExecution`.

- step-name:: Test and publish
  - step-description:: Validate in non-production before release.
  - step-importance:: Prevents production issues.
  - step-result:: Stable, tested document.
  - step-pitfalls:: Skipping testing.
  - step-traceability:: Test execution logs.
  - step-example:: Testing patch automation in staging.

### Best Practices
best_practice:: Use AWS-managed documents for common tasks.
best_practice:: Apply least privilege to execution roles.
best_practice:: Version-control custom documents.
best_practice:: Test thoroughly before production deployment.

### Decision-Making
choice:: Use Automation documents for multi-step workflows.
judgment:: Human review of document changes before publishing.
alternative:: Use Run Command for single-step tasks.

### Pitfalls
pitfall:: Using outdated schema versions.
pitfall:: Over-permissive IAM roles.
pitfall:: Not versioning documents, causing rollback issues.

### Reference
[[AWS]] - [[SSM Documents Documentation]]

### Glossary
[[SSM Document]]: JSON/YAML file defining Systems Manager actions.
[[Automation Document]]: SSM document type for multi-step workflows.
[[Run Command]]: SSM feature for executing commands on instances.

### Sparks
[[Automation Runbooks]]
[[Configuration Enforcement]]
[[Versioned Procedures]]
[[Least Privilege Execution]]
title:: AWS SSM Documents
moc:: SSM
title:: AWS SSM Documents
moc:: SSM
title:: AWS SSM Documents
moc:: SSM
title:: AWS SSM Documents
moc:: SSM
title:: AWS SSM Documents
moc:: SSM
moc:: SSM
title:: AWS SSM Documents
moc:: SSM
title:: AWS SSM Documents
moc:: SSM
title:: AWS SSM Documents
moc:: SSM
title:: AWS SSM Documents
