---
title: "[[Karpenter basics]]"
category: "[[Kubernetes scaling]]"
moc: "[[EKS operations]]"
moc_stage: Operate
moc_verb: optimize
tags:
  - "#topic"
  - "#karpenter"
  - "#autoscaling"
  - "#kubernetes"
audience:
  - platform-engineer
  - sre
  - devops-engineer
previous: "[[EKS autoscaling]]"
next: "[[EKS addons & upgrades]]"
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
  - The team installs Karpenter into their EKS cluster using the provided Helm chart. They also create an IAM role for the Karpenter controller that grants it permissions to launch and terminate EC2 instances.
  - The team creates a single, default `Provisioner` resource. This is a Kubernetes Custom Resource Definition (CRD) that defines the rules for how Karpenter can provision new nodes. They set constraints like allowed instance types (e.g., `c-series`, `m-series`), capacity types (`spot`, `on-demand`), and taints.
  - 'A developer deploys a new application that requires a GPU. The pod manifest includes a `nodeSelector` for `nvidia.com/gpu: "true"` and resource requests for `nvidia.com/gpu: 1`. The pod enters a `Pending` state because no existing nodes have a GPU.'
  - Karpenter is also configured with a `consolidation` policy. It continuously monitors the cluster for underutilized nodes. Later, when the GPU pod is deleted, Karpenter sees that the expensive GPU node is now empty. It safely cordons and drains the node, and then terminates it.
t_step-traceability:
  - The strategic decision is to move away from managing a multitude of Auto Scaling Groups. Karpenter works by talking directly to the EC2 Fleet API, giving it the flexibility to choose from a wide range of instance types, sizes, and purchasing options.
  - The challenge is to define provisioning rules that are broad enough to be flexible but constrained enough to be safe and cost-effective. The `Provisioner` CRD allows for powerful constraints, such as requiring all nodes to be within a certain family or have a specific tag.
  - This is where Karpenter shines. It immediately sees the pending pod and its specific requirements (CPU, memory, and a GPU). It then makes a real-time call to the EC2 API to provision a new, right-sized GPU-equipped instance (e.g., a `g4dn.xlarge`) just for this pod.
  - The system must actively fight resource fragmentation and waste. Karpenter's consolidation feature is a key advantage over the Cluster Autoscaler. It actively replaces nodes with cheaper ones if possible and terminates empty nodes to keep the cluster cost-efficient at all times.
t_step-result:
  - Karpenter is installed and has the necessary permissions to manage the cluster's data plane.
  - A set of rules is established that governs all future node provisioning in the cluster.
  - Within a minute or two, a new GPU node is added to the cluster, and the pod is scheduled on it. The provisioning is done directly in response to the workload's needs, without any pre-configured node groups.
  - The cluster automatically and continuously optimizes itself for cost, removing unneeded nodes much more aggressively and intelligently than the Cluster Autoscaler.
