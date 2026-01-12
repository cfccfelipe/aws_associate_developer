---
title: "[[EKS addons & upgrades]]"
category: "[[Kubernetes operations]]"
moc: "[[EKS operations]]"
moc_stage: Operate
moc_verb: standardize
tags:
  - "#topic"
  - "#kubernetes"
  - "#operations"
  - "#upgrades"
audience:
  - platform-engineer
  - sre
  - devops-engineer
previous: "[[Karpenter basics]]"
next: "[[Fargate profiles]]"
importance: "4"
urgency: "4"
complexity: "2"
priority: 3
status: open
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - Before starting, the team thoroughly reads the Kubernetes and EKS release notes for version 1.26. They pay close attention to any deprecated APIs or breaking changes that might affect their workloads. They use a tool like `pluto` or `kubent` to scan their cluster for any deprecated API versions being used in their deployed manifests.
  - The team begins the control plane upgrade. They go to the EKS console (or use the AWS CLI/API) and initiate the upgrade from 1.25 to 1.26. EKS performs an in-place upgrade of the managed control plane, provisioning new API servers and `etcd` nodes on the new version behind the scenes before cutting over.
  - After the control plane is upgraded, the team updates the core add-ons. They use the EKS Add-ons feature, which allows them to manage the lifecycle of components like the VPC CNI, CoreDNS, and `kube-proxy` with a single click or API call. They select the new version compatible with 1.26 and apply the update.
  - Finally, the team upgrades the data plane. They are using EKS Managed Node Groups. They trigger the node group version update. EKS automatically creates a new launch configuration with the 1.26-compatible AMI and performs a rolling update, cordoning, draining, and replacing each worker node one by one.
t_step-traceability:
  - The strategic decision is to treat preparation as the most critical phase. An upgrade fails not during the upgrade itself, but because of a lack of preparation. By proactively identifying and remediating dependencies on deprecated APIs, the team prevents a major cause of upgrade failures.
  - The challenge is ensuring the control plane remains available. EKS handles this complexity. It performs health checks throughout the process and will automatically roll back to the previous version if it detects any issues, providing a critical safety net.
  - The dilemma is how to manage the versions of these critical components. By using EKS Add-ons, the team ensures they are using a version that has been tested and validated by AWS for compatibility with the new EKS version. This avoids subtle bugs and incompatibilities.
  - The system must maintain application availability during the node replacement. This is where `PodDisruptionBudgets` (PDBs) are critical. The PDBs ensure that the drain operation will not proceed if it would violate the minimum number of available replicas for an application, thus preventing a self-inflicted outage.
t_step-result:
  - All application manifests are updated to use supported API versions, and the team has a clear understanding of the potential impact of the upgrade.
  - The EKS control plane is successfully upgraded to version 1.26 with zero downtime. The cluster API is now running the new version.
  - The core operational components of the cluster are updated to their new, compatible versions.
  - The entire data plane is gracefully replaced with new nodes running the updated AMI and `kubelet` version, completing the cluster upgrade with zero application downtime.
