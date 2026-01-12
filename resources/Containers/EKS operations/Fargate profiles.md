---
title: "[[Fargate profiles]]"
category: "[[Kubernetes operations]]"
moc: "[[EKS operations]]"
moc_stage: Build
moc_verb: scaffold
tags:
  - "#topic"
  - "#fargate"
  - "#eks"
  - "#serverless"
audience:
  - platform-engineer
  - developer
  - devops-engineer
previous: "[[EKS addons & upgrades]]"
next: "[[CloudWatch observability]]"
importance: "3"
urgency: "3"
complexity: "3"
priority: 2.5
status: open
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - First, the platform team creates a new namespace in the EKS cluster called `team-blue`.
  - "The platform team creates a new Fargate Profile for the EKS cluster. The profile is configured with two key pieces of information: the `team-blue` namespace and the private subnets where the Fargate pods are allowed to run."
  - The Fargate Profile also requires a "Pod Execution Role." This is an IAM role that grants the Fargate infrastructure permission to perform actions on behalf of the pod, such as pulling the container image from ECR and sending logs to CloudWatch.
  - A developer from `team-blue` now deploys their application. They create a standard Kubernetes `Deployment` manifest and specify the `team-blue` namespace. They do not need to add any special Fargate-related configuration to their pod spec.
t_step-traceability:
  - The strategic decision is to use namespaces as the primary boundary for multi-tenancy. This provides a logical grouping for all of the team's resources and a clear selector for the Fargate Profile.
  - The challenge is to define precisely which pods should run on Fargate. The Fargate Profile's selectors are the key. By selecting the `team-blue` namespace, the profile essentially says, "Any pod created in this namespace is my responsibility."
  - The system must enforce least privilege. The Pod Execution Role is a critical security boundary. It ensures that the underlying Fargate infrastructure has only the permissions it needs to run the pod and nothing more.
  - The magic is in the abstraction. When the developer submits the manifest, the EKS control plane sees that the pod is destined for the `team-blue` namespace. It matches this to the Fargate Profile and, instead of scheduling it on an EC2 node, it provisions the pod on Fargate. The developer doesn't even need to know it's happening.
t_step-result:
  - An isolated virtual cluster is created for `team-blue`.
  - A rule is established that automatically directs all pods from `team-blue` to the Fargate serverless compute engine.
  - A secure execution context is created for all pods that will run on this profile.
  - The `team-blue` application is running on serverless compute, with no worker nodes for the platform team or the development team to manage.
t_summary: What if you could run Kubernetes pods without thinking about servers at all? That's the promise of Fargate on EKS. A Fargate Profile is a simple yet powerful tool that acts as a set of rules, telling your EKS cluster, "Any pod that looks like *this* should run on serverless compute." It's the bridge that connects the rich ecosystem of Kubernetes with the operational simplicity of a serverless world.
t_case_of_use: A company has an EKS cluster with EC2-based worker nodes. They want to onboard a new development team that needs to run a set of stateless microservices. The company wants to provide this team with a completely hands-off, serverless experience to minimize their operational responsibilities and ensure strong isolation. The goal is to have pods from this team run on Fargate, while all other pods continue to run on the existing EC2 nodes.
t_context: The primary objective is to create a logical, serverless slice of an existing EKS cluster for a specific team or application. The priorities are isolation, operational simplicity, and clear cost allocation. A key roadblock is understanding how to direct specific pods to Fargate. The solution is to create a Fargate Profile that targets the new team's namespace.
t_insight: Fargate Profiles provide a powerful, declarative way to mix and match serverless and EC2-based compute within a single EKS cluster.
t_lesson: Use namespaces and labels as the selectors to create clear, logical boundaries for your Fargate workloads.
t_results: The company successfully onboarded the new team, providing them with a zero-overhead, serverless Kubernetes experience. This improved the team's agility and reduced the operational burden on the central platform team.
t_thought: Fargate is a great fit for stateless applications, but what about stateful ones? How can we use Amazon EFS for persistent, shared storage for our Fargate pods to support a broader range of applications?
t_element:
  - "[[Fargate Profile]] - An EKS resource that specifies which pods should run on Fargate. It uses selectors for namespaces and labels to determine its scope."
  - "[[Pod Execution Role]] - An IAM role that the EKS Fargate infrastructure assumes to perform actions on your behalf, like pulling images from ECR."
  - "[[Serverless Compute]] - An execution model where the cloud provider is responsible for managing the underlying servers, and you are only concerned with your application code and configuration."
  - "[[IAM Roles for Service Accounts (IRSA)]] - While the Pod Execution Role is for the Fargate infrastructure, IRSA is for the application *inside* the pod. It allows you to map an IAM role to a Kubernetes service account, so your application code can securely access other AWS services."
t_best_practice:
  - Create specific Fargate Profiles for specific environments or teams (e.g., one for `dev`, one for `prod`) to provide better isolation and cost tracking.
  - When running on Fargate, prefer to use Amazon EFS for persistent storage. The EFS CSI driver works seamlessly with Fargate and provides the `ReadWriteMany` access mode needed for multi-pod deployments.
t_pitfall:
  - Fargate pods do not support all the features of pods running on EC2. For example, they do not support `hostPort`, `hostNetwork`, or privileged containers. Always check the Fargate considerations documentation for limitations.
  - A common mistake is not specifying private subnets in your Fargate Profile. For security, your Fargate pods should always run in private subnets, and you should use a NAT Gateway if they need to access the internet.
