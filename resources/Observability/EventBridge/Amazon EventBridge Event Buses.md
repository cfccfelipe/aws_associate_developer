---
title: Amazon EventBridge Event Buses
type: "tool"
importance: "high"
complexity: "medium"
priority: NaN
urgency: "medium"
status: "open"
phase: "draft"
version: 0.1
last_review: 2025-09-08
tags: ["#aws","#eventbridge","#eventdriven","#integration","#architecture"]
audience: ["Cloud Architect","DevOps Engineer","Automation Engineer"]
moc: EventBridge
moc_reason: "part_of"
moc_strength: "core"
previous: "[[Amazon EventBridge Rules]]"
next: "[[Amazon EventBridge Archives and Replays]]"
next_reason: "bridges_to"
created_date: 2025-09-05
created_time:  "16:47"
---

### Context
context:: Amazon EventBridge Event Buses are logical channels for receiving, storing, and routing events between AWS services, SaaS applications, and custom event sources, forming the backbone of event-driven architectures.

### Summary
summary:: Event Buses act as the entry point for events in EventBridge. They can be default, custom, or partner buses, each serving different integration needs. Rules attached to an event bus evaluate incoming events and route them to targets based on patterns or schedules.

### Takeaways
insight:: Default event bus automatically receives events from AWS services.
insight:: Custom event buses allow segregation of events by application or domain.
insight:: Partner event buses integrate directly with supported SaaS providers.
insight:: Event buses decouple event producers from consumers for scalability.

### Cases of Use
case_of_use:: Isolate events for different microservices in a multi-tenant application.
case_of_use:: Integrate third-party SaaS events into AWS workflows.
example:: A custom event bus receives application-specific events, which are processed by rules that trigger Lambda functions for downstream processing.

### Elements
element:: Default Event Bus – Receives AWS service events by default.
element:: Custom Event Bus – Created for application-specific or domain-specific events.
element:: Partner Event Bus – Provided by integrated SaaS partners.
element:: Event Source – AWS service, SaaS app, or custom application emitting events.
element:: Rule – Pattern or schedule that matches events on the bus.
element:: Target – Destination for matched events (Lambda, Step Functions, SQS, etc.).

### Steps Workflow
- step-name:: Identify event routing needs
  - step-description:: Determine if events should be on the default, custom, or partner bus.
  - step-importance:: Ensures proper segregation and governance.
  - step-result:: Clear event bus architecture.
  - step-pitfalls:: Mixing unrelated events on the same bus.
  - step-traceability:: Architecture design documentation.
  - step-example:: Using separate buses for security events and application telemetry.

- step-name:: Create or select event bus
  - step-description:: Use AWS console, CLI, or SDK to create a custom bus or select an existing one.
  - step-importance:: Establishes the event entry point.
  - step-result:: Event bus ready to receive events.
  - step-pitfalls:: Not granting correct permissions to event producers.
  - step-traceability:: Event bus creation logs.
  - step-example:: Creating `AppTelemetryBus` for application metrics.

- step-name:: Configure permissions
  - step-description:: Define resource-based policies for who can put events on the bus.
  - step-importance:: Secures event ingestion.
  - step-result:: Controlled event publishing.
  - step-pitfalls:: Overly permissive policies allowing unwanted events.
  - step-traceability:: Event bus policy logs.
  - step-example:: Allowing only specific IAM roles to publish to the bus.

- step-name:: Attach rules
  - step-description:: Create rules to match and route events to targets.
  - step-importance:: Enables event-driven workflows.
  - step-result:: Events processed according to business logic.
  - step-pitfalls:: Overly broad patterns causing noise.
  - step-traceability:: Rule configuration logs.
  - step-example:: Rule matching `detail-type = "OrderPlaced"` to trigger order processing Lambda.

- step-name:: Monitor and audit
  - step-description:: Use CloudWatch metrics and logs to track event flow.
  - step-importance:: Ensures reliability and troubleshooting.
  - step-result:: Visibility into event processing.
  - step-pitfalls:: Ignoring failed event deliveries.
  - step-traceability:: CloudWatch event metrics.
  - step-example:: Monitoring number of matched vs. unmatched events.

### Best Practices
best_practice:: Use custom event buses to isolate domains or workloads.
best_practice:: Apply least privilege to event bus policies.
best_practice:: Monitor event throughput and failures.
best_practice:: Use descriptive names for buses and rules.

### Decision-Making
choice:: Use partner event buses for direct SaaS integrations.
judgment:: Human review of event bus policies before deployment.
alternative:: Use default bus for simple, single-account event routing.

### Pitfalls
pitfall:: Over-permissive event bus policies.
pitfall:: Mixing unrelated events leading to complex rules.
pitfall:: Not monitoring event delivery failures.

### Reference
[[AWS]] - [[EventBridge Event Buses Documentation]]

### Glossary
[[Event Bus]]: Logical channel for receiving and routing events in EventBridge.
[[Partner Event Bus]]: Event bus provided by an integrated SaaS partner.
[[Custom Event Bus]]: User-created event bus for specific applications or domains.

### Sparks
[[Event Segregation]]
[[Cross-Account Event Routing]]
[[Partner SaaS Integration]]
[[Event-Driven Architecture]]
title:: Amazon EventBridge Event Buses
moc:: EventBridge
title:: Amazon EventBridge Event Buses
moc:: EventBridge
title:: Amazon EventBridge Event Buses
moc:: EventBridge
title:: Amazon EventBridge Event Buses
moc:: EventBridge
title:: Amazon EventBridge Event Buses
moc:: EventBridge
moc:: EventBridge
title:: Amazon EventBridge Event Buses
moc:: EventBridge
title:: Amazon EventBridge Event Buses
moc:: EventBridge
title:: Amazon EventBridge Event Buses
moc:: EventBridge
title:: Amazon EventBridge Event Buses
