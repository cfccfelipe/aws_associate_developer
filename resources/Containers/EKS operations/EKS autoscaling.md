---
title: "[[EKS autoscaling]]"
category: "[[Kubernetes scaling]]"
moc: "[[EKS operations]]"
moc_stage: Operate
moc_verb: optimize
tags:
  - "#topic"
  - "#kubernetes"
  - "#autoscaling"
  - "#hpa"
audience:
  - platform-engineer
  - devops-engineer
  - sre
previous: "[[EKS storage CSI]]"
next: "[[Karpenter basics]]"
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
  - First, the team ensures the Kubernetes Metrics Server is installed in the cluster. This lightweight component collects resource metrics (CPU and memory) from each node and pod and exposes them to the Kubernetes API server.
  - The team creates a `HorizontalPodAutoscaler` resource for their main web application `Deployment`. The HPA is configured to target an average CPU utilization of 70%. It's set to maintain a minimum of 3 replicas and can scale up to a maximum of 50 replicas.
  - As the HPA scales up the number of pods during a flash sale, some pods enter a `Pending` state because there are no more available nodes with enough capacity to run them.
  - After the flash sale ends, traffic drops. The HPA scales the number of pods back down to the minimum of 3. The Cluster Autoscaler now sees that several worker nodes are underutilized or completely empty.
t_step-traceability:
  - The strategic decision is to use the standard, resource-based metrics as the foundation for scaling. The Metrics Server is a prerequisite for the HPA to function, as it provides the data needed to make scaling decisions.
  - The challenge is choosing the right scaling metric and target. CPU utilization is a good starting point for compute-bound applications. The HPA controller continuously checks the average CPU across all pods. If it exceeds 70%, it adds more pods. If it drops below, it removes pods, always staying within the min/max bounds.
  - This is the trigger for the next layer of scaling. The Cluster Autoscaler is a component that watches for `Pending` pods that cannot be scheduled. When it sees them, it automatically scales up the underlying EC2 Auto Scaling Group to add new worker nodes to the cluster.
  - The system must also scale in to save costs. After a configurable period of time (e.g., 10 minutes), the Cluster Autoscaler will gracefully cordon and drain the underutilized nodes, safely evicting any remaining pods and terminating the EC2 instances.
t_step-result:
  - The HPA now has a reliable source of metrics to determine pod utilization.
  - The application can now automatically scale the number of pods horizontally in response to user traffic.
  - The cluster itself now scales up, adding more capacity so the new application pods can be scheduled and run.
  - The cluster automatically scales down to its baseline size, minimizing cost during idle periods.
t_summary: In the cloud, elasticity is king. Kubernetes autoscaling is a dynamic symphony with two main instruments. The Horizontal Pod Autoscaler (HPA) is like a responsive manager, adding or removing team members (pods) based on the current workload. The Cluster Autoscaler is the facility manager, adding or removing entire office floors (nodes) to accommodate the teams. Mastering this duo allows your application to gracefully handle fluctuating demand while optimizing for cost.
t_case_of_use: An e-commerce site running on EKS experiences huge traffic spikes during flash sales. During these sales, the application slows down, and users get errors because the existing pods and nodes are overwhelmed. After the sale, the cluster is over-provisioned and expensive. The goal is to automatically scale the application pods and the underlying worker nodes in response to traffic, without manual intervention.
t_context: The primary objective is to implement a robust, multi-layered autoscaling strategy for an EKS cluster. The priorities are maintaining application performance during peak load (availability) and minimizing cost during idle periods (efficiency). A key roadblock is coordinating the scaling of both pods and nodes. The solution involves configuring the Horizontal Pod Autoscaler (HPA) and the Cluster Autoscaler.
t_insight: Pod scaling (HPA) and node scaling (Cluster Autoscaler) are two separate but complementary control loops that work together to achieve true cluster elasticity.
t_lesson: Effective autoscaling requires setting proper resource requests and limits on your pods. Without them, the HPA and Cluster Autoscaler cannot make accurate decisions.
t_results: The e-commerce site now handles flash sales gracefully, maintaining a smooth user experience. The company only pays for the extra capacity when it's needed, significantly reducing their AWS bill.
t_thought: CPU and memory are not the only useful scaling metrics. How could we use custom metrics (e.g., requests per second from an Ingress, or queue depth from SQS) with a tool like KEDA to scale our pods based on metrics that are more closely aligned with business outcomes?
t_element:
  - "[[Horizontal Pod Autoscaler (HPA)]] - A Kubernetes controller that automatically scales the number of pods in a replication controller, deployment, or stateful set based on observed CPU utilization or other select metrics."
  - "[[Cluster Autoscaler]] - A Kubernetes tool that automatically adjusts the size of the Kubernetes cluster when one of the following conditions is true: there are pods that failed to run in the cluster due to insufficient resources, or there are nodes in the cluster that have been underutilized for an extended period of time."
  - "[[Metrics Server]] - A cluster-wide aggregator of resource usage data; a prerequisite for HPA."
  - "[[Pod Disruption Budget (PDB)]] - A Kubernetes resource that limits the number of pods of a replicated application that are simultaneously unavailable from voluntary disruptions (like a node drain during a scale-down or upgrade)."
