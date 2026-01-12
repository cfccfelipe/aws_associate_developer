---
title: "[[Event thinking]]"
category: "[[Cloud architecture]]"
moc: "[[Serverless patterns]]"
moc_stage: Plan
moc_verb: map
tags:
  - "#topic"
  - "#events"
  - "#event-driven-architecture"
  - "#domain-driven-design"
audience:
  - architect
  - developer
  - product-manager
previous: "[[Service composition]]"
next: "[[Parallelization]]"
importance: "5"
urgency: "4"
complexity: "3"
priority: 3.5
status: open
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - The team uses Event Storming, a collaborative workshop, to identify key domain events in the order process. They define events like `OrderPlaced`, `PaymentProcessed`, `OrderShipped`, and `OrderDelivered`.
  - The Order Management Service is modified to emit a corresponding event to the Amazon EventBridge bus whenever an order changes state. For example, when a shipment is confirmed, it publishes an `OrderShipped` event.
  - A new Notification Service is created. It has a Lambda function that is subscribed to the EventBridge bus via a rule that filters for order-related events (`OrderShipped`, `OrderDelivered`, etc.).
  - When the Lambda function in the Notification Service is triggered, it formats a user-friendly message and sends it to the customer via email and SMS using Amazon SNS.
t_step-traceability:
  - The challenge is shifting the team's mindset from database tables to business events. The strategic decision to use Event Storming helps bridge this gap by creating a shared language between developers and domain experts.
  - The dilemma is how to publish events without tightly coupling the producer to the event bus. Using the AWS SDK for EventBridge provides a simple, high-level abstraction. A schema for each event is defined in the EventBridge schema registry to ensure consistency.
  - The challenge is to ensure the Notification Service only receives the events it cares about. EventBridge rules provide a powerful and declarative way to filter events based on their content, decoupling the consumer from the producer.
  - The system must be extensible. Because the services are decoupled via the event bus, a new `AnalyticsService` can be added to also subscribe to the same `OrderShipped` event to track shipping times, with zero changes to the Order Management or Notification services.
t_step-result:
  - A clear, documented vocabulary of domain events is created, along with a shared understanding of the business process.
  - The core service now broadcasts significant business events without knowing or caring who is listening.
  - The Notification Service is triggered in real-time whenever a relevant order event occurs.
  - Customers receive instant notifications, and the architecture is now inherently extensible, allowing new features to be added by simply listening for existing events.
t_summary: Your systems are already event-driven; you just might not be seeing it. Every action—a user signing up, an order being placed, a sensor reading changing—is an event. Event thinking is about making these events first-class citizens in your architecture. Instead of asking for data, you react to it as it happens. This shift from a passive, state-based view to an active, event-based one unlocks immense scalability and real-time responsiveness.
t_case_of_use: An e-commerce platform wants to improve its customer experience by sending real-time order status notifications (e.g., "Order Confirmed," "Order Shipped," "Order Delivered"). The current system relies on a nightly batch job that queries the orders database, which is slow and provides a poor user experience. The goal is to deliver notifications within seconds of a status change.
t_context: The objective is to transform the order processing system from a batch-oriented, data-at-rest model to a real-time, events-in-motion model. The priority is to decouple the notification system from the core order management system so that changes in one don't break the other. A potential roadblock is ensuring that events are not lost and that the system can handle future subscribers (e.g., analytics, inventory) without modification. The solution will use Amazon EventBridge to create a central event bus for domain events.
t_insight: Business processes are fundamentally event-driven. Modeling them as such in your software leads to a more natural and resilient architecture.
t_lesson: An event bus decouples producers from consumers, enabling systems to evolve independently and scale massively.
t_results: The e-commerce platform now delivers real-time notifications, significantly improving customer satisfaction. The new architecture allows the business to add new reactive features faster than ever before.
t_thought: What other systems in our organization are running on slow batch processes that could be re-imagined as real-time event-driven workflows?
t_element:
  - "[[Amazon EventBridge]] - A serverless event bus that makes it easy to connect applications together using data from your own apps, SaaS apps, and AWS services."
  - "[[Event Storming]] - A collaborative workshop technique to discover and model domain events and business processes."
  - "[[Publish-Subscribe Pattern]] - A messaging pattern where publishers categorize messages into topics, and subscribers receive only the messages they are interested in, without direct coupling."
  - "[[Schema Registry]] - A central repository for event schemas that helps enforce contracts and ensure data quality between services."
t_best_practice:
  - Publish events that represent meaningful facts about what happened in the past. Name them in the past tense (e.g., `OrderShipped`).
  - Use a standardized event envelope (e.g., CloudEvents) to add metadata like a trace ID, source, and version to every event for better observability.
