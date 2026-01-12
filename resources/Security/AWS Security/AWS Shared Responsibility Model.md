---
title: AWS Shared Responsibility Model
type: concept
importance: high
complexity: low
priority: NaN
urgency: high
category: AWS Security, Identity and Governance
status:
  - open
  - done
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#sharedresponsibility"
  - "#aws"
  - "#security"
  - "#governance"
audience:
  - Cloud Security Architect
  - Compliance Officer
  - Platform Engineer
moc: AWS Security
moc_reason: part_of
moc_strength: core
previous: "[[AWS Security]]"
next: "[[AWS Cloud Security Principle]]"
next_reason: extends
created_date: 2025-09-07
created_time: 09:58
t_element:
  - "**Security of the Cloud** – AWS responsibilities: physical security, infrastructure, networking, hypervisor, and managed service layers."
  - "**Security in the Cloud** – Customer responsibilities: data protection, identity and access management, OS and application patching, network configuration."
  - "**Service Model Impact** – Responsibility shifts depending on whether the service is IaaS (e.g., EC2), PaaS (e.g., RDS), or SaaS (e.g., WorkMail)."
  - "**Compliance Alignment** – Shared responsibility extends to IT controls; some are fully AWS-managed, some are customer-managed, and some are shared."
  - "**Customization** – Customers decide how to configure and secure their workloads within AWS’s secure infrastructure."
  - "**Control Mapping** – AWS provides documentation mapping responsibilities to compliance frameworks."
t_case_of_use:
  - "**IaaS Workload** – Customer manages OS, applications, and network security; AWS manages physical and virtualization layers."
  - "**PaaS Database** – AWS manages OS and database engine; customer manages data encryption, access control, and query security."
  - "**SaaS Email Service** – AWS manages the entire stack; customer manages data classification and access permissions."
t_choice:
  - Identify which controls are AWS-managed vs. customer-managed for each service used.
  - Determine the level of automation for customer-managed controls.
t_judgment: Align internal security policies with the shared responsibility boundaries.
t_insight:
  - AWS secures the infrastructure; customers secure their workloads.
  - Responsibilities vary by service type and configuration.
  - Misunderstanding the model can lead to security gaps.
t_best_practice:
  - Review AWS’s Shared Responsibility Model for each service used.
  - Implement strong IAM, encryption, and monitoring for customer-managed areas.
  - Use AWS compliance documentation to map responsibilities to frameworks.
t_pitfall:
  - Assuming AWS handles all security tasks.
  - Not patching OS or applications in IaaS workloads.
  - Misconfiguring access controls for customer-managed data.
t_results:
  - Clear understanding of security responsibilities.
  - Reduced risk of misconfigurations and compliance failures.
  - Improved alignment between AWS and customer security controls.
t_challenge:
  - Managing diverse responsibilities across multiple AWS services.
  - Keeping up with changes in AWS service responsibility boundaries.
  - Training teams to understand and apply the model.
t_step-name:
  - Identify Service Responsibility
  - Map to Internal Controls
  - Implement and Monitor
t_step-description:
  - Review AWS documentation for each service to determine AWS vs. customer responsibilities.
  - Align AWS/customer responsibilities with internal security policies.
  - Deploy controls for customer-managed areas and monitor AWS-managed areas via service health and compliance reports.
t_step-importance:
  - Prevents security gaps.
  - Ensures compliance and governance alignment.
  - Maintains security posture.
t_step-result:
  - Responsibility matrix per service.
  - Updated control framework.
  - Continuous compliance.
t_step-pitfalls:
  - Using generic assumptions instead of service-specific details.
  - Missing shared controls.
  - Not monitoring AWS compliance changes.
t_step-traceability:
  - Linked to AWS service security docs.
  - Linked to compliance mapping.
  - Linked to monitoring plan.
t_step-example:
  - EC2 requires OS patching; S3 does not.
  - Map encryption responsibilities to KMS usage.
  - Use AWS Config to monitor S3 bucket policies.
t_context: AWS Shared Responsibility Model defines the division of security and compliance responsibilities between AWS and the customer. It is foundational to understanding how to secure workloads in AWS, as it clarifies which controls AWS manages (Security of the Cloud) and which the customer must implement (Security in the Cloud). This model applies across all AWS services, but the customer’s responsibilities vary depending on the service type (IaaS, PaaS, SaaS).
t_summary: In the AWS Shared Responsibility Model, AWS is responsible for protecting the infrastructure that runs all AWS services, including hardware, software, networking, and facilities. Customers are responsible for securing their data, managing identity and access, configuring services securely, and meeting compliance requirements for their workloads. The model provides flexibility and control to customers while ensuring AWS maintains a secure and compliant cloud infrastructure.
t_example: For an EC2 instance, AWS secures the physical host and hypervisor, while the customer patches the OS, configures security groups, and manages IAM roles.
---

### Context

context:: [[AWS Shared Responsibility Model]] defines the division of security and compliance responsibilities between AWS and the customer. It is foundational to understanding how to secure workloads in AWS, as it clarifies which controls AWS manages (**Security of the Cloud**) and which the customer must implement (**Security in the Cloud**). This model applies across all AWS services, but the customer’s responsibilities vary depending on the service type (IaaS, PaaS, SaaS).

### Summary

summary:: In the AWS Shared Responsibility Model, AWS is responsible for protecting the infrastructure that runs all AWS services, including hardware, software, networking, and facilities. Customers are responsible for securing their data, managing identity and access, configuring services securely, and meeting compliance requirements for their workloads. The model provides flexibility and control to customers while ensuring AWS maintains a secure and compliant cloud infrastructure.

### Elements

