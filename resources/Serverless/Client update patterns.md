---
title: "[[Client update patterns]]"
category: "[[API design]]"
moc: "[[Async client feedback]]"
moc_stage: Plan
moc_verb: explore
tags:
  - "#topic"
  - "#clientupdates"
  - "#async"
  - "#aws"
audience:
  - frontend developers
  - backend engineers
  - cloud architects
previous: "[[Step Functions orchestration]]"
next: "[[Messaging vs streaming]]"
importance: "4"
urgency: "4"
complexity: "3"
priority: 3.2
status: open
phase: draft
version: 0.1
last_review: 2025-11-23
created_date: 2025-11-23
created_time: 08:02
t_summary: "Client update patterns define how systems communicate progress or results back to users. Imagine waiting for a package: you can check the tracking site (polling), receive a text when it ships (webhook), or watch its location live (WebSocket). Reflect: are your applications designed to keep clients informed in the most efficient way?"
t_case_of_use: A healthcare app needs to notify patients when lab results are ready, but results can take minutes to hours. How can the app keep patients updated without wasting resources or leaving them uninformed?
t_context: "The app must balance responsiveness, cost, and user experience. Risks include frustrated patients, wasted compute cycles, and missed notifications. Stakeholders: developers, patients, healthcare providers. Tools: API Gateway, SNS, WebSocket APIs, Lambda. Guiding question: which client update pattern best balances efficiency and user experience?"
t_step_description:
  - Implement client polling for simple, low-frequency updates.
  - Use webhooks for push-based updates.
  - Deploy WebSocket APIs for real-time communication.
  - Align pattern with trust model and workload.
t_step_traceability:
  - Clients periodically request status; easy to implement but adds latency and cost.
  - SNS or API Gateway triggers notify clients when events occur.
  - Persistent connections allow bidirectional updates; ideal for live dashboards or chat.
  - Polling suits internal apps; webhooks for external partners; WebSockets for real-time UX.
t_step_result:
  - Basic visibility with minimal backend complexity.
  - Efficient, timely updates without client polling.
  - Rich, interactive client experience.
  - Optimal balance of cost, performance, and usability.
t_insight:
  - Polling is simple but inefficient for frequent updates.
  - Webhooks provide efficient push notifications.
  - WebSockets enable real-time, bidirectional communication.
t_lessons:
  - Match update pattern to workload and trust model.
  - Use WebSockets for interactive, latency-sensitive applications.
  - Avoid excessive polling to reduce cost and latency.
t_thought:
  - Which of your applications rely on polling that could be replaced with push updates?
  - How can WebSockets improve user experience in your systems?
  - What trust considerations affect your choice of update pattern?
t_element:
  - "[[Polling]] - Clients request status periodically."
  - "[[Webhook]] - Server pushes updates via SNS/API Gateway."
  - "[[WebSocket API]] - Persistent bidirectional communication."
  - "[[Trust model]] - Determines which pattern suits internal vs external clients."
  - "[[Latency sensitivity]] - Guides choice of update mechanism."
t_best_practice:
  - Use polling only for simple, low-frequency updates.
  - Implement webhooks for efficient push notifications.
  - Deploy WebSockets for real-time, interactive applications.
t_results:
  - Improved client communication and user experience.
  - Reduced backend load and cost.
  - Real-time visibility for latency-sensitive workloads.
t_pitfall:
  - Overusing polling, leading to wasted resources.
  - Failing to secure webhook endpoints.
  - Misusing WebSockets for workloads that don’t require real-time updates.
---

### The Hook (Self-awareness)

summary:: Client update patterns define how systems communicate progress or results back to users. Imagine waiting for a package: you can check the tracking site (polling), receive a text when it ships (webhook), or watch its location live (WebSocket). Reflect: are your applications designed to keep clients informed in the most efficient way?

---

### The Core Story (Structured-critical Thinking)

case_of_use:: A healthcare app needs to notify patients when lab results are ready, but results can take minutes to hours. How can the app keep patients updated without wasting resources or leaving them uninformed?

context:: The app must balance responsiveness, cost, and user experience. Risks include frustrated patients, wasted compute cycles, and missed notifications. Stakeholders: developers, patients, healthcare providers. Tools: API Gateway, SNS, WebSocket APIs, Lambda. Guiding question: which client update pattern best balances efficiency and user experience?

**Workflow Steps:**

step_description:: Implement client polling for simple, low-frequency updates.  
step_traceability:: Clients periodically request status; easy to implement but adds latency and cost.  
step_result:: Basic visibility with minimal backend complexity.

step_description:: Use webhooks for push-based updates.  
step_traceability:: SNS or API Gateway triggers notify clients when events occur.  
step_result:: Efficient, timely updates without client polling.

step_description:: Deploy WebSocket APIs for real-time communication.  
step_traceability:: Persistent connections allow bidirectional updates; ideal for live dashboards or chat.  
step_result:: Rich, interactive client experience.

step_description:: Align pattern with trust model and workload.  
step_traceability:: Polling suits internal apps; webhooks for external partners; WebSockets for real-time UX.  
step_result:: Optimal balance of cost, performance, and usability.

---

### The Resolution (Strategic Retention)

insight:: Polling is simple but inefficient for frequent updates.  
insight:: Webhooks provide efficient push notifications.  
insight:: WebSockets enable real-time, bidirectional communication.  

lessons:: Match update pattern to workload and trust model.  
lessons:: Use WebSockets for interactive, latency-sensitive applications.  
lessons:: Avoid excessive polling to reduce cost and latency.  

thought:: Which of your applications rely on polling that could be replaced with push updates?  
thought:: How can WebSockets improve user experience in your systems?  
thought:: What trust considerations affect your choice of update pattern?  

---

### The Toolkit (Knowledge Application)

element:: [[Polling]] - Clients request status periodically.  
element:: [[Webhook]] - Server pushes updates via SNS/API Gateway.  
element:: [[WebSocket API]] - Persistent bidirectional communication.  
element:: [[Trust model]] - Determines which pattern suits internal vs external clients.  
element:: [[Latency sensitivity]] - Guides choice of update mechanism.  

best_practice:: Use polling only for simple, low-frequency updates.  
best_practice:: Implement webhooks for efficient push notifications.  
best_practice:: Deploy WebSockets for real-time, interactive applications.  

results:: Improved client communication and user experience.  
results:: Reduced backend load and cost.  
results:: Real-time visibility for latency-sensitive workloads.  

pitfall:: Overusing polling, leading to wasted resources.  
pitfall:: Failing to secure webhook endpoints.  
pitfall:: Misusing WebSockets for workloads that don’t require real-time updates.  

---
