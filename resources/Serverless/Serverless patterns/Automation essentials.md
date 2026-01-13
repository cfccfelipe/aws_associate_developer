---
title: "[[Automation essentials]]"
category: "[[DevOps practices]]"
moc: "[[Serverless patterns]]"
moc_stage: Build
moc_verb: deliver
tags:
  - "#topic"
  - "#cicd"
  - "#automation"
  - "#devops"
audience:
  - developer
  - devops-engineer
  - release-manager
previous: "[[Environment agility]]"
next: "[[SNS pub/sub]]"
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
  - The pipeline starts when a developer merges a pull request into the `main` branch in the Git repository. AWS CodePipeline is configured to automatically detect this change and fetch the latest source code.
  - The source code is passed to a "Build" stage using AWS CodeBuild. This stage runs a series of commands defined in a `buildspec.yml` file. First, it installs dependencies (`npm install`). Then, it runs unit tests (`npm test`).
  - The build stage then uses the SAM CLI to package the application. The `sam package` command bundles the Lambda function code, uploads it to an S3 bucket, and produces a new, packaged CloudFormation template that references the specific code artifact version.
  - The pipeline moves to a "Deploy to Staging" stage. It uses the packaged template to deploy the application to a staging environment using `sam deploy`. Automated integration tests are then run against the staging API endpoint.
  - After a manual approval step, the pipeline proceeds to the "Deploy to Production" stage. It uses the exact same artifact to deploy the application to the production environment, often using a safe deployment strategy like a canary release managed by SAM.
t_step-traceability:
  - The strategic decision is to use a trunk-based development model, where `main` represents the source of truth. This simplifies the pipeline logic, as every merge is a potential release candidate.
  - The challenge is testing Lambda functions locally. The `sam build` command is used within a container to create a clean, isolated build environment that mimics the real Lambda execution environment, ensuring consistency.
  - The system must ensure that every deployment is tied to a specific, immutable build artifact. By versioning artifacts in S3, the pipeline guarantees that the code that was tested is the exact same code that will be deployed.
  - The dilemma is how to safely promote a build to production. By deploying to a persistent staging environment first and running tests, the team can catch integration issues or configuration errors before they impact users.
  - The final challenge is to minimize the risk of a production deployment. `sam deploy` with canary deployments automatically shifts a small percentage of traffic to the new version, monitors for errors, and rolls back automatically if an alarm is triggered, providing a critical safety net.
t_step-result:
  - The CI/CD pipeline is automatically triggered, ensuring that every change begins the journey to production without manual intervention.
  - The code is compiled, and unit tests are passed, giving the first layer of confidence that the change is not broken.
  - A versioned, deployable artifact is created and stored securely, ready for the next stage.
  - The changes are validated in a production-like environment, increasing confidence in the release.
  - The new version of the application is released to production with zero downtime and automated rollback capabilities, completing the CI/CD workflow.
t_summary: Automation is the heartbeat of modern software delivery. It's the invisible engine that takes your code from a commit, through a gauntlet of tests, and into production safely and reliably. For serverless, where you manage functions instead of servers, automation isn't just a nice-to-have; it's essential. It's what enables you to deploy changes ten times a day with confidence, freeing you from manual, error-prone tasks and letting you focus on creating value.
t_case_of_use: A development team is building a new serverless application, but their deployment process is entirely manual. To deploy a change, a developer has to manually run tests, package the code, upload it to Lambda, and configure API Gateway. This process is slow, prone to human error, and creates a significant bottleneck for releasing new features. The goal is to create a fully automated CI/CD pipeline to deploy changes to production upon a merge to the main branch.
t_context: The primary objective is to establish a zero-touch continuous delivery pipeline for a serverless application. The priorities are safety, speed, and repeatability. A key roadblock is figuring out how to run automated tests for serverless components and how to manage deployments across different environments (e.g., staging, production). The solution will use AWS CodePipeline, AWS CodeBuild, and the AWS SAM CLI to create a robust pipeline.
t_insight: A CI/CD pipeline is not just a tool; it's a codified representation of your team's best practices for software delivery.
t_lesson: Treat your pipeline definition (`buildspec.yml`, `pipeline.json`) as code. Version it, review it, and improve it just like your application code.
t_results: The team now deploys changes to production multiple times a day. Releases are fast, reliable, and boring (in a good way).
t_thought: How can we improve our pipeline to provide even faster feedback to developers, for example, by running tests in parallel or optimizing the build process?
t_element:
  - "[[AWS CodePipeline]] - A fully managed continuous delivery service that automates your release pipelines."
  - "[[AWS CodeBuild]] - A fully managed continuous integration service that compiles source code, runs tests, and produces software packages."
  - "[[buildspec.yml]] - A collection of build commands and related settings, in YAML format, that CodeBuild uses to run a build."
  - "[[SAM CLI]] - The command-line interface for AWS SAM, which provides commands like `sam build`, `sam package`, and `sam deploy` to streamline serverless development."
t_best_practice:
  - Use the `sam pipeline init` command to bootstrap a CI/CD pipeline for your serverless application with pre-configured best practices.
  - Implement a manual approval step in your pipeline before deploying to production to ensure a human is in the loop for critical releases.
t_pitfall:
  - Storing secrets (like API keys or database passwords) directly in your `buildspec.yml` or template files is a major security risk. Use a secrets manager like AWS Secrets Manager or Parameter Store.
  - Don't let your build and test stage become too slow. A slow pipeline discourages frequent commits and defeats the purpose of CI/CD. Continuously look for ways to optimize it.
