---
title: Resizing procedure
type: implementation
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
  - "#resizing"
  - "#ec2"
  - "#capacity"
audience:
  - cloud architect
  - devops engineer
moc: AWS Compute Domain
moc_reason: implementation_of
moc_strength: core
previous: "[[Rightsizing strategy]]"
next: "[[Auto scaling modes]]"
next_reason: related_to
created_date: 2025-09-13
created_time: 15:37
t_step-name:
  - Prepare for resize
  - Stop instance
  - Modify instance type
  - Start instance
  - Update ASG (if applicable)
t_step-description:
  - Backup data, take snapshots, verify compatibility.
  - Stop EBS-backed instance to allow type change.
  - Change to desired type via console or CLI.
  - Restart instance and verify functionality.
  - Update launch template and refresh instances.
t_step-importance:
  - Prevents data loss and ensures smooth transition.
  - Required for most instance type changes.
  - Applies new capacity configuration.
  - Returns service to operation.
  - Ensures future launches use new type.
t_step-result:
  - Environment ready for change.
  - Instance ready for modification.
  - Instance updated to new type.
  - Instance running with new specs.
  - Fleet aligned with new configuration.
t_step-pitfalls:
  - Skipping backups risks irreversible loss.
  - Stopping instance store–backed instance deletes data.
  - Choosing unsupported type for AZ or AMI.
  - Missing driver updates causing boot failure.
  - Leaving old type in template causes drift.
t_step-traceability:
  - Snapshot IDs, compatibility checklist.
  - EC2 stop logs.
  - Modification logs.
  - System logs, CloudWatch metrics.
  - ASG activity logs.
t_step-example:
  - "`aws ec2 create-snapshot --volume-id vol-123`"
  - "`aws ec2 stop-instances --instance-ids i-123`"
  - "`aws ec2 modify-instance-attribute --instance-id i-123 --instance-type t3.large`"
  - "`aws ec2 start-instances --instance-ids i-123`"
  - "`aws autoscaling start-instance-refresh --auto-scaling-group-name myASG`"
t_context: The resizing procedure defines the safe, controlled steps to change the size or type of AWS compute resources—most commonly EC2 instances—without data loss or service disruption. It ensures compatibility, preserves configurations, and maintains continuity during capacity adjustments.
t_summary: Resizing is the process of changing your server’s size or type in AWS. Done right, it keeps your data safe, your IPs intact, and your service running smoothly.
t_element:
  - EBS-Backed Stop/Change/Start – Safest method for changing instance type.
  - Driver Compatibility – Ensure OS and drivers support new instance type.
  - Elastic IP (EIP) – Preserve public IP addresses across instance changes.
  - Auto Scaling Group (ASG) Refresh – Update launch templates and roll out changes.
  - Maintenance Window – Schedule changes to minimize impact.
t_case_of_use:
  - Upsize instances to handle increased workload.
  - Downsize to reduce costs after rightsizing analysis.
  - Change instance family for better performance or architecture fit.
t_example: A data analytics team resizes from m5.2xlarge to r6i.2xlarge to gain more memory for in-memory processing.
t_choice: Use stop/change/start for EBS-backed instances; recreate for instance store–backed.
t_judgment: Decide between in-place resize vs ASG rolling update.
t_alternative: Use blue/green deployment for zero-downtime migrations.
t_insight: A well-planned resize avoids downtime surprises and preserves configurations.
t_lesson: Always validate driver and kernel compatibility before resizing.
t_best_practice:
  - Test new instance type in staging before production change.
  - Backup data and take EBS snapshots before resizing.
  - Update launch templates for ASG-managed fleets.
t_pitfall:
  - Resizing instance store–backed instances causes data loss.
  - Forgetting to update ASG templates leads to reversion on scale events.
  - Not verifying network performance changes between instance families.
t_results:
  - Instance resized with minimal downtime.
  - Preserved IP addresses and configurations.
  - Improved performance or cost efficiency.
t_challenge:
  - Coordinating resize across multiple instances or regions.
  - Managing dependencies and licensing tied to instance type.
  - Handling driver/kernel updates for specialized hardware (ENA, NVMe).
---

### Context

context:: The resizing procedure defines the safe, controlled steps to change the size or type of AWS compute resources—most commonly EC2 instances—without data loss or service disruption. It ensures compatibility, preserves configurations, and maintains continuity during capacity adjustments.

### Summary

