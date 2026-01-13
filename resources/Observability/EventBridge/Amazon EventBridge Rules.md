---
title: Amazon EventBridge Rules
type: "tool"
importance: "high"
complexity: "medium"
priority: NaN
urgency: "medium"
status: "open"
phase: "draft"
version: 0.1
last_review: 2025-09-08
tags: ["#aws","#eventbridge","#automation","#eventdriven","#rules"]
audience: ["Cloud Architect","DevOps Engineer","Automation Engineer"]
moc: EventBridge
moc_reason: "part_of"
moc_strength: "core"
previous: "[[Amazon EventBridge Scheduling]]"
next: "[[Amazon EventBridge Event Buses]]"
next_reason: "bridges_to"
created_date: 2025-09-05
created_time:  "16:46"
---

### Context
context:: Amazon EventBridge Rules define the conditions under which events are matched and routed to specific targets, enabling event-driven automation, orchestration, and integration across AWS services, SaaS applications, and custom event sources.

### Summary
summary:: EventBridge Rules evaluate incoming events against patterns or schedules, and when matched, forward them to one or more targets such as Lambda functions, Step Functions, SQS queues, or API destinations, supporting both real-time and scheduled workflows.

### Takeaways
insight:: Rules can be event pattern-based or schedule-based.
insight:: Support multiple targets per rule with configurable input transformations.
insight:: Enable decoupled, event-driven architectures.
insight:: Integrate with AWS services, SaaS apps, and custom APIs.

### Cases of Use
case_of_use:: Trigger a Lambda function when an EC2 instance changes state.
case_of_use:: Send security alerts to an SNS topic when GuardDuty detects a high-severity finding.
example:: A rule matches S3 `ObjectCreated` events and invokes a Step Functions workflow for processing.

### Elements
element:: Event Pattern – JSON structure defining matching criteria.
element:: Schedule Expression – Cron or rate syntax for time-based triggers.
element:: Targets – AWS services, SaaS apps, or API destinations.
element:: Input Transformer – Modifies event data before sending to target.
element:: Dead Letter Queue (DLQ) – Captures failed event deliveries.
element:: Retry Policy – Configures retries for target invocation.

### Steps Workflow
- step-name:: Identify event source and target
  - step-description:: Determine which events to capture and where to send them.
  - step-importance:: Aligns rule with business logic.
  - step-result:: Clear event-to-action mapping.
  - step-pitfalls:: Capturing overly broad events causing noise.
  - step-traceability:: Event source documentation.
  - step-example:: Capturing `EC2 Instance State-change Notification` events.

- step-name:: Define event pattern or schedule
  - step-description:: Create JSON pattern or cron/rate expression.
  - step-importance:: Filters events or sets timing.
  - step-result:: Rule triggers only when conditions are met.
  - step-pitfalls:: Incorrect pattern syntax.
  - step-traceability:: Rule definition logs.
  - step-example:: Pattern matching `detail.state = stopped`.

- step-name:: Configure targets
  - step-description:: Select one or more targets and define input.
  - step-importance:: Determines action taken when rule matches.
  - step-result:: Target receives event or transformed data.
  - step-pitfalls:: Missing permissions for target invocation.
  - step-traceability:: Target configuration logs.
  - step-example:: Lambda function processing S3 object metadata.

- step-name:: Set permissions
  - step-description:: Assign IAM role allowing EventBridge to invoke targets.
  - step-importance:: Secures event routing.
  - step-result:: Authorized target invocation.
  - step-pitfalls:: Overly broad permissions.
  - step-traceability:: IAM role change logs.
  - step-example:: Role allowing only `lambda:InvokeFunction` for a specific Lambda.

- step-name:: Configure DLQ and retry policy
  - step-description:: Define error handling for failed deliveries.
  - step-importance:: Improves reliability and troubleshooting.
  - step-result:: Failed events captured for analysis.
  - step-pitfalls:: Not monitoring DLQ.
  - step-traceability:: DLQ message logs.
  - step-example:: SQS queue for failed Lambda invocations.

- step-name:: Test and enable rule
  - step-description:: Validate rule behavior before production deployment.
  - step-importance:: Prevents misfires or missed events.
  - step-result:: Verified, active rule.
  - step-pitfalls:: Skipping testing phase.
  - step-traceability:: Test execution logs.
  - step-example:: Simulating an EC2 stop event to trigger Lambda.

### Best Practices
best_practice:: Use specific event patterns to reduce noise.
best_practice:: Apply least privilege to IAM roles.
best_practice:: Monitor DLQ and CloudWatch metrics for failures.
best_practice:: Use input transformers to simplify target processing.

### Decision-Making
choice:: Use event pattern rules for real-time event-driven workflows.
judgment:: Human review of high-impact rules before enabling.
alternative:: Use schedule-based rules for periodic tasks.

### Pitfalls
pitfall:: Overly broad patterns causing unnecessary target invocations.
pitfall:: Misconfigured IAM roles blocking event delivery.
pitfall:: Ignoring DLQ messages leading to unnoticed failures.

### Reference
[[AWS]] - [[EventBridge Rules Documentation]]

### Glossary
[[Event Pattern]]: JSON structure defining criteria for matching events.
[[Input Transformer]]: Feature to modify event data before sending to target.
[[DLQ]]: Dead Letter Queue for capturing failed event deliveries.

### Sparks
[[Event-Driven Automation]]
[[Cross-Service Integration]]
[[Input Transformation]]
[[Error Handling in EventBridge]]
title:: Amazon EventBridge Rules
moc:: EventBridge
title:: Amazon EventBridge Rules
moc:: EventBridge
title:: Amazon EventBridge Rules
moc:: EventBridge
title:: Amazon EventBridge Rules
moc:: EventBridge
title:: Amazon EventBridge Rules
moc:: EventBridge
moc:: EventBridge
title:: Amazon EventBridge Rules
moc:: EventBridge
title:: Amazon EventBridge Rules
moc:: EventBridge
title:: Amazon EventBridge Rules
moc:: EventBridge
title:: Amazon EventBridge Rules
