---
title: "[[Continuous delivery]]"
category: "[[Release engineering]]"
moc: "[[CI/CD discipline]]"
moc_stage: Operate
moc_verb: standardize
tags:
  - "#topic"
  - "#continuous-delivery"
  - "#devops"
  - "#release-engineering"
audience:
  - devops-engineer
  - sre
  - product-manager
previous: "[[Buildspec reports]]"
next: "[[Deployment strategies]]"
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
  - The team enhances their existing CI/CD pipeline. After the unit tests pass, the pipeline now automatically deploys the application to a dedicated integration testing environment. Here, a comprehensive suite of automated end-to-end and performance tests are run against the live application.
  - The team integrates a feature flagging system into their application. New, incomplete features are wrapped in a feature flag. The code is merged and deployed to production, but the feature is disabled by default and invisible to users.
  - The CodePipeline is modified. After a build successfully passes all the automated test stages, it is deployed to a staging environment that is a 1-to-1 replica of production. The pipeline then pauses and waits at a manual "Approval" gate.
  - When the approver clicks "Approve," the pipeline executes the final stage, which takes the *exact same artifact* that was tested and deploys it to production using a safe deployment strategy like a canary or blue/green deployment.
t_step-traceability:
  - The strategic decision is to create a high-fidelity, automated quality gate. If any of these integration tests fail, the pipeline stops. This ensures that only builds that have been rigorously validated for correctness and performance can even be considered for production.
  - The challenge is to decouple deployment from release. Feature flags are the key. They allow the team to safely deploy new code to production continuously, while the product manager can decide, as a separate business decision, when to release the new feature to customers by toggling the flag.
  - The dilemma is how to balance automation with business control. The manual approval gate is the embodiment of Continuous Delivery. It represents the moment where the technical validation is complete, and the business (e.g., a product manager or QA lead) can make the decision to promote the exact build to production by clicking "Approve."
  - The system must guarantee that what was tested is what is released. By promoting the same immutable build artifact through every stage of the pipeline, the process eliminates the risk of last-minute code changes or environment drift.
t_step-result:
  - Every commit that passes this stage produces a "release candidate"—a build artifact that is proven to be functional and performant.
  - The team can now merge and deploy small, incremental changes to production multiple times a day without impacting users.
  - The power to release is shifted from the engineering team to the business stakeholders.
  - Production releases are now a routine, low-risk, push-button operation, enabling the business to deliver value to customers faster.
t_summary: Continuous Delivery is not about deploying to production 100 times a day. It's the discipline of ensuring that *every* change—every commit—is a potential production release. It's the practice of keeping your software in a constant state of readiness. Imagine a world where the decision to release is a business decision, not a technical one, because the technical hurdles have been automated away. That is the promise and the power of Continuous Delivery.
t_case_of_use: A company has a mature CI/CD pipeline that automatically builds, tests, and deploys their application to a staging environment. However, the final deployment to production is a manual, stressful, all-hands-on-deck event that happens once every two weeks. This process is slow and risky. The goal is to evolve their process from simple CI/CD to true Continuous Delivery, where any validated build can be released to production at any time.
t_context: The primary objective is to make releases to production a routine, low-risk, and frequent event. The priorities are safety, reliability, and reducing the lead time for changes. A key roadblock is the fear and ceremony associated with the production deployment. The solution involves adding robust automated testing, feature flags, and a manual approval gate to their existing pipeline.
t_insight: Continuous Integration is about building and testing your code. Continuous Delivery is about ensuring that code is always in a releasable state.
t_lesson: The most important artifact in a Continuous Delivery pipeline is the build artifact itself. It should be built once and promoted through every environment, from testing to production.
t_results: The company is now able to release new features and bug fixes to customers on demand. Release anxiety is eliminated, and the team's DORA metrics (Deployment Frequency, Lead Time for Changes) have improved dramatically.
t_thought: We have achieved Continuous Delivery. What would it take to evolve to Continuous Deployment, where every change that passes the automated tests is automatically released to production without a manual approval gate? What level of confidence in our automated testing and monitoring would we need to get there?
t_element:
  - "[[Continuous Delivery (CD)]] - A software development discipline where you build software in such a way that the software can be released to production at any time."
  - "[[Release Candidate]] - A build artifact that has passed all automated quality gates and is considered ready for release to production."
  - "[[Feature Flags (or Toggles)]] - A technique that allows you to turn features of your application on or off without deploying new code. It decouples deployment from release."
  - "[[DORA Metrics]] - A set of four key metrics for measuring the performance of a software development team: Deployment Frequency, Lead Time for Changes, Mean Time to Recovery (MTTR), and Change Failure Rate."
t_best_practice:
  - 'Your pipeline should be able to answer the question: "What version of our application is running in each environment?" This requires robust versioning and tagging of your build artifacts.'
  - Ensure your deployment process is fully automated and repeatable. A human should only be involved to make the approval decision, not to perform manual steps in the deployment itself.
t_pitfall:
  - A common anti-pattern is to rebuild the application for each environment. This introduces the risk that the artifact deployed to production is different from the one that was tested. Build once, deploy many times.
  - Don't confuse Continuous Delivery with Continuous Deployment. Continuous Delivery means you *can* release at any time. Continuous Deployment means you *do* release every time a change passes the tests. Start with Continuous Delivery first.
