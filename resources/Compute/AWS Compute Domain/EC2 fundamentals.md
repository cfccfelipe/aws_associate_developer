---
title: EC2 fundamentals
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
  - "#ec2"
  - "#virtualmachine"
  - "#stateful"
audience:
  - cloud architect
  - infra engineer
moc: AWS Compute Domain
moc_reason: starter
moc_strength: core
previous: "[[Compute primitives]]"
next: "[[Instance families]]"
next_reason: leads_to
created_date: 2025-09-13
created_time: 15:08
t_step-name:
  - Choose instance type
  - Select AMI
  - Configure networking
  - Attach storage
t_step-description:
  - Select family (e.g., M, C, R) and size based on workload.
  - Pick OS and configuration template.
  - Attach ENI, assign Elastic IP, define security groups.
  - Add EBS volumes with encryption and backup policies.
t_step-importance:
  - Aligns resources to performance needs.
  - Ensures compatibility and boot behavior.
  - Enables secure and reliable connectivity.
  - Provides persistent and secure data storage.
t_step-result:
  - Instance with optimal specs.
  - Instance launches with correct environment.
  - Instance reachable and protected.
  - Durable storage attached to instance.
t_step-pitfalls:
  - Overprovisioning increases cost.
  - Outdated AMIs may lack patches.
  - Missing rules block traffic.
  - Wrong volume type affects performance.
t_step-traceability:
  - Instance type matrix.
  - AMI ID and launch index.
  - VPC, subnet, SG logs.
  - Volume ID, snapshot ID.
t_step-example:
  - C6i.large for compute-intensive app.
  - Ubuntu 22.04 with custom packages.
  - ENI with public IP and port 443 open.
  - gp3 volume with 3000 IOPS.
t_context: EC2 (Elastic Compute Cloud) is the foundational AWS service for deploying virtual machines. It provides full OS-level control, supports persistent storage, and enables complex networking and security configurations. EC2 is ideal for stateful, long-running applications and workloads requiring granular infrastructure management.
t_summary: EC2 lets you run virtual computers in the cloud. You can choose how powerful they are, what operating system they use, and how they connect to other services. It’s great for apps that need to run all the time and store data.
t_element:
  - Instance – A virtual machine with configurable CPU, memory, storage, and networking.
  - AMI – Amazon Machine Image, a template for launching EC2 instances.
  - EBS – Elastic Block Store, persistent storage volumes attached to instances.
  - Security Groups – Virtual firewalls controlling inbound/outbound traffic.
  - Elastic IP – Static public IP address for consistent access.
  - ENI – Elastic Network Interface, network identity for EC2.
  - Boot Mode – UEFI or Legacy BIOS, defined in AMI metadata.
  - Lifecycle – Start, stop, hibernate, terminate, recover.
t_case_of_use:
  - Host a web server with full OS control and persistent storage.
  - Run a database with custom configurations and backup strategies.
  - Deploy legacy enterprise applications requiring specific drivers or licensing.
t_example: A company runs its ERP system on EC2 with encrypted EBS volumes and scheduled snapshots for compliance.
t_choice:
  - Select instance type based on CPU, memory, and storage needs.
  - Choose AMI with required OS and configurations.
t_judgment: Decide between on-demand, reserved, or spot pricing models.
t_alternative: Use managed services (e.g., RDS, ECS) if full control is not needed.
t_insight: EC2 offers deep control and flexibility for compute workloads.
t_lesson: Proper sizing and lifecycle management reduce costs and improve reliability.
t_best_practice:
  - Use EBS-backed AMIs for faster launch and snapshot support.
  - Assign Elastic IPs to preserve public access across restarts.
  - Monitor instance health and set recovery actions.
t_pitfall:
  - Misconfigured security groups can expose instances to threats.
  - Instance store volumes are ephemeral and lost on stop/terminate.
  - Changing instance type may require driver updates or reboots.
t_results:
  - Instance runs with expected performance and connectivity.
  - Data persists across reboots using EBS.
  - Network and access controls enforce security posture.
t_challenge:
  - Balancing cost with performance and availability.
  - Managing lifecycle events without data loss.
  - Integrating EC2 with other AWS services securely.
---

### Context

context:: EC2 (Elastic Compute Cloud) is the foundational AWS service for deploying virtual machines. It provides full OS-level control, supports persistent storage, and enables complex networking and security configurations. EC2 is ideal for stateful, long-running applications and workloads requiring granular infrastructure management.

