---
title: Amazon EventBridge Pipes
type: "tool"
importance: "high"
complexity: "medium"
priority: NaN
urgency: "medium"
status: "open"
phase: "draft"
version: 0.1
last_review: 2025-09-08
tags: ["#aws","#eventbridge","#eventdriven","#integration","#pipes"]
audience: ["Cloud Architect","DevOps Engineer","Automation Engineer","Data Engineer"]
moc: EventBridge
moc_reason: "used_in"
moc_strength: "supporting"
previous: "[[Amazon EventBridge Archives and Replays]]"
next: "[[Amazon EventBridge API Destinations]]"
next_reason: "bridges_to"
created_date: 2025-09-05
created_time:  "16:49"
---

### Context
context:: Amazon EventBridge Pipes provide a point-to-point integration between event producers and consumers, allowing filtering, transformation, and enrichment of events in transit without the need for complex code or intermediate services.

### Summary
summary:: EventBridge Pipes connect a source (e.g., SQS, DynamoDB Streams, Kinesis, Kafka) to a target (e.g., Lambda, Step Functions, API destinations) with optional filtering, transformation, and enrichment steps, enabling streamlined, low-latency event processing.

### Takeaways
insight:: Simplifies event-driven integration without building custom pollers or processors.
insight:: Supports filtering at the source to reduce downstream load.
insight:: Allows transformation of event payloads before delivery.
insight:: Can enrich events with additional data from AWS services or APIs.

### Cases of Use
case_of_use:: Stream DynamoDB change events to a Lambda function with only relevant attributes.
case_of_use:: Enrich SQS messages with data from an API before sending to Step Functions.
example:: A Pipe reads from a Kinesis stream, filters for specific event types, enriches with data from DynamoDB, and sends to an API destination.

### Elements
element:: Source – Event origin (SQS, DynamoDB Streams, Kinesis, Kafka, etc.).
element:: Filter – Pattern-based filtering to select relevant events.
element:: Enrichment – Optional step to add data from AWS services or APIs.
element:: Transformation – Modify event payload structure or content.
element:: Target – Destination for processed events (Lambda, Step Functions, API, etc.).
element:: IAM Role – Grants permissions for source, enrichment, and target access.

### Steps Workflow
- step-name:: Identify source and target
  - step-description:: Determine event origin and intended consumer.
  - step-importance:: Defines integration scope.
  - step-result:: Clear event flow path.
  - step-pitfalls:: Choosing incompatible source/target types.
  - step-traceability:: Architecture design documentation.
  - step-example:: SQS queue to Lambda function.

- step-name:: Configure source
  - step-description:: Select and authorize source service.
  - step-importance:: Establishes event ingestion point.
  - step-result:: Source connected to Pipe.
  - step-pitfalls:: Missing permissions to read from source.
  - step-traceability:: Source configuration logs.
  - step-example:: Granting read access to DynamoDB stream.

- step-name:: Apply filtering
  - step-description:: Define event pattern to select relevant events.
  - step-importance:: Reduces unnecessary processing.
  - step-result:: Only matching events flow through.
  - step-pitfalls:: Overly restrictive filters dropping needed events.
  - step-traceability:: Filter configuration logs.
  - step-example:: Filtering for `eventType = "OrderPlaced"`.

- step-name:: Add enrichment (optional)
  - step-description:: Retrieve additional data from AWS service or API.
  - step-importance:: Provides complete context for processing.
  - step-result:: Enriched event payload.
  - step-pitfalls:: Enrichment latency impacting performance.
  - step-traceability:: Enrichment execution logs.
  - step-example:: Calling DynamoDB `GetItem` to add customer details.

- step-name:: Apply transformation
  - step-description:: Modify event payload format or structure.
  - step-importance:: Aligns data with target requirements.
  - step-result:: Target-ready event payload.
  - step-pitfalls:: Incorrect transformation breaking target processing.
  - step-traceability:: Transformation logs.
  - step-example:: Mapping fields to match API schema.

- step-name:: Configure target
  - step-description:: Select and authorize target service.
  - step-importance:: Completes event delivery path.
  - step-result:: Events delivered to target.
  - step-pitfalls:: Missing permissions to invoke target.
  - step-traceability:: Target configuration logs.
  - step-example:: Sending to Step Functions state machine.

- step-name:: Test and monitor
  - step-description:: Validate end-to-end flow and monitor metrics.
  - step-importance:: Ensures reliability and performance.
  - step-result:: Verified, optimized event pipeline.
  - step-pitfalls:: Ignoring failed deliveries or latency issues.
  - step-traceability:: CloudWatch metrics and logs.
  - step-example:: Reviewing delivery success rate.

### Best Practices
best_practice:: Filter early to reduce downstream processing costs.
best_practice:: Use enrichment only when necessary to minimize latency.
best_practice:: Apply least privilege to IAM roles.
best_practice:: Monitor throughput and error metrics.

### Decision-Making
choice:: Use Pipes for direct, low-latency event routing with minimal infrastructure.
judgment:: Human review of transformation and enrichment logic before deployment.
alternative:: Use EventBridge Rules for fan-out or multi-target routing.

### Pitfalls
pitfall:: Overcomplicating Pipes with unnecessary enrichment steps.
pitfall:: Misconfigured filters dropping critical events.
pitfall:: Not monitoring for failed deliveries.

### Reference
[[AWS]] - [[EventBridge Pipes Documentation]]

### Glossary
[[Pipe]]: Point-to-point event connection with optional filtering, transformation, and enrichment.
[[Enrichment]]: Adding additional data to an event before delivery.
[[Transformation]]: Modifying event payload to match target requirements.

### Sparks
[[Point-to-Point Event Routing]]
[[Event Filtering]]
[[Payload Transformation]]
[[Event Enrichment]]
title:: Amazon EventBridge Pipes
moc:: EventBridge
title:: Amazon EventBridge Pipes
moc:: EventBridge
title:: Amazon EventBridge Pipes
moc:: EventBridge
title:: Amazon EventBridge Pipes
moc:: EventBridge
title:: Amazon EventBridge Pipes
moc:: EventBridge
moc:: EventBridge
title:: Amazon EventBridge Pipes
moc:: EventBridge
title:: Amazon EventBridge Pipes
moc:: EventBridge
title:: Amazon EventBridge Pipes
moc:: EventBridge
title:: Amazon EventBridge Pipes
