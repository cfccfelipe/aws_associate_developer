---
title: AWS Service Categories
type: concept
importance: high
complexity: low
priority: NaN
urgency: medium
category: Cloud Providers
status: open
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#aws"
  - "#services"
  - "#categories"
  - "#cloud"
audience:
  - Cloud Architect
  - IT Strategist
  - DevOps Engineer
  - Business Decision Maker
moc: AWS Architecture
moc_reason: extends
moc_strength: core
previous: "[[AWS Global Infrastructure]]"
next: "[[AWS Pricing Models]]"
next_reason: extends
created_date: 2025-09-07
t_choice:
  - Identify workload requirements to map to service categories.
  - Select managed vs. self-managed services based on operational model.
t_judgment: Balance cost, performance, and compliance when choosing services.
t_insight:
  - Categorization accelerates service discovery and architecture design.
  - AWS offers breadth and depth in each category to fit diverse workloads.
  - Understanding categories helps in building modular, scalable solutions.
t_best_practice:
  - Start with core categories (Compute, Storage, Networking) before adding specialized services.
  - Use managed services to reduce operational overhead.
  - Regularly review AWS updates for new services and category changes.
t_pitfall:
  - Overcomplicating architectures by mixing too many services unnecessarily.
  - Choosing services without understanding category fit.
  - Ignoring integration patterns between categories.
t_results:
  - Faster architecture design and service selection.
  - Improved alignment between business needs and AWS capabilities.
  - Reduced time-to-market for cloud solutions.
t_challenge:
  - Keeping up with AWS’s rapid service expansion.
  - Managing interoperability across multiple categories.
  - Training teams on diverse service sets.
t_context: AWS Service Categories organizes AWS’s 200+ fully featured services into functional groups, making it easier to design, select, and integrate the right tools for workloads. Each category addresses a specific set of cloud capabilities, from compute and storage to AI/ML and IoT.
t_summary: AWS groups its services into categories such as Compute, Storage, Networking & Content Delivery, Databases, Analytics, Machine Learning, Security, Identity & Compliance, Management & Governance, Developer Tools, Application Integration, and more. This classification helps architects and engineers quickly identify relevant services for their solutions.
created_time: 07:57
---

### Context

context:: [[AWS Service Categories]] organizes AWS’s 200+ fully featured services into functional groups, making it easier to design, select, and integrate the right tools for workloads. Each category addresses a specific set of cloud capabilities, from compute and storage to AI/ML and IoT.

### Summary

summary:: AWS groups its services into categories such as Compute, Storage, Networking & Content Delivery, Databases, Analytics, Machine Learning, Security, Identity & Compliance, Management & Governance, Developer Tools, Application Integration, and more. This classification helps architects and engineers quickly identify relevant services for their solutions.

### Core Categories & Examples

- **Compute** – Processing power for applications.  
  _Examples_: Amazon EC2, AWS Lambda, AWS Elastic Beanstalk, AWS Fargate.

- **Storage** – Persistent data storage and backup.  
  _Examples_: Amazon S3, Amazon EBS, Amazon S3 Glacier.

- **Networking & Content Delivery** – Connectivity, routing, and global distribution.  
  _Examples_: Amazon VPC, Amazon Route 53, Amazon CloudFront.

- **Databases** – Managed relational, NoSQL, and in-memory databases.  
  _Examples_: Amazon RDS, Amazon DynamoDB, Amazon Aurora.

- **Analytics** – Data processing, querying, and visualization.  
  _Examples_: Amazon Athena, Amazon Redshift, Amazon Kinesis.

- **Machine Learning & AI** – Model building, training, and inference.  
  _Examples_: Amazon SageMaker, AWS Rekognition, Amazon Comprehend.

- **Security, Identity & Compliance** – Access control, encryption, and compliance tools.  
  _Examples_: AWS IAM, AWS KMS, AWS Shield, AWS WAF.

- **Management & Governance** – Monitoring, automation, and compliance management.  
  _Examples_: AWS CloudWatch, AWS Config, AWS Control Tower.

- **Developer Tools** – CI/CD, code management, and collaboration.  
  _Examples_: AWS CodeCommit, AWS CodePipeline, AWS Cloud9.

- **Application Integration** – Messaging, event-driven architectures, and workflows.  
  _Examples_: Amazon SQS, Amazon SNS, AWS Step Functions.

- **Migration & Transfer** – Moving workloads and data to AWS.  
  _Examples_: AWS Migration Hub, AWS Snowball, AWS DataSync.

- **End User Computing** – Virtual desktops and application streaming.  
  _Examples_: Amazon WorkSpaces, Amazon AppStream 2.0.

- **IoT** – Device connectivity and management.  
  _Examples_: AWS IoT Core, AWS IoT Greengrass.

- **Media Services** – Video processing and streaming.  
  _Examples_: AWS Elemental MediaConvert, MediaLive.

- **Game Tech** – Game development and hosting.  
  _Examples_: Amazon GameLift.

### Decision-Making

- choice:: Identify workload requirements to map to service categories.
- choice:: Select managed vs. self-managed services based on operational model.
- judgment:: Balance cost, performance, and compliance when choosing services.

### Takeaways

- insight:: Categorization accelerates service discovery and architecture design.
- insight:: AWS offers breadth and depth in each category to fit diverse workloads.
- insight:: Understanding categories helps in building modular, scalable solutions.

### Best Practices

- best_practice:: Start with core categories (Compute, Storage, Networking) before adding specialized services.
- best_practice:: Use managed services to reduce operational overhead.
- best_practice:: Regularly review AWS updates for new services and category changes.

### Pitfalls

- pitfall:: Overcomplicating architectures by mixing too many services unnecessarily.
- pitfall:: Choosing services without understanding category fit.
- pitfall:: Ignoring integration patterns between categories.

### Expected Results

- results:: Faster architecture design and service selection.
- results:: Improved alignment between business needs and AWS capabilities.
- results:: Reduced time-to-market for cloud solutions.

### Challenges

- challenge:: Keeping up with AWS’s rapid service expansion.
- challenge:: Managing interoperability across multiple categories.
- challenge:: Training teams on diverse service sets.

### Reference

[AWS Services by Category – Official Whitepaper](https://docs.aws.amazon.com/whitepapers/latest/aws-overview/amazon-web-services-cloud-platform.html)  
[AWS Service Categories Overview – Trailhead](https://trailhead.salesforce.com/content/learn/modules/aws-cloud/discover-the-aws-service-categories)

### Glossary

[[Compute]]: Processing resources for running applications.  
[[Storage]]: Persistent data storage services.  
[[Networking & Content Delivery]]: Services for connectivity and global distribution.

### Concepts

[[AWS Architecture]]  
[[AWS Pricing Models]]  
[[AWS Security & Compliance]]  
[[AWS Well-Architected Framework]]
___
title:: AWS Service Categories
category:: Cloud Providers
moc:: AWS Architecture
title:: AWS Service Categories
category:: Cloud Providers
moc:: AWS Architecture
title:: AWS Service Categories
category:: Cloud Providers
moc:: AWS Architecture
category:: Cloud Providers
moc:: AWS Architecture
title:: AWS Service Categories
