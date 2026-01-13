---
title: "[[SNS pub/sub]]"
category: "[[Messaging systems]]"
moc: "[[AWS messaging]]"
moc_stage: Build
moc_verb: execute
tags:
  - "#topic"
  - "#sns"
  - "#pub-sub"
  - "#decoupling"
audience:
  - developer
  - architect
  - backend-engineer
previous: "[[Automation essentials]]"
next: "[[SAM framework]]"
importance: "4"
urgency: "4"
complexity: "3"
priority: 3.2
status:
  - open
  - done
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - A new SNS topic named `NewPhotoPosted` is created. This topic will act as the central channel for all events related to new photos.
  - The `PhotoService` is updated. After a photo is successfully saved to S3, the service publishes a single message to the `NewPhotoPosted` SNS topic. The message contains metadata like the `photoId` and `userId`.
  - "Three different services subscribe to the `NewPhotoPosted` topic:"
  - To add a new feature, like a `HashtagAnalyticsService`, developers simply create a new Lambda function and subscribe it to the same `NewPhotoPosted` topic.
t_step-traceability:
  - The strategic decision is to use a single topic for a specific business event. This makes the architecture clean and easy to understand. The alternative, sending messages directly to consumers, would create a brittle, tightly coupled mess.
  - The challenge is to ensure the message is published reliably. By using the AWS SDK, the `PhotoService` gets built-in retries. The service's only responsibility is to fire-and-forget the message to SNS; it has no knowledge of the subscribers.
  - The dilemma is how to handle different consumer needs. SNS natively supports multiple subscription protocols (Lambda, SQS, HTTP, etc.), allowing each service to subscribe in the way that makes the most sense for it. Using an SQS queue for the email service is a key pattern to handle throttling from the email provider.
  - The system must be extensible without requiring changes to existing components. Because of the pub/sub model, the new analytics service can be developed and deployed with zero impact on the `PhotoService` or the other notification services.
t_step-result:
  - A durable, scalable endpoint is created for publishing all new photo events.
  - The `PhotoService` is now fully decoupled from the notification logic. Its performance is unaffected by the number of followers.
  - Three independent services now receive the same `NewPhotoPosted` event in parallel, each processing it for their specific purpose.
  - The application can evolve organically. New features are added by plugging new subscribers into the event stream, making the architecture highly agile and maintainable.
t_summary: Imagine you could shout a message from a rooftop and have only the people who need to hear it react, without you ever knowing who they are. That's Amazon SNS. It's a fully managed publish-subscribe (pub/sub) messaging service that decouples producers of messages from their consumers. This simple pattern is the key to building highly scalable, resilient, and extensible systems where components can evolve independently.
t_case_of_use: A social media application wants to implement a notification system. When a user posts a new photo, their followers should be notified via push notification, email, and an in-app notification feed. The number of followers can range from ten to ten million, and the system must deliver notifications in near real-time. The goal is to build a system that can handle this massive fan-out without the photo-posting service being burdened by the notification logic.
t_context: The primary objective is to reliably deliver a single event (a new photo) to a massive and diverse set of consumers. The key priority is decoupling the `PhotoService` from the various notification services to ensure that a failure or slowdown in one consumer doesn't impact the producer or other consumers. A roadblock is managing the different delivery protocols (push, email, etc.) and allowing new types of subscribers in the future. The solution will use Amazon SNS as the central message bus.
t_insight: Pub/sub messaging is one of the most powerful patterns for building decoupled, event-driven architectures.
t_lesson: A single event can trigger a multitude of parallel workflows, enabling immense scalability and business agility.
t_results: The social media app can reliably deliver notifications to millions of users in real-time. The architecture is now simple, scalable, and easy to extend.
t_thought: What other core business events in our application could be published to an SNS topic to enable new, unforeseen features in the future?
t_element:
  - "[[Amazon SNS (Simple Notification Service)]] - A fully managed pub/sub messaging service for A2A (application-to-application) and A2P (application-to-person) communication."
  - "[[SNS Topic]] - A logical access point and communication channel that messages are published to."
  - "[[SNS Subscription]] - An endpoint (e.g., a Lambda function, SQS queue, or email address) that is subscribed to a topic and receives messages published to it."
  - "[[Message Filtering]] - SNS subscriptions can have a filter policy, so they only receive a subset of messages from a topic based on message attributes."
t_best_practice:
  - Subscribe an SQS queue to an SNS topic to provide a durable, persistent buffer for consumers that need extra reliability or can't keep up with the message volume.
  - Use message attributes to add metadata to your messages for filtering and routing, rather than putting it in the message body.
t_pitfall:
  - Be aware of the SNS message payload size limit (256 KB). For larger messages, use the "Claim Check" pattern where you store the large payload in S3 and send only the S3 object pointer in the message.
  - Don't create a topic for every single type of message. Group messages by their business domain or event type to avoid topic proliferation.
