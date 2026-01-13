---
title: "[[API Gateway types]]"
category: "[[API management]]"
moc: "[[AWS APIs]]"
moc_stage: Plan
moc_verb: justify
tags:
  - "#topic"
  - "#api-gateway"
  - "#rest-api"
  - "#http-api"
audience:
  - developer
  - architect
  - cloud-engineer
previous: "[[SAM framework]]"
next: "[[]]"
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
  - For the simple proxy microservice, the team evaluates HTTP APIs. They find that HTTP APIs are designed for low-latency, high-performance scenarios and are significantly cheaper than REST APIs. They offer core features like OIDC/JWT authorizers, custom domains, and VPC integrations.
  - For the complex microservice, the team evaluates REST APIs. They need features like request/response transformation, detailed request validation using JSON Schema, and direct integration with services other than Lambda (e.g., posting a message directly to SQS). REST APIs provide all of these advanced capabilities.
  - For the live chat application, the team evaluates WebSocket APIs. They need to maintain persistent connections with clients and allow for real-time, bidirectional message passing between the server and thousands of connected users.
t_step-traceability:
  - The strategic decision is to prioritize performance and cost over advanced features. Since the service only needs to proxy requests to Lambda, the extra features of a REST API would be unnecessary overhead. The choice is justified by the service's simple requirements.
  - The dilemma is whether the higher cost of a REST API is justified. The team determines that building these features themselves would be far more expensive and time-consuming. The advanced feature set is a business requirement, making the REST API the correct choice.
  - The challenge is managing the state of WebSocket connections. API Gateway WebSocket APIs are stateful. They handle the connection management, and you define backend integrations for specific events like `$connect`, `$disconnect`, and custom message routes (e.g., `sendMessage`).
t_step-result:
  - An HTTP API is chosen for the proxy microservice, resulting in a solution that is faster, cheaper, and easier to configure.
  - A REST API is chosen for the complex microservice, enabling the team to leverage powerful built-in features and accelerate development.
  - A WebSocket API is chosen for the chat application, providing a fully managed, scalable foundation for real-time communication.
t_summary: Not all APIs are created equal. Amazon API Gateway isn't just one service; it's a toolkit for building the right "front door" for your application. Choosing the right API type—HTTP API, REST API, or WebSocket API—is a critical architectural decision. It's the difference between a sleek, high-performance speedboat and a powerful cargo ship with all the bells and whistles. Knowing which one to choose, and when, is key to building cost-effective, scalable, and maintainable APIs.
t_case_of_use: A company is building a new set of microservices. One service needs to be a simple, high-performance proxy that passes requests directly to a Lambda function. Another service requires complex features like request validation, custom authorizers, and direct integration with other AWS services. A third service needs to support real-time, bidirectional communication for a live chat application. The goal is to choose the right API Gateway type for each use case.
t_context: The objective is to select the most appropriate and cost-effective API Gateway type for three different microservices. The priority is to balance features, performance, and cost. A key roadblock is understanding the trade-offs between the different API types. The solution involves a careful comparison of HTTP APIs, REST APIs, and WebSocket APIs.
t_insight: The choice of API Gateway type is a foundational architectural decision with long-term implications for cost, performance, and features.
t_lesson: Start with an HTTP API. If you find you need a feature that it doesn't support, then consider migrating to a REST API. This "start simple" approach often leads to the best outcome.
t_results: The company successfully launched three distinct microservices, each with a cost-effective and feature-appropriate API front door. The architecture is optimized for each specific use case.
t_thought: Are there any existing REST APIs in our organization that are only being used as simple proxies and could be migrated to cheaper, faster HTTP APIs?
t_element:
  - "[[HTTP API]] - A lightweight, low-latency, and cost-effective API type ideal for proxying requests to Lambda or HTTP backends and for building modern, OIDC/JWT-secured APIs."
  - "[[REST API]] - A powerful, feature-rich API type that supports advanced functionality like request validation, transformation, custom authorizers, and direct service integrations."
  - "[[WebSocket API]] - A stateful API type that enables real-time, bidirectional communication between clients and a backend, ideal for chat applications, live dashboards, and streaming data."
  - "[[Lambda Authorizer]] - A Lambda function that you provide to control access to your API. It can implement custom authorization logic (e.g., checking a token against a database) and is supported by both REST and HTTP APIs."
t_best_practice:
  - Prefer HTTP APIs for all new serverless workloads unless you have a specific, documented need for a feature only available in REST APIs.
  - Use the built-in logging and tracing capabilities (integration with CloudWatch and X-Ray) to monitor and debug your APIs.
t_pitfall:
  - Don't choose a REST API "just in case" you need the features later. This leads to higher costs and complexity from day one. You can always migrate from an HTTP API to a REST API if needed.
  - For WebSocket APIs, be mindful that the backend integrations are responsible for managing the connection state (e.g., storing connection IDs in DynamoDB) if you need to broadcast messages to specific clients.
