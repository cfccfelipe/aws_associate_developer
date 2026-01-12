---
title: "[[Control vs data]]"
category: "[[Kubernetes]]"
moc: "[[EKS operations]]"
moc_stage: Plan
moc_verb: justify
tags:
  - "#topic"
  - "#kubernetes"
  - "#control-plane"
  - "#data-plane"
audience:
  - architect
  - platform-engineer
  - student
previous: "[[EKS architecture]]"
next: "[[EKS networking]]"
importance: "4"
urgency: "3"
complexity: "3"
priority: 2.8
status: open
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - For the workloads requiring deep customization, the team evaluates Self-Managed Node Groups. This model provides maximum flexibility. The team is responsible for creating their own AMIs, configuring the nodes, and managing their lifecycle, including updates and patches.
  - For the majority of standard web applications, the team chooses EKS Managed Node Groups. This option provides a balance of control and automation. EKS handles the provisioning, upgrading, and draining of nodes automatically, while the team can still specify instance types and use custom launch templates if needed.
  - For spiky, short-lived workloads like data processing jobs, the team explores AWS Fargate. Fargate provides a serverless data plane, where you can run pods without managing any EC2 instances at all. You define a Fargate Profile that specifies which pods (based on namespace and labels) should run on Fargate.
t_step-traceability:
  - The strategic decision is to accept a higher operational burden in exchange for complete control. This is necessary for applications with unique dependencies that cannot be met by the standard EKS-optimized AMI. The team uses Packer to build their custom AMIs and an Auto Scaling Group to manage the nodes.
  - The dilemma is how to handle Kubernetes version upgrades. With Managed Node Groups, the team can initiate a version upgrade with a single API call. EKS then performs a graceful rolling update, cordoning and draining old nodes to replace them with new, updated ones, minimizing disruption.
  - The challenge is understanding the Fargate pricing model and limitations. Fargate charges for the vCPU and memory resources consumed by your pods, from the time the image is pulled until the pod terminates. This is ideal for spiky workloads but can be more expensive than EC2 for long-running, stable applications.
t_step-result:
  - The specialized workloads are successfully deployed on nodes that meet their exact requirements.
  - The standard applications are run on a data plane that is largely automated, significantly reducing the team's operational workload.
  - The spiky workloads are offloaded to Fargate, which automatically provisions the exact right amount of compute for each pod, eliminating wasted resources and operational overhead.
t_summary: A Kubernetes cluster is like a well-run company. You have the management team (the control plane) and the employees who do the actual work (the data plane). The management team decides what needs to be done, who does it, and monitors the state of the business. The employees execute the tasks. Understanding this fundamental separation between the cluster's brain and its muscle is the key to mastering Kubernetes architecture and operations.
t_case_of_use: An operations team is managing a growing EKS cluster and needs to make decisions about how to provision and manage their worker nodes. They have some workloads that require custom AMIs and specific kernel parameters, while other, more standard applications just need a place to run. They also want to explore serverless options for spiky workloads. The goal is to choose the right data plane option for each use case.
t_context: The primary objective is to understand the trade-offs between different data plane management models in EKS. The priorities are flexibility, operational efficiency, and cost. A key roadblock is the confusion around the different types of node groups and Fargate. The solution involves a clear breakdown of Self-Managed Nodes, Managed Node Groups, and Fargate.
t_insight: The separation of the control plane and data plane is a core principle of Kubernetes that enables flexibility and modularity.
t_lesson: There is no single best way to manage a data plane. The right choice depends on the specific needs of your workload and the operational maturity of your team.
t_results: The operations team is able to support a wide variety of application requirements by mixing and matching different data plane options within the same EKS cluster.
t_thought: How can we use namespaces and labels more effectively to create logical partitions within our cluster for different teams, environments, or cost centers?
t_element:
  - "[[Control Plane]] - In EKS, this is the AWS-managed component that runs the core Kubernetes software (API server, scheduler, etc.) and maintains the desired state of the cluster in `etcd`."
  - "[[Data Plane]] - The set of worker nodes (EC2 instances or Fargate) that run your application pods. You are responsible for managing the data plane, but E.g., with varying degrees of automation."
  - "[[Self-Managed Node Groups]] - You have full control and responsibility for the lifecycle of the worker nodes. You create and manage the Auto Scaling Groups and AMIs."
  - "[[EKS Managed Node Groups]] - EKS automates the provisioning and lifecycle management of nodes, including version upgrades and graceful termination."
  - "[[AWS Fargate]] - A serverless compute engine that allows you to run pods without managing any EC2 instances. It provides pod-level isolation and resource allocation."
t_best_practice:
  - Use namespaces to create virtual clusters within your physical cluster for different teams, projects, or environments. Combine them with resource quotas to limit the amount of CPU and memory a namespace can consume.
  - Apply labels to your pods and other resources to identify them for specific purposes (e.g., `app=my-app`, `env=production`). Label selectors are then used to apply policies or group resources.
