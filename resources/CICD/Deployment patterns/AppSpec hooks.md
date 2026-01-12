---
title: "[[AppSpec hooks]]"
category: "[[Release engineering]]"
moc: "[[Deployment patterns]]"
moc_stage: "Build"
moc_verb: "validate"
tags: ["#topic", "#codedeploy", "#appspec", "#deployment"]
audience: ["devops-engineer", "release-manager", "developer"]
previous: "[[CodeDeploy types]]"
next: "[[Synthetic canaries]]"
importance: "3"
urgency: "2"
complexity: "3"
priority: 2.2
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-10-01"
created_date: "2025-10-01"
created_time: "17:46"
---
#### The Hook (Self-awareness)

summary:: A deployment is not a single event; it's a carefully choreographed dance with many steps. The AppSpec file is your choreography sheet, and its lifecycle hooks are the specific dance moves. These hooks give you precise control over the deployment process, allowing you to run custom scripts at critical moments—to stop your service, run integration tests, warm up your application, or perform a final health check—transforming your deployment from a blunt instrument into a precision tool.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A team is using AWS CodeDeploy to perform a blue/green deployment for their Lambda function. The deployment shifts 10% of traffic to the new version, waits for a period, and then shifts the rest. The team wants to run a suite of automated integration tests against the new version *during* the canary period, before it takes 100% of the traffic. If the tests fail, the deployment should be rolled back automatically.

context:: The primary objective is to inject a custom validation step into the middle of a CodeDeploy Lambda deployment. The priority is to ensure that the new version is not just running, but is functionally correct before it receives the full traffic load. A key roadblock is understanding how to pause the deployment and run external tests. The solution is to use the `AfterAllowTraffic` lifecycle hook to trigger a validation Lambda function.

Workflow Steps:

  - step-description:: The team starts by defining their deployment strategy in the CodeDeploy console. They choose a `Canary` strategy that shifts 10% of traffic, waits 15 minutes, and then shifts the remaining 90%.
  - step-traceability:: The strategic decision is to use a time-based canary. This provides a window of opportunity during which the new version is receiving a small amount of live traffic, but is not yet fully promoted. This window is where the validation will occur.
  - step-result:: A two-step deployment process is defined, with a built-in waiting period.

  - step-description:: The team creates a new Lambda function called `integration-tester`. This function is responsible for running a suite of end-to-end tests against the application's API endpoint. It knows how to test the functionality of the new version.
  - step-traceability:: The challenge is for the test function to know whether it passed or failed. The function is written to exit with a success or failure status. Crucially, it must also call the `PutLifecycleEventHookExecutionStatus` API at the end of its execution to signal back to CodeDeploy whether the hook was `Succeeded` or `Failed`.
  - step-result:: A self-contained, automated test suite is created that can be invoked by CodeDeploy.

  - step-description:: The team modifies their `appspec.yml` file. In the `hooks` section, they specify the ARN of their `integration-tester` Lambda function for the `AfterAllowTraffic` event.
  ```yaml
  Resources:
    - MyLambdaFunction:
        Type: AWS::Lambda::Function
        Properties:
          Name: "my-app-lambda"
          Alias: "live"
          CurrentVersion: "1"
          TargetVersion: "2"
  Hooks:
    - AfterAllowTraffic: "arn:aws:lambda:us-east-1:12345:function:integration-tester"
  ```
  - step-traceability:: The system must know when to run the tests. The `AfterAllowTraffic` hook is the perfect moment. It executes *after* the initial 10% of traffic has been shifted to the new Lambda version, but *before* the deployment is considered complete. This gives the tests a live, traffic-receiving target to validate.
  - step-result:: The AppSpec file now instructs CodeDeploy to pause the deployment after the canary traffic shift and invoke the testing function.

  - step-description:: A new deployment is initiated. CodeDeploy deploys the new Lambda version and shifts 10% of the traffic to it. It then invokes the `integration-tester` Lambda. The tests run, and one of them fails. The `integration-tester` function reports a `Failed` status back to CodeDeploy.
  - step-traceability:: The system must react to the test failure. Because CodeDeploy received a `Failed` signal from the lifecycle hook, it immediately stops the deployment and automatically rolls back, shifting 100% of the traffic back to the original, stable Lambda version.
  - step-result:: A potentially critical bug was caught by the automated integration tests, and the deployment was automatically rolled back before it could impact a larger audience, preventing an incident.

---
#### The Resolution (Strategic Retention)

insight:: AppSpec hooks are the extension points that allow you to inject your own custom logic and validation into the standardized CodeDeploy workflow.
lesson:: For Lambda and ECS deployments, your hook function *must* call the `PutLifecycleEventHookExecutionStatus` API. If it doesn't, CodeDeploy will eventually time out and fail the deployment. This is a critical and often-missed step.
results:: The team created a highly reliable, automated deployment process that validates the functional correctness of their application mid-deployment, giving them extreme confidence in their releases.
thought:: We've used a hook to run tests. What other actions could we perform with lifecycle hooks? We could use a `BeforeInstall` hook to back up a database, an `AfterInstall` hook to run database migrations, or a `BeforeAllowTraffic` hook to pre-warm the cache of our application.

---
#### The Toolkit (Knowledge Application)

element:: [[AppSpec File]] - The core configuration file for CodeDeploy that defines the files to be deployed and the lifecycle hooks to be executed.
element:: [[Lifecycle Event Hooks]] - Specific points in the deployment process where you can run custom scripts or Lambda functions. The available hooks depend on the compute platform (EC2, Lambda, ECS).
element:: [[EC2/On-Premises Hooks]] - A rich set of hooks like `ApplicationStop`, `BeforeInstall`, `AfterInstall`, `ApplicationStart`, and `ValidateService` that give you fine-grained control over the update process on a server.
element:: [[Lambda/ECS Hooks]] - A simpler set of hooks, typically `BeforeAllowTraffic` and `AfterAllowTraffic`, designed to let you perform validation tasks before and during a traffic-shifting deployment.
best_practice:: Use lifecycle hooks to run integration tests, smoke tests, or any other form of automated validation against your application *after* it has been deployed but *before* it receives its full production traffic load.
best_practice:: Keep your hook scripts idempotent. This means they can be run multiple times without causing unintended side effects. This makes your deployments more resilient to retries and failures.
pitfall:: A common mistake is to put long-running tasks directly in a lifecycle hook script. This can cause the deployment to time out. For long tasks, have the hook script start an asynchronous process and then immediately report success back to CodeDeploy.
pitfall:: Forgetting that the `AfterAllowTraffic` hook for a Lambda canary deployment runs *in parallel* with the canary traffic is a key conceptual error. Your tests must be able to handle the fact that only a percentage of traffic is hitting the new version.