---
#### The Hook (Self-awareness)

summary:: Not all APIs are created equal. Amazon API Gateway isn't just one service; it's a toolkit for building the right "front door" for your application. Choosing the right API type—HTTP API, REST API, or WebSocket API—is a critical architectural decision. It's the difference between a sleek, high-performance speedboat and a powerful cargo ship with all the bells and whistles. Knowing which one to choose, and when, is key to building cost-effective, scalable, and maintainable APIs.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A company is building a new set of microservices. One service needs to be a simple, high-performance proxy that passes requests directly to a Lambda function. Another service requires complex features like request validation, custom authorizers, and direct integration with other AWS services. A third service needs to support real-time, bidirectional communication for a live chat application. The goal is to choose the right API Gateway type for each use case.

context:: The objective is to select the most appropriate and cost-effective API Gateway type for three different microservices. The priority is to balance features, performance, and cost. A key roadblock is understanding the trade-offs between the different API types. The solution involves a careful comparison of HTTP APIs, REST APIs, and WebSocket APIs.

Workflow Steps:

  - step-description:: For the simple proxy microservice, the team evaluates HTTP APIs. They find that HTTP APIs are designed for low-latency, high-performance scenarios and are significantly cheaper than REST APIs. They offer core features like OIDC/JWT authorizers, custom domains, and VPC integrations.
  - step-traceability:: The strategic decision is to prioritize performance and cost over advanced features. Since the service only needs to proxy requests to Lambda, the extra features of a REST API would be unnecessary overhead. The choice is justified by the service's simple requirements.
  - step-result:: An HTTP API is chosen for the proxy microservice, resulting in a solution that is faster, cheaper, and easier to configure.

  - step-description:: For the complex microservice, the team evaluates REST APIs. They need features like request/response transformation, detailed request validation using JSON Schema, and direct integration with services other than Lambda (e.g., posting a message directly to SQS). REST APIs provide all of these advanced capabilities.
  - step-traceability:: The dilemma is whether the higher cost of a REST API is justified. The team determines that building these features themselves would be far more expensive and time-consuming. The advanced feature set is a business requirement, making the REST API the correct choice.
  - step-result:: A REST API is chosen for the complex microservice, enabling the team to leverage powerful built-in features and accelerate development.

  - step-description:: For the live chat application, the team evaluates WebSocket APIs. They need to maintain persistent connections with clients and allow for real-time, bidirectional message passing between the server and thousands of connected users.
  - step-traceability:: The challenge is managing the state of WebSocket connections. API Gateway WebSocket APIs are stateful. They handle the connection management, and you define backend integrations for specific events like `$connect`, `$disconnect`, and custom message routes (e.g., `sendMessage`).
  - step-result:: A WebSocket API is chosen for the chat application, providing a fully managed, scalable foundation for real-time communication.

---
#### The Resolution (Strategic Retention)

insight:: The choice of API Gateway type is a foundational architectural decision with long-term implications for cost, performance, and features.
lesson:: Start with an HTTP API. If you find you need a feature that it doesn't support, then consider migrating to a REST API. This "start simple" approach often leads to the best outcome.
results:: The company successfully launched three distinct microservices, each with a cost-effective and feature-appropriate API front door. The architecture is optimized for each specific use case.
thought:: Are there any existing REST APIs in our organization that are only being used as simple proxies and could be migrated to cheaper, faster HTTP APIs?

---
#### The Toolkit (Knowledge Application)

element:: [[HTTP API]] - A lightweight, low-latency, and cost-effective API type ideal for proxying requests to Lambda or HTTP backends and for building modern, OIDC/JWT-secured APIs.
element:: [[REST API]] - A powerful, feature-rich API type that supports advanced functionality like request validation, transformation, custom authorizers, and direct service integrations.
element:: [[WebSocket API]] - A stateful API type that enables real-time, bidirectional communication between clients and a backend, ideal for chat applications, live dashboards, and streaming data.
element:: [[Lambda Authorizer]] - A Lambda function that you provide to control access to your API. It can implement custom authorization logic (e.g., checking a token against a database) and is supported by both REST and HTTP APIs.
best_practice:: Prefer HTTP APIs for all new serverless workloads unless you have a specific, documented need for a feature only available in REST APIs.
best_practice:: Use the built-in logging and tracing capabilities (integration with CloudWatch and X-Ray) to monitor and debug your APIs.
pitfall:: Don't choose a REST API "just in case" you need the features later. This leads to higher costs and complexity from day one. You can always migrate from an HTTP API to a REST API if needed.
pitfall:: For WebSocket APIs, be mindful that the backend integrations are responsible for managing the connection state (e.g., storing connection IDs in DynamoDB) if you need to broadcast messages to specific clients.
