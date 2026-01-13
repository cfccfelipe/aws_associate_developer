---
title: "[[AWS containers]]"
category: "[[Container platforms]]"
moc: "[[AWS containerization]]"
moc_stage: Plan
moc_verb: explore
tags:
  - "#topic"
  - "#containers"
  - "#ecs"
  - "#eks"
audience:
  - architect
  - devops-engineer
  - developer
previous: "[[]]"
next: "[[Docker basics]]"
importance: "5"
urgency: "5"
complexity: "2"
priority: 3.7
status: open
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - For the simple monolithic web application, the team evaluates Amazon ECS with Fargate. The goal is maximum simplicity and minimal operational overhead. Fargate abstracts away the need to manage server clusters, making it ideal for a team that doesn't want to deal with infrastructure.
  - For the complex microservices already running on Kubernetes, the team evaluates Amazon EKS. The priority is portability and leveraging the team's existing Kubernetes expertise. EKS provides a fully managed, upstream-compliant Kubernetes control plane.
  - For the nightly batch processing jobs, the team evaluates AWS Batch. The requirement is to process a large number of jobs in parallel, with dependencies and priorities, in a cost-effective manner. AWS Batch is designed specifically for this, managing job queues and provisioning the optimal amount of compute resources (including Spot Instances).
t_step-traceability:
  - The strategic decision is to trade control for convenience. By choosing Fargate, the team gives up the ability to fine-tune the underlying EC2 instances but gains a serverless experience, significantly reducing their operational responsibilities.
  - The dilemma is whether to manage the worker nodes or use a managed solution. The team chooses EKS with Managed Node Groups, which automates the provisioning and lifecycle management of nodes, striking a balance between control and automation.
  - The challenge is to integrate the batch jobs with the rest of the application. AWS Batch can be triggered by events (e.g., a file upload to S3) and can be orchestrated as part of a larger workflow using AWS Step Functions.
t_step-result:
  - ECS with Fargate is selected for the monolith, enabling a fast migration with a near-zero operational footprint.
  - EKS is selected for the microservices, allowing the team to use their existing Kubernetes manifests and tooling while offloading the control plane management to AWS.
  - AWS Batch is selected for the batch jobs, providing a robust, scalable, and cost-optimized solution for HPC-style workloads.
t_summary: Choosing a container orchestrator on AWS is like picking a vehicle. Do you need the simplicity of a sedan (ECS), the universal power of a commercial truck (EKS), or the effortless convenience of a self-driving car (Fargate)? Each service offers a different balance of control, flexibility, and automation. Understanding this landscape is the first step to building scalable, efficient, and maintainable containerized applications in the cloud.
t_case_of_use: A company wants to migrate its existing portfolio of applications to containers on AWS. The portfolio includes a simple monolithic web application, a complex set of microservices that already use Kubernetes, and a series of nightly batch processing jobs. They need to select the right container service for each workload within the next quarter to minimize costs and operational burden.
t_context: The primary objective is to map each application to the most suitable AWS container orchestration service. The priorities are developer experience, operational efficiency, and cost-effectiveness. A key roadblock is the analysis paralysis that comes from having multiple options. The solution involves a pragmatic, use-case-driven evaluation of ECS, EKS, and Fargate.
t_insight: The best container orchestrator is the one that best fits the use case, the team's skills, and the business requirements.
t_lesson: Don't force a single tool onto every problem. AWS provides a spectrum of container services for a reason.
t_results: The company successfully migrated its diverse application portfolio to the cloud by choosing the right tool for each job, resulting in lower costs, increased agility, and reduced operational burden.
t_thought: How can we establish a decision framework or a "paved road" to help other teams in the organization choose the right container service for their new applications?
t_element:
  - "[[Amazon ECS (Elastic Container Service)]] - A fully managed container orchestration service that is simple to use and deeply integrated with the AWS ecosystem."
  - "[[Amazon EKS (Elastic Kubernetes Service)]] - A managed Kubernetes service that provides a certified, upstream-compliant Kubernetes control plane."
  - "[[AWS Fargate]] - A serverless compute engine for containers that works with both ECS and EKS, removing the need to manage servers."
  - "[[AWS Batch]] - A managed service for running large-scale batch computing jobs, which orchestrates the provisioning of compute resources based on job queues."
  - "[[Amazon ECR (Elastic Container Registry)]] - A fully managed Docker container registry that makes it easy to store, manage, and deploy container images."
t_best_practice:
  - Standardize on a secure base image for all your containers and use a tool like Amazon Inspector or Trivy to scan your images for vulnerabilities before deployment.
  - Implement a Software Bill of Materials (SBOM) for your container images to have a clear inventory of all your software dependencies for security and license compliance.
