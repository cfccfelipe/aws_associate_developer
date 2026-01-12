---
title: AMI storage model
type: concept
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
  - "#ami"
  - "#storage"
  - "#ec2"
audience:
  - cloud architect
  - devops engineer
moc: AWS Image Managment
moc_reason: part_of
moc_strength: medium
previous: "[[Instance store]]"
next: "[[AMI lifecycle]]"
next_reason: part_of
created_date: 2025-09-13
created_time: 15:32
t_step-name:
  - Choose storage model
  - Create AMI
  - Launch instance
t_step-description:
  - Decide between EBS-backed or instance store–backed AMI.
  - Use EC2 console or CLI to create AMI from instance or snapshot.
  - Start EC2 from AMI with desired instance type and settings.
t_step-importance:
  - Aligns storage behavior with workload.
  - Establishes reusable image.
  - Deploys workload from image.
t_step-result:
  - AMI created with correct backing.
  - AMI available for launches.
  - Instance running with defined root volume.
t_step-pitfalls:
  - Misaligned choice causes operational issues.
  - Missing updates or security patches.
  - AZ mismatch for EBS-backed AMI.
t_step-traceability:
  - Architecture decision log.
  - AMI ID, creation logs.
  - Instance launch logs.
t_step-example:
  - EBS-backed AMI for production web server.
  - '`aws ec2 create-image --instance-id i-123 --name "web-ami"`'
  - Launch from AMI in same region/AZ as EBS volume.
t_context: The AMI (Amazon Machine Image) storage model determines how EC2 instances are launched and booted. AMIs can be backed by EBS volumes or instance store, affecting launch speed, persistence, and operational flexibility. The root device volume type defines the boot behavior and storage lifecycle.
t_summary: The AMI storage model decides where your server’s main disk comes from. EBS-backed AMIs start faster and keep data when stopped, while instance store–backed AMIs are faster at raw I/O but lose data when stopped.
t_element:
  - EBS-Backed AMI – Root volume stored in EBS; supports stop/start; persistent.
  - Instance Store–Backed AMI – Root volume stored on ephemeral storage; data lost on stop/terminate.
  - Root Device Volume – Primary boot volume defined in AMI.
  - Snapshots – Used to create EBS-backed AMIs and replicate them.
  - Launch Time – EBS-backed AMIs launch quickly; instance store requires full copy at launch.
  - Storage Lifecycle – EBS persists beyond instance lifecycle; instance store does not.
t_case_of_use:
  - Use EBS-backed AMIs for general-purpose workloads needing persistence.
  - Use instance store–backed AMIs for high-performance, ephemeral workloads.
  - Create golden images for rapid deployment across regions.
t_example: A web application uses an EBS-backed AMI to ensure configuration persists when instances are stopped for maintenance.
t_choice: Select AMI storage model based on persistence, performance, and cost needs.
t_judgment: Decide whether stop/start capability is required.
t_alternative: Use container images for stateless workloads instead of AMIs.
t_insight: AMI storage model impacts durability, launch speed, and operational flexibility.
t_lesson: EBS-backed AMIs are more versatile; instance store–backed AMIs are niche but high-performance.
t_best_practice:
  - Use EBS-backed AMIs for most workloads to enable stop/start and snapshot backups.
  - Tag AMIs with creation date and purpose for lifecycle management.
  - Regularly update AMIs to include latest patches and configurations.
t_pitfall:
  - Using instance store–backed AMIs without accounting for data loss risk.
  - Large EBS root volumes increase snapshot and launch times.
  - Not cleaning up unused AMIs leads to storage cost creep.
t_results:
  - Predictable boot behavior aligned with workload needs.
  - Simplified backup and replication for EBS-backed AMIs.
  - Optimized performance for ephemeral workloads.
t_challenge:
  - Migrating from instance store–backed to EBS-backed AMIs.
  - Managing AMI sprawl across accounts and regions.
  - Balancing performance with persistence requirements.
---

### Context

context:: The AMI (Amazon Machine Image) storage model determines how EC2 instances are launched and booted. AMIs can be backed by EBS volumes or instance store, affecting launch speed, persistence, and operational flexibility. The root device volume type defines the boot behavior and storage lifecycle.

