---
title: "[[SAM framework]]"
category: "[[Infrastructure as code]]"
moc: "[[IaC tooling]]"
moc_stage: Build
moc_verb: scaffold
tags:
  - "#topic"
  - "#sam"
  - "#iac"
  - "#serverless"
audience:
  - developer
  - devops-engineer
  - cloud-engineer
previous: "[[SNS pub/sub]]"
next: "[[API Gateway types]]"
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
  - The developer starts by running `sam init` in their terminal. This command presents a list of starter templates. They choose the "Hello World" template for Python.
  - "The developer inspects the `template.yaml` file. They see a simple, high-level resource definition: `AWS::Serverless::Function`. This single resource automatically creates the Lambda function, an API Gateway endpoint, and the necessary IAM role and permissions."
  - Before deploying to the cloud, the developer wants to test the function locally. They run `sam build` to compile the application, and then `sam local invoke` to execute the function on their machine, simulating a Lambda execution.
  - Finally, the developer runs `sam deploy --guided`. This command walks them through a series of prompts, asking for a stack name, AWS region, and confirmation before deploying. It then packages the code, uploads it to S3, and deploys the CloudFormation stack.
t_step-traceability:
  - The strategic decision is to start from a working, best-practice template rather than a blank file. This immediately provides a complete, deployable project structure, including the SAM template, the Lambda function code, and unit tests.
  - The challenge is understanding how so much is created from so little code. SAM is a transform that expands this simplified syntax into a more verbose, compliant CloudFormation template behind the scenes. This abstraction is the key to SAM's simplicity.
  - The dilemma is how to test cloud-native applications without a constant internet connection. The `sam local` commands use Docker containers to create a high-fidelity local simulation of the Lambda and API Gateway environments, enabling rapid, offline development and testing.
  - The system must prevent accidental deployments to the wrong account or region. The `--guided` flag is a safe, interactive way to deploy for the first time, as it helps create a configuration file (`samconfig.toml`) that saves these settings for future, non-interactive deployments in a CI/CD pipeline.
t_step-result:
  - A new project directory is created with a `template.yaml` file, a `hello_world` code directory, and everything needed to get started.
  - The developer can define all their application resources in a single, easy-to-read file.
  - The developer confirms the function works as expected locally, giving them confidence before deploying.
  - The API is deployed to AWS. The command outputs the public API endpoint URL, which the developer can click to see their "Hello, world" message live on the internet.
t_summary: Infrastructure as Code can feel complex, but it doesn't have to be. The AWS Serverless Application Model (SAM) is your friendly guide to the world of serverless IaC. It's a simple, open-source framework that transforms a few lines of YAML into a complete, production-ready serverless application. SAM handles the heavy lifting of defining resources and wiring up permissions, so you can focus on writing code and delivering features faster.
t_case_of_use: A developer wants to build a simple serverless API that takes a name in a GET request and returns "Hello, {name}". They want to define the required resources (API Gateway, Lambda function) as code, test it locally, and deploy it to AWS. The goal is to go from an empty directory to a deployed API in under an hour, using best practices for IaC.
t_context: The primary objective is to quickly and easily define, test, and deploy a serverless application using Infrastructure as Code. The priority is to have a tight feedback loop between writing code and seeing it run in the cloud. A key roadblock for newcomers is the complexity of writing raw CloudFormation and configuring IAM permissions. The solution will use the AWS SAM CLI to simplify every step of the process.
t_insight: Abstractions like SAM are powerful because they reduce cognitive load, allowing developers to work at a higher level of intent.
t_lesson: A tight local feedback loop (code -> build -> test) is critical for developer productivity, and the SAM CLI is designed to provide it for serverless applications.
t_results: The developer successfully built, tested, and deployed a serverless API from scratch in minutes, all while following Infrastructure as Code best practices.
t_thought: Now that the basic structure is in place, how can we use other `AWS::Serverless` resource types (like `Api`, `SimpleTable`, `HttpApi`) to extend the application with more features?
t_element:
  - "[[template.yaml]] - The core file of a SAM application, where you define your serverless resources using CloudFormation and SAM syntax."
  - "[[sam init]] - A SAM CLI command to initialize a new, production-ready serverless application from a template."
  - "[[sam deploy]] - A SAM CLI command that packages and deploys your serverless application to the AWS cloud."
  - "[[SAM Connectors]] - A feature that lets you define connections between serverless resources in your template, and SAM will automatically author the required IAM permissions."
t_AWS: Serverless::Function
t_best_practice:
  - Use `sam build --use-container` to ensure your build environment is as close as possible to the actual Lambda execution environment.
  - Leverage SAM connectors to manage permissions between resources. For example, to grant a Lambda function read access to a DynamoDB table, you can define a simple connector in your template, and SAM will write the correct IAM policy for you.
t_pitfall:
  - Avoid mixing too many raw CloudFormation resources with SAM resources in the same template if possible. It can make the template harder to read and defeat the purpose of SAM's simplified syntax.
  - Don't commit the `.aws-sam` build directory to your Git repository. It contains build artifacts and should be added to your `.gitignore` file.