t_best_practice:
  - Always create a `PodDisruptionBudget` for your critical applications. This ensures that a certain number of replicas are always running, even when the Cluster Autoscaler is draining a node, preventing an outage.
  - Fine-tune the Cluster Autoscaler's configuration to use different Auto Scaling Groups with different instance types (e.g., some with GPUs, some memory-optimized) to efficiently schedule diverse workloads.
t_pitfall:
  - Setting CPU/memory requests too low on your pods can cause them to be scheduled on nodes that don't have enough capacity, leading to performance issues. Setting them too high can lead to wasted resources and inefficient scaling.
  - A common mistake is having an HPA max replica count that is too low or a Cluster Autoscaler max node count that is too low. This can cap your application's ability to scale during a real traffic spike. Perform load tests to determine appropriate maximums.
---
#### The Hook (Self-awareness)

summary:: In the cloud, elasticity is king. Kubernetes autoscaling is a dynamic symphony with two main instruments. The Horizontal Pod Autoscaler (HPA) is like a responsive manager, adding or removing team members (pods) based on the current workload. The Cluster Autoscaler is the facility manager, adding or removing entire office floors (nodes) to accommodate the teams. Mastering this duo allows your application to gracefully handle fluctuating demand while optimizing for cost.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: An e-commerce site running on EKS experiences huge traffic spikes during flash sales. During these sales, the application slows down, and users get errors because the existing pods and nodes are overwhelmed. After the sale, the cluster is over-provisioned and expensive. The goal is to automatically scale the application pods and the underlying worker nodes in response to traffic, without manual intervention.

context:: The primary objective is to implement a robust, multi-layered autoscaling strategy for an EKS cluster. The priorities are maintaining application performance during peak load (availability) and minimizing cost during idle periods (efficiency). A key roadblock is coordinating the scaling of both pods and nodes. The solution involves configuring the Horizontal Pod Autoscaler (HPA) and the Cluster Autoscaler.

