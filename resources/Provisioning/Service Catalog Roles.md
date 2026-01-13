---
title: "[[Service Catalog Roles]]"
category: "[[Cloud Governance]]"
moc: "[[CloudFormation Governance Cycle]]"
moc_stage: "Plan"
moc_verb: "map"
tags: ["#topic", "#servicecatalog", "#governance", "#roles"]
audience: ["Cloud Architect", "Compliance Officer", "IT Manager"]
previous: "[[Template Validation Issues]]"
next: "[[Catalog Lifecycle Management]]"
importance: "5"
urgency: "3"
complexity: "3"
priority: 3.2
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-09-22"
created_date: "2025-09-22"
created_time: "17:05"
---
#### The Hook (Self-awareness)

summary:: By separating administrator and end-user roles, Service Catalog enforces compliance, prevents unauthorized access, and enables secure, scalable infrastructure provisioning. Service Catalog roles are like traffic controllers, ensuring only authorized pilots can launch approved flights.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A financial institution needs to allow developers to launch infrastructure without giving them direct access to sensitive AWS services.

context:: Developers request more flexibility than the catalog allows. We can expand portfolios with additional approved templates, or grant limited direct access with strict monitoring. Portfolios maintain compliance; direct access increases agility but risks drift. The main question is how do you balance developer autonomy with organizational compliance?

Workflow Steps:

  - step-description:: The administrator creates a portfolio of approved CloudFormation templates.
  - step-traceability:: Decision to enforce compliance by limiting templates to corporate standards.
  - step-result:: A curated catalog of compliant infrastructure products.

  - step-description:: The administrator defines launch constraints and IAM permissions.
  - step-traceability:: Decision to restrict resource creation to approved roles.
  - step-result:: Developers cannot bypass compliance rules.

  - step-description:: End users launch products from the catalog without direct service access.
  - step-traceability:: Decision to abstract complexity and enforce least privilege.
  - step-result:: Secure, compliant infrastructure deployed by non-admins.

---
#### The Resolution (Strategic Retention)

insight:: 1. Service Catalog roles enforce governance without blocking innovation.
insight:: 2. Administrators define the guardrails; end users operate within them.
insight:: 3. Portfolios and constraints are the backbone of compliance.

lessons:: 1. A clear separation of roles is fundamental to secure self-service provisioning.
lessons:: 2. Governance is not about restriction; it is about enabling safe and efficient innovation.
lessons:: 3. The effectiveness of your service catalog depends on the quality of your portfolios and constraints.

results:: 1. Success means secure, compliant, and efficient self-service infrastructure.
results:: 2. Failure means shadow IT, compliance violations, and security risks.

thought:: 1. How can Service Catalog roles evolve to support multi-cloud governance?
thought:: 2. What metrics should be tracked to measure catalog effectiveness?

---
#### The Toolkit (Knowledge Application)

element:: [[Catalog Administrator]] - Creates products, portfolios, and constraints
element:: [[Catalog End User]] - Launches approved products without direct service access
element:: [[Portfolios]] - Collections of products grouped by function or compliance
element:: [[Products]] - CloudFormation templates packaged for reuse
element:: [[Constraints]] - Rules that enforce IAM permissions and compliance

best_practice:: 1. Use portfolios to group products by business unit or compliance domain.
best_practice:: 2. Apply launch constraints to enforce least privilege.
best_practice:: 3. Regularly review and update portfolios to reflect evolving standards.

pitfall:: 1. Allowing direct service access bypassing Service Catalog.
pitfall:: 2. Failing to update portfolios, leading to outdated or insecure templates.
pitfall:: 3. Overcomplicating constraints, reducing usability for end users.
---