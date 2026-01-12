---
title: "[[Account Compromise Detection]]"
category: "[[Cloud Security Automation]]"
moc: "[[Credential Exposure Response]]"
moc_stage: Detect
moc_verb: monitor
tags:
  - "#security"
  - "#iam"
  - "#cloudwatch"
  - "#automation"
  - "#sns"
audience:
  - security-lead
  - cloud-architect
  - platform-owner
previous: "[[EventBridge Use Cases and Pricing]]"
next: "[[Multi-Account Security Automation]]"
importance: "5"
urgency: "5"
complexity: "3"
priority: 3.8
status: open
phase: draft
version: 0.1
last_review: 2025-11-10
created_date: 2025-11-10
created_time: 14:47
t_summary: Account compromise detection is the immune system of your cloud—scanning for exposed credentials and triggering automated quarantine. Like a fire alarm that activates suppression systems, AWS uses public repo scanning and anomaly detection to initiate mitigation. Are your credentials exposed or protected by automation?
t_case_of_use: A developer accidentally commits AWS access keys to a public GitHub repo. Within minutes, AWS detects the exposure and triggers a support case. How can the organization automate detection, quarantine, and notification to minimize risk and response time?
t_context: AWS scans public repositories and monitors usage anomalies. When credentials are exposed, it triggers a support case and emits CloudWatch Events. A centralized management account receives the alert. Lambda functions extract access keys, resolve IAM users, disable credentials, and notify stakeholders via SNS. IAM quarantine policies isolate compromised identities.
t_step_description:
  - Detect exposed credentials via AWS automated scanning and anomaly detection.
  - Forward event to centralized management account using EventBridge.
  - Invoke Lambda function to extract access key and resolve IAM identity.
  - Apply IAM quarantine policy and disable access key.
  - Notify stakeholders via SNS and log actions.
t_step_traceability:
  - AWS triggers support case and emits CloudWatch Event with `AWS_RISK_CREDENTIALS_EXPOSED`.
  - Member accounts use EventBridge rules to send events to shared bus.
  - Parse event payload. Use IAM APIs to identify user or role.
  - Attach restrictive policy. Use `UpdateAccessKey` to deactivate credentials.
  - Publish to SNS topic. Include event details and mitigation status.
t_step_result:
  - Immediate signal of potential compromise.
  - Centralized visibility and response coordination.
  - Targeted identification of compromised entity.
  - Immediate containment of compromised access.
  - Transparent, auditable response with alerting.
t_insight:
  - Automated detection and quarantine reduce exposure time and manual effort.
  - Centralized event routing enables scalable multi-account security.
  - IAM quarantine policies isolate threats without deleting identities.
t_lessons:
  - Use CloudWatch Events to detect credential exposure.
  - Forward events to management account for centralized response.
  - Automate mitigation with Lambda and SNS.
t_thought:
  - thought 1 How does centralized event routing improve response time and governance?
  - thought 2 What IAM actions are safest and most effective for quarantine?
  - thought 3 How can notifications be tailored for security and compliance teams?
t_element:
  - "[[AWS_RISK_CREDENTIALS_EXPOSED]] - Event triggered by AWS when credentials are exposed."
  - "[[EventBridge Rule]] - Routes events to centralized bus for processing."
  - "[[IAM Quarantine Policy]] - Restrictive policy that isolates compromised identity."
  - "[[Lambda Function]] - Automates key extraction, IAM actions, and notifications."
  - "[[SNS Topic]] - Sends alerts to security teams and logs response."
t_best_practice:
  - Use EventBridge to centralize detection across accounts.
  - Automate IAM actions to disable keys and apply quarantine.
  - Notify stakeholders and log all mitigation steps.
t_results:
  - result 1 Rapid detection and containment of credential exposure.
  - result 2 Scalable, auditable security automation across AWS accounts.
  - result 3 Reduced manual effort and improved incident response.