t_summary: "A Kubernetes cluster is a living system, constantly evolving. Upgrading it can feel like performing open-heart surgery on a running athlete. EKS simplifies this dramatically by separating the process into two distinct parts: the control plane and the data plane. AWS manages the complex control plane upgrade, while providing you with the tools and best practices to gracefully upgrade your add-ons and worker nodes, turning a once-dreaded task into a routine, low-risk procedure."
t_case_of_use: A platform team manages a production EKS cluster running version 1.25. A new version, 1.26, has been released, and the team needs to upgrade the cluster to stay within the support window and take advantage of new features. They also need to update the core add-ons like the VPC CNI and CoreDNS. The goal is to perform the upgrade with zero downtime for the applications running on the cluster.
t_context: The primary objective is to execute a safe and reliable upgrade of an EKS cluster and its core components. The priorities are maintaining application availability, ensuring compatibility, and having a clear rollback plan. A key roadblock is the coordination required between the control plane upgrade, the add-on updates, and the data plane replacement. The solution involves a staged, methodical approach that leverages EKS-managed features.
t_insight: A successful Kubernetes upgrade is a non-event. It is the result of careful planning, staged execution, and robust automation.
t_lesson: "Separate the concerns of the upgrade process: first validate your workloads, then upgrade the control plane, then the add-ons, and finally the data plane. This methodical order minimizes risk."
t_results: The team successfully upgraded their production EKS cluster to a new minor version in the middle of the business day with no impact on users. The process is now documented and repeatable for future upgrades.
t_thought: How can we build a dedicated, ephemeral "pre-production" EKS cluster as part of our CI/CD pipeline to automatically test our applications against upcoming Kubernetes versions before we even start the manual upgrade process?
t_element:
  - "[[EKS Control Plane Upgrade]] - The AWS-managed, in-place upgrade process for the Kubernetes API server and other control plane components."
  - "[[EKS Add-ons]] - A feature to install and manage the lifecycle of operational software (like VPC CNI, CoreDNS) for your EKS cluster."
  - "[[Managed Node Group Upgrade]] - The automated rolling replacement of worker nodes in a managed node group to a new AMI or Kubernetes version."
  - "[[Cordon and Drain]] - The graceful process of marking a node as unschedulable (`cordon`) and then safely evicting all the pods running on it (`drain`) so it can be terminated."
t_best_practice:
  - Always perform upgrades in a staging or test environment that mirrors production before attempting to upgrade your production cluster.
  - Pin the versions of your EKS add-ons and other components. Avoid using `latest` tags, as this can lead to unexpected and untested automatic updates. Update versions deliberately as part of the upgrade process.
t_pitfall:
  - One of the biggest causes of upgrade failure is relying on deprecated APIs that have been removed in the new Kubernetes version. Always check the release notes and scan your cluster ahead of time.
  - Not having properly configured `PodDisruptionBudgets` for your applications can turn a graceful rolling node update into a service outage. Ensure all critical deployments have a PDB.
---
#### The Hook (Self-awareness)

summary:: A Kubernetes cluster is a living system, constantly evolving. Upgrading it can feel like performing open-heart surgery on a running athlete. EKS simplifies this dramatically by separating the process into two distinct parts: the control plane and the data plane. AWS manages the complex control plane upgrade, while providing you with the tools and best practices to gracefully upgrade your add-ons and worker nodes, turning a once-dreaded task into a routine, low-risk procedure.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A platform team manages a production EKS cluster running version 1.25. A new version, 1.26, has been released, and the team needs to upgrade the cluster to stay within the support window and take advantage of new features. They also need to update the core add-ons like the VPC CNI and CoreDNS. The goal is to perform the upgrade with zero downtime for the applications running on the cluster.

context:: The primary objective is to execute a safe and reliable upgrade of an EKS cluster and its core components. The priorities are maintaining application availability, ensuring compatibility, and having a clear rollback plan. A key roadblock is the coordination required between the control plane upgrade, the add-on updates, and the data plane replacement. The solution involves a staged, methodical approach that leverages EKS-managed features.

