---
title: Amazon EventBridge Advanced Event Patterns
type: tool
importance: high
complexity: medium
priority: NaN
urgency: medium
status: open
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#aws"
  - "#eventbridge"
  - "#eventpatterns"
  - "#eventdriven"
  - "#filtering"
audience:
  - Cloud Architect
  - Integration Engineer
  - Automation Engineer
moc: EventBridge
moc_reason: used_in
moc_strength: core
previous: "[[Amazon EventBridge Schema Code Bindings]]"
next: "[[Amazon EventBridge Event Filtering Strategies]]"
next_reason: bridges_to
created_date: 2025-09-05
created_time: 16:54
---

### Context

context:: EventBridge Advanced Event Patterns enable fine-grained filtering of events based on complex matching rules, allowing precise routing to targets and reducing unnecessary processing in event-driven architectures.

### Summary

summary:: Advanced Event Patterns extend basic matching by supporting nested JSON matching, multiple value matching, prefix/suffix matching, numeric comparisons, existence checks, and `anything-but` logic. They allow developers to define highly specific conditions for event routing.

### Takeaways

- insight:: Reduces noise by filtering events before they reach targets.
- insight:: Supports complex matching on nested fields and arrays.
- insight:: Enables conditional routing without custom code.
- insight:: Improves performance and cost efficiency by reducing downstream load.

### Cases of Use

- case_of_use:: Route only high-severity GuardDuty findings to a security response Lambda.
- case_of_use:: Trigger workflows only for EC2 instances in specific states and regions.

example:: An event pattern matches `detail.state = "stopped"` and `region = "us-east-1"` to trigger a cost-optimization workflow.

### Elements

- element:: Exact Match – Matches field values exactly.
- element:: Multiple Values – Matches if field equals any listed value.
- element:: Anything-But – Matches if field value is not in a specified list.
- element:: Prefix/Suffix Matching – Matches strings starting or ending with given text.
- element:: Numeric Matching – Matches numbers based on comparison operators.
- element:: Exists – Matches if a field exists or not.
- element:: Nested Field Matching – Matches values deep within JSON structures.
- element:: Array Matching – Matches if any or all array elements meet criteria.

### Steps Workflow

- step-name:: Identify filtering requirements
  - step-description:: Define the exact event attributes and conditions needed.
  - step-importance:: Ensures pattern aligns with business logic.
  - step-result:: Clear filtering criteria.
  - step-pitfalls:: Overly broad patterns causing noise.
  - step-traceability:: Requirements documentation.
  - step-example:: Filtering only `detail-type = "EC2 Instance State-change Notification"`.

- step-name:: Build event pattern JSON
  - step-description:: Use EventBridge pattern syntax to define matching rules.
  - step-importance:: Encodes filtering logic.
  - step-result:: Valid event pattern.
  - step-pitfalls:: Syntax errors or unsupported operators.
  - step-traceability:: Pattern definition logs.
  - step-example:: `{ "detail": { "state": ["stopped"], "instance-type": [{ "anything-but": ["t2.micro"] }] } }`.

- step-name:: Test pattern
  - step-description:: Validate pattern against sample events.
  - step-importance:: Prevents missed or false matches.
  - step-result:: Confirmed correct matches.
  - step-pitfalls:: Testing with incomplete event samples.
  - step-traceability:: Test execution logs.
  - step-example:: Using AWS CLI `test-event-pattern` command.

- step-name:: Apply to rule
  - step-description:: Attach pattern to EventBridge rule targeting desired service.
  - step-importance:: Activates filtering in production.
  - step-result:: Events routed only when matched.
  - step-pitfalls:: Attaching to wrong event bus or target.
  - step-traceability:: Rule configuration logs.
  - step-example:: Rule sending matched events to Lambda.

- step-name:: Monitor and refine
  - step-description:: Review matched events and adjust pattern as needed.
  - step-importance:: Maintains accuracy over time.
  - step-result:: Optimized event routing.
  - step-pitfalls:: Ignoring changes in event structure.
  - step-traceability:: CloudWatch metrics and logs.
  - step-example:: Updating pattern after AWS adds new event fields.

### Best Practices

- best_practice:: Start with narrow patterns and expand as needed.
- best_practice:: Use `anything-but` to exclude known irrelevant values.
- best_practice:: Test patterns in non-production before deployment.
- best_practice:: Document patterns for maintainability.

### Decision-Making

- choice:: Use advanced patterns for precise event routing.
- judgment:: Human review of complex patterns before production.
- alternative:: Use basic patterns for simple routing needs.

### Pitfalls

- pitfall:: Overly complex patterns that are hard to maintain.
- pitfall:: Missing matches due to strict conditions.
- pitfall:: Not updating patterns when event schema changes.

### Reference

[[AWS]] - [[EventBridge Event Patterns Documentation]]

### Glossary

- [[Event Pattern]]: JSON structure defining criteria for matching events.
- [[Anything-But]]: Pattern operator matching all values except specified ones.
- [[Exists]]: Pattern operator checking for field presence.

### Sparks

[[Event Filtering Optimization]]  
[[Conditional Event Routing]]  
[[Schema-Aware Filtering]]  
[[Noise Reduction in Event-Driven Systems]]
title:: Amazon EventBridge Advanced Event Patterns
moc:: EventBridge
title:: Amazon EventBridge Advanced Event Patterns
moc:: EventBridge
title:: Amazon EventBridge Advanced Event Patterns
moc:: EventBridge
title:: Amazon EventBridge Advanced Event Patterns
moc:: EventBridge
title:: Amazon EventBridge Advanced Event Patterns
moc:: EventBridge
moc:: EventBridge
title:: Amazon EventBridge Advanced Event Patterns
moc:: EventBridge
title:: Amazon EventBridge Advanced Event Patterns
moc:: EventBridge
title:: Amazon EventBridge Advanced Event Patterns
