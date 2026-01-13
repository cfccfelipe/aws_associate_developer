---
title: Bare metal vs host
type: concept
importance: medium
complexity: medium
priority: NaN
urgency: medium
category: AWS Compute
status:
  - open
phase: draft
version: 0.1
last_review: 2025-09-13
tags:
  - "#topic"
  - "#tenancy"
  - "#baremetal"
  - "#dedicated"
audience:
  - cloud architect
  - infra engineer
moc: AWS Compute Tenancy
moc_reason: contrasts_with
moc_strength: medium
previous: "[[Spot instances]]"
next: "[[Security groups]]"
next_reason: used_in
created_date: 2025-09-13
created_time: 15:13
t_step-name:
  - Assess workload requirements
  - Choose tenancy model
  - Monitor and audit
t_step-description:
  - Determine if hardware access, licensing, or isolation is needed.
  - Select bare metal, dedicated host, or shared tenancy.
  - Track instance placement and host usage.
t_step-importance:
  - Aligns tenancy to workload traits.
  - Impacts cost and compliance.
  - Ensures compliance and cost control.
t_step-result:
  - Tenancy model selected.
  - Instance launched with correct tenancy.
  - Auditable tenancy records.
t_step-pitfalls:
  - Overlooking licensing constraints.
  - Misconfigured launch parameters.
  - Missing logs or misaligned tagging.
t_step-traceability:
  - Architecture decision log.
  - EC2 launch template.
  - CloudTrail, AWS Config.
t_step-example:
  - BYOL Oracle → dedicated host.
  - "`tenancy = host` in launch config."
  - Tag host with `license:oracle`.
t_context: EC2 tenancy models define how instances are allocated on physical hardware. Bare metal and dedicated host options provide isolation, licensing control, and hardware-level access. Understanding the differences is essential for compliance, performance tuning, and legacy workload migration.
t_summary: Bare metal and dedicated hosts are ways to run cloud computers without sharing them. Bare metal gives you full access to the hardware, while dedicated hosts let you control how virtual machines are placed.
t_element:
  - Bare Metal – EC2 instance with no virtualization layer; full hardware access.
  - Dedicated Host – Physical server reserved for your account; control over instance placement.
  - Dedicated Instance – Instance running on hardware reserved for one account, but without placement control.
  - Shared Tenancy – Default model where multiple accounts share physical hosts.
  - Licensing Control – Dedicated hosts allow BYOL (bring your own license) for software.
t_case_of_use:
  - Use bare metal for workloads requiring direct access to hardware (e.g., hypervisors, custom drivers).
  - Use dedicated host for compliance with licensing or placement policies.
  - Use shared tenancy for general-purpose workloads without isolation requirements.
t_example: A financial firm uses dedicated hosts to run licensed Oracle software with strict placement and audit controls.
t_choice: Select tenancy based on isolation, licensing, and hardware access needs.
t_judgment: Evaluate whether virtualization impacts workload performance or compliance.
t_alternative: Use shared tenancy for cost-effective, flexible deployments.
t_insight: Bare metal offers full control; dedicated host offers placement and licensing flexibility.
t_lesson: Tenancy impacts cost, performance, and compliance posture.
t_best_practice:
  - Use bare metal for hypervisor or container host deployments.
  - Track host usage and placement with AWS Config and CloudTrail.
  - Document tenancy decisions for audit and cost tracking.
t_pitfall:
  - Confusing dedicated instance with dedicated host—only host gives placement control.
  - Bare metal lacks SLA for instance recovery (no 40-second guarantee).
  - Higher cost if tenancy is misaligned with workload needs.
t_results:
  - Workload runs with required isolation and licensing compliance.
  - Improved performance for hardware-sensitive applications.
  - Clear audit trail for tenancy and placement decisions.
t_challenge:
  - Managing host capacity and placement manually.
  - Migrating workloads between tenancy models.
  - Balancing cost vs control in tenancy selection.
---

### Context

