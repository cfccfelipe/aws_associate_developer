---
title: "[[AWS Config Organization Aggregator]]"
category: "[[AWS Security, Identity and Governance]]"
moc: "[[AWS Governance and Multi-Account]]"
moc_stage: "Operate"
moc_verb: "monitor"
tags: ["#topic", "#awsconfig", "#organizationaggregator", "#governance", "#multiaccount"]
audience: ["Cloud Security Architect", "Compliance Officer", "Platform Engineer"]
previous: "[[Delegated Administrator AWS]]"
next: "[[Centralized Logging AWS]]"
importance: "5"
urgency: "3"
complexity: "3"
priority: 3.2
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-09-08"
created_date: "2025-09-07"
created_time: "09:40"
---
#### The Hook (Self-awareness)

summary:: An AWS Config Organization Aggregator collects AWS Config data from all accounts in an AWS Organization (or selected accounts) and consolidates it into a central aggregator account. This requires enabling trusted access between AWS Config and AWS Organizations, and optionally designating a Delegated Administrator AWS for AWS Config. Aggregated data can be queried using AWS Config advanced queries, enabling cross-account, cross-region compliance checks and inventory reporting.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A compliance team needs to view compliance status for AWS Config rules across all accounts, maintain a unified inventory of AWS resources, provide auditors with a single-pane-of-glass view of configuration history, and identify misconfigurations across accounts and regions.

context:: The main challenge is managing large volumes of configuration data across many accounts and regions, ensuring all accounts have AWS Config enabled and properly configured, and coordinating rule updates across the organization. Key decisions involve whether to aggregate from all accounts or a subset, and choosing between all regions or specific regions for aggregation. The central judgment is determining whether the management account or a delegated administrator should host the aggregator.

Workflow Steps:

  - step-description:: Allow AWS Config to integrate with AWS Organizations.
  - step-traceability:: Linked to AWS Organizations setup.
  - step-result:: AWS Config can access data from all member accounts.

  - step-description:: Choose the account (management or delegated admin) to host the aggregator.
  - step-traceability:: Linked to governance plan.
  - step-result:: Aggregator account ready to receive data.

  - step-description:: Configure organization aggregation source in AWS Config.
  - step-traceability:: Linked to AWS Config configuration.
  - step-result:: Aggregator begins collecting data.

  - step-description:: Aggregate data from all supported AWS regions.
  - step-traceability:: Linked to AWS Config settings.
  - step-result:: No regional blind spots.

  - step-description:: Use advanced queries to analyze aggregated data.
  - step-traceability:: Linked to compliance reporting.
  - step-result:: Actionable insights from organization-wide data.

---
#### The Resolution (Strategic Retention)

insight:: 1. Organization aggregators provide a unified view of configuration and compliance.
insight:: 2. Trusted access and proper permissions are prerequisites.
insight:: 3. Advanced queries enable powerful cross-account analysis.

lessons:: 1. Centralized compliance data is essential for effective governance in a multi-account environment.
lessons:: 2. A well-configured aggregator can significantly reduce the effort required for audits and compliance checks.
lessons:: 3. The ability to query across accounts and regions is a powerful tool for identifying and remediating security risks.

results:: 1. Centralized, organization-wide visibility into AWS resource configurations.
results:: 2. Improved compliance monitoring and faster audit readiness.
results:: 3. Enhanced ability to detect and remediate misconfigurations.

thought:: 1. How can we automate the remediation of non-compliant resources identified by the aggregator?
thought:: 2. What are the cost implications of enabling AWS Config and the organization aggregator in a large environment?
thought:: 3. How can we integrate the data from the aggregator with our existing SIEM solution?

---
#### The Toolkit (Knowledge Application)

element:: [[Aggregator Account]] – The account where AWS Config collects and stores aggregated data.
element:: [[Organization Aggregation Source]] – Configuration to pull data from all accounts in an AWS Organization.
element:: [[Account Aggregation Source]] – Configuration to pull data from specific accounts.
element:: [[Trusted Access]] – Required to integrate AWS Config with AWS Organizations.
element:: [[Delegated Administrator]] – Optional account designated to manage AWS Config for the organization.
element:: [[All Regions or Specific Regions]] – Option to aggregate data from all supported Regions or a subset.
element:: [[Advanced Queries]] – SQL-like queries to analyze aggregated configuration data.
element:: [[Compliance View]] – Organization-wide compliance reporting for AWS Config rules.
element:: [[Terraform Support]] – Resource type `aws_config_configuration_aggregator` for IaC provisioning.

best_practice:: 1. Use a dedicated compliance or audit account as the aggregator.
best_practice:: 2. Enable aggregation from all regions to avoid blind spots.
best_practice:: 3. Regularly review and update AWS Config rules for organization-wide relevance.
best_practice:: 4. Restrict access to aggregator data to authorized compliance and security teams.

pitfall:: 1. Not enabling trusted access before creating the aggregator.
pitfall:: 2. Aggregating from only some regions, leaving gaps in compliance data.
pitfall:: 3. Over-permissive access to aggregated data.
---