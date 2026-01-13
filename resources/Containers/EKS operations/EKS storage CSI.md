---
title: "[[EKS storage CSI]]"
category: "[[Kubernetes storage]]"
moc: "[[EKS operations]]"
moc_stage: Build
moc_verb: deliver
tags:
  - "#topic"
  - "#kubernetes"
  - "#storage"
  - "#csi"
audience:
  - storage-admin
  - platform-engineer
  - developer
previous: "[[EKS networking]]"
next: "[[EKS autoscaling]]"
importance: "4"
urgency: "3"
complexity: "2"
priority: 2.7
status:
  - open
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - The platform team first installs the AWS EBS CSI driver into the EKS cluster. They then create a `StorageClass` resource named `ebs-sc`. This `StorageClass` specifies the `ebs.csi.aws.com` provisioner and can define parameters like the volume type (`gp3`), IOPS, and encryption.
  - To deploy the PostgreSQL database, the developer creates a `StatefulSet` manifest. Inside the manifest, they include a `volumeClaimTemplates` section. This template defines a `PersistentVolumeClaim` (PVC) that requests 10 GiB of storage from the `ebs-sc` `StorageClass`.
  - To provide shared storage for the WordPress site (for uploads, themes, etc.), the team installs the AWS EFS CSI driver. They create another `StorageClass` named `efs-sc` that points to an existing EFS file system.
  - The developer creates a `Deployment` for the WordPress application. The pod spec in the deployment references the EFS-backed PVC. They scale the deployment to three replicas.
t_step-traceability:
  - The strategic decision is to use a `StorageClass` to define different tiers of storage. This abstracts the underlying storage details from developers. They can now request storage by name (`ebs-sc`) without needing to know the specific EBS volume type.
  - The challenge is ensuring each database replica gets its own unique volume. The `StatefulSet` controller works with the PVC template to do exactly this. When `postgres-0` is created, it creates and mounts a new EBS volume for it. When `postgres-1` is created, it gets its own, separate EBS volume.
  - The dilemma is how to allow multiple pods to read and write to the same storage simultaneously. EBS volumes are `ReadWriteOnce` (RWO), meaning they can only be mounted by a single pod at a time. EFS, however, is `ReadWriteMany` (RWX), making it perfect for shared file access across multiple WordPress pods.
  - The system must ensure all pods share the same data. The EFS CSI driver mounts the same EFS file system into all three WordPress pods. When a user uploads a file to one pod, the other two pods can immediately see it, providing a consistent shared file system.
t_step-result:
  - A standardized way to request dynamic provisioning of EBS volumes is established.
  - The PostgreSQL database is deployed with durable, persistent block storage. Each pod has its own dedicated EBS volume that persists even if the pod is rescheduled.
  - A `PersistentVolumeClaim` is created for the EFS file system.
  - The WordPress site is deployed and can be scaled horizontally, with all pods sharing a common, persistent file system for user content.
