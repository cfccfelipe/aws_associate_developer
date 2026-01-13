---
title: "[[CloudWatch observability]]"
category: "[[Monitoring]]"
moc: "[[Observability & events]]"
moc_stage: Operate
moc_verb: monitor
tags:
  - "#topic"
  - "#cloudwatch"
  - "#observability"
  - "#monitoring"
audience:
  - sre
  - devops-engineer
  - developer
previous: "[[Fargate profiles]]"
next: "[[EventBridge patterns]]"
importance: "5"
urgency: "5"
complexity: "2"
priority: 3.7
status: open
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - First, the team ensures the application is emitting structured logs in JSON format. Each log entry includes important contextual fields like `traceId`, `userId`, and `orderId`. The CloudWatch Agent is installed on the EC2 instances to automatically collect these logs and send them to a CloudWatch Log Group.
  - The team identifies the key performance indicators (KPIs) for their service, such as request latency, error rate, and queue depth. The application is instrumented to publish these as custom metrics to CloudWatch using the `PutMetricData` API. For example, they publish a `SuccessfulCheckout` metric for every completed order.
  - The team creates a CloudWatch Alarm that monitors the 99th percentile (p99) latency of their service's API. If the p99 latency exceeds 500ms for more than 5 minutes, the alarm enters an `ALARM` state.
  - Finally, the team builds a comprehensive CloudWatch Dashboard. The dashboard includes graphs for the key metrics, a table showing the latest high-severity alarms, and several Logs Insights queries that display the most recent error logs and a summary of the slowest API calls.
t_step-traceability:
  - The strategic decision is to enforce structured logging. This transforms logs from simple text into a queryable database. Instead of `grep`-ing through files, the team can now use CloudWatch Logs Insights to run powerful, SQL-like queries to find specific errors or trace the journey of a single request across multiple services.
  - The challenge is to distinguish between standard metrics and business-level metrics. By creating custom metrics, the team can monitor not just the health of the infrastructure, but the health of the business process itself.
  - "The dilemma is what action to take when an alarm fires. The alarm is configured with two actions: first, it sends a notification to the team's PagerDuty channel via an SNS topic. Second, it triggers an AWS Systems Manager automation document that could, for example, capture a thread dump from the application servers for later analysis."
  - The system must provide a single pane of glass for visibility. The dashboard consolidates all the relevant telemetry data into one place, giving the on-call engineer a complete, at-a-glance view of the service's health, dramatically reducing the time it takes to diagnose a problem.
t_step-result:
  - All application logs are centralized and indexed, enabling powerful forensic analysis.
  - A set of high-signal custom metrics is available in CloudWatch, providing a clear view of the service's performance.
  - A fully automated detection and response mechanism is in place, alerting the team to issues and gathering diagnostic data before a human even logs in.
  - The team has a shared, real-time view of the system's health, enabling faster troubleshooting and collaborative incident response.
t_summary: In the cloud, you can't fix what you can't see. Observability is the art of making your system understandable from the outside, and Amazon CloudWatch is your all-in-one toolkit. It's not just a collection of logs and metrics; it's a centralized nervous system for your application that lets you see, understand, and react to its behavior in real-time. It transforms you from a reactive firefighter into a proactive systems scientist.
t_case_of_use: An SRE team is responsible for a critical microservice that has been experiencing intermittent performance degradation. When an issue occurs, the team has to manually SSH into servers, sift through disorganized log files, and try to correlate metrics from different tools. This process is slow and inefficient. The goal is to build a comprehensive observability solution using CloudWatch to enable proactive monitoring and rapid troubleshooting.
t_context: "The primary objective is to gain deep, real-time visibility into the health and performance of a critical application. The priorities are centralized data collection, powerful analytics, and automated alerting. A key roadblock is the sheer volume of telemetry data (logs, metrics, traces) and making sense of it. The solution involves leveraging the core pillars of CloudWatch: Logs, Metrics, and Alarms."
t_insight: Observability is more than just monitoring; it's about having the data and tools to ask arbitrary questions about your system without having to know ahead of time what you wanted to ask.
t_lesson: Structured logs are a superpower. They turn your logs from a liability into a rich, queryable dataset for debugging and analysis.
t_results: The SRE team reduced their mean time to resolution (MTTR) for incidents by 75%. They now catch most issues proactively via automated alarms before they impact customers.
t_thought: Now that we have a solid foundation of logs and metrics, how can we incorporate distributed tracing with AWS X-Ray to get an end-to-end view of a request as it flows through multiple microservices?
t_element:
  - "[[CloudWatch Logs]] - A centralized service to collect, monitor, and analyze log files from all your AWS resources, applications, and on-premises servers."
  - "[[CloudWatch Metrics]] - A time-series database that stores performance data. AWS services publish metrics here, and you can publish your own custom metrics."
  - "[[CloudWatch Alarms]] - A feature that watches a single metric over a time period you specify and performs one or more actions based on the value of the metric relative to a given threshold."
  - "[[CloudWatch Dashboards]] - Customizable home pages in the CloudWatch console that you can use to monitor your resources in a single view."
  - "[[CloudWatch Logs Insights]] - A powerful, interactive query language for searching and analyzing your log data in CloudWatch Logs."
t_best_practice:
  - Enrich your logs with as much context as possible at write time (e.g., trace IDs, user IDs, application version). This makes them exponentially more valuable for debugging later.
  - Set alarms on high-percentile metrics (e.g., p95, p99) rather than averages. Averages can hide significant outlier latency that is affecting a subset of your users.
t_pitfall:
  - A common mistake is only monitoring system-level metrics like CPU and memory. These are important, but they don't tell you if your application is actually working correctly. Create custom application-level and business-level metrics.
  - Sending excessive, low-signal logs to CloudWatch can become very expensive. Use appropriate log levels (`INFO`, `WARN`, `ERROR`) in your application and configure your CloudWatch Agent to filter out `DEBUG`-level logs in production.