### Summary

summary:: The AMI storage model decides where your server’s main disk comes from. EBS-backed AMIs start faster and keep data when stopped, while instance store–backed AMIs are faster at raw I/O but lose data when stopped.

### Elements

element:: EBS-Backed AMI – Root volume stored in EBS; supports stop/start; persistent.
element:: Instance Store–Backed AMI – Root volume stored on ephemeral storage; data lost on stop/terminate.
element:: Root Device Volume – Primary boot volume defined in AMI.
element:: Snapshots – Used to create EBS-backed AMIs and replicate them.
element:: Launch Time – EBS-backed AMIs launch quickly; instance store requires full copy at launch.
element:: Storage Lifecycle – EBS persists beyond instance lifecycle; instance store does not.

### Cases of Use

case_of_use:: Use EBS-backed AMIs for general-purpose workloads needing persistence.
case_of_use:: Use instance store–backed AMIs for high-performance, ephemeral workloads.
case_of_use:: Create golden images for rapid deployment across regions.

example:: A web application uses an EBS-backed AMI to ensure configuration persists when instances are stopped for maintenance.

### Decision-Making

choice:: Select AMI storage model based on persistence, performance, and cost needs.
judgment:: Decide whether stop/start capability is required.
alternative:: Use container images for stateless workloads instead of AMIs.

### Takeaways

insight:: AMI storage model impacts durability, launch speed, and operational flexibility.
lesson:: EBS-backed AMIs are more versatile; instance store–backed AMIs are niche but high-performance.

### Best Practices

best_practice:: Use EBS-backed AMIs for most workloads to enable stop/start and snapshot backups.
best_practice:: Tag AMIs with creation date and purpose for lifecycle management.
best_practice:: Regularly update AMIs to include latest patches and configurations.

### Pitfalls

pitfall:: Using instance store–backed AMIs without accounting for data loss risk.
pitfall:: Large EBS root volumes increase snapshot and launch times.
pitfall:: Not cleaning up unused AMIs leads to storage cost creep.

### Expected Results

results:: Predictable boot behavior aligned with workload needs.
results:: Simplified backup and replication for EBS-backed AMIs.
results:: Optimized performance for ephemeral workloads.

### Challenges

challenge:: Migrating from instance store–backed to EBS-backed AMIs.
challenge:: Managing AMI sprawl across accounts and regions.
challenge:: Balancing performance with persistence requirements.

### Steps Workflow

- step-name:: Choose storage model
  - step-description:: Decide between EBS-backed or instance store–backed AMI.
  - step-importance:: Aligns storage behavior with workload.
  - step-result:: AMI created with correct backing.
  - step-pitfalls:: Misaligned choice causes operational issues.
  - step-traceability:: Architecture decision log.
  - step-example:: EBS-backed AMI for production web server.

- step-name:: Create AMI
  - step-description:: Use EC2 console or CLI to create AMI from instance or snapshot.
  - step-importance:: Establishes reusable image.
  - step-result:: AMI available for launches.
  - step-pitfalls:: Missing updates or security patches.
  - step-traceability:: AMI ID, creation logs.
  - step-example:: `aws ec2 create-image --instance-id i-123 --name "web-ami"`

- step-name:: Launch instance
  - step-description:: Start EC2 from AMI with desired instance type and settings.
  - step-importance:: Deploys workload from image.
  - step-result:: Instance running with defined root volume.
  - step-pitfalls:: AZ mismatch for EBS-backed AMI.
  - step-traceability:: Instance launch logs.
  - step-example:: Launch from AMI in same region/AZ as EBS volume.

### Reference

[[AWS Docs]] - [[AMI Storage]]

### Glossary

[[AMI]]: Amazon Machine Image, template for launching EC2 instances  
[[EBS-Backed]]: AMI with root volume stored in EBS  
[[Instance Store–Backed]]: AMI with root volume stored on ephemeral storage

### Concepts

[[Image management]]  
[[Boot process]]  
[[Storage persistence]]