summary:: Resizing is the process of changing your server’s size or type in AWS. Done right, it keeps your data safe, your IPs intact, and your service running smoothly.

### Elements

element:: EBS-Backed Stop/Change/Start – Safest method for changing instance type.
element:: Driver Compatibility – Ensure OS and drivers support new instance type.
element:: Elastic IP (EIP) – Preserve public IP addresses across instance changes.
element:: Auto Scaling Group (ASG) Refresh – Update launch templates and roll out changes.
element:: Maintenance Window – Schedule changes to minimize impact.

### Cases of Use

case_of_use:: Upsize instances to handle increased workload.
case_of_use:: Downsize to reduce costs after rightsizing analysis.
case_of_use:: Change instance family for better performance or architecture fit.

example:: A data analytics team resizes from m5.2xlarge to r6i.2xlarge to gain more memory for in-memory processing.

### Decision-Making

choice:: Use stop/change/start for EBS-backed instances; recreate for instance store–backed.
judgment:: Decide between in-place resize vs ASG rolling update.
alternative:: Use blue/green deployment for zero-downtime migrations.

### Takeaways

insight:: A well-planned resize avoids downtime surprises and preserves configurations.
lesson:: Always validate driver and kernel compatibility before resizing.

### Best Practices

best_practice:: Test new instance type in staging before production change.
best_practice:: Backup data and take EBS snapshots before resizing.
best_practice:: Update launch templates for ASG-managed fleets.

### Pitfalls

pitfall:: Resizing instance store–backed instances causes data loss.
pitfall:: Forgetting to update ASG templates leads to reversion on scale events.
pitfall:: Not verifying network performance changes between instance families.

### Expected Results

results:: Instance resized with minimal downtime.
results:: Preserved IP addresses and configurations.
results:: Improved performance or cost efficiency.

### Challenges

challenge:: Coordinating resize across multiple instances or regions.
challenge:: Managing dependencies and licensing tied to instance type.
challenge:: Handling driver/kernel updates for specialized hardware (ENA, NVMe).

### Steps Workflow

- step-name:: Prepare for resize
  - step-description:: Backup data, take snapshots, verify compatibility.
  - step-importance:: Prevents data loss and ensures smooth transition.
  - step-result:: Environment ready for change.
  - step-pitfalls:: Skipping backups risks irreversible loss.
  - step-traceability:: Snapshot IDs, compatibility checklist.
  - step-example:: `aws ec2 create-snapshot --volume-id vol-123`

- step-name:: Stop instance
  - step-description:: Stop EBS-backed instance to allow type change.
  - step-importance:: Required for most instance type changes.
  - step-result:: Instance ready for modification.
  - step-pitfalls:: Stopping instance store–backed instance deletes data.
  - step-traceability:: EC2 stop logs.
  - step-example:: `aws ec2 stop-instances --instance-ids i-123`

- step-name:: Modify instance type
  - step-description:: Change to desired type via console or CLI.
  - step-importance:: Applies new capacity configuration.
  - step-result:: Instance updated to new type.
  - step-pitfalls:: Choosing unsupported type for AZ or AMI.
  - step-traceability:: Modification logs.
  - step-example:: `aws ec2 modify-instance-attribute --instance-id i-123 --instance-type t3.large`

- step-name:: Start instance
  - step-description:: Restart instance and verify functionality.
  - step-importance:: Returns service to operation.
  - step-result:: Instance running with new specs.
  - step-pitfalls:: Missing driver updates causing boot failure.
  - step-traceability:: System logs, CloudWatch metrics.
  - step-example:: `aws ec2 start-instances --instance-ids i-123`

- step-name:: Update ASG (if applicable)
  - step-description:: Update launch template and refresh instances.
  - step-importance:: Ensures future launches use new type.
  - step-result:: Fleet aligned with new configuration.
  - step-pitfalls:: Leaving old type in template causes drift.
  - step-traceability:: ASG activity logs.
  - step-example:: `aws autoscaling start-instance-refresh --auto-scaling-group-name myASG`

### Reference

[[AWS Docs]] - [[Change Instance Type]]

### Glossary

[[EBS-Backed Instance]]: EC2 instance with root volume stored in EBS  
[[Instance Store–Backed]]: EC2 instance with ephemeral root volume  
[[ASG Instance Refresh]]: Rolling replacement of instances in an Auto Scaling Group

### Concepts

[[Change management]]  
[[Capacity adjustment]]  
[[Infrastructure as Code updates]]
