---
title: "[[Service composition]]"
category: "[[Cloud architecture]]"
moc: "[[Serverless patterns]]"
moc_stage: Build
moc_verb: scaffold
tags:
  - "#topic"
  - "#serverless"
  - "#composition"
  - "#managed-services"
audience:
  - architect
  - developer
  - solutions-architect
previous: "[[Serverless essentials]]"
next: "[[Event thinking]]"
importance: "4"
urgency: "4"
complexity: "3"
priority: 3.2
status: open
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - A user submits a loan application via an API Gateway endpoint, which triggers a Lambda function. The function validates the input and starts a new execution in AWS Step Functions.
  - The Step Functions workflow proceeds to the "Credit Check" state. It invokes a Lambda function that calls a third-party credit score API.
  - The workflow executes a parallel state to run a "Fraud Analysis" Lambda and a "Document Verification" Lambda simultaneously.
  - Based on the collected data, the workflow either automatically rejects the application or assigns it to a human reviewer by sending a message to an SQS queue.
t_step-traceability:
  - The critical decision is to use Step Functions to manage the workflow's state, rather than embedding that logic in code. This provides immediate visibility and resilience. The challenge is defining a clean state machine definition (JSON/YAML).
  - The workflow must handle API failures or timeouts from the credit bureau. Step Functions' built-in retry and error handling capabilities are used to manage this, preventing a single failure from stopping the entire process.
  - The challenge is running multiple tasks at once to speed up the process. The strategic decision to use a `Parallel` state in Step Functions simplifies this, as it handles the branching and merging of the execution paths automatically.
  - The dilemma is how to handle the handoff to a human. Using an SQS queue decouples the automated workflow from the human-in-the-loop process, allowing the review system to process tasks at its own pace.
t_step-result:
  - The loan application is successfully submitted, and a new, traceable workflow instance is created in Step Functions.
  - The applicant's credit score is retrieved and saved to the workflow's state. The workflow transitions to the next step based on the score.
  - Both fraud analysis and document verification are completed. The workflow consolidates the results and moves to the final review step.
  - The workflow execution completes for the automated part. A task is created in the review system, and the entire history of the application process is auditable in the Step Functions execution logs.
t_summary: Stop building what you can borrow. Service composition is the art of assembling powerful applications by connecting pre-built, managed services like Lego blocks. Instead of managing databases, message queues, and workflows, you "glue" them together with minimal code, letting you build faster and focus on what makes your application unique. It's about standing on the shoulders of giants to reach new heights.
t_case_of_use: A fintech startup needs to build a loan application workflow. The process involves a user submitting an application, running a credit check, performing fraud analysis, and sending the application to a human reviewer. The entire process must be reliable, auditable, and easy to modify as business rules change. The goal is to implement this workflow in six weeks without a dedicated operations team.
t_context: The main objective is to orchestrate a multi-step business process using managed services to minimize operational overhead and maximize agility. Priorities include reliability, clear state management, and the ability to visually track each application's progress. A key roadblock is coordinating multiple asynchronous services and handling failures at any step. The solution will use AWS Step Functions to define the workflow, Lambda functions for business logic, and Amazon SQS for decoupling and retries.
t_insight: Managed services are not just tools; they are architectural patterns you can compose.
t_lesson: Externalizing workflow logic into a state machine like Step Functions makes business processes transparent, resilient, and easier to evolve.
t_results: A robust, auditable loan application workflow was built in six weeks by a small team, with near-zero operational burden.
t_thought: What other complex, multi-step processes in our business could be modeled as a state machine?
t_element:
  - "[[AWS Step Functions]] - A serverless orchestrator that lets you define workflows as state machines."
  - '[[AWS Lambda]] - Provides the serverless compute (the "glue") to execute business logic within the workflow.'
  - "[[Hexagonal Architecture]] - An architectural pattern to keep business logic pure and isolated from infrastructure concerns, making functions portable."
  - "[[Twelve-Factor App]] - A set of principles for building robust and scalable applications, highly applicable to serverless composition."
t_best_practice:
  - Use Step Functions for orchestration (the "what") and Lambda for choreography (the "how").
  - Apply the "strangler fig" pattern to gradually migrate parts of a monolithic application to a service-composed, serverless architecture.
