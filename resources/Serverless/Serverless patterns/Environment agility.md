---
title: "[[Environment agility]]"
category: "[[DevOps practices]]"
moc: "[[Serverless patterns]]"
moc_stage: Build
moc_verb: scaffold
tags:
  - "#topic"
  - "#devops"
  - "#ephemeral-environments"
  - "#iac"
audience:
  - developer
  - devops-engineer
  - qa-engineer
previous: "[[Parallelization]]"
next: "[[Automation essentials]]"
importance: "4"
urgency: "4"
complexity: "2"
priority: 3
status:
  - open
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - The team defines the entire application stack—Lambda functions, API Gateway, DynamoDB tables—in a single `template.yaml` file using AWS SAM. The template is parameterized to allow for unique resource names based on the environment (e.g., `my-app-feature-branch-123-users-table`).
  - A CI/CD pipeline (e.g., AWS CodePipeline, GitHub Actions) is configured to trigger when a developer pushes a new feature branch to the Git repository.
  - The pipeline executes a script that runs `sam deploy`. The script generates a unique stack name based on the branch name (e.g., `feature-branch-123`) and passes it as a parameter to the SAM template. SAM then provisions a completely new, isolated set of resources for that branch.
  - When the feature branch is merged into the main branch and deleted, a cleanup job in the CI/CD pipeline is triggered. This job runs `sam delete --stack-name feature-branch-123`, which automatically tears down all the resources associated with that environment.
t_step-traceability:
  - The strategic decision is to codify the entire environment as a single, version-controlled template. This ensures that every environment is created with the exact same configuration, guaranteeing consistency with production.
  - The challenge is to securely manage AWS credentials within the CI/CD system. Using a mechanism like IAM Roles for Service Accounts or OpenID Connect (OIDC) allows the pipeline to assume a role with just-in-time, least-privilege permissions without storing long-lived secrets.
  - The dilemma is how to provide the unique endpoint URL of the newly created environment back to the developer. The pipeline script can be configured to query the deployed CloudFormation stack's outputs and post the URL as a comment on the pull request.
  - The system must avoid orphaned resources and unnecessary costs. By linking the lifecycle of the environment to the lifecycle of the Git branch, the process is fully automated, ensuring that resources are only active when they are needed.
t_step-result:
  - The application's infrastructure is now fully described as code, making it repeatable and auditable.
  - The CI/CD pipeline is ready to automate the deployment process for any new branch.
  - Within minutes of pushing a new branch, a fully functional, isolated environment is created in the cloud, and the developer has the endpoint to test it.
  - The ephemeral environment is destroyed, costing nothing when not in use and keeping the AWS account clean.
t_summary: 'What if every developer on your team could have their own production-like environment, for every feature they build? Serverless makes this a reality. Because you only pay for what you use, you can spin up and tear down entire application environments on-demand, cheaply and quickly. This is "environment agility": the power to create disposable, high-fidelity environments that accelerate development, eliminate "it works on my machine" issues, and enable true continuous integration.'
t_case_of_use: A software development team is struggling with a shared, monolithic "dev" environment. Developers constantly overwrite each other's changes, tests are flaky, and the environment is rarely in a state that mirrors production. This leads to long integration cycles and bugs that are only discovered late in the process. The goal is to enable each developer to work in an isolated, production-like environment for every new feature branch.
t_context: The primary objective is to accelerate the development lifecycle by providing developers with cheap, disposable, and isolated environments. The main priority is to automate the creation and destruction of these environments based on Git branches. A key roadblock is managing the configuration and cost of potentially dozens of concurrent environments. The solution will use Infrastructure as Code (IaC) with the AWS Serverless Application Model (SAM) and a CI/CD pipeline to automate the process.
t_insight: Serverless pricing models make ephemeral, on-demand environments economically feasible for the first time.
t_lesson: Tying the lifecycle of your infrastructure to the lifecycle of your code (e.g., a Git branch) is a powerful DevOps practice that unlocks incredible agility.
t_results: The development team eliminated their bottlenecked "dev" environment. Developers now merge features faster, with higher confidence, and fewer integration bugs.
t_thought: How can we extend this pattern to create on-demand environments for other purposes, such as QA testing, sales demos, or performance testing?
t_element:
  - "[[Infrastructure as Code (IaC)]] - The practice of managing and provisioning infrastructure through machine-readable definition files, rather than physical hardware configuration or interactive configuration tools."
  - "[[AWS SAM (Serverless Application Model)]] - An open-source framework for building serverless applications that provides a simplified syntax for defining resources."
  - "[[Ephemeral Environments]] - Temporary, on-demand environments that are created for a specific purpose (like testing a feature branch) and destroyed afterward."
  - "[[Least-Privilege IAM]] - The security best practice of granting only the minimum permissions necessary for a user or service to perform its function."
t_best_practice:
  - Parameterize your IaC templates heavily to allow for easy configuration of unique environment names, resource sizes, and feature flags.
  - Use resource tagging to track the cost and ownership of each ephemeral environment, attributing costs back to the feature or developer.