t_pitfall:
  - Don't choose EKS just because it's Kubernetes. If your team doesn't have existing Kubernetes expertise and your application is simple, ECS is often a faster and easier path to production.
  - Forgetting to set resource limits (CPU, memory) on your containers can lead to noisy neighbor problems or unexpected cost overruns, especially with Fargate.
---
#### The Hook (Self-awareness)

summary:: Choosing a container orchestrator on AWS is like picking a vehicle. Do you need the simplicity of a sedan (ECS), the universal power of a commercial truck (EKS), or the effortless convenience of a self-driving car (Fargate)? Each service offers a different balance of control, flexibility, and automation. Understanding this landscape is the first step to building scalable, efficient, and maintainable containerized applications in the cloud.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A company wants to migrate its existing portfolio of applications to containers on AWS. The portfolio includes a simple monolithic web application, a complex set of microservices that already use Kubernetes, and a series of nightly batch processing jobs. They need to select the right container service for each workload within the next quarter to minimize costs and operational burden.

context:: The primary objective is to map each application to the most suitable AWS container orchestration service. The priorities are developer experience, operational efficiency, and cost-effectiveness. A key roadblock is the analysis paralysis that comes from having multiple options. The solution involves a pragmatic, use-case-driven evaluation of ECS, EKS, and Fargate.

Workflow Steps:

  - step-description:: For the simple monolithic web application, the team evaluates Amazon ECS with Fargate. The goal is maximum simplicity and minimal operational overhead. Fargate abstracts away the need to manage server clusters, making it ideal for a team that doesn't want to deal with infrastructure.
  - step-traceability:: The strategic decision is to trade control for convenience. By choosing Fargate, the team gives up the ability to fine-tune the underlying EC2 instances but gains a serverless experience, significantly reducing their operational responsibilities.
  - step-result:: ECS with Fargate is selected for the monolith, enabling a fast migration with a near-zero operational footprint.

  - step-description:: For the complex microservices already running on Kubernetes, the team evaluates Amazon EKS. The priority is portability and leveraging the team's existing Kubernetes expertise. EKS provides a fully managed, upstream-compliant Kubernetes control plane.
  - step-traceability:: The dilemma is whether to manage the worker nodes or use a managed solution. The team chooses EKS with Managed Node Groups, which automates the provisioning and lifecycle management of nodes, striking a balance between control and automation.
  - step-result:: EKS is selected for the microservices, allowing the team to use their existing Kubernetes manifests and tooling while offloading the control plane management to AWS.

  - step-description:: For the nightly batch processing jobs, the team evaluates AWS Batch. The requirement is to process a large number of jobs in parallel, with dependencies and priorities, in a cost-effective manner. AWS Batch is designed specifically for this, managing job queues and provisioning the optimal amount of compute resources (including Spot Instances).
  - step-traceability:: The challenge is to integrate the batch jobs with the rest of the application. AWS Batch can be triggered by events (e.g., a file upload to S3) and can be orchestrated as part of a larger workflow using AWS Step Functions.
  - step-result:: AWS Batch is selected for the batch jobs, providing a robust, scalable, and cost-optimized solution for HPC-style workloads.

---
#### The Resolution (Strategic Retention)

insight:: The best container orchestrator is the one that best fits the use case, the team's skills, and the business requirements.
lesson:: Don't force a single tool onto every problem. AWS provides a spectrum of container services for a reason.
results:: The company successfully migrated its diverse application portfolio to the cloud by choosing the right tool for each job, resulting in lower costs, increased agility, and reduced operational burden.
thought:: How can we establish a decision framework or a "paved road" to help other teams in the organization choose the right container service for their new applications?

---
#### The Toolkit (Knowledge Application)

element:: [[Amazon ECS (Elastic Container Service)]] - A fully managed container orchestration service that is simple to use and deeply integrated with the AWS ecosystem.
element:: [[Amazon EKS (Elastic Kubernetes Service)]] - A managed Kubernetes service that provides a certified, upstream-compliant Kubernetes control plane.
element:: [[AWS Fargate]] - A serverless compute engine for containers that works with both ECS and EKS, removing the need to manage servers.
element:: [[AWS Batch]] - A managed service for running large-scale batch computing jobs, which orchestrates the provisioning of compute resources based on job queues.
element:: [[Amazon ECR (Elastic Container Registry)]] - A fully managed Docker container registry that makes it easy to store, manage, and deploy container images.
best_practice:: Standardize on a secure base image for all your containers and use a tool like Amazon Inspector or Trivy to scan your images for vulnerabilities before deployment.
best_practice:: Implement a Software Bill of Materials (SBOM) for your container images to have a clear inventory of all your software dependencies for security and license compliance.
pitfall:: Don't choose EKS just because it's Kubernetes. If your team doesn't have existing Kubernetes expertise and your application is simple, ECS is often a faster and easier path to production.
pitfall:: Forgetting to set resource limits (CPU, memory) on your containers can lead to noisy neighbor problems or unexpected cost overruns, especially with Fargate.