---
#### The Hook (Self-awareness)

summary:: In the cloud, you can't fix what you can't see. Observability is the art of making your system understandable from the outside, and Amazon CloudWatch is your all-in-one toolkit. It's not just a collection of logs and metrics; it's a centralized nervous system for your application that lets you see, understand, and react to its behavior in real-time. It transforms you from a reactive firefighter into a proactive systems scientist.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: An SRE team is responsible for a critical microservice that has been experiencing intermittent performance degradation. When an issue occurs, the team has to manually SSH into servers, sift through disorganized log files, and try to correlate metrics from different tools. This process is slow and inefficient. The goal is to build a comprehensive observability solution using CloudWatch to enable proactive monitoring and rapid troubleshooting.

context:: The primary objective is to gain deep, real-time visibility into the health and performance of a critical application. The priorities are centralized data collection, powerful analytics, and automated alerting. A key roadblock is the sheer volume of telemetry data (logs, metrics, traces) and making sense of it. The solution involves leveraging the core pillars of CloudWatch: Logs, Metrics, and Alarms.

Workflow Steps:

  - step-description:: First, the team ensures the application is emitting structured logs in JSON format. Each log entry includes important contextual fields like `traceId`, `userId`, and `orderId`. The CloudWatch Agent is installed on the EC2 instances to automatically collect these logs and send them to a CloudWatch Log Group.
  - step-traceability:: The strategic decision is to enforce structured logging. This transforms logs from simple text into a queryable database. Instead of `grep`-ing through files, the team can now use CloudWatch Logs Insights to run powerful, SQL-like queries to find specific errors or trace the journey of a single request across multiple services.
  - step-result:: All application logs are centralized and indexed, enabling powerful forensic analysis.

  - step-description:: The team identifies the key performance indicators (KPIs) for their service, such as request latency, error rate, and queue depth. The application is instrumented to publish these as custom metrics to CloudWatch using the `PutMetricData` API. For example, they publish a `SuccessfulCheckout` metric for every completed order.
  - step-traceability:: The challenge is to distinguish between standard metrics and business-level metrics. By creating custom metrics, the team can monitor not just the health of the infrastructure, but the health of the business process itself.
  - step-result:: A set of high-signal custom metrics is available in CloudWatch, providing a clear view of the service's performance.

  - step-description:: The team creates a CloudWatch Alarm that monitors the 99th percentile (p99) latency of their service's API. If the p99 latency exceeds 500ms for more than 5 minutes, the alarm enters an `ALARM` state.
  - step-traceability:: The dilemma is what action to take when an alarm fires. The alarm is configured with two actions: first, it sends a notification to the team's PagerDuty channel via an SNS topic. Second, it triggers an AWS Systems Manager automation document that could, for example, capture a thread dump from the application servers for later analysis.
  - step-result:: A fully automated detection and response mechanism is in place, alerting the team to issues and gathering diagnostic data before a human even logs in.

  - step-description:: Finally, the team builds a comprehensive CloudWatch Dashboard. The dashboard includes graphs for the key metrics, a table showing the latest high-severity alarms, and several Logs Insights queries that display the most recent error logs and a summary of the slowest API calls.
  - step-traceability:: The system must provide a single pane of glass for visibility. The dashboard consolidates all the relevant telemetry data into one place, giving the on-call engineer a complete, at-a-glance view of the service's health, dramatically reducing the time it takes to diagnose a problem.
  - step-result:: The team has a shared, real-time view of the system's health, enabling faster troubleshooting and collaborative incident response.

---
#### The Resolution (Strategic Retention)

insight:: Observability is more than just monitoring; it's about having the data and tools to ask arbitrary questions about your system without having to know ahead of time what you wanted to ask.
lesson:: Structured logs are a superpower. They turn your logs from a liability into a rich, queryable dataset for debugging and analysis.
results:: The SRE team reduced their mean time to resolution (MTTR) for incidents by 75%. They now catch most issues proactively via automated alarms before they impact customers.
thought:: Now that we have a solid foundation of logs and metrics, how can we incorporate distributed tracing with AWS X-Ray to get an end-to-end view of a request as it flows through multiple microservices?

---
#### The Toolkit (Knowledge Application)

element:: [[CloudWatch Logs]] - A centralized service to collect, monitor, and analyze log files from all your AWS resources, applications, and on-premises servers.
element:: [[CloudWatch Metrics]] - A time-series database that stores performance data. AWS services publish metrics here, and you can publish your own custom metrics.
element:: [[CloudWatch Alarms]] - A feature that watches a single metric over a time period you specify and performs one or more actions based on the value of the metric relative to a given threshold.
element:: [[CloudWatch Dashboards]] - Customizable home pages in the CloudWatch console that you can use to monitor your resources in a single view.
element:: [[CloudWatch Logs Insights]] - A powerful, interactive query language for searching and analyzing your log data in CloudWatch Logs.
best_practice:: Enrich your logs with as much context as possible at write time (e.g., trace IDs, user IDs, application version). This makes them exponentially more valuable for debugging later.
best_practice:: Set alarms on high-percentile metrics (e.g., p95, p99) rather than averages. Averages can hide significant outlier latency that is affecting a subset of your users.
pitfall:: A common mistake is only monitoring system-level metrics like CPU and memory. These are important, but they don't tell you if your application is actually working correctly. Create custom application-level and business-level metrics.
pitfall:: Sending excessive, low-signal logs to CloudWatch can become very expensive. Use appropriate log levels (`INFO`, `WARN`, `ERROR`) in your application and configure your CloudWatch Agent to filter out `DEBUG`-level logs in production.