---
#### The Hook (Self-awareness)

summary:: Infrastructure as Code can feel complex, but it doesn't have to be. The AWS Serverless Application Model (SAM) is your friendly guide to the world of serverless IaC. It's a simple, open-source framework that transforms a few lines of YAML into a complete, production-ready serverless application. SAM handles the heavy lifting of defining resources and wiring up permissions, so you can focus on writing code and delivering features faster.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A developer wants to build a simple serverless API that takes a name in a GET request and returns "Hello, {name}". They want to define the required resources (API Gateway, Lambda function) as code, test it locally, and deploy it to AWS. The goal is to go from an empty directory to a deployed API in under an hour, using best practices for IaC.

context:: The primary objective is to quickly and easily define, test, and deploy a serverless application using Infrastructure as Code. The priority is to have a tight feedback loop between writing code and seeing it run in the cloud. A key roadblock for newcomers is the complexity of writing raw CloudFormation and configuring IAM permissions. The solution will use the AWS SAM CLI to simplify every step of the process.

Workflow Steps:

  - step-description:: The developer starts by running `sam init` in their terminal. This command presents a list of starter templates. They choose the "Hello World" template for Python.
  - step-traceability:: The strategic decision is to start from a working, best-practice template rather than a blank file. This immediately provides a complete, deployable project structure, including the SAM template, the Lambda function code, and unit tests.
  - step-result:: A new project directory is created with a `template.yaml` file, a `hello_world` code directory, and everything needed to get started.

  - step-description:: The developer inspects the `template.yaml` file. They see a simple, high-level resource definition: `AWS::Serverless::Function`. This single resource automatically creates the Lambda function, an API Gateway endpoint, and the necessary IAM role and permissions.
  - step-traceability:: The challenge is understanding how so much is created from so little code. SAM is a transform that expands this simplified syntax into a more verbose, compliant CloudFormation template behind the scenes. This abstraction is the key to SAM's simplicity.
  - step-result:: The developer can define all their application resources in a single, easy-to-read file.

  - step-description:: Before deploying to the cloud, the developer wants to test the function locally. They run `sam build` to compile the application, and then `sam local invoke` to execute the function on their machine, simulating a Lambda execution.
  - step-traceability:: The dilemma is how to test cloud-native applications without a constant internet connection. The `sam local` commands use Docker containers to create a high-fidelity local simulation of the Lambda and API Gateway environments, enabling rapid, offline development and testing.
  - step-result:: The developer confirms the function works as expected locally, giving them confidence before deploying.

  - step-description:: Finally, the developer runs `sam deploy --guided`. This command walks them through a series of prompts, asking for a stack name, AWS region, and confirmation before deploying. It then packages the code, uploads it to S3, and deploys the CloudFormation stack.
  - step-traceability:: The system must prevent accidental deployments to the wrong account or region. The `--guided` flag is a safe, interactive way to deploy for the first time, as it helps create a configuration file (`samconfig.toml`) that saves these settings for future, non-interactive deployments in a CI/CD pipeline.
  - step-result:: The API is deployed to AWS. The command outputs the public API endpoint URL, which the developer can click to see their "Hello, world" message live on the internet.

---
#### The Resolution (Strategic Retention)

insight:: Abstractions like SAM are powerful because they reduce cognitive load, allowing developers to work at a higher level of intent.
lesson:: A tight local feedback loop (code -> build -> test) is critical for developer productivity, and the SAM CLI is designed to provide it for serverless applications.
results:: The developer successfully built, tested, and deployed a serverless API from scratch in minutes, all while following Infrastructure as Code best practices.
thought:: Now that the basic structure is in place, how can we use other `AWS::Serverless` resource types (like `Api`, `SimpleTable`, `HttpApi`) to extend the application with more features?

---
#### The Toolkit (Knowledge Application)

element:: [[template.yaml]] - The core file of a SAM application, where you define your serverless resources using CloudFormation and SAM syntax.
element:: [[AWS::Serverless::Function]] - The most common SAM resource type. It creates a Lambda function, an IAM execution role, and can automatically create an API Gateway or other event source.
element:: [[sam init]] - A SAM CLI command to initialize a new, production-ready serverless application from a template.
element:: [[sam deploy]] - A SAM CLI command that packages and deploys your serverless application to the AWS cloud.
element:: [[SAM Connectors]] - A feature that lets you define connections between serverless resources in your template, and SAM will automatically author the required IAM permissions.
best_practice:: Use `sam build --use-container` to ensure your build environment is as close as possible to the actual Lambda execution environment.
best_practice:: Leverage SAM connectors to manage permissions between resources. For example, to grant a Lambda function read access to a DynamoDB table, you can define a simple connector in your template, and SAM will write the correct IAM policy for you.
pitfall:: Avoid mixing too many raw CloudFormation resources with SAM resources in the same template if possible. It can make the template harder to read and defeat the purpose of SAM's simplified syntax.
pitfall:: Don't commit the `.aws-sam` build directory to your Git repository. It contains build artifacts and should be added to your `.gitignore` file.
