---
title: Amazon EventBridge API Destinations
type: "tool"
importance: "high"
complexity: "medium"
priority: NaN
urgency: "medium"
status: "open"
phase: "draft"
version: 0.1
last_review: 2025-09-08
tags: ["#aws","#eventbridge","#eventdriven","#integration","#apidestinations"]
audience: ["Cloud Architect","DevOps Engineer","Automation Engineer","Integration Specialist"]
moc: EventBridge
moc_reason: "used_in"
moc_strength: "supporting"
previous: "[[Amazon EventBridge Pipes]]"
next: "[[Amazon EventBridge Schema Registry]]"
next_reason: "bridges_to"
created_date: 2025-09-05
created_time:  "16:50"
---

### Context
context:: Amazon EventBridge API Destinations enable EventBridge to send events to any HTTP-based API as a target, allowing integration with third-party services, SaaS applications, or custom APIs without building custom delivery infrastructure.

### Summary
summary:: API Destinations extend EventBridge’s reach beyond AWS by delivering events to external endpoints over HTTPS, with connection management, rate limiting, and authentication handled natively.

### Takeaways
insight:: Allows direct integration with external APIs from EventBridge rules.
insight:: Supports authentication methods like API key, Basic Auth, and OAuth.
insight:: Includes rate limiting to protect downstream services.
insight:: Works with both AWS and non-AWS event consumers.

### Cases of Use
case_of_use:: Send order events to an external CRM system via its REST API.
case_of_use:: Notify a third-party incident management platform when a CloudWatch alarm triggers.
example:: EventBridge rule sends GuardDuty findings to a security analytics SaaS API.

### Elements
element:: API Destination – Target configuration for an external API endpoint.
element:: Connection – Stores authentication and connection details securely.
element:: Authentication – API key, Basic Auth, or OAuth 2.0.
element:: Rate Limit – Controls maximum requests per second.
element:: Event Transformation – Modify event payload before sending.
element:: IAM Role – Grants EventBridge permission to use the connection.

### Steps Workflow
- step-name:: Create a connection
  - step-description:: Define authentication type and credentials.
  - step-importance:: Secures API access.
  - step-result:: Connection resource available for API destinations.
  - step-pitfalls:: Storing credentials insecurely outside of connection resource.
  - step-traceability:: Connection creation logs.
  - step-example:: OAuth 2.0 connection to a SaaS API.

- step-name:: Create API destination
  - step-description:: Specify endpoint URL, HTTP method, and rate limit.
  - step-importance:: Defines how EventBridge interacts with the API.
  - step-result:: API destination ready for use in rules.
  - step-pitfalls:: Incorrect endpoint or method causing failures.
  - step-traceability:: API destination configuration logs.
  - step-example:: POST to `https://api.example.com/orders`.

- step-name:: Attach to EventBridge rule
  - step-description:: Set API destination as the rule’s target.
  - step-importance:: Enables event delivery to external API.
  - step-result:: Events routed to API destination.
  - step-pitfalls:: Missing permissions for EventBridge to use connection.
  - step-traceability:: Rule target configuration logs.
  - step-example:: Rule matching `detail-type = "OrderPlaced"` sends to CRM API.

- step-name:: Configure input transformation
  - step-description:: Modify event payload to match API schema.
  - step-importance:: Ensures compatibility with target API.
  - step-result:: Valid request payload.
  - step-pitfalls:: Incorrect mapping causing API errors.
  - step-traceability:: Transformation logs.
  - step-example:: Mapping AWS event fields to JSON body expected by API.

- step-name:: Test and monitor
  - step-description:: Validate delivery and monitor metrics.
  - step-importance:: Ensures reliability and performance.
  - step-result:: Verified integration.
  - step-pitfalls:: Ignoring failed deliveries.
  - step-traceability:: CloudWatch metrics and DLQ logs.
  - step-example:: Reviewing API response codes in CloudWatch.

### Best Practices
best_practice:: Use least privilege IAM roles for API destination access.
best_practice:: Apply rate limits to prevent overloading external APIs.
best_practice:: Transform events to match API schema before sending.
best_practice:: Monitor delivery metrics and error rates.

### Decision-Making
choice:: Use API Destinations for direct, secure integration with external APIs.
judgment:: Human review of payload transformations before deployment.
alternative:: Use Lambda for complex transformations or multi-step workflows.

### Pitfalls
pitfall:: Misconfigured authentication causing request failures.
pitfall:: Over-permissive IAM roles.
pitfall:: Not handling API rate limits or errors.

### Reference
[[AWS]] - [[EventBridge API Destinations Documentation]]

### Glossary
[[API Destination]]: EventBridge target for sending events to an HTTP endpoint.
[[Connection]]: Resource storing authentication details for API access.
[[Input Transformation]]: Modifying event payload before delivery.

### Sparks
[[External API Integration]]
[[Event Payload Transformation]]
[[Secure API Connections]]
[[Rate-Limited Event Delivery]]
title:: Amazon EventBridge API Destinations
moc:: EventBridge
title:: Amazon EventBridge API Destinations
moc:: EventBridge
title:: Amazon EventBridge API Destinations
moc:: EventBridge
title:: Amazon EventBridge API Destinations
moc:: EventBridge
title:: Amazon EventBridge API Destinations
moc:: EventBridge
moc:: EventBridge
title:: Amazon EventBridge API Destinations
moc:: EventBridge
title:: Amazon EventBridge API Destinations
moc:: EventBridge
title:: Amazon EventBridge API Destinations
moc:: EventBridge
title:: Amazon EventBridge API Destinations
