---
title: "[[Health & Advisor]]"
category: "[[Cloud governance]]"
moc: "[[Observability & events]]"
moc_stage: Operate
moc_verb: monitor
tags:
  - "#topic"
  - "#governance"
  - "#health"
  - "#trusted-advisor"
audience:
  - cloud-admin
  - sre
  - security-analyst
previous: "[[EventBridge patterns]]"
next: "[[CI/CD toolchain]]"
importance: "4"
urgency: "5"
complexity: "3"
priority: 3.5
status: open
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - The team enables Trusted Advisor and AWS Health for their entire AWS Organization. They configure these services to send all findings and events to the EventBridge bus in a central security account.
  - The team creates an EventBridge rule that filters for high-severity AWS Health events, such as an EC2 instance degradation that impacts one of their production accounts. The rule's target is an SNS topic that sends a notification to the on-call SRE team's PagerDuty channel.
  - The team creates another EventBridge rule that filters for specific, high-priority Trusted Advisor findings. For example, it looks for the "S3 Bucket Permissions" check where the status is `ERROR` (indicating a publicly accessible bucket).
  - All findings (both health events and Trusted Advisor checks) are also routed to a central S3 bucket via an EventBridge rule with an Amazon Kinesis Data Firehose target. This data is then cataloged by AWS Glue and made queryable with Amazon Athena.
t_step-traceability:
  - The strategic decision is to centralize all governance-related events into a single, dedicated security account. This provides a single pane of glass for monitoring and response and ensures that individual account owners cannot ignore or disable these critical alerts.
  - The challenge is to filter out the noise and only alert on what truly matters. The EventBridge rule uses content filtering to match on specific event fields, like `eventTypeCategory = 'issue'` and `awsAccount = 'prod-account-id'`, ensuring that the SRE team is only paged for actionable, high-impact events.
  - The dilemma is whether to just notify or to automatically remediate. For a critical finding like a public S3 bucket, the team configures the rule to trigger a Lambda function. This function immediately applies a private Access Control List (ACL) to the bucket, instantly fixing the security vulnerability.
  - The system must provide a long-term audit trail for compliance. By creating this data lake of governance findings, the team can now run historical queries to track remediation SLAs, identify common misconfigurations, and generate reports for security audits.
t_step-result:
  - A unified stream of all health events and Trusted Advisor findings from across the organization is now available on a central event bus.
  - The operations team is now automatically notified within seconds of a critical AWS service issue affecting their production environment.
  - Critical security misconfigurations are now automatically remediated in near real-time, significantly reducing the organization's risk exposure.
  - A complete, queryable, long-term record of all governance-related events is created, providing deep insights and supporting compliance requirements.
t_summary: What if you had a team of AWS experts working for you 24/7, monitoring your environment for risks and opportunities? That's the power of AWS Health and Trusted Advisor. AWS Health is your personal informant, alerting you to service events or planned changes that could impact your resources. Trusted Advisor is your personal consultant, proactively scanning your environment and providing best-practice recommendations to improve cost, performance, and security. Together, they provide a vital layer of automated governance.
t_case_of_use: A cloud operations team is responsible for the governance and security of a large, multi-account AWS organization. They are concerned about missing critical AWS service health events and want to ensure that all development teams are adhering to best practices for security and cost optimization. The goal is to create an automated system to ingest, route, and act upon findings from AWS Health and Trusted Advisor.
t_context: The primary objective is to establish a proactive governance and monitoring framework across the entire AWS organization. The priorities are timely awareness of operational issues, automated detection of best-practice deviations, and centralized visibility for the governance team. A key roadblock is the decentralized nature of these alerts, which occur in individual accounts. The solution will use EventBridge to centralize all findings and automate responses.
t_insight: Proactive governance is not about manual checklists; it's about building an automated, event-driven system that detects and responds to risks at machine speed.
t_lesson: Use EventBridge to transform AWS Health and Trusted Advisor from passive reporting tools into an active, automated governance engine.
t_results: The cloud operations team gained real-time visibility into the health and security posture of their entire AWS Organization. Critical issues are now alerted and remediated automatically, and they have a rich data source for compliance and trend analysis.
t_thought: How can we enrich the findings from Trusted Advisor with our own internal context (e.g., application owner, cost center) as they flow through the event bus to make them even more actionable?
t_element:
  - "[[AWS Health]] - Provides ongoing visibility into your resource performance and the availability of your AWS services and accounts. It reports on service events and planned changes."
  - "[[AWS Trusted Advisor]] - An online tool that provides you real-time guidance to help you provision your resources following AWS best practices across five categories: cost optimization, performance, security, fault tolerance, and service limits."
  - "[[EventBridge Integration]] - Both AWS Health and Trusted Advisor can send their findings as events to Amazon EventBridge, allowing you to build automated workflows in response to them."
  - "[[Automated Remediation]] - The practice of using services like Lambda or AWS Systems Manager to automatically fix misconfigurations or respond to events without human intervention."
t_best_practice:
  - In a multi-account setup, always aggregate Health and Trusted Advisor findings into a central security or operations account. This is a foundational pattern for centralized governance.
  - Don't just alert on findings; annotate them with risk levels and track the remediation progress. Use tags or a simple database to maintain the state and ownership of each finding.
t_pitfall:
  - Turning on auto-remediation for every type of finding can be dangerous. Start with a few, high-confidence, high-impact rules (like fixing public S3 buckets) and expand gradually. For less critical findings, it's often better to notify the resource owner and give them a deadline to fix it themselves.
  - Ignoring `INFORMATION`-level AWS Health events can be a mistake. While they may not be service-impacting issues, they often contain important information about planned maintenance or minor changes that you should be aware of.