t_pitfall:
  - Avoid creating "command" events that tell other services what to do. Events should be facts about what has already happened.
  - Don't build a custom event routing system. Use a managed event bus like EventBridge to handle filtering, routing, and retries.
---
#### The Hook (Self-awareness)

summary:: Your systems are already event-driven; you just might not be seeing it. Every action—a user signing up, an order being placed, a sensor reading changing—is an event. Event thinking is about making these events first-class citizens in your architecture. Instead of asking for data, you react to it as it happens. This shift from a passive, state-based view to an active, event-based one unlocks immense scalability and real-time responsiveness.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: An e-commerce platform wants to improve its customer experience by sending real-time order status notifications (e.g., "Order Confirmed," "Order Shipped," "Order Delivered"). The current system relies on a nightly batch job that queries the orders database, which is slow and provides a poor user experience. The goal is to deliver notifications within seconds of a status change.

context:: The objective is to transform the order processing system from a batch-oriented, data-at-rest model to a real-time, events-in-motion model. The priority is to decouple the notification system from the core order management system so that changes in one don't break the other. A potential roadblock is ensuring that events are not lost and that the system can handle future subscribers (e.g., analytics, inventory) without modification. The solution will use Amazon EventBridge to create a central event bus for domain events.

Workflow Steps:

  - step-description:: The team uses Event Storming, a collaborative workshop, to identify key domain events in the order process. They define events like `OrderPlaced`, `PaymentProcessed`, `OrderShipped`, and `OrderDelivered`.
  - step-traceability:: The challenge is shifting the team's mindset from database tables to business events. The strategic decision to use Event Storming helps bridge this gap by creating a shared language between developers and domain experts.
  - step-result:: A clear, documented vocabulary of domain events is created, along with a shared understanding of the business process.

  - step-description:: The Order Management Service is modified to emit a corresponding event to the Amazon EventBridge bus whenever an order changes state. For example, when a shipment is confirmed, it publishes an `OrderShipped` event.
  - step-traceability:: The dilemma is how to publish events without tightly coupling the producer to the event bus. Using the AWS SDK for EventBridge provides a simple, high-level abstraction. A schema for each event is defined in the EventBridge schema registry to ensure consistency.
  - step-result:: The core service now broadcasts significant business events without knowing or caring who is listening.

  - step-description:: A new Notification Service is created. It has a Lambda function that is subscribed to the EventBridge bus via a rule that filters for order-related events (`OrderShipped`, `OrderDelivered`, etc.).
  - step-traceability:: The challenge is to ensure the Notification Service only receives the events it cares about. EventBridge rules provide a powerful and declarative way to filter events based on their content, decoupling the consumer from the producer.
  - step-result:: The Notification Service is triggered in real-time whenever a relevant order event occurs.

  - step-description:: When the Lambda function in the Notification Service is triggered, it formats a user-friendly message and sends it to the customer via email and SMS using Amazon SNS.
  - step-traceability:: The system must be extensible. Because the services are decoupled via the event bus, a new `AnalyticsService` can be added to also subscribe to the same `OrderShipped` event to track shipping times, with zero changes to the Order Management or Notification services.
  - step-result:: Customers receive instant notifications, and the architecture is now inherently extensible, allowing new features to be added by simply listening for existing events.

---
#### The Resolution (Strategic Retention)

insight:: Business processes are fundamentally event-driven. Modeling them as such in your software leads to a more natural and resilient architecture.
lesson:: An event bus decouples producers from consumers, enabling systems to evolve independently and scale massively.
results:: The e-commerce platform now delivers real-time notifications, significantly improving customer satisfaction. The new architecture allows the business to add new reactive features faster than ever before.
thought:: What other systems in our organization are running on slow batch processes that could be re-imagined as real-time event-driven workflows?

---
#### The Toolkit (Knowledge Application)

element:: [[Amazon EventBridge]] - A serverless event bus that makes it easy to connect applications together using data from your own apps, SaaS apps, and AWS services.
element:: [[Event Storming]] - A collaborative workshop technique to discover and model domain events and business processes.
element:: [[Publish-Subscribe Pattern]] - A messaging pattern where publishers categorize messages into topics, and subscribers receive only the messages they are interested in, without direct coupling.
element:: [[Schema Registry]] - A central repository for event schemas that helps enforce contracts and ensure data quality between services.
best_practice:: Publish events that represent meaningful facts about what happened in the past. Name them in the past tense (e.g., `OrderShipped`).
best_practice:: Use a standardized event envelope (e.g., CloudEvents) to add metadata like a trace ID, source, and version to every event for better observability.
pitfall:: Avoid creating "command" events that tell other services what to do. Events should be facts about what has already happened.
pitfall:: Don't build a custom event routing system. Use a managed event bus like EventBridge to handle filtering, routing, and retries.