---
#### The Hook (Self-awareness)

summary:: What if you could run Kubernetes pods without thinking about servers at all? That's the promise of Fargate on EKS. A Fargate Profile is a simple yet powerful tool that acts as a set of rules, telling your EKS cluster, "Any pod that looks like *this* should run on serverless compute." It's the bridge that connects the rich ecosystem of Kubernetes with the operational simplicity of a serverless world.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A company has an EKS cluster with EC2-based worker nodes. They want to onboard a new development team that needs to run a set of stateless microservices. The company wants to provide this team with a completely hands-off, serverless experience to minimize their operational responsibilities and ensure strong isolation. The goal is to have pods from this team run on Fargate, while all other pods continue to run on the existing EC2 nodes.

context:: The primary objective is to create a logical, serverless slice of an existing EKS cluster for a specific team or application. The priorities are isolation, operational simplicity, and clear cost allocation. A key roadblock is understanding how to direct specific pods to Fargate. The solution is to create a Fargate Profile that targets the new team's namespace.

Workflow Steps:

  - step-description:: First, the platform team creates a new namespace in the EKS cluster called `team-blue`.
  - step-traceability:: The strategic decision is to use namespaces as the primary boundary for multi-tenancy. This provides a logical grouping for all of the team's resources and a clear selector for the Fargate Profile.
  - step-result:: An isolated virtual cluster is created for `team-blue`.

  - step-description:: The platform team creates a new Fargate Profile for the EKS cluster. The profile is configured with two key pieces of information: the `team-blue` namespace and the private subnets where the Fargate pods are allowed to run.
  - step-traceability:: The challenge is to define precisely which pods should run on Fargate. The Fargate Profile's selectors are the key. By selecting the `team-blue` namespace, the profile essentially says, "Any pod created in this namespace is my responsibility."
  - step-result:: A rule is established that automatically directs all pods from `team-blue` to the Fargate serverless compute engine.

  - step-description:: The Fargate Profile also requires a "Pod Execution Role." This is an IAM role that grants the Fargate infrastructure permission to perform actions on behalf of the pod, such as pulling the container image from ECR and sending logs to CloudWatch.
  - step-traceability:: The system must enforce least privilege. The Pod Execution Role is a critical security boundary. It ensures that the underlying Fargate infrastructure has only the permissions it needs to run the pod and nothing more.
  - step-result:: A secure execution context is created for all pods that will run on this profile.

  - step-description:: A developer from `team-blue` now deploys their application. They create a standard Kubernetes `Deployment` manifest and specify the `team-blue` namespace. They do not need to add any special Fargate-related configuration to their pod spec.
  - step-traceability:: The magic is in the abstraction. When the developer submits the manifest, the EKS control plane sees that the pod is destined for the `team-blue` namespace. It matches this to the Fargate Profile and, instead of scheduling it on an EC2 node, it provisions the pod on Fargate. The developer doesn't even need to know it's happening.
  - step-result:: The `team-blue` application is running on serverless compute, with no worker nodes for the platform team or the development team to manage.

---
#### The Resolution (Strategic Retention)

insight:: Fargate Profiles provide a powerful, declarative way to mix and match serverless and EC2-based compute within a single EKS cluster.
lesson:: Use namespaces and labels as the selectors to create clear, logical boundaries for your Fargate workloads.
results:: The company successfully onboarded the new team, providing them with a zero-overhead, serverless Kubernetes experience. This improved the team's agility and reduced the operational burden on the central platform team.
thought:: Fargate is a great fit for stateless applications, but what about stateful ones? How can we use Amazon EFS for persistent, shared storage for our Fargate pods to support a broader range of applications?

---
#### The Toolkit (Knowledge Application)

element:: [[Fargate Profile]] - An EKS resource that specifies which pods should run on Fargate. It uses selectors for namespaces and labels to determine its scope.
element:: [[Pod Execution Role]] - An IAM role that the EKS Fargate infrastructure assumes to perform actions on your behalf, like pulling images from ECR.
element:: [[Serverless Compute]] - An execution model where the cloud provider is responsible for managing the underlying servers, and you are only concerned with your application code and configuration.
element:: [[IAM Roles for Service Accounts (IRSA)]] - While the Pod Execution Role is for the Fargate infrastructure, IRSA is for the application *inside* the pod. It allows you to map an IAM role to a Kubernetes service account, so your application code can securely access other AWS services.
best_practice:: Create specific Fargate Profiles for specific environments or teams (e.g., one for `dev`, one for `prod`) to provide better isolation and cost tracking.
best_practice:: When running on Fargate, prefer to use Amazon EFS for persistent storage. The EFS CSI driver works seamlessly with Fargate and provides the `ReadWriteMany` access mode needed for multi-pod deployments.
pitfall:: Fargate pods do not support all the features of pods running on EC2. For example, they do not support `hostPort`, `hostNetwork`, or privileged containers. Always check the Fargate considerations documentation for limitations.
pitfall:: A common mistake is not specifying private subnets in your Fargate Profile. For security, your Fargate pods should always run in private subnets, and you should use a NAT Gateway if they need to access the internet.