t_summary: Containers are ephemeral, but your data is not. How do you run a database or a stateful application in Kubernetes? The answer lies in the Container Storage Interface (CSI), a standard that decouples storage systems from Kubernetes itself. In EKS, this means you can seamlessly connect your pods to the robust, scalable storage you already know—like Amazon EBS and EFS—using familiar Kubernetes concepts like Persistent Volumes and Storage Classes.
t_case_of_use: A development team wants to deploy a stateful application (a PostgreSQL database) and a stateless application that needs a shared file system (a WordPress site) on an EKS cluster. They need a way to provide persistent, reliable storage for both applications. The goal is to allow developers to request storage dynamically without needing to interact with the AWS storage APIs directly.
t_context: The primary objective is to provide persistent and dynamic storage for stateful workloads on EKS. The priorities are data durability, performance, and self-service for developers. A key roadblock is the complexity of managing the lifecycle of storage volumes in a containerized environment. The solution is to use the AWS EBS and EFS CSI drivers to integrate native AWS storage with Kubernetes.
t_insight: The CSI standard provides a clean, vendor-neutral abstraction for storage, allowing Kubernetes to integrate with a vast ecosystem of storage providers.
t_lesson: Choose your storage type based on the access mode your application requires. Use EBS (`RWO`) for single-pod stateful applications like databases. Use EFS (`RWX`) for applications that require a shared file system across multiple pods.
t_results: The development team can now deploy both stateful and stateless applications on EKS with confidence, using simple, declarative Kubernetes APIs to manage persistent storage.
t_thought: How can we leverage the snapshot capabilities of the EBS CSI driver to create an automated backup and restore solution for our stateful applications running on EKS?
t_element:
  - "[[CSI (Container Storage Interface)]] - A standard for exposing arbitrary block and file storage systems to containerized workloads on Kubernetes."
  - "[[PersistentVolume (PV)]] - A piece of storage in the cluster that has been provisioned by an administrator or dynamically provisioned using a `StorageClass`."
  - "[[PersistentVolumeClaim (PVC)]] - A request for storage by a user. It is similar to a pod. Pods consume node resources, and PVCs consume PV resources."
  - '[[StorageClass]] - Provides a way for administrators to describe the "classes" of storage they offer. Different classes might map to different quality-of-service levels, backup policies, or arbitrary policies determined by the cluster administrators.'
  - "[[AWS EBS & EFS CSI Drivers]] - The specific controllers that allow EKS to manage the lifecycle of EBS volumes and EFS file systems on behalf of the user."
t_best_practice:
  - Always use a `StorageClass` for dynamic provisioning rather than manually creating `PersistentVolumes`. This provides a self-service experience for developers.
  - Be mindful of Availability Zone (AZ) affinity. EBS volumes are zonal. If you are using EBS, ensure your pods are scheduled in the same AZ as their volume. The EBS CSI driver handles this for you, but it's a critical concept to understand.
t_pitfall:
  - Using EFS for latency-sensitive applications like a high-throughput database can be problematic. EFS is a distributed file system and has higher latency than a dedicated EBS block device. Always match the storage solution to the application's performance profile.
  - Forgetting to set a `reclaimPolicy` on your `StorageClass` or `PersistentVolume`. The default is often `Delete`, which means the underlying EBS volume will be deleted when the PVC is deleted. Set it to `Retain` if you want to keep the data after the PVC is gone.
---
#### The Hook (Self-awareness)

summary:: Containers are ephemeral, but your data is not. How do you run a database or a stateful application in Kubernetes? The answer lies in the Container Storage Interface (CSI), a standard that decouples storage systems from Kubernetes itself. In EKS, this means you can seamlessly connect your pods to the robust, scalable storage you already know—like Amazon EBS and EFS—using familiar Kubernetes concepts like Persistent Volumes and Storage Classes.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A development team wants to deploy a stateful application (a PostgreSQL database) and a stateless application that needs a shared file system (a WordPress site) on an EKS cluster. They need a way to provide persistent, reliable storage for both applications. The goal is to allow developers to request storage dynamically without needing to interact with the AWS storage APIs directly.

context:: The primary objective is to provide persistent and dynamic storage for stateful workloads on EKS. The priorities are data durability, performance, and self-service for developers. A key roadblock is the complexity of managing the lifecycle of storage volumes in a containerized environment. The solution is to use the AWS EBS and EFS CSI drivers to integrate native AWS storage with Kubernetes.

