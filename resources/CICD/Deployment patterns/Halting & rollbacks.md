---
title: "[[Halting & rollbacks]]"
category: "[[Release engineering]]"
moc: "[[Deployment patterns]]"
moc_stage: Operate
moc_verb: align
tags:
  - "#topic"
  - "#deployment"
  - "#rollback"
  - "#codedeploy"
audience:
  - sre
  - release-manager
  - devops-engineer
previous: "[[Approvals & transitions]]"
next: "[[]]"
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
  - The team has configured their CodeDeploy deployment group with an automatic rollback configuration. Specifically, it is set to roll back if any of the specified CloudWatch Alarms go into an `ALARM` state during the deployment. One of these alarms is tracking the rate of 5xx errors from the Application Load Balancer.
  - The new version of the application has a bug that causes it to throw a `NullPointerException` under certain conditions. As it starts to receive 10% of the live traffic, the rate of 5xx errors spikes. The CloudWatch Alarm threshold is breached, and the alarm goes into an `ALARM` state.
  - Having stopped the deployment, CodeDeploy initiates the automatic rollback. It immediately re-configures the ECS service and the load balancer to shift 100% of the traffic back to the original, stable task set (the "blue" environment). It then terminates the instances or tasks running the bad version.
  - In a different scenario, an engineer might spot an issue manually before the alarms have triggered. They can navigate to the CodeDeploy console, find the in-progress deployment, and click "Stop and roll back." They are prompted to confirm and can choose to override the alarm configuration.
t_step-traceability:
  - The strategic decision is to let the monitoring system drive the rollback. This removes human emotion and delay from the equation. The alarms are the objective arbiters of application health. If they detect a problem, the rollback is initiated instantly.
  - The system must react immediately. The moment the alarm is triggered, CodeDeploy is notified. It immediately stops the deployment from proceeding to the next step (shifting the remaining 90% of traffic).
  - The challenge is to recover as quickly as possible. Because the old version is still running and healthy in a blue/green deployment, the rollback is nearly instantaneous. It's just a traffic routing change, not a full re-deployment. This results in a very low Mean Time To Recovery (MTTR).
  - The system must allow for human intervention. While automation is powerful, there are times when a human needs to be able to hit the emergency brake. CodeDeploy provides this manual override capability, giving the team ultimate control over the process.
t_step-result:
  - A proactive, automated safety net is in place for every deployment.
  - The "blast radius" of the bad deployment is contained. The deployment is automatically halted, preventing the issue from affecting more users.
  - Within seconds of the problem being detected, the system is fully recovered, and 100% of users are being served by the stable, previous version of the application.
  - The team has both automated and manual mechanisms to safely abort a failing deployment, providing multiple layers of protection.
t_summary: In the world of deployments, failure is not just an option; it's an inevitability. Your success is not defined by avoiding failure, but by how quickly and gracefully you can recover from it. Halting a bad deployment and rolling back to a known good state is your most critical safety net. It's the emergency brake and the undo button for your release process, and mastering it is what separates the amateurs from the pros.
t_case_of_use: A team is using AWS CodeDeploy to perform a blue/green deployment for their ECS service. During a deployment, they discover a critical bug in the new version that was not caught in testing. The new version is currently receiving 10% of the traffic as part of a canary release. The goal is to immediately stop the deployment from proceeding further and revert all traffic back to the stable, previous version.
t_context: The primary objective is to execute a rapid and safe rollback of a failed deployment to minimize the impact on users. The priorities are speed of recovery, data integrity, and having a clear, well-rehearsed procedure. A key roadblock is the panic and confusion that can occur during a live-site incident. The solution involves leveraging CodeDeploy's built-in features for automatic and manual rollbacks.
t_insight: A fast rollback is a feature. Design your deployment process to make rolling back as easy and as fast as possible.
t_lesson: Your ability to safely roll back is only as good as your monitoring. If your alarms don't detect a problem, your automatic rollback will never trigger.
t_results: The team can now deploy to production with high confidence, knowing that if a problem occurs, their automated rollback system will protect them and their users, ensuring a low MTTR and a resilient service.
t_thought: A rollback reverts the application code, but what about database changes? How can we design our database migration strategy (e.g., using backward-compatible changes, expanding and contracting) to ensure that a rollback of the application code doesn't break because the database schema has moved forward?
t_element:
  - "[[Rollback]] - The process of restoring a system to a previous, known-good state after a failed deployment or other issue. In CodeDeploy, this typically means re-deploying a previous, successful application revision."
  - "[[Automatic Rollback]] - A configuration in CodeDeploy that automatically initiates a rollback if a specified CloudWatch Alarm is triggered or if a deployment lifecycle event fails."
  - "[[Mean Time To Recovery (MTTR)]] - A primary metric for measuring the stability of your system. It is the average time it takes to recover from a failure. Fast, automated rollbacks are a key driver for a low MTTR."
  - "[[Immutable Artifact]] - A core principle of modern CI/CD, where the application package (e.g., Docker image, ZIP file) is built once and promoted through all environments. This ensures that the artifact being rolled back to is the exact same one that was previously considered stable."
t_best_practice:
  - Rehearse your rollback procedure regularly, just as you would a fire drill. This ensures that the process works as expected and that your team is familiar with it before a real incident occurs.
  - After a rollback, perform a thorough post-mortem to understand the root cause of the failure. The goal is not to blame, but to improve the testing and validation process so that a similar bug cannot escape to production in the future.
t_pitfall:
  - A common mistake is to have a rollback mechanism that requires manual steps or a full re-build of the old version. This is slow and error-prone. A good rollback should be a single, automated action.
  - Don't forget about your artifact retention policy. If you delete old application revisions too quickly, you may not have a stable version to roll back to. Ensure you keep a reasonable number of previous, successful revisions available in your S3 bucket or container registry.