---
#### The Hook (Self-awareness)

summary:: Automation is the heartbeat of modern software delivery. It's the invisible engine that takes your code from a commit, through a gauntlet of tests, and into production safely and reliably. For serverless, where you manage functions instead of servers, automation isn't just a nice-to-have; it's essential. It's what enables you to deploy changes ten times a day with confidence, freeing you from manual, error-prone tasks and letting you focus on creating value.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A development team is building a new serverless application, but their deployment process is entirely manual. To deploy a change, a developer has to manually run tests, package the code, upload it to Lambda, and configure API Gateway. This process is slow, prone to human error, and creates a significant bottleneck for releasing new features. The goal is to create a fully automated CI/CD pipeline to deploy changes to production upon a merge to the main branch.

context:: The primary objective is to establish a zero-touch continuous delivery pipeline for a serverless application. The priorities are safety, speed, and repeatability. A key roadblock is figuring out how to run automated tests for serverless components and how to manage deployments across different environments (e.g., staging, production). The solution will use AWS CodePipeline, AWS CodeBuild, and the AWS SAM CLI to create a robust pipeline.

Workflow Steps:

  - step-description:: The pipeline starts when a developer merges a pull request into the `main` branch in the Git repository. AWS CodePipeline is configured to automatically detect this change and fetch the latest source code.
  - step-traceability:: The strategic decision is to use a trunk-based development model, where `main` represents the source of truth. This simplifies the pipeline logic, as every merge is a potential release candidate.
  - step-result:: The CI/CD pipeline is automatically triggered, ensuring that every change begins the journey to production without manual intervention.

  - step-description:: The source code is passed to a "Build" stage using AWS CodeBuild. This stage runs a series of commands defined in a `buildspec.yml` file. First, it installs dependencies (`npm install`). Then, it runs unit tests (`npm test`).
  - step-traceability:: The challenge is testing Lambda functions locally. The `sam build` command is used within a container to create a clean, isolated build environment that mimics the real Lambda execution environment, ensuring consistency.
  - step-result:: The code is compiled, and unit tests are passed, giving the first layer of confidence that the change is not broken.

  - step-description:: The build stage then uses the SAM CLI to package the application. The `sam package` command bundles the Lambda function code, uploads it to an S3 bucket, and produces a new, packaged CloudFormation template that references the specific code artifact version.
  - step-traceability:: The system must ensure that every deployment is tied to a specific, immutable build artifact. By versioning artifacts in S3, the pipeline guarantees that the code that was tested is the exact same code that will be deployed.
  - step-result:: A versioned, deployable artifact is created and stored securely, ready for the next stage.

  - step-description:: The pipeline moves to a "Deploy to Staging" stage. It uses the packaged template to deploy the application to a staging environment using `sam deploy`. Automated integration tests are then run against the staging API endpoint.
  - step-traceability:: The dilemma is how to safely promote a build to production. By deploying to a persistent staging environment first and running tests, the team can catch integration issues or configuration errors before they impact users.
  - step-result:: The changes are validated in a production-like environment, increasing confidence in the release.

  - step-description:: After a manual approval step, the pipeline proceeds to the "Deploy to Production" stage. It uses the exact same artifact to deploy the application to the production environment, often using a safe deployment strategy like a canary release managed by SAM.
  - step-traceability:: The final challenge is to minimize the risk of a production deployment. `sam deploy` with canary deployments automatically shifts a small percentage of traffic to the new version, monitors for errors, and rolls back automatically if an alarm is triggered, providing a critical safety net.
  - step-result:: The new version of the application is released to production with zero downtime and automated rollback capabilities, completing the CI/CD workflow.

---
#### The Resolution (Strategic Retention)

insight:: A CI/CD pipeline is not just a tool; it's a codified representation of your team's best practices for software delivery.
lesson:: Treat your pipeline definition (`buildspec.yml`, `pipeline.json`) as code. Version it, review it, and improve it just like your application code.
results:: The team now deploys changes to production multiple times a day. Releases are fast, reliable, and boring (in a good way).
thought:: How can we improve our pipeline to provide even faster feedback to developers, for example, by running tests in parallel or optimizing the build process?

---
#### The Toolkit (Knowledge Application)

element:: [[AWS CodePipeline]] - A fully managed continuous delivery service that automates your release pipelines.
element:: [[AWS CodeBuild]] - A fully managed continuous integration service that compiles source code, runs tests, and produces software packages.
element:: [[buildspec.yml]] - A collection of build commands and related settings, in YAML format, that CodeBuild uses to run a build.
element:: [[SAM CLI]] - The command-line interface for AWS SAM, which provides commands like `sam build`, `sam package`, and `sam deploy` to streamline serverless development.
best_practice:: Use the `sam pipeline init` command to bootstrap a CI/CD pipeline for your serverless application with pre-configured best practices.
best_practice:: Implement a manual approval step in your pipeline before deploying to production to ensure a human is in the loop for critical releases.
pitfall:: Storing secrets (like API keys or database passwords) directly in your `buildspec.yml` or template files is a major security risk. Use a secrets manager like AWS Secrets Manager or Parameter Store.
pitfall:: Don't let your build and test stage become too slow. A slow pipeline discourages frequent commits and defeats the purpose of CI/CD. Continuously look for ways to optimize it.