Workflow Steps:

  - step-description:: The platform team first installs the AWS EBS CSI driver into the EKS cluster. They then create a `StorageClass` resource named `ebs-sc`. This `StorageClass` specifies the `ebs.csi.aws.com` provisioner and can define parameters like the volume type (`gp3`), IOPS, and encryption.
  - step-traceability:: The strategic decision is to use a `StorageClass` to define different tiers of storage. This abstracts the underlying storage details from developers. They can now request storage by name (`ebs-sc`) without needing to know the specific EBS volume type.
  - step-result:: A standardized way to request dynamic provisioning of EBS volumes is established.

  - step-description:: To deploy the PostgreSQL database, the developer creates a `StatefulSet` manifest. Inside the manifest, they include a `volumeClaimTemplates` section. This template defines a `PersistentVolumeClaim` (PVC) that requests 10 GiB of storage from the `ebs-sc` `StorageClass`.
  - step-traceability:: The challenge is ensuring each database replica gets its own unique volume. The `StatefulSet` controller works with the PVC template to do exactly this. When `postgres-0` is created, it creates and mounts a new EBS volume for it. When `postgres-1` is created, it gets its own, separate EBS volume.
  - step-result:: The PostgreSQL database is deployed with durable, persistent block storage. Each pod has its own dedicated EBS volume that persists even if the pod is rescheduled.

  - step-description:: To provide shared storage for the WordPress site (for uploads, themes, etc.), the team installs the AWS EFS CSI driver. They create another `StorageClass` named `efs-sc` that points to an existing EFS file system.
  - step-traceability:: The dilemma is how to allow multiple pods to read and write to the same storage simultaneously. EBS volumes are `ReadWriteOnce` (RWO), meaning they can only be mounted by a single pod at a time. EFS, however, is `ReadWriteMany` (RWX), making it perfect for shared file access across multiple WordPress pods.
  - step-result:: A `PersistentVolumeClaim` is created for the EFS file system.

  - step-description:: The developer creates a `Deployment` for the WordPress application. The pod spec in the deployment references the EFS-backed PVC. They scale the deployment to three replicas.
  - step-traceability:: The system must ensure all pods share the same data. The EFS CSI driver mounts the same EFS file system into all three WordPress pods. When a user uploads a file to one pod, the other two pods can immediately see it, providing a consistent shared file system.
  - step-result:: The WordPress site is deployed and can be scaled horizontally, with all pods sharing a common, persistent file system for user content.

---
#### The Resolution (Strategic Retention)

insight:: The CSI standard provides a clean, vendor-neutral abstraction for storage, allowing Kubernetes to integrate with a vast ecosystem of storage providers.
lesson:: Choose your storage type based on the access mode your application requires. Use EBS (`RWO`) for single-pod stateful applications like databases. Use EFS (`RWX`) for applications that require a shared file system across multiple pods.
results:: The development team can now deploy both stateful and stateless applications on EKS with confidence, using simple, declarative Kubernetes APIs to manage persistent storage.
thought:: How can we leverage the snapshot capabilities of the EBS CSI driver to create an automated backup and restore solution for our stateful applications running on EKS?

---
#### The Toolkit (Knowledge Application)

element:: [[CSI (Container Storage Interface)]] - A standard for exposing arbitrary block and file storage systems to containerized workloads on Kubernetes.
element:: [[PersistentVolume (PV)]] - A piece of storage in the cluster that has been provisioned by an administrator or dynamically provisioned using a `StorageClass`.
element:: [[PersistentVolumeClaim (PVC)]] - A request for storage by a user. It is similar to a pod. Pods consume node resources, and PVCs consume PV resources.
element:: [[StorageClass]] - Provides a way for administrators to describe the "classes" of storage they offer. Different classes might map to different quality-of-service levels, backup policies, or arbitrary policies determined by the cluster administrators.
element:: [[AWS EBS & EFS CSI Drivers]] - The specific controllers that allow EKS to manage the lifecycle of EBS volumes and EFS file systems on behalf of the user.
best_practice:: Always use a `StorageClass` for dynamic provisioning rather than manually creating `PersistentVolumes`. This provides a self-service experience for developers.
best_practice:: Be mindful of Availability Zone (AZ) affinity. EBS volumes are zonal. If you are using EBS, ensure your pods are scheduled in the same AZ as their volume. The EBS CSI driver handles this for you, but it's a critical concept to understand.
pitfall:: Using EFS for latency-sensitive applications like a high-throughput database can be problematic. EFS is a distributed file system and has higher latency than a dedicated EBS block device. Always match the storage solution to the application's performance profile.
pitfall:: Forgetting to set a `reclaimPolicy` on your `StorageClass` or `PersistentVolume`. The default is often `Delete`, which means the underlying EBS volume will be deleted when the PVC is deleted. Set it to `Retain` if you want to keep the data after the PVC is gone.
