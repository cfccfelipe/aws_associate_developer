---
title: Bottlerocket OS adoption
type: implementation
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
  - "#bottlerocket"
  - "#containers"
  - "#security"
audience:
  - cloud architect
  - devops engineer
moc: AWS Container Domains
moc_reason: steps
moc_strength: core
previous: "[[EC2 Spot interruption handling]]"
next: "[[Compute fleet operational excellence best practices]]"
next_reason: prerequisite_for
created_date: 2025-09-13
created_time: 16:10
t_element:
  - Immutable Root Filesystem – Prevents drift and unauthorized changes.
  - API-Controlled Updates – Managed via Bottlerocket API or SSM.
  - Minimal Package Set – Reduces attack surface.
  - Orchestration Integration – ECS/EKS-optimized variants.
  - Data Volume – Separate partition for container storage.
  - Update Waves – Staged rollouts for fleet safety.
t_case_of_use:
  - Secure container hosting for regulated workloads.
  - Reduce OS patching overhead in large container fleets.
  - Standardize container host configuration across environments.
t_choice: Use Bottlerocket for container-only workloads.
t_judgment: Decide between ECS-optimized and EKS-optimized builds.
t_alternative: Use Amazon Linux 2 for mixed workloads needing more OS flexibility.
t_insight: Immutable OS design improves security and consistency.
t_lesson: API-driven updates simplify fleet management.
t_best_practice:
  - Use SSM for centralized update orchestration.
  - Test updates in staging before production rollout.
  - Monitor OS metrics via CloudWatch.
t_pitfall:
  - Not suitable for workloads needing non-containerized services.
  - Limited package availability compared to general-purpose OS.
  - Ignoring update testing can cause orchestration issues.
t_results:
  - Reduced OS maintenance effort.
  - Improved container host security.
  - Consistent, reproducible environments.
t_challenge:
  - Training teams on immutable OS operations.
  - Integrating with existing CI/CD pipelines.
  - Handling custom kernel module requirements.
t_step-name:
  - Select Bottlerocket variant
  - Launch instances
  - Configure updates
t_step-description:
  - Choose ECS or EKS-optimized AMI.
  - Deploy Bottlerocket hosts in target cluster.
  - Set up API or SSM-based update orchestration.
t_step-importance:
  - Aligns OS with orchestration platform.
  - Establishes container runtime environment.
  - Ensures timely security patches.
t_step-result:
  - Correct AMI ID for deployment.
  - Running container hosts.
  - Automated, safe updates.
t_step-pitfalls:
  - Using wrong variant for orchestrator.
  - Missing IAM role for SSM updates.
  - Not staging updates before production.
t_step-traceability:
  - AMI catalog.
  - Launch template logs.
  - Update logs.
t_step-example:
  - "`aws ec2 describe-images --owners amazon --filters Name=name,Values='bottlerocket-*'`"
  - ECS cluster with Bottlerocket AMIs.
  - "`apiclient update apply`"
t_context: Bottlerocket is an open-source, Linux-based operating system built by AWS and optimized for running containers on EC2 or bare metal. It is designed for security, minimalism, and automation, with an immutable root filesystem and API-driven updates. Adoption patterns focus on improving container host security, reducing OS maintenance, and integrating with orchestration platforms like ECS and EKS.
t_summary: Bottlerocket is like a stripped-down, security-hardened OS built just to run containers—nothing extra, nothing to patch unnecessarily.
t_example: A fintech company adopts Bottlerocket for its EKS worker nodes, reducing CVE patching workload by 60%.
---

### Context

context:: [[Bottlerocket]] is an open-source, Linux-based operating system built by AWS and optimized for running containers on EC2 or bare metal. It is designed for security, minimalism, and automation, with an immutable root filesystem and API-driven updates. Adoption patterns focus on improving container host security, reducing OS maintenance, and integrating with orchestration platforms like ECS and EKS.

### Summary

summary:: Bottlerocket is like a stripped-down, security-hardened OS built just to run containers—nothing extra, nothing to patch unnecessarily.

### Elements

- element:: Immutable Root Filesystem – Prevents drift and unauthorized changes.
- element:: API-Controlled Updates – Managed via Bottlerocket API or SSM.
- element:: Minimal Package Set – Reduces attack surface.
- element:: Orchestration Integration – ECS/EKS-optimized variants.
- element:: Data Volume – Separate partition for container storage.
- element:: Update Waves – Staged rollouts for fleet safety.

### Cases of Use

- case_of_use:: Secure container hosting for regulated workloads.
- case_of_use:: Reduce OS patching overhead in large container fleets.
- case_of_use:: Standardize container host configuration across environments.

example:: A fintech company adopts Bottlerocket for its EKS worker nodes, reducing CVE patching workload by 60%.

### Decision-Making

- choice:: Use Bottlerocket for container-only workloads.
- judgment:: Decide between ECS-optimized and EKS-optimized builds.
- alternative:: Use Amazon Linux 2 for mixed workloads needing more OS flexibility.

### Takeaways

- insight:: Immutable OS design improves security and consistency.
- lesson:: API-driven updates simplify fleet management.

### Best Practices

- best_practice:: Use SSM for centralized update orchestration.
- best_practice:: Test updates in staging before production rollout.
- best_practice:: Monitor OS metrics via CloudWatch.

### Pitfalls

- pitfall:: Not suitable for workloads needing non-containerized services.
- pitfall:: Limited package availability compared to general-purpose OS.
- pitfall:: Ignoring update testing can cause orchestration issues.

### Expected Results

- results:: Reduced OS maintenance effort.
- results:: Improved container host security.
- results:: Consistent, reproducible environments.

### Challenges

- challenge:: Training teams on immutable OS operations.
- challenge:: Integrating with existing CI/CD pipelines.
- challenge:: Handling custom kernel module requirements.

### Steps Workflow

- step-name:: Select Bottlerocket variant
  - step-description:: Choose ECS or EKS-optimized AMI.
  - step-importance:: Aligns OS with orchestration platform.
  - step-result:: Correct AMI ID for deployment.
  - step-pitfalls:: Using wrong variant for orchestrator.
  - step-traceability:: AMI catalog.
  - step-example:: `aws ec2 describe-images --owners amazon --filters Name=name,Values='bottlerocket-*'`

- step-name:: Launch instances
  - step-description:: Deploy Bottlerocket hosts in target cluster.
  - step-importance:: Establishes container runtime environment.
  - step-result:: Running container hosts.
  - step-pitfalls:: Missing IAM role for SSM updates.
  - step-traceability:: Launch template logs.
  - step-example:: ECS cluster with Bottlerocket AMIs.

- step-name:: Configure updates
  - step-description:: Set up API or SSM-based update orchestration.
  - step-importance:: Ensures timely security patches.
  - step-result:: Automated, safe updates.
  - step-pitfalls:: Not staging updates before production.
  - step-traceability:: Update logs.
  - step-example:: `apiclient update apply`

### Reference

[[AWS Docs]] - [[Bottlerocket OS Guide]]

### Glossary

- [[Bottlerocket]]: Minimal, container-optimized OS from AWS.
- [[Immutable OS]]: Operating system with read-only root filesystem.
- [[SSM]]: AWS Systems Manager for fleet management.

### Concepts

[[Container optimization]]  
[[Immutable infrastructure]]  
[[ECS/EKS integration]]
___
