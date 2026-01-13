---
title: "[[EventBridge patterns]]"
category: "[[Event systems]]"
moc: "[[Observability & events]]"
moc_stage: Plan
moc_verb: map
tags:
  - "#topic"
  - "#eventbridge"
  - "#events"
  - "#serverless"
audience:
  - architect
  - developer
  - backend-engineer
previous: "[[CloudWatch observability]]"
next: "[[Health & Advisor]]"
importance: "4"
urgency: "4"
complexity: "2"
priority: 3
status: open
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - The team creates a custom event bus in EventBridge called `ecommerce-bus`. The `CustomerService` is updated to publish a `CustomerCreated` event to this bus every time a new user signs up. The event payload contains the customer's name, email, and other details.
  - The team creates a rule on the `ecommerce-bus` that filters for events where the `detail-type` is `CustomerCreated`. This rule has three targets. The first target is a Lambda function that will send the welcome email.
  - The second target for the rule is a direct API Destination for Salesforce. The team configures an EventBridge connection that securely stores the OAuth credentials for Salesforce. The rule is configured to transform the event payload into the specific format that the Salesforce `Create Customer` API expects.
  - The third target is another API Destination, this time for Mailchimp, to add the user to a marketing campaign. A separate rule could be added later to filter for `PremiumCustomerCreated` events and route them to a different, high-priority marketing campaign, without changing the producer.
t_step-traceability:
  - The strategic decision is to use a custom event bus rather than the default bus. This provides a dedicated channel for all application-specific events, making them easier to manage, secure, and route.
  - The challenge is to ensure only the correct events trigger the workflow. EventBridge rules provide powerful content-based filtering, allowing you to create precise subscriptions. This ensures the welcome email function is only invoked for new customers.
  - The dilemma is how to handle integration with third-party services without writing custom "glue" code. EventBridge API Destinations are a powerful feature that manages the authentication and delivery of events to external SaaS platforms, reducing custom code and complexity.
  - The system must be extensible. Because the `CustomerService` is decoupled from the consumers, new integrations can be added by simply creating new rules on the event bus. The original service doesn't need to be modified, demonstrating the immense agility of this pattern.
t_step-result:
  - A central stream for all customer-related business events is established.
  - The welcome email is sent in real-time when a new customer signs up.
  - A new customer record is created in Salesforce automatically, with no Lambda function or custom integration code required.
  - The customer is added to the correct marketing campaign, and the architecture is now easily extensible for future marketing or analytics integrations.
t_summary: Amazon EventBridge is more than just a message bus; it's the central nervous system for your cloud environment. Imagine a universal translator that listens to events from your own applications, from AWS services, and even from third-party SaaS partners. It then intelligently routes these events to the right place, allowing you to build powerful, decoupled, and event-driven architectures that react to the world in real-time. It's the glue that connects everything.
t_case_of_use: "An e-commerce company wants to build a reactive, event-driven system. When a new customer signs up, they want to trigger three separate actions: add the customer to a marketing campaign in Mailchimp, create a new customer record in their Salesforce CRM, and send the customer a welcome email. The goal is to orchestrate this workflow without creating tight couplings between the services."
t_context: The primary objective is to create a scalable and extensible event-driven workflow that integrates internal and external services. The priorities are decoupling, reliability, and ease of adding new integrations in the future. A key roadblock is the complexity of authenticating with and sending data to multiple third-party APIs. The solution will use Amazon EventBridge as the central event router, leveraging its built-in SaaS integrations.
t_insight: An event bus is a powerful tool for decoupling not just your own microservices, but your entire application from the broader ecosystem of SaaS tools you depend on.
t_lesson: Use the EventBridge Schema Registry to discover, document, and even generate code for the events flowing through your system. It turns your event bus into a self-documenting, type-safe API.
t_results: The company built a fully automated and decoupled customer onboarding workflow in a fraction of the time it would have taken to build custom integrations. The system is reliable, scalable, and easy to extend.
t_thought: What other events happening in our AWS environment (e.g., an EC2 instance changing state, a file being uploaded to S3, a security finding from GuardDuty) could we use as triggers on the default event bus to automate operational tasks?
t_element:
  - "[[Event Bus]] - A router that receives events and delivers them to zero or more destinations, or targets. You can have a default bus, custom buses, and partner event buses."
  - "[[Rule]] - A rule matches incoming events and routes them to targets for processing. A single rule can route to multiple targets."
  - "[[Target]] - A resource or endpoint that EventBridge sends an event to when the event matches the event pattern defined in a rule. Examples include Lambda functions, SQS queues, and API Destinations."
  - "[[API Destination]] - A target type that allows you to send events to any HTTP endpoint, with EventBridge handling the authentication."
  - "[[Schema Registry]] - A repository of event schemas that allows you to discover, create, and manage schemas for events on your event bus."
t_best_practice:
  - For every rule, configure a Dead-Letter Queue (DLQ) using an SQS queue. This ensures that if a target is unavailable or fails to process an event, the event is not lost and can be reprocessed later.
  - Use the Input Transformer feature to modify the event payload before it is sent to a target. This allows you to decouple the event schema from the specific format that a target expects.
t_pitfall:
  - Don't create a monolithic event bus for your entire organization. Use separate custom event buses for different business domains or applications to provide better isolation and security.
  - Be careful with event filtering. A poorly written event pattern could match too many events, causing your targets to be invoked unnecessarily, or too few events, causing your workflow to fail silently. Always test your event patterns in the EventBridge console.