---
#### The Hook (Self-awareness)

summary:: What if you had a team of AWS experts working for you 24/7, monitoring your environment for risks and opportunities? That's the power of AWS Health and Trusted Advisor. AWS Health is your personal informant, alerting you to service events or planned changes that could impact your resources. Trusted Advisor is your personal consultant, proactively scanning your environment and providing best-practice recommendations to improve cost, performance, and security. Together, they provide a vital layer of automated governance.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A cloud operations team is responsible for the governance and security of a large, multi-account AWS organization. They are concerned about missing critical AWS service health events and want to ensure that all development teams are adhering to best practices for security and cost optimization. The goal is to create an automated system to ingest, route, and act upon findings from AWS Health and Trusted Advisor.

context:: The primary objective is to establish a proactive governance and monitoring framework across the entire AWS organization. The priorities are timely awareness of operational issues, automated detection of best-practice deviations, and centralized visibility for the governance team. A key roadblock is the decentralized nature of these alerts, which occur in individual accounts. The solution will use EventBridge to centralize all findings and automate responses.

Workflow Steps:

  - step-description:: The team enables Trusted Advisor and AWS Health for their entire AWS Organization. They configure these services to send all findings and events to the EventBridge bus in a central security account.
  - step-traceability:: The strategic decision is to centralize all governance-related events into a single, dedicated security account. This provides a single pane of glass for monitoring and response and ensures that individual account owners cannot ignore or disable these critical alerts.
  - step-result:: A unified stream of all health events and Trusted Advisor findings from across the organization is now available on a central event bus.

  - step-description:: The team creates an EventBridge rule that filters for high-severity AWS Health events, such as an EC2 instance degradation that impacts one of their production accounts. The rule's target is an SNS topic that sends a notification to the on-call SRE team's PagerDuty channel.
  - step-traceability:: The challenge is to filter out the noise and only alert on what truly matters. The EventBridge rule uses content filtering to match on specific event fields, like `eventTypeCategory = 'issue'` and `awsAccount = 'prod-account-id'`, ensuring that the SRE team is only paged for actionable, high-impact events.
  - step-result:: The operations team is now automatically notified within seconds of a critical AWS service issue affecting their production environment.

  - step-description:: The team creates another EventBridge rule that filters for specific, high-priority Trusted Advisor findings. For example, it looks for the "S3 Bucket Permissions" check where the status is `ERROR` (indicating a publicly accessible bucket).
  - step-traceability:: The dilemma is whether to just notify or to automatically remediate. For a critical finding like a public S3 bucket, the team configures the rule to trigger a Lambda function. This function immediately applies a private Access Control List (ACL) to the bucket, instantly fixing the security vulnerability.
  - step-result:: Critical security misconfigurations are now automatically remediated in near real-time, significantly reducing the organization's risk exposure.

  - step-description:: All findings (both health events and Trusted Advisor checks) are also routed to a central S3 bucket via an EventBridge rule with an Amazon Kinesis Data Firehose target. This data is then cataloged by AWS Glue and made queryable with Amazon Athena.
  - step-traceability:: The system must provide a long-term audit trail for compliance. By creating this data lake of governance findings, the team can now run historical queries to track remediation SLAs, identify common misconfigurations, and generate reports for security audits.
  - step-result:: A complete, queryable, long-term record of all governance-related events is created, providing deep insights and supporting compliance requirements.

---
#### The Resolution (Strategic Retention)

insight:: Proactive governance is not about manual checklists; it's about building an automated, event-driven system that detects and responds to risks at machine speed.
lesson:: Use EventBridge to transform AWS Health and Trusted Advisor from passive reporting tools into an active, automated governance engine.
results:: The cloud operations team gained real-time visibility into the health and security posture of their entire AWS Organization. Critical issues are now alerted and remediated automatically, and they have a rich data source for compliance and trend analysis.
thought:: How can we enrich the findings from Trusted Advisor with our own internal context (e.g., application owner, cost center) as they flow through the event bus to make them even more actionable?

---
#### The Toolkit (Knowledge Application)

element:: [[AWS Health]] - Provides ongoing visibility into your resource performance and the availability of your AWS services and accounts. It reports on service events and planned changes.
element:: [[AWS Trusted Advisor]] - An online tool that provides you real-time guidance to help you provision your resources following AWS best practices across five categories: cost optimization, performance, security, fault tolerance, and service limits.
element:: [[EventBridge Integration]] - Both AWS Health and Trusted Advisor can send their findings as events to Amazon EventBridge, allowing you to build automated workflows in response to them.
element:: [[Automated Remediation]] - The practice of using services like Lambda or AWS Systems Manager to automatically fix misconfigurations or respond to events without human intervention.
best_practice:: In a multi-account setup, always aggregate Health and Trusted Advisor findings into a central security or operations account. This is a foundational pattern for centralized governance.
best_practice:: Don't just alert on findings; annotate them with risk levels and track the remediation progress. Use tags or a simple database to maintain the state and ownership of each finding.
pitfall:: Turning on auto-remediation for every type of finding can be dangerous. Start with a few, high-confidence, high-impact rules (like fixing public S3 buckets) and expand gradually. For less critical findings, it's often better to notify the resource owner and give them a deadline to fix it themselves.
pitfall:: Ignoring `INFORMATION`-level AWS Health events can be a mistake. While they may not be service-impacting issues, they often contain important information about planned maintenance or minor changes that you should be aware of.