t_summary: What if your cluster could provision the *perfect* node, just in time, for every workload? That's the magic of Karpenter. Unlike the traditional Cluster Autoscaler, which manages groups of similar nodes, Karpenter is a flexible, intent-driven node provisioner. It observes pending pods and makes intelligent, real-time decisions to launch the most efficient and cost-effective instance, revolutionizing cluster autoscaling with its speed and efficiency.
t_case_of_use: A company running a large, multi-tenant EKS cluster with the Cluster Autoscaler is facing challenges. They have many different teams running diverse workloads (CPU-intensive, memory-intensive, GPU-based), forcing them to manage dozens of different Managed Node Groups. This is complex, slow, and leads to significant resource wastage as nodes are often poorly utilized. The goal is to simplify node management and reduce costs.
t_context: The primary objective is to replace the complex, group-based Cluster Autoscaler with a more efficient and flexible node provisioning solution. The priorities are cost optimization, operational simplicity, and faster pod scheduling. A key roadblock is the paradigm shift from managing node groups to defining provisioning constraints. The solution is to deploy Karpenter and configure it to manage node provisioning for the cluster.
t_insight: Karpenter shifts the paradigm from a reactive, group-based scaling model to a proactive, workload-centric provisioning model.
t_lesson: By launching nodes based on the specific requirements of pending pods, Karpenter dramatically improves cluster utilization and reduces costs.
t_results: The company replaced dozens of complex Managed Node Groups with a single Karpenter provisioner. Their pod scheduling times dropped from minutes to seconds, and their EC2 costs were reduced by over 30% due to better bin-packing and consolidation.
t_thought: How can we use Karpenter's advanced features, like `interruption-handling` for Spot Instances and defining multiple provisioners for different teams, to further optimize our cluster's cost and multi-tenancy model?
t_element:
  - "[[Karpenter]] - An open-source, flexible, high-performance Kubernetes cluster autoscaler built by AWS that provisions new nodes in response to unschedulable pods."
  - "[[Provisioner]] - A Karpenter CRD that defines a set of rules and constraints for how new nodes should be provisioned (e.g., allowed instance types, taints, startup scripts)."
  - "[[Consolidation]] - A key feature of Karpenter that allows it to actively monitor the cluster and replace or terminate nodes to reduce cost and improve utilization."
  - "[[Intent-driven Provisioning]] - The core concept of Karpenter. It provisions nodes based on the declared intent (the pod spec) of the workload itself, rather than on abstract group metrics."
t_best_practice:
  - Start with a single, cluster-wide default `Provisioner` and only create additional, more specific provisioners for teams or workloads that have truly unique requirements.
  - Heavily leverage Spot Instances in your `Provisioner` constraints to dramatically reduce costs. Karpenter's built-in interruption handling makes it easy and safe to use Spot for even production workloads.
t_pitfall:
  - "A common mistake is to make your `Provisioner` constraints too restrictive. If you limit Karpenter to only a few instance types, you rob it of its primary advantage: the flexibility to choose the most efficient instance from a wide pool."
  - Forgetting to set resource requests and limits on your pods is even more problematic with Karpenter. Without them, Karpenter cannot know what kind of node to provision, and your pods may fail to schedule or cause resource contention.
---
#### The Hook (Self-awareness)

summary:: What if your cluster could provision the *perfect* node, just in time, for every workload? That's the magic of Karpenter. Unlike the traditional Cluster Autoscaler, which manages groups of similar nodes, Karpenter is a flexible, intent-driven node provisioner. It observes pending pods and makes intelligent, real-time decisions to launch the most efficient and cost-effective instance, revolutionizing cluster autoscaling with its speed and efficiency.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A company running a large, multi-tenant EKS cluster with the Cluster Autoscaler is facing challenges. They have many different teams running diverse workloads (CPU-intensive, memory-intensive, GPU-based), forcing them to manage dozens of different Managed Node Groups. This is complex, slow, and leads to significant resource wastage as nodes are often poorly utilized. The goal is to simplify node management and reduce costs.

context:: The primary objective is to replace the complex, group-based Cluster Autoscaler with a more efficient and flexible node provisioning solution. The priorities are cost optimization, operational simplicity, and faster pod scheduling. A key roadblock is the paradigm shift from managing node groups to defining provisioning constraints. The solution is to deploy Karpenter and configure it to manage node provisioning for the cluster.