- element:: **Security of the Cloud** – AWS responsibilities: physical security, infrastructure, networking, hypervisor, and managed service layers.
- element:: **Security in the Cloud** – Customer responsibilities: data protection, identity and access management, OS and application patching, network configuration.
- element:: **Service Model Impact** – Responsibility shifts depending on whether the service is IaaS (e.g., EC2), PaaS (e.g., RDS), or SaaS (e.g., WorkMail).
- element:: **Compliance Alignment** – Shared responsibility extends to IT controls; some are fully AWS-managed, some are customer-managed, and some are shared.
- element:: **Customization** – Customers decide how to configure and secure their workloads within AWS’s secure infrastructure.
- element:: **Control Mapping** – AWS provides documentation mapping responsibilities to compliance frameworks.

### Cases of Use

- case_of_use:: **IaaS Workload** – Customer manages OS, applications, and network security; AWS manages physical and virtualization layers.
- case_of_use:: **PaaS Database** – AWS manages OS and database engine; customer manages data encryption, access control, and query security.
- case_of_use:: **SaaS Email Service** – AWS manages the entire stack; customer manages data classification and access permissions.

example:: For an EC2 instance, AWS secures the physical host and hypervisor, while the customer patches the OS, configures security groups, and manages IAM roles.

### Decision-Making

- choice:: Identify which controls are AWS-managed vs. customer-managed for each service used.
- choice:: Determine the level of automation for customer-managed controls.
- judgment:: Align internal security policies with the shared responsibility boundaries.

### Takeaways

- insight:: AWS secures the infrastructure; customers secure their workloads.
- insight:: Responsibilities vary by service type and configuration.
- insight:: Misunderstanding the model can lead to security gaps.

### Best Practices

- best_practice:: Review AWS’s Shared Responsibility Model for each service used.
- best_practice:: Implement strong IAM, encryption, and monitoring for customer-managed areas.
- best_practice:: Use AWS compliance documentation to map responsibilities to frameworks.

### Pitfalls

- pitfall:: Assuming AWS handles all security tasks.
- pitfall:: Not patching OS or applications in IaaS workloads.
- pitfall:: Misconfiguring access controls for customer-managed data.

### Expected Results

- results:: Clear understanding of security responsibilities.
- results:: Reduced risk of misconfigurations and compliance failures.
- results:: Improved alignment between AWS and customer security controls.

### Challenges

- challenge:: Managing diverse responsibilities across multiple AWS services.
- challenge:: Keeping up with changes in AWS service responsibility boundaries.
- challenge:: Training teams to understand and apply the model.

### Steps Workflow

- step-name:: Identify Service Responsibility
  - step-description:: Review AWS documentation for each service to determine AWS vs. customer responsibilities.
  - step-importance:: Prevents security gaps.
  - step-result:: Responsibility matrix per service.
  - step-pitfalls:: Using generic assumptions instead of service-specific details.
  - step-traceability:: Linked to AWS service security docs.
  - step-example:: EC2 requires OS patching; S3 does not.

- step-name:: Map to Internal Controls
  - step-description:: Align AWS/customer responsibilities with internal security policies.
  - step-importance:: Ensures compliance and governance alignment.
  - step-result:: Updated control framework.
  - step-pitfalls:: Missing shared controls.
  - step-traceability:: Linked to compliance mapping.
  - step-example:: Map encryption responsibilities to KMS usage.

- step-name:: Implement and Monitor
  - step-description:: Deploy controls for customer-managed areas and monitor AWS-managed areas via service health and compliance reports.
  - step-importance:: Maintains security posture.
  - step-result:: Continuous compliance.
  - step-pitfalls:: Not monitoring AWS compliance changes.
  - step-traceability:: Linked to monitoring plan.
  - step-example:: Use AWS Config to monitor S3 bucket policies.

### Reference

[AWS – Shared Responsibility Model Overview](https://aws.amazon.com/compliance/shared-responsibility-model/)  
[AWS re:Post – Understanding the AWS Shared Responsibility Model](https://repost.aws/articles/ARBUbi7dL1QximxnM_b8Ko2Q/understanding-the-aws-shared-responsibility-model)

### Glossary

[[Security of the Cloud]]: AWS’s responsibility for securing infrastructure, hardware, software, networking, and facilities.  
[[Security in the Cloud]]: Customer’s responsibility for securing workloads, data, and configurations.  
[[IaaS]]: Infrastructure as a Service, where the customer manages OS and above.  
[[PaaS]]: Platform as a Service, where AWS manages the platform and customer manages data and access.  
[[SaaS]]: Software as a Service, where AWS manages the full stack and customer manages data and permissions.

### Concepts

[[AWS Security]]  
[[AWS IAM Security Best Practices]]  
[[AWS Compliance Frameworks]]  
[[AWS Config Security Rules AWS]]
___



title:: AWS Shared Responsibility Model
category:: AWS Security, Identity & Governance
moc:: AWS Security
title:: AWS Shared Responsibility Model
category:: AWS Security, Identity & Governance
moc:: AWS Security
title:: AWS Shared Responsibility Model
category:: AWS Security, Identity & Governance
moc:: AWS Security
title:: AWS Shared Responsibility Model
category:: AWS Security, Identity & Governance
moc:: AWS Security
title:: AWS Shared Responsibility Model
category:: AWS Security, Identity & Governance
moc:: AWS Security

category:: AWS Security, Identity & Governance
moc:: AWS Security
title:: AWS Shared Responsibility Model
category:: AWS Security, Identity & Governance
moc:: AWS Security
title:: AWS Shared Responsibility Model
category:: AWS Security, Identity & Governance
moc:: AWS Security
title:: AWS Shared Responsibility Model
