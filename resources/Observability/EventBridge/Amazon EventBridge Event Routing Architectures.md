---
title: Amazon EventBridge Event Routing Architectures
type: framework
importance: high
complexity: high
priority: NaN
urgency: medium
status: open
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#aws"
  - "#eventbridge"
  - "#eventdriven"
  - "#architecture"
  - "#routing"
audience:
  - Cloud Architect
  - Integration Engineer
  - Automation Engineer
moc: EventBridge
moc_reason: part_of
moc_strength: core
previous: "[[Amazon EventBridge Event Filtering Strategies]]"
next: "[[Amazon EventBridge Cross-Account Event Routing]]"
next_reason: bridges_to
created_date: 2025-09-05
created_time: 16:56
t_insight:
  - Routing design impacts scalability, latency, and cost.
  - Decoupling producers and consumers increases flexibility.
  - Cross-account routing enables centralized governance.
  - Combining filtering and transformation optimizes downstream processing.
t_case_of_use:
  - Implement a centralized event bus for multiple microservices to publish and consume events.
  - Route security events from multiple AWS accounts to a central SOC account for analysis.
  - Use fan-out routing to send the same event to multiple processing pipelines.
t_element:
  - Event Bus – Logical channel for receiving and routing events.
  - Rule – Defines matching criteria and target destinations.
  - Target – AWS service, SaaS app, or API destination receiving events.
  - Event Pattern – JSON structure for matching events.
  - Event Transformation – Modifies event payload before delivery.
  - Cross-Account Permissions – Resource policies enabling event sharing.
  - Dead Letter Queue (DLQ) – Captures failed event deliveries.
t_step-name:
  - Identify routing requirements
  - Select routing model
  - Design event bus topology
  - Define rules and patterns
  - Configure targets and transformations
  - Implement cross-account or cross-region routing (if needed)
  - Monitor and optimize
t_step-description:
  - Define event sources, destinations, and routing logic.
  - Choose between point-to-point, fan-out, or hybrid.
  - Decide on default, custom, or partner event buses.
  - Create rules with event patterns for filtering.
  - Attach targets and apply input transformations.
  - Configure resource policies and permissions.
  - Track metrics, failures, and latency.
t_step-importance:
  - Aligns architecture with business needs.
  - Matches routing to use case.
  - Organizes event domains and governance.
  - Controls event flow.
  - Prepares events for consumption.
  - Enables centralized or distributed processing.
t_step-result:
  - Clear routing objectives.
  - Defined routing strategy.
  - Event bus structure ready.
  - Accurate event targeting.
  - Target-ready events.
  - Secure event sharing.
t_step-pitfalls:
  - Missing requirements leading to rework.
  - Overcomplicating routing with unnecessary fan-out.
  - Mixing unrelated events on the same bus.
  - Overly broad patterns causing noise.
  - Incorrect transformations breaking consumers.
  - Over-permissive policies.
t_step-traceability:
  - Architecture requirements document.
  - Design decision logs.
  - Event bus configuration logs.
  - Rule definition logs.
  - Target configuration logs.
  - IAM and event bus policy logs.
t_step-example:
  - Routing all `detail-type = "SecurityAlert"` events to SOC account.
  - Fan-out model for `OrderPlaced` events.
  - Separate buses for security and application events.
  - Rule matching `region = "us-east-1"` and `severity = "HIGH"`.
  - Transforming event payload to match API schema.
  - Sharing events from production account to analytics account.
t_step-importance title: "Amazon EventBridge Event Routing Architectures moc:: EventBridge title:: Amazon EventBridge Event Routing Architectures moc:: EventBridge title:: Amazon EventBridge Event Routing Architectures moc:: EventBridge title:: Amazon EventBridge Event Routing Architectures moc:: EventBridge title:: Amazon EventBridge Event Routing Architectures moc:: EventBridge moc:: EventBridge title:: Amazon EventBridge Event Routing Architectures moc:: EventBridge title:: Amazon EventBridge Event Routing Architectures"
t_context: EventBridge Event Routing Architectures define how events flow from producers to consumers across event buses, rules, and targets, enabling scalable, decoupled, and maintainable event-driven systems.
t_summary: Event routing architectures in EventBridge use event buses, rules, and targets to direct events based on patterns, filters, and transformations. They can be designed for single-account, multi-account, or cross-region scenarios, supporting fan-out, point-to-point, and hybrid routing models.
t_example: An architecture routes `OrderPlaced` events from a retail application to analytics, fulfillment, and notification services via separate rules and targets.
t_step-importance-title: "Amazon EventBridge Event Routing Architectures moc:: EventBridge title:: Amazon EventBridge Event Routing Architectures moc:: EventBridge title:: Amazon EventBridge Event Routing Architectures moc:: EventBridge title:: Amazon EventBridge Event Routing Architectures moc:: EventBridge title:: Amazon EventBridge Event Routing Architectures moc:: EventBridge moc:: EventBridge title:: Amazon EventBridge Event Routing Architectures moc:: EventBridge title:: Amazon EventBridge Event Routing Architectures"
---

