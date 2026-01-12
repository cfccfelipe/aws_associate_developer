---
title: "[[EKS architecture]]"
category: "[[Kubernetes]]"
moc: "[[EKS operations]]"
moc_stage: Plan
moc_verb: map
tags:
  - "#topic"
  - "#eks"
  - "#kubernetes"
  - "#architecture"
audience:
  - architect
  - devops-engineer
  - platform-engineer
previous: "[[Docker basics]]"
next: "[[Control vs data]]"
importance: "5"
urgency: "4"
complexity: "2"
priority: 3.3
status: open
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - The platform team uses an Infrastructure as Code tool like Terraform or AWS CDK to define the EKS cluster. They define the cluster itself, which provisions the managed control plane (API server, etcd, etc.) in a dedicated, AWS-managed VPC.
  - The team then defines the data plane, where application pods will run. They choose to use EKS Managed Node Groups. They specify the instance types, desired size, and networking configuration for their worker nodes in an Auto Scaling Group.
  - To provide secure, multi-tenant access, the team configures Kubernetes Role-Based Access Control (RBAC). They create `Roles` and `ClusterRoles` to define permissions (e.g., `view pods`, `create deployments`) and bind them to specific users and groups using `RoleBindings` and `ClusterRoleBindings`.
t_step-traceability:
  - The strategic decision is to let AWS manage the control plane. This eliminates the single most complex and critical part of running Kubernetes. AWS guarantees its uptime and handles complex tasks like `etcd` backups and multi-AZ failover.
  - The dilemma is how much control to retain over the worker nodes. By using Managed Node Groups, the team offloads the operational burden of node upgrades and patching to EKS, while still retaining the ability to customize the underlying AMIs or use launch templates for specific configurations.
  - The challenge is mapping AWS IAM identities (users and roles) to Kubernetes RBAC identities. The team configures the `aws-auth` `ConfigMap` in the `kube-system` namespace, which acts as the bridge between IAM and Kubernetes, enabling them to grant cluster access to IAM principals.
t_step-result:
  - A highly available, secure, and CNCF-certified Kubernetes control plane is provisioned with just a few lines of code.
  - A scalable and resilient data plane is created, with worker nodes automatically registered with the EKS control plane.
  - A secure access model is established, enforcing the principle of least privilege and ensuring that development teams can only access their own designated namespaces and resources.
t_summary: 'Amazon EKS offers the best of both worlds: the power of industry-standard Kubernetes and the reliability of a managed AWS service. Think of it as a joint venture. AWS manages the complex, mission-critical "control plane"—the brain of your cluster—making it highly available and resilient across multiple Availability Zones. You, in turn, manage the "data plane"—the worker nodes where your applications actually run. This shared responsibility model gives you the power of Kubernetes without the operational headache of running it.'
t_case_of_use: A platform engineering team is tasked with building a centralized, multi-tenant container platform to serve dozens of internal development teams. The platform must be secure, scalable, and conform to the open standards of the Cloud Native Computing Foundation (CNCF) to avoid vendor lock-in. The goal is to have a production-ready Kubernetes cluster in one month.
t_context: The primary objective is to build a robust, managed Kubernetes platform that abstracts away infrastructure complexity from developers. The priorities are security, multi-tenancy, and upstream Kubernetes compatibility. A key roadblock is the steep learning curve of Kubernetes and the operational complexity of managing a secure control plane. The solution is to use Amazon EKS to offload the control plane management to AWS.
t_insight: "The core value of EKS is the shared responsibility model: AWS manages the undifferentiated heavy lifting of the control plane, so you can focus on your applications."
t_lesson: True Kubernetes portability comes from adhering to upstream APIs. EKS's CNCF certification guarantees that your Kubernetes manifests will work on any standard cluster, on-premises or in another cloud.
t_results: The platform team delivered a secure, scalable, and production-ready Kubernetes platform in under a month. Development teams can now self-serve and deploy their containerized applications with agility.
t_thought: Now that the core cluster is built, how can we extend its functionality by adding other open-source tools from the CNCF landscape, such as Prometheus for monitoring, Fluentd for logging, or Istio for a service mesh?
t_element:
  - "[[EKS Control Plane]] - The AWS-managed brain of the cluster. It includes the Kubernetes API server, scheduler, controller manager, and `etcd` database, all running in a highly available, multi-AZ configuration."
  - "[[EKS Data Plane]] - The worker nodes where your application containers (pods) run. This can consist of EC2 instances you manage (in Self-Managed Node Groups or Managed Node Groups) or serverless compute through AWS Fargate."
  - "[[Managed Node Groups]] - An automated way to provision and manage worker nodes for an EKS cluster. It handles node updates, draining, and termination gracefully."
  - "[[aws-auth ConfigMap]] - A core Kubernetes `ConfigMap` used by EKS to map AWS IAM principals (users and roles) to Kubernetes RBAC users and groups."
  - "[[RBAC (Role-Based Access Control)]] - The standard Kubernetes mechanism for controlling access to the cluster's API and resources."
t_best_practice:
  - Separate your infrastructure provisioning (the EKS cluster and nodes) from your workload deployment (your applications). Use a different Git repository and pipeline for each to reflect the different lifecycles.
  - Model your access control using the principle of least privilege. Grant permissions at the namespace level where possible and avoid giving developers broad cluster-wide access.
t_pitfall:
  - Do not expose your EKS cluster's API server endpoint publicly to the internet without restricting access via CIDR blocks. For better security, use a private endpoint and a bastion host or VPN for administrative access.
  - Forgetting to configure robust audit trails for your cluster is a security blind spot. Enable EKS control plane logging to send API server, scheduler, and authenticator logs to CloudWatch for analysis and alerting.
