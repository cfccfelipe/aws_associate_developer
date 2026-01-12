---
title: "[[VPC access from Lambda]]"
category: "[[Network security]]"
moc: "[[Serverless operations]]"
moc_stage: "Operate"
moc_verb: "connect"
tags: ["#topic","#lambda","#vpc","#networksecurity"]
audience: ["developers","cloudarchitects","securityengineers"]
previous: "[[Trust boundaries and WAF]]"
next: "[[Defense in depth blueprint]]"
importance: "4"
urgency: "4"
complexity: "3"
priority: "3.83"
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-11-23"
created_date: "2025-11-23"
created_time: "16:08"

---
#### The Hook (Self-awareness)

summary:: VPC access from Lambda enables secure connectivity to private resources. Like creating a private tunnel into a restricted zone, Lambda ENIs connect functions to subnets with security groups. Reflect: do your current serverless workloads enforce fine-grained VPC access controls?

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A fintech company must connect Lambda functions to RDS databases inside a private VPC. Current design exposes functions to the public internet, risking leaks. They must implement VPC access within one sprint. How can ENIs, IAM condition keys, and private endpoints enforce security?

context:: Current setup uses public endpoints for sensitive workloads. Risks: data leaks, compliance failures, poor governance. Stakeholders: developers, architects, compliance officers. Tools: Lambda ENIs, IAM condition keys, VPC endpoints, security groups. Goal: secure, auditable connectivity.

**Workflow Steps:**

step_description:: Configure Lambda to create ENIs in private subnets.  
step_traceability:: ENIs enforce subnet and security group boundaries.  
step_result:: Secure, private connectivity.

step_description:: Share ENIs across functions with matching subnet/SG.  
step_traceability:: Optimizes resource usage and reduces overhead.  
step_result:: Efficient, scalable networking.

step_description:: Apply IAM condition keys (VpcIds/SubnetIds/SecurityGroupIds).  
step_traceability:: Enforces fine-grained access controls.  
step_result:: Scoped, auditable permissions.

step_description:: Align Lambda VPC access with private endpoints.  
step_traceability:: Ensures secure retrieval of secrets and data.  
step_result:: Reduced exposure to public internet.

---
#### The Resolution (Strategic Retention)

insight:: ENIs enforce subnet and security group boundaries.  
insight:: IAM condition keys provide fine-grained controls.  
lessons:: Private endpoints reduce exposure.  
lessons:: Shared ENIs optimize resources.

thought:: How can IAM condition keys enforce scoped Lambda access?  
thought:: What workloads benefit most from private endpoints?  
thought:: How can shared ENIs reduce overhead?

---
#### The Toolkit (Knowledge Application)

element:: [[Lambda ENIs]] - Connect functions to VPC subnets.  
element:: [[IAM condition keys]] - Enforce fine-grained controls.  
element:: [[VPC endpoints]] - Secure private access.  
element:: [[Security groups]] - Define network boundaries.  
element:: [[Shared ENIs]] - Optimize resource usage.

best_practice:: Configure Lambda ENIs in private subnets.  
best_practice:: Apply IAM condition keys for scoped access.  
best_practice:: Use private endpoints for secrets/data.  
best_practice:: Optimize ENI usage across functions.

results:: Secure, efficient, compliant Lambda networking.  
pitfall:: Avoid public endpoints; they expose risks.  
pitfall:: Do not ignore IAM condition keys; permissions may be too broad.  
pitfall:: Avoid neglecting private endpoints; secrets risk exposure.

---