---
#### The Hook (Self-awareness)

summary:: Continuous Delivery is not about deploying to production 100 times a day. It's the discipline of ensuring that *every* change—every commit—is a potential production release. It's the practice of keeping your software in a constant state of readiness. Imagine a world where the decision to release is a business decision, not a technical one, because the technical hurdles have been automated away. That is the promise and the power of Continuous Delivery.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A company has a mature CI/CD pipeline that automatically builds, tests, and deploys their application to a staging environment. However, the final deployment to production is a manual, stressful, all-hands-on-deck event that happens once every two weeks. This process is slow and risky. The goal is to evolve their process from simple CI/CD to true Continuous Delivery, where any validated build can be released to production at any time.

context:: The primary objective is to make releases to production a routine, low-risk, and frequent event. The priorities are safety, reliability, and reducing the lead time for changes. A key roadblock is the fear and ceremony associated with the production deployment. The solution involves adding robust automated testing, feature flags, and a manual approval gate to their existing pipeline.

Workflow Steps:

  - step-description:: The team enhances their existing CI/CD pipeline. After the unit tests pass, the pipeline now automatically deploys the application to a dedicated integration testing environment. Here, a comprehensive suite of automated end-to-end and performance tests are run against the live application.
  - step-traceability:: The strategic decision is to create a high-fidelity, automated quality gate. If any of these integration tests fail, the pipeline stops. This ensures that only builds that have been rigorously validated for correctness and performance can even be considered for production.
  - step-result:: Every commit that passes this stage produces a "release candidate"—a build artifact that is proven to be functional and performant.

  - step-description:: The team integrates a feature flagging system into their application. New, incomplete features are wrapped in a feature flag. The code is merged and deployed to production, but the feature is disabled by default and invisible to users.
  - step-traceability:: The challenge is to decouple deployment from release. Feature flags are the key. They allow the team to safely deploy new code to production continuously, while the product manager can decide, as a separate business decision, when to release the new feature to customers by toggling the flag.
  - step-result:: The team can now merge and deploy small, incremental changes to production multiple times a day without impacting users.

  - step-description:: The CodePipeline is modified. After a build successfully passes all the automated test stages, it is deployed to a staging environment that is a 1-to-1 replica of production. The pipeline then pauses and waits at a manual "Approval" gate.
  - step-traceability:: The dilemma is how to balance automation with business control. The manual approval gate is the embodiment of Continuous Delivery. It represents the moment where the technical validation is complete, and the business (e.g., a product manager or QA lead) can make the decision to promote the exact build to production by clicking "Approve."
  - step-result:: The power to release is shifted from the engineering team to the business stakeholders.

  - step-description:: When the approver clicks "Approve," the pipeline executes the final stage, which takes the *exact same artifact* that was tested and deploys it to production using a safe deployment strategy like a canary or blue/green deployment.
  - step-traceability:: The system must guarantee that what was tested is what is released. By promoting the same immutable build artifact through every stage of the pipeline, the process eliminates the risk of last-minute code changes or environment drift.
  - step-result:: Production releases are now a routine, low-risk, push-button operation, enabling the business to deliver value to customers faster.

---
#### The Resolution (Strategic Retention)

insight:: Continuous Integration is about building and testing your code. Continuous Delivery is about ensuring that code is always in a releasable state.
lesson:: The most important artifact in a Continuous Delivery pipeline is the build artifact itself. It should be built once and promoted through every environment, from testing to production.
results:: The company is now able to release new features and bug fixes to customers on demand. Release anxiety is eliminated, and the team's DORA metrics (Deployment Frequency, Lead Time for Changes) have improved dramatically.
thought:: We have achieved Continuous Delivery. What would it take to evolve to Continuous Deployment, where every change that passes the automated tests is automatically released to production without a manual approval gate? What level of confidence in our automated testing and monitoring would we need to get there?

---
#### The Toolkit (Knowledge Application)

element:: [[Continuous Delivery (CD)]] - A software development discipline where you build software in such a way that the software can be released to production at any time.
element:: [[Release Candidate]] - A build artifact that has passed all automated quality gates and is considered ready for release to production.
element:: [[Feature Flags (or Toggles)]] - A technique that allows you to turn features of your application on or off without deploying new code. It decouples deployment from release.
element:: [[DORA Metrics]] - A set of four key metrics for measuring the performance of a software development team: Deployment Frequency, Lead Time for Changes, Mean Time to Recovery (MTTR), and Change Failure Rate.
best_practice:: Your pipeline should be able to answer the question: "What version of our application is running in each environment?" This requires robust versioning and tagging of your build artifacts.
best_practice:: Ensure your deployment process is fully automated and repeatable. A human should only be involved to make the approval decision, not to perform manual steps in the deployment itself.
pitfall:: A common anti-pattern is to rebuild the application for each environment. This introduces the risk that the artifact deployed to production is different from the one that was tested. Build once, deploy many times.
pitfall:: Don't confuse Continuous Delivery with Continuous Deployment. Continuous Delivery means you *can* release at any time. Continuous Deployment means you *do* release every time a change passes the tests. Start with Continuous Delivery first.