### Context

context:: EventBridge Event Routing Architectures define how events flow from producers to consumers across event buses, rules, and targets, enabling scalable, decoupled, and maintainable event-driven systems.

### Summary

summary:: Event routing architectures in EventBridge use event buses, rules, and targets to direct events based on patterns, filters, and transformations. They can be designed for single-account, multi-account, or cross-region scenarios, supporting fan-out, point-to-point, and hybrid routing models.

### Takeaways

- insight:: Routing design impacts scalability, latency, and cost.
- insight:: Decoupling producers and consumers increases flexibility.
- insight:: Cross-account routing enables centralized governance.
- insight:: Combining filtering and transformation optimizes downstream processing.

### Cases of Use

- case_of_use:: Implement a centralized event bus for multiple microservices to publish and consume events.
- case_of_use:: Route security events from multiple AWS accounts to a central SOC account for analysis.
- case_of_use:: Use fan-out routing to send the same event to multiple processing pipelines.

example:: An architecture routes `OrderPlaced` events from a retail application to analytics, fulfillment, and notification services via separate rules and targets.

### Elements

- element:: Event Bus – Logical channel for receiving and routing events.
- element:: Rule – Defines matching criteria and target destinations.
- element:: Target – AWS service, SaaS app, or API destination receiving events.
- element:: Event Pattern – JSON structure for matching events.
- element:: Event Transformation – Modifies event payload before delivery.
- element:: Cross-Account Permissions – Resource policies enabling event sharing.
- element:: Dead Letter Queue (DLQ) – Captures failed event deliveries.

### Steps Workflow

- step-name:: Identify routing requirements
  - step-description:: Define event sources, destinations, and routing logic.
  - step-importance:: Aligns architecture with business needs.
  - step-result:: Clear routing objectives.
  - step-pitfalls:: Missing requirements leading to rework.
  - step-traceability:: Architecture requirements document.
  - step-example:: Routing all `detail-type = "SecurityAlert"` events to SOC account.

- step-name:: Select routing model
  - step-description:: Choose between point-to-point, fan-out, or hybrid.
  - step-importance:: Matches routing to use case.
  - step-result:: Defined routing strategy.
  - step-pitfalls:: Overcomplicating routing with unnecessary fan-out.
  - step-traceability:: Design decision logs.
  - step-example:: Fan-out model for `OrderPlaced` events.

- step-name:: Design event bus topology
  - step-description:: Decide on default, custom, or partner event buses.
  - step-importance:: Organizes event domains and governance.
  - step-result:: Event bus structure ready.
  - step-pitfalls:: Mixing unrelated events on the same bus.
  - step-traceability:: Event bus configuration logs.
  - step-example:: Separate buses for security and application events.

- step-name:: Define rules and patterns
  - step-description:: Create rules with event patterns for filtering.
  - step-importance:: Controls event flow.
  - step-result:: Accurate event targeting.
  - step-pitfalls:: Overly broad patterns causing noise.
  - step-traceability:: Rule definition logs.
  - step-example:: Rule matching `region = "us-east-1"` and `severity = "HIGH"`.

- step-name:: Configure targets and transformations
  - step-description:: Attach targets and apply input transformations.
  - step-importance:: Prepares events for consumption.
  - step-result:: Target-ready events.
  - step-pitfalls:: Incorrect transformations breaking consumers.
  - step-traceability:: Target configuration logs.
  - step-example:: Transforming event payload to match API schema.

- step-name:: Implement cross-account or cross-region routing (if needed)
  - step-description:: Configure resource policies and permissions.
  - step-importance:: Enables centralized or distributed processing.
  - step-result:: Secure event sharing.
  - step-pitfalls:: Over-permissive policies.
  - step-traceability:: IAM and event bus policy logs.
  - step-example:: Sharing events from production account to analytics account.

- step-name:: Monitor and optimize
  - step-description:: Track metrics, failures, and latency.
  - step-importance
title:: Amazon EventBridge Event Routing Architectures
moc:: EventBridge
title:: Amazon EventBridge Event Routing Architectures
moc:: EventBridge
title:: Amazon EventBridge Event Routing Architectures
moc:: EventBridge
title:: Amazon EventBridge Event Routing Architectures
moc:: EventBridge
title:: Amazon EventBridge Event Routing Architectures
moc:: EventBridge
moc:: EventBridge
title:: Amazon EventBridge Event Routing Architectures
moc:: EventBridge
title:: Amazon EventBridge Event Routing Architectures