---
#### The Hook (Self-awareness)

summary:: Amazon EventBridge is more than just a message bus; it's the central nervous system for your cloud environment. Imagine a universal translator that listens to events from your own applications, from AWS services, and even from third-party SaaS partners. It then intelligently routes these events to the right place, allowing you to build powerful, decoupled, and event-driven architectures that react to the world in real-time. It's the glue that connects everything.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: An e-commerce company wants to build a reactive, event-driven system. When a new customer signs up, they want to trigger three separate actions: add the customer to a marketing campaign in Mailchimp, create a new customer record in their Salesforce CRM, and send the customer a welcome email. The goal is to orchestrate this workflow without creating tight couplings between the services.

context:: The primary objective is to create a scalable and extensible event-driven workflow that integrates internal and external services. The priorities are decoupling, reliability, and ease of adding new integrations in the future. A key roadblock is the complexity of authenticating with and sending data to multiple third-party APIs. The solution will use Amazon EventBridge as the central event router, leveraging its built-in SaaS integrations.

Workflow Steps:

  - step-description:: The team creates a custom event bus in EventBridge called `ecommerce-bus`. The `CustomerService` is updated to publish a `CustomerCreated` event to this bus every time a new user signs up. The event payload contains the customer's name, email, and other details.
  - step-traceability:: The strategic decision is to use a custom event bus rather than the default bus. This provides a dedicated channel for all application-specific events, making them easier to manage, secure, and route.
  - step-result:: A central stream for all customer-related business events is established.

  - step-description:: The team creates a rule on the `ecommerce-bus` that filters for events where the `detail-type` is `CustomerCreated`. This rule has three targets. The first target is a Lambda function that will send the welcome email.
  - step-traceability:: The challenge is to ensure only the correct events trigger the workflow. EventBridge rules provide powerful content-based filtering, allowing you to create precise subscriptions. This ensures the welcome email function is only invoked for new customers.
  - step-result:: The welcome email is sent in real-time when a new customer signs up.

  - step-description:: The second target for the rule is a direct API Destination for Salesforce. The team configures an EventBridge connection that securely stores the OAuth credentials for Salesforce. The rule is configured to transform the event payload into the specific format that the Salesforce `Create Customer` API expects.
  - step-traceability:: The dilemma is how to handle integration with third-party services without writing custom "glue" code. EventBridge API Destinations are a powerful feature that manages the authentication and delivery of events to external SaaS platforms, reducing custom code and complexity.
  - step-result:: A new customer record is created in Salesforce automatically, with no Lambda function or custom integration code required.

  - step-description:: The third target is another API Destination, this time for Mailchimp, to add the user to a marketing campaign. A separate rule could be added later to filter for `PremiumCustomerCreated` events and route them to a different, high-priority marketing campaign, without changing the producer.
  - step-traceability:: The system must be extensible. Because the `CustomerService` is decoupled from the consumers, new integrations can be added by simply creating new rules on the event bus. The original service doesn't need to be modified, demonstrating the immense agility of this pattern.
  - step-result:: The customer is added to the correct marketing campaign, and the architecture is now easily extensible for future marketing or analytics integrations.

---
#### The Resolution (Strategic Retention)

insight:: An event bus is a powerful tool for decoupling not just your own microservices, but your entire application from the broader ecosystem of SaaS tools you depend on.
lesson:: Use the EventBridge Schema Registry to discover, document, and even generate code for the events flowing through your system. It turns your event bus into a self-documenting, type-safe API.
results:: The company built a fully automated and decoupled customer onboarding workflow in a fraction of the time it would have taken to build custom integrations. The system is reliable, scalable, and easy to extend.
thought:: What other events happening in our AWS environment (e.g., an EC2 instance changing state, a file being uploaded to S3, a security finding from GuardDuty) could we use as triggers on the default event bus to automate operational tasks?

---
#### The Toolkit (Knowledge Application)

element:: [[Event Bus]] - A router that receives events and delivers them to zero or more destinations, or targets. You can have a default bus, custom buses, and partner event buses.
element:: [[Rule]] - A rule matches incoming events and routes them to targets for processing. A single rule can route to multiple targets.
element:: [[Target]] - A resource or endpoint that EventBridge sends an event to when the event matches the event pattern defined in a rule. Examples include Lambda functions, SQS queues, and API Destinations.
element:: [[API Destination]] - A target type that allows you to send events to any HTTP endpoint, with EventBridge handling the authentication.
element:: [[Schema Registry]] - A repository of event schemas that allows you to discover, create, and manage schemas for events on your event bus.
best_practice:: For every rule, configure a Dead-Letter Queue (DLQ) using an SQS queue. This ensures that if a target is unavailable or fails to process an event, the event is not lost and can be reprocessed later.
best_practice:: Use the Input Transformer feature to modify the event payload before it is sent to a target. This allows you to decouple the event schema from the specific format that a target expects.
pitfall:: Don't create a monolithic event bus for your entire organization. Use separate custom event buses for different business domains or applications to provide better isolation and security.
pitfall:: Be careful with event filtering. A poorly written event pattern could match too many events, causing your targets to be invoked unnecessarily, or too few events, causing your workflow to fail silently. Always test your event patterns in the EventBridge console.