t_pitfall:
  - A common mistake is to give developers access to the `default` namespace. It's better to create dedicated namespaces for each team or application to enforce isolation.
  - Don't assume that all your workloads belong on the same type of data plane. Mixing EC2-based node groups and Fargate within the same cluster is a powerful pattern for optimizing both cost and operations.
---
#### The Hook (Self-awareness)

summary:: A Kubernetes cluster is like a well-run company. You have the management team (the control plane) and the employees who do the actual work (the data plane). The management team decides what needs to be done, who does it, and monitors the state of the business. The employees execute the tasks. Understanding this fundamental separation between the cluster's brain and its muscle is the key to mastering Kubernetes architecture and operations.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: An operations team is managing a growing EKS cluster and needs to make decisions about how to provision and manage their worker nodes. They have some workloads that require custom AMIs and specific kernel parameters, while other, more standard applications just need a place to run. They also want to explore serverless options for spiky workloads. The goal is to choose the right data plane option for each use case.

context:: The primary objective is to understand the trade-offs between different data plane management models in EKS. The priorities are flexibility, operational efficiency, and cost. A key roadblock is the confusion around the different types of node groups and Fargate. The solution involves a clear breakdown of Self-Managed Nodes, Managed Node Groups, and Fargate.

Workflow Steps:

  - step-description:: For the workloads requiring deep customization, the team evaluates Self-Managed Node Groups. This model provides maximum flexibility. The team is responsible for creating their own AMIs, configuring the nodes, and managing their lifecycle, including updates and patches.
  - step-traceability:: The strategic decision is to accept a higher operational burden in exchange for complete control. This is necessary for applications with unique dependencies that cannot be met by the standard EKS-optimized AMI. The team uses Packer to build their custom AMIs and an Auto Scaling Group to manage the nodes.
  - step-result:: The specialized workloads are successfully deployed on nodes that meet their exact requirements.

  - step-description:: For the majority of standard web applications, the team chooses EKS Managed Node Groups. This option provides a balance of control and automation. EKS handles the provisioning, upgrading, and draining of nodes automatically, while the team can still specify instance types and use custom launch templates if needed.
  - step-traceability:: The dilemma is how to handle Kubernetes version upgrades. With Managed Node Groups, the team can initiate a version upgrade with a single API call. EKS then performs a graceful rolling update, cordoning and draining old nodes to replace them with new, updated ones, minimizing disruption.
  - step-result:: The standard applications are run on a data plane that is largely automated, significantly reducing the team's operational workload.

  - step-description:: For spiky, short-lived workloads like data processing jobs, the team explores AWS Fargate. Fargate provides a serverless data plane, where you can run pods without managing any EC2 instances at all. You define a Fargate Profile that specifies which pods (based on namespace and labels) should run on Fargate.
  - step-traceability:: The challenge is understanding the Fargate pricing model and limitations. Fargate charges for the vCPU and memory resources consumed by your pods, from the time the image is pulled until the pod terminates. This is ideal for spiky workloads but can be more expensive than EC2 for long-running, stable applications.
  - step-result:: The spiky workloads are offloaded to Fargate, which automatically provisions the exact right amount of compute for each pod, eliminating wasted resources and operational overhead.

---
#### The Resolution (Strategic Retention)

insight:: The separation of the control plane and data plane is a core principle of Kubernetes that enables flexibility and modularity.
lesson:: There is no single best way to manage a data plane. The right choice depends on the specific needs of your workload and the operational maturity of your team.
results:: The operations team is able to support a wide variety of application requirements by mixing and matching different data plane options within the same EKS cluster.
thought:: How can we use namespaces and labels more effectively to create logical partitions within our cluster for different teams, environments, or cost centers?

---
#### The Toolkit (Knowledge Application)

element:: [[Control Plane]] - In EKS, this is the AWS-managed component that runs the core Kubernetes software (API server, scheduler, etc.) and maintains the desired state of the cluster in `etcd`.
element:: [[Data Plane]] - The set of worker nodes (EC2 instances or Fargate) that run your application pods. You are responsible for managing the data plane, but E.g., with varying degrees of automation.
element:: [[Self-Managed Node Groups]] - You have full control and responsibility for the lifecycle of the worker nodes. You create and manage the Auto Scaling Groups and AMIs.
element:: [[EKS Managed Node Groups]] - EKS automates the provisioning and lifecycle management of nodes, including version upgrades and graceful termination.
element:: [[AWS Fargate]] - A serverless compute engine that allows you to run pods without managing any EC2 instances. It provides pod-level isolation and resource allocation.
best_practice:: Use namespaces to create virtual clusters within your physical cluster for different teams, projects, or environments. Combine them with resource quotas to limit the amount of CPU and memory a namespace can consume.
best_practice:: Apply labels to your pods and other resources to identify them for specific purposes (e.g., `app=my-app`, `env=production`). Label selectors are then used to apply policies or group resources.
pitfall:: A common mistake is to give developers access to the `default` namespace. It's better to create dedicated namespaces for each team or application to enforce isolation.
pitfall:: Don't assume that all your workloads belong on the same type of data plane. Mixing EC2-based node groups and Fargate within the same cluster is a powerful pattern for optimizing both cost and operations.