t_pitfall:
  - Avoid writing complex business logic inside your state machine definition; keep it in Lambda functions.
  - Don't build custom workflow logic with chains of Lambda functions and queues when a managed orchestrator like Step Functions can do it better and more safely.
---
#### The Hook (Self-awareness)

summary:: Stop building what you can borrow. Service composition is the art of assembling powerful applications by connecting pre-built, managed services like Lego blocks. Instead of managing databases, message queues, and workflows, you "glue" them together with minimal code, letting you build faster and focus on what makes your application unique. It's about standing on the shoulders of giants to reach new heights.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A fintech startup needs to build a loan application workflow. The process involves a user submitting an application, running a credit check, performing fraud analysis, and sending the application to a human reviewer. The entire process must be reliable, auditable, and easy to modify as business rules change. The goal is to implement this workflow in six weeks without a dedicated operations team.

context:: The main objective is to orchestrate a multi-step business process using managed services to minimize operational overhead and maximize agility. Priorities include reliability, clear state management, and the ability to visually track each application's progress. A key roadblock is coordinating multiple asynchronous services and handling failures at any step. The solution will use AWS Step Functions to define the workflow, Lambda functions for business logic, and Amazon SQS for decoupling and retries.

Workflow Steps:

  - step-description:: A user submits a loan application via an API Gateway endpoint, which triggers a Lambda function. The function validates the input and starts a new execution in AWS Step Functions.
  - step-traceability:: The critical decision is to use Step Functions to manage the workflow's state, rather than embedding that logic in code. This provides immediate visibility and resilience. The challenge is defining a clean state machine definition (JSON/YAML).
  - step-result:: The loan application is successfully submitted, and a new, traceable workflow instance is created in Step Functions.

  - step-description:: The Step Functions workflow proceeds to the "Credit Check" state. It invokes a Lambda function that calls a third-party credit score API.
  - step-traceability:: The workflow must handle API failures or timeouts from the credit bureau. Step Functions' built-in retry and error handling capabilities are used to manage this, preventing a single failure from stopping the entire process.
  - step-result:: The applicant's credit score is retrieved and saved to the workflow's state. The workflow transitions to the next step based on the score.

  - step-description:: The workflow executes a parallel state to run a "Fraud Analysis" Lambda and a "Document Verification" Lambda simultaneously.
  - step-traceability:: The challenge is running multiple tasks at once to speed up the process. The strategic decision to use a `Parallel` state in Step Functions simplifies this, as it handles the branching and merging of the execution paths automatically.
  - step-result:: Both fraud analysis and document verification are completed. The workflow consolidates the results and moves to the final review step.

  - step-description:: Based on the collected data, the workflow either automatically rejects the application or assigns it to a human reviewer by sending a message to an SQS queue.
  - step-traceability:: The dilemma is how to handle the handoff to a human. Using an SQS queue decouples the automated workflow from the human-in-the-loop process, allowing the review system to process tasks at its own pace.
  - step-result:: The workflow execution completes for the automated part. A task is created in the review system, and the entire history of the application process is auditable in the Step Functions execution logs.

---
#### The Resolution (Strategic Retention)

insight:: Managed services are not just tools; they are architectural patterns you can compose.
lesson:: Externalizing workflow logic into a state machine like Step Functions makes business processes transparent, resilient, and easier to evolve.
results:: A robust, auditable loan application workflow was built in six weeks by a small team, with near-zero operational burden.
thought:: What other complex, multi-step processes in our business could be modeled as a state machine?

---
#### The Toolkit (Knowledge Application)

element:: [[AWS Step Functions]] - A serverless orchestrator that lets you define workflows as state machines.
element:: [[AWS Lambda]] - Provides the serverless compute (the "glue") to execute business logic within the workflow.
element:: [[Hexagonal Architecture]] - An architectural pattern to keep business logic pure and isolated from infrastructure concerns, making functions portable.
element:: [[Twelve-Factor App]] - A set of principles for building robust and scalable applications, highly applicable to serverless composition.
best_practice:: Use Step Functions for orchestration (the "what") and Lambda for choreography (the "how").
best_practice:: Apply the "strangler fig" pattern to gradually migrate parts of a monolithic application to a service-composed, serverless architecture.
pitfall:: Avoid writing complex business logic inside your state machine definition; keep it in Lambda functions.
pitfall:: Don't build custom workflow logic with chains of Lambda functions and queues when a managed orchestrator like Step Functions can do it better and more safely.