t_pitfall:
  - Forgetting to automate the teardown process can lead to hundreds of orphaned stacks and a massive, unexpected bill.
  - Be mindful of service quotas in your AWS account. If you plan to create hundreds of environments, you may need to request limit increases for services like API Gateway or Lambda.
---
#### The Hook (Self-awareness)

summary:: What if every developer on your team could have their own production-like environment, for every feature they build? Serverless makes this a reality. Because you only pay for what you use, you can spin up and tear down entire application environments on-demand, cheaply and quickly. This is "environment agility": the power to create disposable, high-fidelity environments that accelerate development, eliminate "it works on my machine" issues, and enable true continuous integration.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A software development team is struggling with a shared, monolithic "dev" environment. Developers constantly overwrite each other's changes, tests are flaky, and the environment is rarely in a state that mirrors production. This leads to long integration cycles and bugs that are only discovered late in the process. The goal is to enable each developer to work in an isolated, production-like environment for every new feature branch.

context:: The primary objective is to accelerate the development lifecycle by providing developers with cheap, disposable, and isolated environments. The main priority is to automate the creation and destruction of these environments based on Git branches. A key roadblock is managing the configuration and cost of potentially dozens of concurrent environments. The solution will use Infrastructure as Code (IaC) with the AWS Serverless Application Model (SAM) and a CI/CD pipeline to automate the process.

Workflow Steps:

  - step-description:: The team defines the entire application stack—Lambda functions, API Gateway, DynamoDB tables—in a single `template.yaml` file using AWS SAM. The template is parameterized to allow for unique resource names based on the environment (e.g., `my-app-feature-branch-123-users-table`).
  - step-traceability:: The strategic decision is to codify the entire environment as a single, version-controlled template. This ensures that every environment is created with the exact same configuration, guaranteeing consistency with production.
  - step-result:: The application's infrastructure is now fully described as code, making it repeatable and auditable.

  - step-description:: A CI/CD pipeline (e.g., AWS CodePipeline, GitHub Actions) is configured to trigger when a developer pushes a new feature branch to the Git repository.
  - step-traceability:: The challenge is to securely manage AWS credentials within the CI/CD system. Using a mechanism like IAM Roles for Service Accounts or OpenID Connect (OIDC) allows the pipeline to assume a role with just-in-time, least-privilege permissions without storing long-lived secrets.
  - step-result:: The CI/CD pipeline is ready to automate the deployment process for any new branch.

  - step-description:: The pipeline executes a script that runs `sam deploy`. The script generates a unique stack name based on the branch name (e.g., `feature-branch-123`) and passes it as a parameter to the SAM template. SAM then provisions a completely new, isolated set of resources for that branch.
  - step-traceability:: The dilemma is how to provide the unique endpoint URL of the newly created environment back to the developer. The pipeline script can be configured to query the deployed CloudFormation stack's outputs and post the URL as a comment on the pull request.
  - step-result:: Within minutes of pushing a new branch, a fully functional, isolated environment is created in the cloud, and the developer has the endpoint to test it.

  - step-description:: When the feature branch is merged into the main branch and deleted, a cleanup job in the CI/CD pipeline is triggered. This job runs `sam delete --stack-name feature-branch-123`, which automatically tears down all the resources associated with that environment.
  - step-traceability:: The system must avoid orphaned resources and unnecessary costs. By linking the lifecycle of the environment to the lifecycle of the Git branch, the process is fully automated, ensuring that resources are only active when they are needed.
  - step-result:: The ephemeral environment is destroyed, costing nothing when not in use and keeping the AWS account clean.

---
#### The Resolution (Strategic Retention)

insight:: Serverless pricing models make ephemeral, on-demand environments economically feasible for the first time.
lesson:: Tying the lifecycle of your infrastructure to the lifecycle of your code (e.g., a Git branch) is a powerful DevOps practice that unlocks incredible agility.
results:: The development team eliminated their bottlenecked "dev" environment. Developers now merge features faster, with higher confidence, and fewer integration bugs.
thought:: How can we extend this pattern to create on-demand environments for other purposes, such as QA testing, sales demos, or performance testing?

---
#### The Toolkit (Knowledge Application)

element:: [[Infrastructure as Code (IaC)]] - The practice of managing and provisioning infrastructure through machine-readable definition files, rather than physical hardware configuration or interactive configuration tools.
element:: [[AWS SAM (Serverless Application Model)]] - An open-source framework for building serverless applications that provides a simplified syntax for defining resources.
element:: [[Ephemeral Environments]] - Temporary, on-demand environments that are created for a specific purpose (like testing a feature branch) and destroyed afterward.
element:: [[Least-Privilege IAM]] - The security best practice of granting only the minimum permissions necessary for a user or service to perform its function.
best_practice:: Parameterize your IaC templates heavily to allow for easy configuration of unique environment names, resource sizes, and feature flags.
best_practice:: Use resource tagging to track the cost and ownership of each ephemeral environment, attributing costs back to the feature or developer.
pitfall:: Forgetting to automate the teardown process can lead to hundreds of orphaned stacks and a massive, unexpected bill.
pitfall:: Be mindful of service quotas in your AWS account. If you plan to create hundreds of environments, you may need to request limit increases for services like API Gateway or Lambda.