### Summary

summary:: EC2 lets you run virtual computers in the cloud. You can choose how powerful they are, what operating system they use, and how they connect to other services. It’s great for apps that need to run all the time and store data.

### Elements

element:: Instance – A virtual machine with configurable CPU, memory, storage, and networking.
element:: AMI – Amazon Machine Image, a template for launching EC2 instances.
element:: EBS – Elastic Block Store, persistent storage volumes attached to instances.
element:: Security Groups – Virtual firewalls controlling inbound/outbound traffic.
element:: Elastic IP – Static public IP address for consistent access.
element:: ENI – Elastic Network Interface, network identity for EC2.
element:: Boot Mode – UEFI or Legacy BIOS, defined in AMI metadata.
element:: Lifecycle – Start, stop, hibernate, terminate, recover.

### Cases of Use

case_of_use:: Host a web server with full OS control and persistent storage.
case_of_use:: Run a database with custom configurations and backup strategies.
case_of_use:: Deploy legacy enterprise applications requiring specific drivers or licensing.

example:: A company runs its ERP system on EC2 with encrypted EBS volumes and scheduled snapshots for compliance.

### Decision-Making

choice:: Select instance type based on CPU, memory, and storage needs.
choice:: Choose AMI with required OS and configurations.
judgment:: Decide between on-demand, reserved, or spot pricing models.
alternative:: Use managed services (e.g., RDS, ECS) if full control is not needed.

### Takeaways

insight:: EC2 offers deep control and flexibility for compute workloads.
lesson:: Proper sizing and lifecycle management reduce costs and improve reliability.

### Best Practices

best_practice:: Use EBS-backed AMIs for faster launch and snapshot support.
best_practice:: Assign Elastic IPs to preserve public access across restarts.
best_practice:: Monitor instance health and set recovery actions.

### Pitfalls

pitfall:: Misconfigured security groups can expose instances to threats.
pitfall:: Instance store volumes are ephemeral and lost on stop/terminate.
pitfall:: Changing instance type may require driver updates or reboots.

### Expected Results

results:: Instance runs with expected performance and connectivity.
results:: Data persists across reboots using EBS.
results:: Network and access controls enforce security posture.

### Challenges

challenge:: Balancing cost with performance and availability.
challenge:: Managing lifecycle events without data loss.
challenge:: Integrating EC2 with other AWS services securely.

### Steps Workflow

- step-name:: Choose instance type
  - step-description:: Select family (e.g., M, C, R) and size based on workload.
  - step-importance:: Aligns resources to performance needs.
  - step-result:: Instance with optimal specs.
  - step-pitfalls:: Overprovisioning increases cost.
  - step-traceability:: Instance type matrix.
  - step-example:: C6i.large for compute-intensive app.

- step-name:: Select AMI
  - step-description:: Pick OS and configuration template.
  - step-importance:: Ensures compatibility and boot behavior.
  - step-result:: Instance launches with correct environment.
  - step-pitfalls:: Outdated AMIs may lack patches.
  - step-traceability:: AMI ID and launch index.
  - step-example:: Ubuntu 22.04 with custom packages.

- step-name:: Configure networking
  - step-description:: Attach ENI, assign Elastic IP, define security groups.
  - step-importance:: Enables secure and reliable connectivity.
  - step-result:: Instance reachable and protected.
  - step-pitfalls:: Missing rules block traffic.
  - step-traceability:: VPC, subnet, SG logs.
  - step-example:: ENI with public IP and port 443 open.

- step-name:: Attach storage
  - step-description:: Add EBS volumes with encryption and backup policies.
  - step-importance:: Provides persistent and secure data storage.
  - step-result:: Durable storage attached to instance.
  - step-pitfalls:: Wrong volume type affects performance.
  - step-traceability:: Volume ID, snapshot ID.
  - step-example:: gp3 volume with 3000 IOPS.

### Reference

[[AWS Docs]] - [[EC2 Overview]]

### Glossary

[[EC2]]: Elastic Compute Cloud, AWS virtual machine service  
[[AMI]]: Template for launching EC2 instances  
[[EBS]]: Persistent block storage for EC2  
[[ENI]]: Network interface for EC2 connectivity

### Concepts

[[Virtual machine lifecycle]]  
[[Compute tenancy models]]  
[[Elastic infrastructure]]