t_pitfall:
  - pitfall 1 Ignoring support case events delays response.
  - pitfall 2 Manually disabling keys risks human error and delay.
  - pitfall 3 Skipping notifications reduces visibility and accountability.
---

### The Hook (Self-awareness)

summary:: Account compromise detection is the immune system of your cloud—scanning for exposed credentials and triggering automated quarantine. Like a fire alarm that activates suppression systems, AWS uses public repo scanning and anomaly detection to initiate mitigation. Are your credentials exposed or protected by automation?

---

### The Core Story (Structured-critical Thinking)

case_of_use:: A developer accidentally commits AWS access keys to a public GitHub repo. Within minutes, AWS detects the exposure and triggers a support case. How can the organization automate detection, quarantine, and notification to minimize risk and response time?

context:: AWS scans public repositories and monitors usage anomalies. When credentials are exposed, it triggers a support case and emits CloudWatch Events. A centralized management account receives the alert. Lambda functions extract access keys, resolve IAM users, disable credentials, and notify stakeholders via SNS. IAM quarantine policies isolate compromised identities.

**Workflow Steps:**

step_description:: Detect exposed credentials via AWS automated scanning and anomaly detection.
step_traceability:: AWS triggers support case and emits CloudWatch Event with `AWS_RISK_CREDENTIALS_EXPOSED`.
step_result:: Immediate signal of potential compromise.

step_description:: Forward event to centralized management account using EventBridge.
step_traceability:: Member accounts use EventBridge rules to send events to shared bus.
step_result:: Centralized visibility and response coordination.

step_description:: Invoke Lambda function to extract access key and resolve IAM identity.
step_traceability:: Parse event payload. Use IAM APIs to identify user or role.
step_result:: Targeted identification of compromised entity.

step_description:: Apply IAM quarantine policy and disable access key.
step_traceability:: Attach restrictive policy. Use `UpdateAccessKey` to deactivate credentials.
step_result:: Immediate containment of compromised access.

step_description:: Notify stakeholders via SNS and log actions.
step_traceability:: Publish to SNS topic. Include event details and mitigation status.
step_result:: Transparent, auditable response with alerting.

---

### The Resolution (Strategic Retention)

insight:: Automated detection and quarantine reduce exposure time and manual effort.
insight:: Centralized event routing enables scalable multi-account security.
insight:: IAM quarantine policies isolate threats without deleting identities.

lessons:: Use CloudWatch Events to detect credential exposure.
lessons:: Forward events to management account for centralized response.
lessons:: Automate mitigation with Lambda and SNS.

thought:: thought 1 How does centralized event routing improve response time and governance?
thought:: thought 2 What IAM actions are safest and most effective for quarantine?
thought:: thought 3 How can notifications be tailored for security and compliance teams?

---

### The Toolkit (Knowledge Application)

element:: [[AWS_RISK_CREDENTIALS_EXPOSED]] - Event triggered by AWS when credentials are exposed.
element:: [[EventBridge Rule]] - Routes events to centralized bus for processing.
element:: [[IAM Quarantine Policy]] - Restrictive policy that isolates compromised identity.
element:: [[Lambda Function]] - Automates key extraction, IAM actions, and notifications.
element:: [[SNS Topic]] - Sends alerts to security teams and logs response.

best_practice:: Use EventBridge to centralize detection across accounts.
best_practice:: Automate IAM actions to disable keys and apply quarantine.
best_practice:: Notify stakeholders and log all mitigation steps.

results:: result 1 Rapid detection and containment of credential exposure.
results:: result 2 Scalable, auditable security automation across AWS accounts.
results:: result 3 Reduced manual effort and improved incident response.

pitfall:: pitfall 1 Ignoring support case events delays response.
pitfall:: pitfall 2 Manually disabling keys risks human error and delay.
pitfall:: pitfall 3 Skipping notifications reduces visibility and accountability.

---