---
#### The Hook (Self-awareness)

summary:: Imagine you could shout a message from a rooftop and have only the people who need to hear it react, without you ever knowing who they are. That's Amazon SNS. It's a fully managed publish-subscribe (pub/sub) messaging service that decouples producers of messages from their consumers. This simple pattern is the key to building highly scalable, resilient, and extensible systems where components can evolve independently.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A social media application wants to implement a notification system. When a user posts a new photo, their followers should be notified via push notification, email, and an in-app notification feed. The number of followers can range from ten to ten million, and the system must deliver notifications in near real-time. The goal is to build a system that can handle this massive fan-out without the photo-posting service being burdened by the notification logic.

context:: The primary objective is to reliably deliver a single event (a new photo) to a massive and diverse set of consumers. The key priority is decoupling the `PhotoService` from the various notification services to ensure that a failure or slowdown in one consumer doesn't impact the producer or other consumers. A roadblock is managing the different delivery protocols (push, email, etc.) and allowing new types of subscribers in the future. The solution will use Amazon SNS as the central message bus.

Workflow Steps:

  - step-description:: A new SNS topic named `NewPhotoPosted` is created. This topic will act as the central channel for all events related to new photos.
  - step-traceability:: The strategic decision is to use a single topic for a specific business event. This makes the architecture clean and easy to understand. The alternative, sending messages directly to consumers, would create a brittle, tightly coupled mess.
  - step-result:: A durable, scalable endpoint is created for publishing all new photo events.

  - step-description:: The `PhotoService` is updated. After a photo is successfully saved to S3, the service publishes a single message to the `NewPhotoPosted` SNS topic. The message contains metadata like the `photoId` and `userId`.
  - step-traceability:: The challenge is to ensure the message is published reliably. By using the AWS SDK, the `PhotoService` gets built-in retries. The service's only responsibility is to fire-and-forget the message to SNS; it has no knowledge of the subscribers.
  - step-result:: The `PhotoService` is now fully decoupled from the notification logic. Its performance is unaffected by the number of followers.

  - step-description:: Three different services subscribe to the `NewPhotoPosted` topic:
    1. A `PushNotificationService` (Lambda) for mobile notifications.
    2. An `EmailService` that subscribes via an SQS queue for batching and reliability.
    3. An `InAppFeedService` (Lambda) that writes to a DynamoDB table.
  - step-traceability:: The dilemma is how to handle different consumer needs. SNS natively supports multiple subscription protocols (Lambda, SQS, HTTP, etc.), allowing each service to subscribe in the way that makes the most sense for it. Using an SQS queue for the email service is a key pattern to handle throttling from the email provider.
  - step-result:: Three independent services now receive the same `NewPhotoPosted` event in parallel, each processing it for their specific purpose.

  - step-description:: To add a new feature, like a `HashtagAnalyticsService`, developers simply create a new Lambda function and subscribe it to the same `NewPhotoPosted` topic.
  - step-traceability:: The system must be extensible without requiring changes to existing components. Because of the pub/sub model, the new analytics service can be developed and deployed with zero impact on the `PhotoService` or the other notification services.
  - step-result:: The application can evolve organically. New features are added by plugging new subscribers into the event stream, making the architecture highly agile and maintainable.

---
#### The Resolution (Strategic Retention)

insight:: Pub/sub messaging is one of the most powerful patterns for building decoupled, event-driven architectures.
lesson:: A single event can trigger a multitude of parallel workflows, enabling immense scalability and business agility.
results:: The social media app can reliably deliver notifications to millions of users in real-time. The architecture is now simple, scalable, and easy to extend.
thought:: What other core business events in our application could be published to an SNS topic to enable new, unforeseen features in the future?

---
#### The Toolkit (Knowledge Application)

element:: [[Amazon SNS (Simple Notification Service)]] - A fully managed pub/sub messaging service for A2A (application-to-application) and A2P (application-to-person) communication.
element:: [[SNS Topic]] - A logical access point and communication channel that messages are published to.
element:: [[SNS Subscription]] - An endpoint (e.g., a Lambda function, SQS queue, or email address) that is subscribed to a topic and receives messages published to it.
element:: [[Message Filtering]] - SNS subscriptions can have a filter policy, so they only receive a subset of messages from a topic based on message attributes.
best_practice:: Subscribe an SQS queue to an SNS topic to provide a durable, persistent buffer for consumers that need extra reliability or can't keep up with the message volume.
best_practice:: Use message attributes to add metadata to your messages for filtering and routing, rather than putting it in the message body.
pitfall:: Be aware of the SNS message payload size limit (256 KB). For larger messages, use the "Claim Check" pattern where you store the large payload in S3 and send only the S3 object pointer in the message.
pitfall:: Don't create a topic for every single type of message. Group messages by their business domain or event type to avoid topic proliferation.
