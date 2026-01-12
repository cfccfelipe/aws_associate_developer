---
title: "[[Compliance Frameworks AWS]]"
category: "[[AWS Security, Identity and Governance]]"
moc: "[[AWS Governance and Multi-Account]]"
moc_stage: "Plan"
moc_verb: "justify"
tags: ["#topic", "#compliance", "#aws", "#governance", "#multiaccount"]
audience: ["Cloud Security Architect", "Compliance Officer", "Governance Lead"]
previous: "[[Cost Governance AWS]]"
next: "[[AWS Security]]"
importance: "5"
urgency: "3"
complexity: "1"
priority: 2.8
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-09-08"
created_date: "2025-09-07"
created_time: "09:50"
---
#### The Hook (Self-awareness)

summary:: AWS offers a broad portfolio of compliance programs, certifications, attestations, laws/regulations alignments, and industry frameworks. These include global standards like ISO 27001, SOC 1/2/3, PCI DSS, HIPAA, FedRAMP, GDPR, and NIST 800-53, as well as regional and sector-specific programs. AWS provides compliance enablers—such as AWS Artifact, AWS Audit Manager, and service-specific security features—that help customers implement and evidence controls mapped to these frameworks. Compliance is a shared responsibility: AWS manages the security of the cloud, while customers are responsible for security in the cloud.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A financial services company needs to achieve PCI DSS compliance for workloads handling payment data, implement HIPAA-aligned architectures for PHI, deploy FedRAMP High workloads in AWS GovCloud, and use AWS Audit Manager to prepare for ISO 27001 certification.

context:: The main challenge is keeping up with evolving compliance requirements, mapping AWS services to multiple overlapping frameworks, and coordinating compliance efforts across multiple accounts and teams. Key decisions involve selecting relevant frameworks based on industry, geography, and data sensitivity, and determining which controls AWS provides versus which must be implemented by the customer. The central judgment is deciding on the automation level for evidence collection and compliance monitoring.

Workflow Steps:

  - step-description:: Determine which certifications, laws, and alignments apply to workloads.
  - step-traceability:: Linked to compliance requirements register.
  - step-result:: List of applicable frameworks.

  - step-description:: Use AWS compliance playbooks and documentation.
  - step-traceability:: Linked to architecture diagrams.
  - step-result:: Control-to-service mapping document.

  - step-description:: Deploy AWS and customer-managed controls.
  - step-traceability:: Linked to change management records.
  - step-result:: Operational controls in place.

  - step-description:: Configure AWS Audit Manager and AWS Config.
  - step-traceability:: Linked to audit plan.
  - step-result:: Continuous evidence collection.

  - step-description:: Continuously monitor compliance and update controls.
  - step-traceability:: Linked to compliance review cycle.
  - step-result:: Ongoing alignment with frameworks.

---
#### The Resolution (Strategic Retention)

insight:: 1. AWS compliance frameworks provide a foundation but require customer implementation of in-cloud controls.
insight:: 2. AWS Artifact and Audit Manager streamline audit preparation.
insight:: 3. Continuous monitoring is essential for maintaining compliance posture.

lessons:: 1. Compliance is a shared journey, not a destination. It requires continuous effort and attention.
lessons:: 2. Automation is your best friend when it comes to compliance. The more you can automate, the more reliable and efficient your compliance program will be.
lessons:: 3. Don't just focus on the technical controls. A strong compliance posture also requires robust policies, procedures, and training.

results:: 1. Workloads aligned with required compliance frameworks.
results:: 2. Reduced audit preparation time and cost.
results:: 3. Improved trust with regulators, partners, and customers.

thought:: 1. How can we build a culture of compliance within our organization?
thought:: 2. What is the most effective way to stay up-to-date with the latest compliance requirements?
thought:: 3. How can we leverage our compliance efforts to create a competitive advantage?

---
#### The Toolkit (Knowledge Application)

element:: [[Certifications & Attestations]] – Third-party audited programs (e.g., ISO 27001, SOC 2, PCI DSS, FedRAMP).
element:: [[Laws & Regulations]] – Legal compliance domains (e.g., HIPAA, GDPR, ITAR, FISMA).
element:: [[Alignments & Frameworks]] – Industry-specific or functional standards (e.g., NIST CSF, CIS Benchmarks, CSA STAR).
element:: [[AWS Artifact]] – On-demand access to AWS compliance reports and agreements.
element:: [[AWS Audit Manager]] – Automates evidence collection for audits.
element:: [[Compliance Playbooks]] – AWS-provided mappings of services to control requirements.
element:: [[Shared Responsibility Model]] – Defines AWS vs. customer control ownership.
element:: [[Service-Specific Compliance]] – Individual AWS services’ compliance scope and certifications.
element:: [[Continuous Monitoring]] – AWS Config, Security Hub, and GuardDuty for ongoing compliance checks.

best_practice:: 1. Map workloads to applicable compliance frameworks early in the design phase.
best_practice:: 2. Use AWS-provided compliance playbooks to accelerate control implementation.
best_practice:: 3. Automate evidence collection and compliance checks.
best_practice:: 4. Regularly review AWS compliance program updates.

pitfall:: 1. Assuming AWS certifications automatically make workloads compliant.
pitfall:: 2. Neglecting customer-side controls in the shared responsibility model.
pitfall:: 3. Not enabling continuous monitoring for drift detection.
---