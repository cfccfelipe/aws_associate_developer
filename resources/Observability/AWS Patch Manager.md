---
title: AWS Patch Manager
type: "tool"
importance: "high"
complexity: "medium"
priority: NaN
urgency: "medium"
status: "open"
phase: "draft"
version: 0.1
last_review: 2025-09-08
tags: ["#aws","#operations","#automation","#ssm","#patching"]
audience: ["Cloud Architect","DevOps Engineer","Systems Administrator"]
moc: AWS Operations and Automation
moc_reason: "used_in"
moc_strength: "core"
previous: "[[AWS SSM State Manager]]"
next: "[[AWS Maintenance Windows]]"
next_reason: "bridges_to"
created_date: 2025-09-05
created_time:  "16:42"
---

### Context
context:: AWS Systems Manager Patch Manager automates the process of scanning and applying security-related and other types of updates to managed instances, ensuring systems remain compliant and secure without manual patching.

### Summary
summary:: Patch Manager uses patch baselines to define approved patches for operating systems and applications, schedules patching via Maintenance Windows, and integrates with compliance reporting to track patch status across fleets.

### Takeaways
insight:: Automates patch compliance across large instance fleets.
insight:: Supports OS and application patching for multiple platforms.
insight:: Integrates with Maintenance Windows for controlled execution.
insight:: Provides compliance reports for governance and audits.

### Cases of Use
case_of_use:: Apply monthly security patches to all production EC2 instances.
case_of_use:: Scan instances weekly for missing critical updates.
example:: Patch Manager runs during a scheduled Maintenance Window to install approved patches on Linux and Windows servers.

### Elements
element:: Patch Baseline – Defines approved and rejected patches.
element:: Patch Groups – Tags grouping instances for patching.
element:: Maintenance Window – Scheduled time for patch operations.
element:: Compliance Reporting – Tracks patch status and compliance.
element:: Operating System Support – Windows, Amazon Linux, RHEL, Ubuntu, SUSE, and more.

### Steps Workflow
- step-name:: Define patch baseline
  - step-description:: Specify approved, rejected, and auto-approved patches.
  - step-importance:: Controls which patches are applied.
  - step-result:: Baseline ready for assignment.
  - step-pitfalls:: Overly broad approvals introducing instability.
  - step-traceability:: Patch baseline configuration logs.
  - step-example:: Auto-approve critical updates after 7 days.

- step-name:: Assign patch groups
  - step-description:: Tag instances to associate them with a patch baseline.
  - step-importance:: Enables targeted patching.
  - step-result:: Instances grouped for patch operations.
  - step-pitfalls:: Missing tags causing unpatched systems.
  - step-traceability:: Tagging audit logs.
  - step-example:: Tagging prod instances with `PatchGroup=Prod`.

- step-name:: Schedule maintenance window
  - step-description:: Define time slots for patching operations.
  - step-importance:: Minimizes service disruption.
  - step-result:: Controlled patch execution.
  - step-pitfalls:: Scheduling during peak usage.
  - step-traceability:: Maintenance Window logs.
  - step-example:: Weekly Sunday 2 AM patch window.

- step-name:: Run patch scan
  - step-description:: Evaluate instances for missing patches.
  - step-importance:: Identifies compliance gaps.
  - step-result:: Compliance report generated.
  - step-pitfalls:: Ignoring scan results.
  - step-traceability:: Scan execution logs.
  - step-example:: Weekly scan for critical updates.

- step-name:: Apply patches
  - step-description:: Install approved patches during Maintenance Window.
  - step-importance:: Keeps systems secure and compliant.
  - step-result:: Updated, compliant instances.
  - step-pitfalls:: Not testing patches before production rollout.
  - step-traceability:: Patch installation logs.
  - step-example:: Installing Windows Server security updates.

- step-name:: Review compliance
  - step-description:: Analyze compliance reports and remediate non-compliance.
  - step-importance:: Maintains governance and audit readiness.
  - step-result:: Verified patch compliance.
  - step-pitfalls:: Ignoring persistent non-compliance.
  - step-traceability:: Compliance dashboard logs.
  - step-example:: Reviewing monthly compliance summary.

### Best Practices
best_practice:: Test patches in staging before production deployment.
best_practice:: Use tags for dynamic patch group targeting.
best_practice:: Schedule patching during low-traffic periods.
best_practice:: Regularly review and update patch baselines.

### Decision-Making
choice:: Use Patch Manager for automated, scalable patch compliance.
judgment:: Human review of patch baselines before approval.
alternative:: Manual patching for isolated or legacy systems.

### Pitfalls
pitfall:: Overly broad patch approvals causing instability.
pitfall:: Missing tags leading to unpatched systems.
pitfall:: Not monitoring compliance reports.

### Reference
[[AWS]] - [[Patch Manager Documentation]]

### Glossary
[[Patch Baseline]]: Rules defining approved and rejected patches.
[[Patch Group]]: Tagged set of instances for patching.
[[Maintenance Window]]: Scheduled time for running patch operations.

### Sparks
[[Automated Patching]]
[[Patch Compliance Reporting]]
[[Tag-Based Targeting]]
[[Maintenance Window Integration]]
title:: AWS Patch Manager
moc:: AWS Operations and Automation
title:: AWS Patch Manager
moc:: AWS Operations and Automation
title:: AWS Patch Manager
moc:: AWS Operations and Automation
title:: AWS Patch Manager
moc:: AWS Operations and Automation
title:: AWS Patch Manager
moc:: AWS Operations and Automation
moc:: AWS Operations and Automation
title:: AWS Patch Manager
moc:: AWS Operations and Automation
title:: AWS Patch Manager
moc:: AWS Operations and Automation
title:: AWS Patch Manager
moc:: AWS Operations and Automation
title:: AWS Patch Manager
