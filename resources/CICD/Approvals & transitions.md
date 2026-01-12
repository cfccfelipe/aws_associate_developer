---
title: "[[Approvals & transitions]]"
category: "[[Governance]]"
moc: "[[CI/CD discipline]]"
moc_stage: "Operate"
moc_verb: "align"
tags: ["#topic", "#governance", "#codepipeline", "#approvals"]
audience: ["release-manager", "devops-engineer", "security-officer"]
previous: "[[Synthetic canaries]]"
next: "[[Halting & rollbacks]]"
importance: "4"
urgency: "4"
complexity: "3"
priority: 3.2
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-10-01"
created_date: "2025-10-01"
created_time: "17:46"
---
#### The Hook (Self-awareness)

summary:: A CI/CD pipeline is a powerful engine of automation, but sometimes you need to apply the brakes. Pipeline approvals and transitions are your control panel, allowing you to inject manual oversight, pause deployments, or even implement automated gates. They are the tools that transform a simple, linear pipeline into a sophisticated, governance-aware release workflow that balances speed with control.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A financial services company has a fully automated CI/CD pipeline that deploys to a staging environment. However, due to regulatory compliance (SOX), a deployment to the production environment requires explicit approval from a QA manager and a security officer. They also need the ability to freeze all deployments during a critical business period at the end of the quarter. The goal is to build these governance controls into their AWS CodePipeline.

context:: The primary objective is to enhance an existing CI/CD pipeline with robust governance and change management controls. The priorities are auditability, separation of duties, and the ability to temporarily halt deployments. A key roadblock is implementing these controls without slowing down the entire development process. The solution involves using CodePipeline's built-in features for manual approvals and stage transitions.

Workflow Steps:

  - step-description:: The team modifies their existing CodePipeline. Between the "Deploy-to-Staging" stage and the "Deploy-to-Production" stage, they add a new stage called "Approve-Production-Release."
  - step-traceability:: The strategic decision is to make the approval an explicit, required step in the pipeline's execution flow. This ensures that no build can reach production without passing through this gate.
  - step-result:: The pipeline now has a dedicated stage for manual approval.

  - step-description:: Inside the new stage, they add a "Manual Approval" action. This action is configured with an SNS topic. When the pipeline reaches this action, it stops and sends a message to the SNS topic. The message contains a unique link to approve or reject the release.
  - step-traceability:: The challenge is to notify the correct people. The SNS topic is configured to send an email to a distribution list containing the QA manager and the security officer. The approval action is also configured to require two separate approvals, enforcing separation of duties.
  - step-result:: The pipeline now automatically pauses and notifies the required approvers, waiting for their decision.

  - step-description:: The QA manager receives the email, clicks the link, reviews the test reports from the staging deployment, and clicks "Approve," adding a comment like "QA validation complete." The security officer does the same. Once both have approved, the pipeline automatically resumes and proceeds to the "Deploy-to-Production" stage.
  - step-traceability:: The system must provide a clear audit trail. Every approval or rejection, along with the comments, is captured in the pipeline's execution history. This provides a permanent, auditable record of who approved the release and why, satisfying the SOX compliance requirement.
  - step-result:: A compliant, auditable, and secure promotion process is established.

  - step-description:: It's the last week of the quarter, and the company needs to freeze all production deployments to ensure stability. A release manager navigates to the CodePipeline console and clicks the "Disable transition" button on the transition leading into the "Deploy-to-Production" stage. They provide a reason: "End-of-quarter code freeze."
  - step-traceability:: The dilemma is how to temporarily stop deployments without modifying the pipeline's structure. Disabling a transition is a non-destructive way to do this. New builds will continue to be built and deployed to staging, but they will queue up at the disabled transition, unable to proceed to production. When the freeze is over, the transition is re-enabled, and the latest approved build can proceed.
  - step-result:: The team can now enforce production code freezes with a single click, providing a powerful governance control over the release process.

---
#### The Resolution (Strategic Retention)

insight:: Governance in CI/CD is not about slowing things down; it's about making the process safer and more transparent.
lesson:: Use IAM roles and policies to control who can perform sensitive pipeline actions, such as approving a release or disabling a transition. This enforces role-based access control on your release process itself.
results:: The company successfully integrated their compliance and change management requirements directly into their automated CI/CD pipeline. Releases are still fast and automated, but they now have the necessary oversight and control to satisfy their auditors.
thought:: A manual approval gate is good, but what if we could automate it? How could we create an "automated approval" action where the SNS message triggers a Lambda function that runs a final set of automated checks (e.g., checking for critical security vulnerabilities) and programmatically approves or rejects the release?

---
#### The Toolkit (Knowledge Application)

element:: [[Manual Approval Action]] - A specific action type in CodePipeline that pauses the pipeline and sends a notification to an SNS topic, waiting for a user to approve or reject the continuation.
element:: [[Disable Transition]] - A feature in CodePipeline that allows you to temporarily stop artifacts from flowing between two stages. This is a common way to implement a code freeze.
element:: [[Separation of Duties]] - A security principle that aims to prevent fraud and errors by requiring more than one person to complete a critical task. The multiple-approver feature in CodePipeline helps enforce this.
element:: [[Audit Log]] - The execution history of a CodePipeline provides a detailed, immutable log of every action, transition, and approval, which is invaluable for compliance and troubleshooting.
best_practice:: Configure your manual approval action with a link to a dashboard or test report that gives the approver all the context they need to make an informed decision.
best_practice:: Use clear and consistent reasons when disabling transitions or rejecting approvals. This information is captured in the audit log and is critical for understanding the history of your pipeline.
pitfall:: Don't create approval gates that become rubber-stamping exercises. If an approval is always granted without any real review, it provides a false sense of security. Ensure your approvers have a clear checklist of things to validate before they click "Approve."
pitfall:: Be careful with the permissions on your pipeline. If any developer can re-enable a transition or approve their own release, your governance controls are ineffective. Lock down these permissions using IAM.