context:: EC2 tenancy models define how instances are allocated on physical hardware. Bare metal and dedicated host options provide isolation, licensing control, and hardware-level access. Understanding the differences is essential for compliance, performance tuning, and legacy workload migration.

### Summary

summary:: Bare metal and dedicated hosts are ways to run cloud computers without sharing them. Bare metal gives you full access to the hardware, while dedicated hosts let you control how virtual machines are placed.

### Elements

element:: Bare Metal – EC2 instance with no virtualization layer; full hardware access.
element:: Dedicated Host – Physical server reserved for your account; control over instance placement.
element:: Dedicated Instance – Instance running on hardware reserved for one account, but without placement control.
element:: Shared Tenancy – Default model where multiple accounts share physical hosts.
element:: Licensing Control – Dedicated hosts allow BYOL (bring your own license) for software.

### Cases of Use

case_of_use:: Use bare metal for workloads requiring direct access to hardware (e.g., hypervisors, custom drivers).
case_of_use:: Use dedicated host for compliance with licensing or placement policies.
case_of_use:: Use shared tenancy for general-purpose workloads without isolation requirements.

example:: A financial firm uses dedicated hosts to run licensed Oracle software with strict placement and audit controls.

### Decision-Making

choice:: Select tenancy based on isolation, licensing, and hardware access needs.
judgment:: Evaluate whether virtualization impacts workload performance or compliance.
alternative:: Use shared tenancy for cost-effective, flexible deployments.

### Takeaways

insight:: Bare metal offers full control; dedicated host offers placement and licensing flexibility.
lesson:: Tenancy impacts cost, performance, and compliance posture.

### Best Practices

best_practice:: Use bare metal for hypervisor or container host deployments.
best_practice:: Track host usage and placement with AWS Config and CloudTrail.
best_practice:: Document tenancy decisions for audit and cost tracking.

### Pitfalls

pitfall:: Confusing dedicated instance with dedicated host—only host gives placement control.
pitfall:: Bare metal lacks SLA for instance recovery (no 40-second guarantee).
pitfall:: Higher cost if tenancy is misaligned with workload needs.

### Expected Results

results:: Workload runs with required isolation and licensing compliance.
results:: Improved performance for hardware-sensitive applications.
results:: Clear audit trail for tenancy and placement decisions.

### Challenges

challenge:: Managing host capacity and placement manually.
challenge:: Migrating workloads between tenancy models.
challenge:: Balancing cost vs control in tenancy selection.

### Steps Workflow

- step-name:: Assess workload requirements
  - step-description:: Determine if hardware access, licensing, or isolation is needed.
  - step-importance:: Aligns tenancy to workload traits.
  - step-result:: Tenancy model selected.
  - step-pitfalls:: Overlooking licensing constraints.
  - step-traceability:: Architecture decision log.
  - step-example:: BYOL Oracle → dedicated host.

- step-name:: Choose tenancy model
  - step-description:: Select bare metal, dedicated host, or shared tenancy.
  - step-importance:: Impacts cost and compliance.
  - step-result:: Instance launched with correct tenancy.
  - step-pitfalls:: Misconfigured launch parameters.
  - step-traceability:: EC2 launch template.
  - step-example:: `tenancy = host` in launch config.

- step-name:: Monitor and audit
  - step-description:: Track instance placement and host usage.
  - step-importance:: Ensures compliance and cost control.
  - step-result:: Auditable tenancy records.
  - step-pitfalls:: Missing logs or misaligned tagging.
  - step-traceability:: CloudTrail, AWS Config.
  - step-example:: Tag host with `license:oracle`.

### Reference

[[AWS Docs]] - [[EC2 Tenancy Models]]

### Glossary

[[Bare Metal]]: EC2 instance with direct access to physical hardware  
[[Dedicated Host]]: Reserved physical server with placement and license control  
[[Shared Tenancy]]: Default model with multi-tenant hardware

### Concepts

[[Compute isolation]]  
[[License compliance]]  
[[Tenancy governance]]