Workflow Steps:

  - step-description:: The team installs Karpenter into their EKS cluster using the provided Helm chart. They also create an IAM role for the Karpenter controller that grants it permissions to launch and terminate EC2 instances.
  - step-traceability:: The strategic decision is to move away from managing a multitude of Auto Scaling Groups. Karpenter works by talking directly to the EC2 Fleet API, giving it the flexibility to choose from a wide range of instance types, sizes, and purchasing options.
  - step-result:: Karpenter is installed and has the necessary permissions to manage the cluster's data plane.

  - step-description:: The team creates a single, default `Provisioner` resource. This is a Kubernetes Custom Resource Definition (CRD) that defines the rules for how Karpenter can provision new nodes. They set constraints like allowed instance types (e.g., `c-series`, `m-series`), capacity types (`spot`, `on-demand`), and taints.
  - step-traceability:: The challenge is to define provisioning rules that are broad enough to be flexible but constrained enough to be safe and cost-effective. The `Provisioner` CRD allows for powerful constraints, such as requiring all nodes to be within a certain family or have a specific tag.
  - step-result:: A set of rules is established that governs all future node provisioning in the cluster.

  - step-description:: A developer deploys a new application that requires a GPU. The pod manifest includes a `nodeSelector` for `nvidia.com/gpu: "true"` and resource requests for `nvidia.com/gpu: 1`. The pod enters a `Pending` state because no existing nodes have a GPU.
  - step-traceability:: This is where Karpenter shines. It immediately sees the pending pod and its specific requirements (CPU, memory, and a GPU). It then makes a real-time call to the EC2 API to provision a new, right-sized GPU-equipped instance (e.g., a `g4dn.xlarge`) just for this pod.
  - step-result:: Within a minute or two, a new GPU node is added to the cluster, and the pod is scheduled on it. The provisioning is done directly in response to the workload's needs, without any pre-configured node groups.

  - step-description:: Karpenter is also configured with a `consolidation` policy. It continuously monitors the cluster for underutilized nodes. Later, when the GPU pod is deleted, Karpenter sees that the expensive GPU node is now empty. It safely cordons and drains the node, and then terminates it.
  - step-traceability:: The system must actively fight resource fragmentation and waste. Karpenter's consolidation feature is a key advantage over the Cluster Autoscaler. It actively replaces nodes with cheaper ones if possible and terminates empty nodes to keep the cluster cost-efficient at all times.
  - step-result:: The cluster automatically and continuously optimizes itself for cost, removing unneeded nodes much more aggressively and intelligently than the Cluster Autoscaler.

---
#### The Resolution (Strategic Retention)

insight:: Karpenter shifts the paradigm from a reactive, group-based scaling model to a proactive, workload-centric provisioning model.
lesson:: By launching nodes based on the specific requirements of pending pods, Karpenter dramatically improves cluster utilization and reduces costs.
results:: The company replaced dozens of complex Managed Node Groups with a single Karpenter provisioner. Their pod scheduling times dropped from minutes to seconds, and their EC2 costs were reduced by over 30% due to better bin-packing and consolidation.
thought:: How can we use Karpenter's advanced features, like `interruption-handling` for Spot Instances and defining multiple provisioners for different teams, to further optimize our cluster's cost and multi-tenancy model?

---
#### The Toolkit (Knowledge Application)

element:: [[Karpenter]] - An open-source, flexible, high-performance Kubernetes cluster autoscaler built by AWS that provisions new nodes in response to unschedulable pods.
element:: [[Provisioner]] - A Karpenter CRD that defines a set of rules and constraints for how new nodes should be provisioned (e.g., allowed instance types, taints, startup scripts).
element:: [[Consolidation]] - A key feature of Karpenter that allows it to actively monitor the cluster and replace or terminate nodes to reduce cost and improve utilization.
element:: [[Intent-driven Provisioning]] - The core concept of Karpenter. It provisions nodes based on the declared intent (the pod spec) of the workload itself, rather than on abstract group metrics.
best_practice:: Start with a single, cluster-wide default `Provisioner` and only create additional, more specific provisioners for teams or workloads that have truly unique requirements.
best_practice:: Heavily leverage Spot Instances in your `Provisioner` constraints to dramatically reduce costs. Karpenter's built-in interruption handling makes it easy and safe to use Spot for even production workloads.
pitfall:: A common mistake is to make your `Provisioner` constraints too restrictive. If you limit Karpenter to only a few instance types, you rob it of its primary advantage: the flexibility to choose the most efficient instance from a wide pool.
pitfall:: Forgetting to set resource requests and limits on your pods is even more problematic with Karpenter. Without them, Karpenter cannot know what kind of node to provision, and your pods may fail to schedule or cause resource contention.