---
#### The Hook (Self-awareness)

summary:: Amazon EKS offers the best of both worlds: the power of industry-standard Kubernetes and the reliability of a managed AWS service. Think of it as a joint venture. AWS manages the complex, mission-critical "control plane"—the brain of your cluster—making it highly available and resilient across multiple Availability Zones. You, in turn, manage the "data plane"—the worker nodes where your applications actually run. This shared responsibility model gives you the power of Kubernetes without the operational headache of running it.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A platform engineering team is tasked with building a centralized, multi-tenant container platform to serve dozens of internal development teams. The platform must be secure, scalable, and conform to the open standards of the Cloud Native Computing Foundation (CNCF) to avoid vendor lock-in. The goal is to have a production-ready Kubernetes cluster in one month.

context:: The primary objective is to build a robust, managed Kubernetes platform that abstracts away infrastructure complexity from developers. The priorities are security, multi-tenancy, and upstream Kubernetes compatibility. A key roadblock is the steep learning curve of Kubernetes and the operational complexity of managing a secure control plane. The solution is to use Amazon EKS to offload the control plane management to AWS.

Workflow Steps:

  - step-description:: The platform team uses an Infrastructure as Code tool like Terraform or AWS CDK to define the EKS cluster. They define the cluster itself, which provisions the managed control plane (API server, etcd, etc.) in a dedicated, AWS-managed VPC.
  - step-traceability:: The strategic decision is to let AWS manage the control plane. This eliminates the single most complex and critical part of running Kubernetes. AWS guarantees its uptime and handles complex tasks like `etcd` backups and multi-AZ failover.
  - step-result:: A highly available, secure, and CNCF-certified Kubernetes control plane is provisioned with just a few lines of code.

  - step-description:: The team then defines the data plane, where application pods will run. They choose to use EKS Managed Node Groups. They specify the instance types, desired size, and networking configuration for their worker nodes in an Auto Scaling Group.
  - step-traceability:: The dilemma is how much control to retain over the worker nodes. By using Managed Node Groups, the team offloads the operational burden of node upgrades and patching to EKS, while still retaining the ability to customize the underlying AMIs or use launch templates for specific configurations.
  - step-result:: A scalable and resilient data plane is created, with worker nodes automatically registered with the EKS control plane.

  - step-description:: To provide secure, multi-tenant access, the team configures Kubernetes Role-Based Access Control (RBAC). They create `Roles` and `ClusterRoles` to define permissions (e.g., `view pods`, `create deployments`) and bind them to specific users and groups using `RoleBindings` and `ClusterRoleBindings`.
  - step-traceability:: The challenge is mapping AWS IAM identities (users and roles) to Kubernetes RBAC identities. The team configures the `aws-auth` `ConfigMap` in the `kube-system` namespace, which acts as the bridge between IAM and Kubernetes, enabling them to grant cluster access to IAM principals.
  - step-result:: A secure access model is established, enforcing the principle of least privilege and ensuring that development teams can only access their own designated namespaces and resources.

---
#### The Resolution (Strategic Retention)

insight:: The core value of EKS is the shared responsibility model: AWS manages the undifferentiated heavy lifting of the control plane, so you can focus on your applications.
lesson:: True Kubernetes portability comes from adhering to upstream APIs. EKS's CNCF certification guarantees that your Kubernetes manifests will work on any standard cluster, on-premises or in another cloud.
results:: The platform team delivered a secure, scalable, and production-ready Kubernetes platform in under a month. Development teams can now self-serve and deploy their containerized applications with agility.
thought:: Now that the core cluster is built, how can we extend its functionality by adding other open-source tools from the CNCF landscape, such as Prometheus for monitoring, Fluentd for logging, or Istio for a service mesh?

---
#### The Toolkit (Knowledge Application)

element:: [[EKS Control Plane]] - The AWS-managed brain of the cluster. It includes the Kubernetes API server, scheduler, controller manager, and `etcd` database, all running in a highly available, multi-AZ configuration.
element:: [[EKS Data Plane]] - The worker nodes where your application containers (pods) run. This can consist of EC2 instances you manage (in Self-Managed Node Groups or Managed Node Groups) or serverless compute through AWS Fargate.
element:: [[Managed Node Groups]] - An automated way to provision and manage worker nodes for an EKS cluster. It handles node updates, draining, and termination gracefully.
element:: [[aws-auth ConfigMap]] - A core Kubernetes `ConfigMap` used by EKS to map AWS IAM principals (users and roles) to Kubernetes RBAC users and groups.
element:: [[RBAC (Role-Based Access Control)]] - The standard Kubernetes mechanism for controlling access to the cluster's API and resources.
best_practice:: Separate your infrastructure provisioning (the EKS cluster and nodes) from your workload deployment (your applications). Use a different Git repository and pipeline for each to reflect the different lifecycles.
best_practice:: Model your access control using the principle of least privilege. Grant permissions at the namespace level where possible and avoid giving developers broad cluster-wide access.
pitfall:: Do not expose your EKS cluster's API server endpoint publicly to the internet without restricting access via CIDR blocks. For better security, use a private endpoint and a bastion host or VPN for administrative access.
pitfall:: Forgetting to configure robust audit trails for your cluster is a security blind spot. Enable EKS control plane logging to send API server, scheduler, and authenticator logs to CloudWatch for analysis and alerting.
