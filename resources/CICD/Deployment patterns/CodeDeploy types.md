---
title: "[[CodeDeploy types]]"
category: "[[Release engineering]]"
moc: "[[Deployment patterns]]"
moc_stage: "Build"
moc_verb: "deliver"
tags: ["#topic", "#codedeploy", "#deployment", "#blue-green"]
audience: ["devops-engineer", "release-manager", "sre"]
previous: "[[Deployment strategies]]"
next: "[[AppSpec hooks]]"
importance: "4"
urgency: "3"
complexity: "3"
priority: 2.8
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-10-01"
created_date: "2025-10-01"
created_time: "17:46"
---
#### The Hook (Self-awareness)

summary:: AWS CodeDeploy is your deployment Swiss Army knife, offering different tools for different jobs. It's not just one service, but a flexible engine that can perform fundamentally different types of deployments. Do you need to update a fleet of existing servers (In-Place), or do you want to perform a seamless, zero-downtime traffic shift for your Lambda, ECS, or EC2 applications (Blue/Green)? Understanding these two core deployment types is key to leveraging the full power of CodeDeploy.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: An operations team needs to automate deployments for two different applications. The first is a legacy monolithic application running on a fleet of EC2 instances. The second is a modern serverless application running on AWS Lambda. The goal is to use AWS CodeDeploy to create a safe, automated deployment process for both, choosing the appropriate deployment type for each.

context:: The primary objective is to understand and implement the two main CodeDeploy deployment types: In-Place and Blue/Green. The priorities are safety, minimizing downtime, and choosing the most cost-effective strategy for each application. A key roadblock is the confusion around which deployment type is supported by which compute platform (EC2, Lambda, ECS). The solution involves a clear comparison and selection process.

Workflow Steps:

  - step-description:: For the legacy monolith on EC2, the team evaluates an **In-Place Deployment**. In this model, CodeDeploy manages the deployment to a set of existing EC2 instances (the "Deployment Group"). For each instance, it stops the application, installs the new version, and then starts the new version and validates it.
  - step-traceability:: The strategic decision is to use a rolling update configuration. CodeDeploy can perform the in-place update one instance at a time, or on a percentage of the fleet. This ensures that the entire application is not down at once. The main advantage is that it requires no extra infrastructure, making it cost-effective. The disadvantage is that rollback requires re-deploying the old version.
  - step-result:: The team chooses an In-Place deployment for the legacy application, as it provides a simple, automated way to update their existing fleet of servers with minimal downtime.

  - step-description:: For the modern serverless application on AWS Lambda, the team evaluates a **Blue/Green Deployment**. When a new version of the Lambda function is deployed, CodeDeploy automatically provisions the new version and creates a new alias that points to it.
  - step-traceability:: The challenge is how to shift traffic safely to the new Lambda version. CodeDeploy's Lambda Blue/Green model is designed for this. It can be configured as a canary deployment, where it shifts a small percentage of traffic (e.g., 10%) to the new version for a specified period (e.g., 15 minutes). 
  - step-result:: A new version of the Lambda function is deployed.

  - step-description:: During the canary period, CodeDeploy monitors a set of pre-configured CloudWatch Alarms. These alarms could be tracking the error rate or latency of the new Lambda version. If any alarm is triggered during the canary window, CodeDeploy automatically and instantly rolls back the deployment by shifting 100% of the traffic back to the original, stable version.
  - step-traceability:: The system must have an automated safety mechanism. The integration with CloudWatch Alarms is the key to CodeDeploy's automated rollback capability. This turns your monitoring system into an active part of your deployment process, providing a critical safety net.
  - step-result:: The canary deployment proceeds, with CodeDeploy actively monitoring its health.

  - step-description:: If the canary period completes successfully with no alarms, CodeDeploy proceeds to shift the remaining 90% of the traffic to the new version, completing the deployment. The old version is kept for a period of time but no longer receives traffic.
  - step-traceability:: The dilemma is how to handle a rollback after the deployment is complete. Even after a full traffic shift, the old version is still available. A manual rollback can be initiated in the CodeDeploy console, which will immediately shift all traffic back to the old version.
  - step-result:: The new Lambda version is now serving 100% of the traffic, and the deployment was completed with zero downtime, automated health checks, and a clear rollback path.

---
#### The Resolution (Strategic Retention)

insight:: The choice of CodeDeploy deployment type is determined by your compute platform and your requirements for downtime and rollback speed.
lesson:: CodeDeploy's Blue/Green model for Lambda and ECS is a powerful, out-of-the-box solution for safe, automated canary deployments with built-in monitoring and rollback.
results:: The operations team successfully automated the deployment for both their legacy and modern applications using a single tool. They now have safer, faster, and more reliable releases for their entire portfolio.
thought:: The Blue/Green model for ECS works similarly to Lambda, by shifting traffic between two different Task Sets within the same ECS Service. How could we re-architect our legacy EC2 application to run on ECS to take advantage of this more powerful and safer deployment model?

---
#### The Toolkit (Knowledge Application)

element:: [[In-Place Deployment]] - The application on each instance in the deployment group is stopped, the latest application revision is installed, and the new version of the application is started and validated. Supported for EC2 and on-premises servers.
element:: [[Blue/Green Deployment]] - The new version of the application is provisioned alongside the old version. Traffic is shifted from the old version to the new version. Supported for EC2, Lambda, and ECS.
element:: [[Deployment Group]] - A set of individual instances, ECS services, or Lambda functions to which an application revision is deployed. For EC2, it's typically a set of instances identified by tags.
element:: [[AppSpec File]] - The YAML-formatted file that defines the deployment actions CodeDeploy should execute. It consists of files to be copied and lifecycle event hooks.
best_practice:: For EC2 In-Place deployments, always use a load balancer and configure CodeDeploy to de-register instances before deployment and re-register them after they are healthy. This prevents traffic from being sent to an instance that is in the middle of an update.
best_practice:: When using Blue/Green deployments for Lambda or ECS, always configure CloudWatch Alarms to monitor the health of your new version during the traffic shifting phase. This is what enables the automatic rollback capability.
pitfall:: A common mistake with In-Place deployments is that the rollback process is slow, as it requires a full re-deployment of the old version. If instant rollback is a requirement, you must use a Blue/Green strategy.
pitfall:: Forgetting to grant the CodeDeploy IAM role the necessary permissions to interact with other services (like EC2, ELB, Lambda, and CloudWatch) is a frequent cause of deployment failures. Ensure the role has the correct policies attached.