---
#### The Hook (Self-awareness)

summary:: In the world of deployments, failure is not just an option; it's an inevitability. Your success is not defined by avoiding failure, but by how quickly and gracefully you can recover from it. Halting a bad deployment and rolling back to a known good state is your most critical safety net. It's the emergency brake and the undo button for your release process, and mastering it is what separates the amateurs from the pros.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A team is using AWS CodeDeploy to perform a blue/green deployment for their ECS service. During a deployment, they discover a critical bug in the new version that was not caught in testing. The new version is currently receiving 10% of the traffic as part of a canary release. The goal is to immediately stop the deployment from proceeding further and revert all traffic back to the stable, previous version.

context:: The primary objective is to execute a rapid and safe rollback of a failed deployment to minimize the impact on users. The priorities are speed of recovery, data integrity, and having a clear, well-rehearsed procedure. A key roadblock is the panic and confusion that can occur during a live-site incident. The solution involves leveraging CodeDeploy's built-in features for automatic and manual rollbacks.

Workflow Steps:

  - step-description:: The team has configured their CodeDeploy deployment group with an automatic rollback configuration. Specifically, it is set to roll back if any of the specified CloudWatch Alarms go into an `ALARM` state during the deployment. One of these alarms is tracking the rate of 5xx errors from the Application Load Balancer.
  - step-traceability:: The strategic decision is to let the monitoring system drive the rollback. This removes human emotion and delay from the equation. The alarms are the objective arbiters of application health. If they detect a problem, the rollback is initiated instantly.
  - step-result:: A proactive, automated safety net is in place for every deployment.

  - step-description:: The new version of the application has a bug that causes it to throw a `NullPointerException` under certain conditions. As it starts to receive 10% of the live traffic, the rate of 5xx errors spikes. The CloudWatch Alarm threshold is breached, and the alarm goes into an `ALARM` state.
  - step-traceability:: The system must react immediately. The moment the alarm is triggered, CodeDeploy is notified. It immediately stops the deployment from proceeding to the next step (shifting the remaining 90% of traffic).
  - step-result:: The "blast radius" of the bad deployment is contained. The deployment is automatically halted, preventing the issue from affecting more users.

  - step-description:: Having stopped the deployment, CodeDeploy initiates the automatic rollback. It immediately re-configures the ECS service and the load balancer to shift 100% of the traffic back to the original, stable task set (the "blue" environment). It then terminates the instances or tasks running the bad version.
  - step-traceability:: The challenge is to recover as quickly as possible. Because the old version is still running and healthy in a blue/green deployment, the rollback is nearly instantaneous. It's just a traffic routing change, not a full re-deployment. This results in a very low Mean Time To Recovery (MTTR).
  - step-result:: Within seconds of the problem being detected, the system is fully recovered, and 100% of users are being served by the stable, previous version of the application.

  - step-description:: In a different scenario, an engineer might spot an issue manually before the alarms have triggered. They can navigate to the CodeDeploy console, find the in-progress deployment, and click "Stop and roll back." They are prompted to confirm and can choose to override the alarm configuration.
  - step-traceability:: The system must allow for human intervention. While automation is powerful, there are times when a human needs to be able to hit the emergency brake. CodeDeploy provides this manual override capability, giving the team ultimate control over the process.
  - step-result:: The team has both automated and manual mechanisms to safely abort a failing deployment, providing multiple layers of protection.

---
#### The Resolution (Strategic Retention)

insight:: A fast rollback is a feature. Design your deployment process to make rolling back as easy and as fast as possible.
lesson:: Your ability to safely roll back is only as good as your monitoring. If your alarms don't detect a problem, your automatic rollback will never trigger.
results:: The team can now deploy to production with high confidence, knowing that if a problem occurs, their automated rollback system will protect them and their users, ensuring a low MTTR and a resilient service.
thought:: A rollback reverts the application code, but what about database changes? How can we design our database migration strategy (e.g., using backward-compatible changes, expanding and contracting) to ensure that a rollback of the application code doesn't break because the database schema has moved forward?

---
#### The Toolkit (Knowledge Application)

element:: [[Rollback]] - The process of restoring a system to a previous, known-good state after a failed deployment or other issue. In CodeDeploy, this typically means re-deploying a previous, successful application revision.
element:: [[Automatic Rollback]] - A configuration in CodeDeploy that automatically initiates a rollback if a specified CloudWatch Alarm is triggered or if a deployment lifecycle event fails.
element:: [[Mean Time To Recovery (MTTR)]] - A primary metric for measuring the stability of your system. It is the average time it takes to recover from a failure. Fast, automated rollbacks are a key driver for a low MTTR.
element:: [[Immutable Artifact]] - A core principle of modern CI/CD, where the application package (e.g., Docker image, ZIP file) is built once and promoted through all environments. This ensures that the artifact being rolled back to is the exact same one that was previously considered stable.
best_practice:: Rehearse your rollback procedure regularly, just as you would a fire drill. This ensures that the process works as expected and that your team is familiar with it before a real incident occurs.
best_practice:: After a rollback, perform a thorough post-mortem to understand the root cause of the failure. The goal is not to blame, but to improve the testing and validation process so that a similar bug cannot escape to production in the future.
pitfall:: A common mistake is to have a rollback mechanism that requires manual steps or a full re-build of the old version. This is slow and error-prone. A good rollback should be a single, automated action.
pitfall:: Don't forget about your artifact retention policy. If you delete old application revisions too quickly, you may not have a stable version to roll back to. Ensure you keep a reasonable number of previous, successful revisions available in your S3 bucket or container registry.