Workflow Steps:

  - step-description:: First, the team ensures the Kubernetes Metrics Server is installed in the cluster. This lightweight component collects resource metrics (CPU and memory) from each node and pod and exposes them to the Kubernetes API server.
  - step-traceability:: The strategic decision is to use the standard, resource-based metrics as the foundation for scaling. The Metrics Server is a prerequisite for the HPA to function, as it provides the data needed to make scaling decisions.
  - step-result:: The HPA now has a reliable source of metrics to determine pod utilization.

  - step-description:: The team creates a `HorizontalPodAutoscaler` resource for their main web application `Deployment`. The HPA is configured to target an average CPU utilization of 70%. It's set to maintain a minimum of 3 replicas and can scale up to a maximum of 50 replicas.
  - step-traceability:: The challenge is choosing the right scaling metric and target. CPU utilization is a good starting point for compute-bound applications. The HPA controller continuously checks the average CPU across all pods. If it exceeds 70%, it adds more pods. If it drops below, it removes pods, always staying within the min/max bounds.
  - step-result:: The application can now automatically scale the number of pods horizontally in response to user traffic.

  - step-description:: As the HPA scales up the number of pods during a flash sale, some pods enter a `Pending` state because there are no more available nodes with enough capacity to run them.
  - step-traceability:: This is the trigger for the next layer of scaling. The Cluster Autoscaler is a component that watches for `Pending` pods that cannot be scheduled. When it sees them, it automatically scales up the underlying EC2 Auto Scaling Group to add new worker nodes to the cluster.
  - step-result:: The cluster itself now scales up, adding more capacity so the new application pods can be scheduled and run.

  - step-description:: After the flash sale ends, traffic drops. The HPA scales the number of pods back down to the minimum of 3. The Cluster Autoscaler now sees that several worker nodes are underutilized or completely empty.
  - step-traceability:: The system must also scale in to save costs. After a configurable period of time (e.g., 10 minutes), the Cluster Autoscaler will gracefully cordon and drain the underutilized nodes, safely evicting any remaining pods and terminating the EC2 instances.
  - step-result:: The cluster automatically scales down to its baseline size, minimizing cost during idle periods.

---
#### The Resolution (Strategic Retention)

insight:: Pod scaling (HPA) and node scaling (Cluster Autoscaler) are two separate but complementary control loops that work together to achieve true cluster elasticity.
lesson:: Effective autoscaling requires setting proper resource requests and limits on your pods. Without them, the HPA and Cluster Autoscaler cannot make accurate decisions.
results:: The e-commerce site now handles flash sales gracefully, maintaining a smooth user experience. The company only pays for the extra capacity when it's needed, significantly reducing their AWS bill.
thought:: CPU and memory are not the only useful scaling metrics. How could we use custom metrics (e.g., requests per second from an Ingress, or queue depth from SQS) with a tool like KEDA to scale our pods based on metrics that are more closely aligned with business outcomes?

---
#### The Toolkit (Knowledge Application)

element:: [[Horizontal Pod Autoscaler (HPA)]] - A Kubernetes controller that automatically scales the number of pods in a replication controller, deployment, or stateful set based on observed CPU utilization or other select metrics.
element:: [[Cluster Autoscaler]] - A Kubernetes tool that automatically adjusts the size of the Kubernetes cluster when one of the following conditions is true: there are pods that failed to run in the cluster due to insufficient resources, or there are nodes in the cluster that have been underutilized for an extended period of time.
element:: [[Metrics Server]] - A cluster-wide aggregator of resource usage data; a prerequisite for HPA.
element:: [[Pod Disruption Budget (PDB)]] - A Kubernetes resource that limits the number of pods of a replicated application that are simultaneously unavailable from voluntary disruptions (like a node drain during a scale-down or upgrade).
best_practice:: Always create a `PodDisruptionBudget` for your critical applications. This ensures that a certain number of replicas are always running, even when the Cluster Autoscaler is draining a node, preventing an outage.
best_practice:: Fine-tune the Cluster Autoscaler's configuration to use different Auto Scaling Groups with different instance types (e.g., some with GPUs, some memory-optimized) to efficiently schedule diverse workloads.
pitfall:: Setting CPU/memory requests too low on your pods can cause them to be scheduled on nodes that don't have enough capacity, leading to performance issues. Setting them too high can lead to wasted resources and inefficient scaling.
pitfall:: A common mistake is having an HPA max replica count that is too low or a Cluster Autoscaler max node count that is too low. This can cap your application's ability to scale during a real traffic spike. Perform load tests to determine appropriate maximums.