Workflow Steps:

  - step-description:: Before starting, the team thoroughly reads the Kubernetes and EKS release notes for version 1.26. They pay close attention to any deprecated APIs or breaking changes that might affect their workloads. They use a tool like `pluto` or `kubent` to scan their cluster for any deprecated API versions being used in their deployed manifests.
  - step-traceability:: The strategic decision is to treat preparation as the most critical phase. An upgrade fails not during the upgrade itself, but because of a lack of preparation. By proactively identifying and remediating dependencies on deprecated APIs, the team prevents a major cause of upgrade failures.
  - step-result:: All application manifests are updated to use supported API versions, and the team has a clear understanding of the potential impact of the upgrade.

  - step-description:: The team begins the control plane upgrade. They go to the EKS console (or use the AWS CLI/API) and initiate the upgrade from 1.25 to 1.26. EKS performs an in-place upgrade of the managed control plane, provisioning new API servers and `etcd` nodes on the new version behind the scenes before cutting over.
  - step-traceability:: The challenge is ensuring the control plane remains available. EKS handles this complexity. It performs health checks throughout the process and will automatically roll back to the previous version if it detects any issues, providing a critical safety net.
  - step-result:: The EKS control plane is successfully upgraded to version 1.26 with zero downtime. The cluster API is now running the new version.

  - step-description:: After the control plane is upgraded, the team updates the core add-ons. They use the EKS Add-ons feature, which allows them to manage the lifecycle of components like the VPC CNI, CoreDNS, and `kube-proxy` with a single click or API call. They select the new version compatible with 1.26 and apply the update.
  - step-traceability:: The dilemma is how to manage the versions of these critical components. By using EKS Add-ons, the team ensures they are using a version that has been tested and validated by AWS for compatibility with the new EKS version. This avoids subtle bugs and incompatibilities.
  - step-result:: The core operational components of the cluster are updated to their new, compatible versions.

  - step-description:: Finally, the team upgrades the data plane. They are using EKS Managed Node Groups. They trigger the node group version update. EKS automatically creates a new launch configuration with the 1.26-compatible AMI and performs a rolling update, cordoning, draining, and replacing each worker node one by one.
  - step-traceability:: The system must maintain application availability during the node replacement. This is where `PodDisruptionBudgets` (PDBs) are critical. The PDBs ensure that the drain operation will not proceed if it would violate the minimum number of available replicas for an application, thus preventing a self-inflicted outage.
  - step-result:: The entire data plane is gracefully replaced with new nodes running the updated AMI and `kubelet` version, completing the cluster upgrade with zero application downtime.

---
#### The Resolution (Strategic Retention)

insight:: A successful Kubernetes upgrade is a non-event. It is the result of careful planning, staged execution, and robust automation.
lesson:: Separate the concerns of the upgrade process: first validate your workloads, then upgrade the control plane, then the add-ons, and finally the data plane. This methodical order minimizes risk.
results:: The team successfully upgraded their production EKS cluster to a new minor version in the middle of the business day with no impact on users. The process is now documented and repeatable for future upgrades.
thought:: How can we build a dedicated, ephemeral "pre-production" EKS cluster as part of our CI/CD pipeline to automatically test our applications against upcoming Kubernetes versions before we even start the manual upgrade process?

---
#### The Toolkit (Knowledge Application)

element:: [[EKS Control Plane Upgrade]] - The AWS-managed, in-place upgrade process for the Kubernetes API server and other control plane components.
element:: [[EKS Add-ons]] - A feature to install and manage the lifecycle of operational software (like VPC CNI, CoreDNS) for your EKS cluster.
element:: [[Managed Node Group Upgrade]] - The automated rolling replacement of worker nodes in a managed node group to a new AMI or Kubernetes version.
element:: [[Cordon and Drain]] - The graceful process of marking a node as unschedulable (`cordon`) and then safely evicting all the pods running on it (`drain`) so it can be terminated.
best_practice:: Always perform upgrades in a staging or test environment that mirrors production before attempting to upgrade your production cluster.
best_practice:: Pin the versions of your EKS add-ons and other components. Avoid using `latest` tags, as this can lead to unexpected and untested automatic updates. Update versions deliberately as part of the upgrade process.
pitfall:: One of the biggest causes of upgrade failure is relying on deprecated APIs that have been removed in the new Kubernetes version. Always check the release notes and scan your cluster ahead of time.
pitfall:: Not having properly configured `PodDisruptionBudgets` for your applications can turn a graceful rolling node update into a service outage. Ensure all critical deployments have a PDB.
