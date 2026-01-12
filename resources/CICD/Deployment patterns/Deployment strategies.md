---
title: "[[Deployment strategies]]"
category: "[[Release engineering]]"
moc: "[[Deployment patterns]]"
moc_stage: "Plan"
moc_verb: "justify"
tags: ["#topic", "#deployment", "#blue-green", "#canary"]
audience: ["release-manager", "sre", "devops-engineer"]
previous: "[[Continuous delivery]]"
next: "[[CodeDeploy types]]"
importance: "5"
urgency: "4"
complexity: "2"
priority: 3.3
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-10-01"
created_date: "2025-10-01"
created_time: "17:46"
---
#### The Hook (Self-awareness)

summary:: How you introduce a new version of your application to the world is one of the most critical decisions in release engineering. It's a choice that directly impacts your users' experience and your ability to recover from failure. Do you roll out the change slowly and cautiously (rolling), create a complete clone of your environment (blue/green), or test the waters with a small group of users first (canary)? Each strategy offers a different trade-off between speed, safety, and cost.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A release engineering team needs to choose a deployment strategy for a critical, high-traffic e-commerce application. Their current "in-place" deployment, where they stop the old version and start the new one, causes downtime and is extremely risky. The goal is to adopt a modern, safe deployment strategy that minimizes downtime and provides a rapid rollback capability.

context:: The primary objective is to select and implement a safe deployment strategy that reduces risk and improves application availability. The priorities are zero-downtime deployments, fast rollback, and confidence in the release process. A key roadblock is the complexity of managing traffic and infrastructure for these advanced strategies. The solution involves evaluating rolling, blue/green, and canary deployments.

Workflow Steps:

  - step-description:: The team first considers a **Rolling Update**. In this strategy, the new version is deployed to a small subset of servers at a time (e.g., 20% of the fleet). Once those servers are healthy, the next batch is updated, and so on. The old version is gradually replaced by the new version.
  - step-traceability:: The strategic advantage is simplicity and efficiency. It doesn't require extra infrastructure, as the update happens in place. The disadvantage is that for a period of time, both the old and new versions are running simultaneously, which can be complex to manage. Rollback involves performing another rolling update with the old version.
  - step-result:: The team decides this is a good starting point, as it's a significant improvement over their current process, but they want to explore safer options.

  - step-description:: Next, the team evaluates a **Blue/Green Deployment**. This strategy involves creating a complete, parallel "green" environment with the new version of the application, while the existing "blue" environment continues to serve live traffic. After the green environment is fully tested and validated, the load balancer is switched to route all traffic to the green environment.
  - step-traceability:: The challenge is the cost. This strategy effectively doubles your infrastructure cost for the duration of the deployment. However, the key advantage is safety and speed of rollback. If anything goes wrong, rolling back is as simple as switching the load balancer back to the blue environment, which is still running and untouched.
  - step-result:: The team is very attracted to the safety and instant rollback capabilities of this strategy, especially for their most critical services.

  - step-description:: Finally, the team explores a **Canary Release**. In this approach, the new version (the "canary") is deployed to a very small number of servers and receives a small percentage of live traffic (e.g., 1%). The team then closely monitors the canary for errors, latency, and other issues. If it performs well, traffic is gradually increased until 100% of traffic is on the new version.
  - step-traceability:: The dilemma is the complexity of managing traffic shifting and analysis. This is the safest but also the most complex strategy. It requires sophisticated monitoring to compare the performance of the canary against the baseline. The key advantage is that it limits the blast radius of a bad deployment to a small subset of users.
  - step-result:: The team decides that a canary release is the ultimate goal for their application, as it provides the highest level of safety. They decide to start with blue/green deployments and evolve towards canary releases as their monitoring and automation capabilities mature.

---
#### The Resolution (Strategic Retention)

insight:: The choice of deployment strategy is a direct reflection of your organization's tolerance for risk.
lesson:: There is no one-size-fits-all deployment strategy. You might use blue/green for your most critical monolith, and canary releases for your new microservices.
results:: The team implemented a blue/green deployment strategy using AWS CodeDeploy. Production deployments are now zero-downtime events. On the rare occasion that a bug is found after a release, they can roll back to the previous version in under a minute, dramatically improving their MTTR.
thought:: How can we combine deployment strategies with other techniques, like synthetic testing (canaries) and real-user monitoring, to create an automated system that can detect a bad deployment and trigger a rollback without any human intervention?

---
#### The Toolkit (Knowledge Application)

element:: [[Rolling Update]] - Gradually replaces instances running the old version with instances running the new version. Simple and cost-effective, but rollback is slower.
element:: [[Blue/Green Deployment]] - Switches traffic between two identical, parallel environments. Extremely safe and provides instant rollback, but can be expensive.
element:: [[Canary Release]] - Gradually shifts a small percentage of traffic to the new version while closely monitoring its performance. The safest strategy, but also the most complex to implement.
element:: [[Mean Time To Recovery (MTTR)]] - A key SRE metric that measures the average time it takes to recover from a failure. Fast rollback strategies dramatically improve MTTR.
best_practice:: Always warm up your new environment before sending live traffic to it. For a blue/green deployment, run synthetic tests against the green environment to ensure the application is fully initialized and ready to serve requests.
best_practice:: Automate your rollback procedure. The ability to roll back quickly is a key advantage of these strategies, and it should be a one-click (or fully automated) action.
pitfall:: A common mistake in blue/green deployments is making database changes that are not backward-compatible. This can prevent you from being able to roll back to the blue environment, as the old code will not be able to work with the new database schema. Always decouple your database migrations from your application deployments.
pitfall:: With canary releases, ensure you have sophisticated enough monitoring to actually detect a problem. If you are only monitoring basic CPU and memory, you may miss subtle application-level bugs. You need to be looking at error rates, latency percentiles, and business metrics.
