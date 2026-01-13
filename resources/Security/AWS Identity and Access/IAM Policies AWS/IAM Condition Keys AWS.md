---
title: IAM Condition Keys AWS
type: concept
importance: high
complexity: medium
priority: NaN
urgency: medium
category: AWS Identity and Access
status:
  - open
  - mark
  - memory
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#iam"
  - "#conditions"
  - "#keys"
  - "#aws"
audience:
  - Cloud Security Architect
  - Policy Author
  - DevSecOps Engineer
moc: IAM Policies AWS
moc_reason: explains
moc_strength: core
previous: "[[IAM Policy Evaluation Logic AWS]]"
next: "[[Global Condition Keys AWS]]"
next_reason: extends
created_date: 2025-09-07
created_time: 08:50
t_element:
  - "**Global Condition Keys** – Keys starting with `aws:` that apply to most AWS services (e.g., `aws:SourceIp`, `aws:RequestedRegion`)."
  - "**Service-Specific Condition Keys** – Keys unique to a service (e.g., `s3:prefix`, `ec2:InstanceType`)."
  - "**Principal Tag Keys** – `aws:PrincipalTag/` for ABAC."
  - "**Resource Tag Keys** – `aws:ResourceTag/` for ABAC."
  - "**Request Tag Keys** – `aws:RequestTag/` and `aws:TagKeys` for controlling tagging operations."
  - "**MFA Keys** – `aws:MultiFactorAuthPresent`, `aws:MultiFactorAuthAge`."
  - "**Org Keys** – `aws:PrincipalOrgID` to restrict access to your AWS Organization."
  - "**Network Keys** – `aws:SourceVpc`, `aws:SourceVpce`, `aws:SourceIp`."
t_case_of_use:
  - "**Enforce MFA** – Require MFA for sensitive actions using `Bool: aws:MultiFactorAuthPresent`."
  - "**Restrict by IP** – Allow access only from corporate IP ranges using `IpAddress: aws:SourceIp`."
  - "**Tag-Based Access Control** – Match principal and resource tags for ABAC."
  - "**Region Restriction** – Deny actions outside approved regions using `StringEquals: aws:RequestedRegion`."
t_choice:
  - Choose between global and service-specific keys based on scope of enforcement.
  - Use `IfExists` operators for optional keys to avoid unintended denies.
t_judgment: Determine which condition keys are stable and trustworthy in your environment.
t_insight:
  - Condition keys enable context-aware, fine-grained access control.
  - Global keys provide broad applicability; service-specific keys offer precision.
  - Tag-based keys are essential for ABAC implementations.
t_best_practice:
  - Validate condition key availability for the API actions you target.
  - Use `ForAllValues` or `ForAnyValue` set operators for multi-valued keys.
  - Combine multiple conditions for layered security.
t_pitfall:
  - Using keys not present in the request context, causing unexpected denies.
  - Over-restricting with static values that break automation.
  - Misusing set operators with single-valued keys.
t_results:
  - Policies that adapt to request context without frequent updates.
  - Reduced risk of unauthorized access.
  - Easier scaling of access control in dynamic environments.
t_challenge:
  - Ensuring consistent tagging and attribute population.
  - Understanding when keys are populated in the request context.
  - Coordinating condition key usage across multiple services.
t_step-name:
  - Identify Access Context
  - Select Condition Keys
  - Write Condition Block
  - Test Policy
t_step-description:
  - Determine which request attributes are relevant to your control.
  - Choose global or service-specific keys.
  - Add `Condition` element with operators and keys.
  - Use IAM Policy Simulator to validate behavior.
t_step-importance:
  - Ensures correct key selection.
  - Matches enforcement scope.
  - Implements context-based control.
  - Prevents production issues.
t_step-result:
  - List of applicable condition keys.
  - Appropriate key set for policy.
  - Policy with dynamic enforcement.
  - Verified policy logic.
t_step-pitfalls:
  - Selecting keys unsupported by the target service.
  - Using service-specific keys in unrelated services.
  - Incorrect operator for key type.
  - Skipping tests for edge cases.
t_step-traceability:
  - Linked to AWS IAM documentation.
  - Linked to service API reference.
  - Linked to policy repository.
  - Linked to test plan.
t_step-example:
  - For IP restriction, choose `aws:SourceIp`.
  - Use `s3:prefix` for S3 object key restrictions.
  - "Require MFA with `Bool: aws:MultiFactorAuthPresent`."
  - Simulate request without MFA to confirm deny.
t_context: IAM Condition Keys AWS are contextual keys used in the `Condition` element of IAM and resource-based policies to apply fine-grained, attribute-based restrictions. They allow policy authors to control access based on request context, principal attributes, resource metadata, and environmental factors.
t_summary: Condition keys in AWS IAM enable dynamic policy enforcement by evaluating attributes at request time. They can be global condition keys (prefixed with `aws:` and usable across most services) o**service-specific condition ke** (prefixed with the service name, e.g., `s3:`). By combining condition keys with operators, you can enforce rules such as requiring MFA, restricting access by IP, limiting actions to specific tags, or controlling access by time of day.
---

### Context

context:: [[IAM Condition Keys AWS]] are contextual keys used in the `Condition` element of IAM and resource-based policies to apply fine-grained, attribute-based restrictions. They allow policy authors to control access based on request context, principal attributes, resource metadata, and environmental factors.

### Summary

summary:: Condition keys in AWS IAM enable dynamic policy enforcement by evaluating attributes at request time. They can be **global condition keys** (prefixed with `aws:` and usable across most services) or **service-specific condition keys** (prefixed with the service name, e.g., `s3:`). By combining condition keys with operators, you can enforce rules such as requiring MFA, restricting access by IP, limiting actions to specific tags, or controlling access by time of day.

### Elements 

- element:: **Global Condition Keys** – Keys starting with `aws:` that apply to most AWS services (e.g., `aws:SourceIp`, `aws:RequestedRegion`).
- element:: **Service-Specific Condition Keys** – Keys unique to a service (e.g., `s3:prefix`, `ec2:InstanceType`).
- element:: **Principal Tag Keys** – `aws:PrincipalTag/<tag-key>` for ABAC.
- element:: **Resource Tag Keys** – `aws:ResourceTag/<tag-key>` for ABAC.
- element:: **Request Tag Keys** – `aws:RequestTag/<tag-key>` and `aws:TagKeys` for controlling tagging operations.
- element:: **MFA Keys** – `aws:MultiFactorAuthPresent`, `aws:MultiFactorAuthAge`.
- element:: **Org Keys** – `aws:PrincipalOrgID` to restrict access to your AWS Organization.
- element:: **Network Keys** – `aws:SourceVpc`, `aws:SourceVpce`, `aws:SourceIp`.

### Cases of Use

- case_of_use:: **Enforce MFA** – Require MFA for sensitive actions using `Bool: aws:MultiFactorAuthPresent`.
- case_of_use:: **Restrict by IP** – Allow access only from corporate IP ranges using `IpAddress: aws:SourceIp`.
- case_of_use:: **Tag-Based Access Control** – Match principal and resource tags for ABAC.
- case_of_use:: **Region Restriction** – Deny actions outside approved regions using `StringEquals: aws:RequestedRegion`.

example:: 
```json
"Condition": {
  "StringEquals": {
    "aws:PrincipalTag/Project": "${aws:ResourceTag/Project}"
  }
}
```
### Decision-Making

- choice:: Choose between global and service-specific keys based on scope of enforcement.
    
- choice:: Use `IfExists` operators for optional keys to avoid unintended denies.
    
- judgment:: Determine which condition keys are stable and trustworthy in your environment.
    

### Takeaways

- insight:: Condition keys enable context-aware, fine-grained access control.
    
- insight:: Global keys provide broad applicability; service-specific keys offer precision.
    
- insight:: Tag-based keys are essential for ABAC implementations.
    

### Best Practices

- best_practice:: Validate condition key availability for the API actions you target.
    
- best_practice:: Use `ForAllValues` or `ForAnyValue` set operators for multi-valued keys.
    
- best_practice:: Combine multiple conditions for layered security.
    

### Pitfalls

- pitfall:: Using keys not present in the request context, causing unexpected denies.
    
- pitfall:: Over-restricting with static values that break automation.
    
- pitfall:: Misusing set operators with single-valued keys.
    

### Expected Results

- results:: Policies that adapt to request context without frequent updates.
    
- results:: Reduced risk of unauthorized access.
    
- results:: Easier scaling of access control in dynamic environments.
    

### Challenges

- challenge:: Ensuring consistent tagging and attribute population.
    
- challenge:: Understanding when keys are populated in the request context.
    
- challenge:: Coordinating condition key usage across multiple services.
    

### Steps Workflow

- step-name:: Identify Access Context
    
    - step-description:: Determine which request attributes are relevant to your control.
        
    - step-importance:: Ensures correct key selection.
        
    - step-result:: List of applicable condition keys.
        
    - step-pitfalls:: Selecting keys unsupported by the target service.
        
    - step-traceability:: Linked to AWS IAM documentation.
        
    - step-example:: For IP restriction, choose `aws:SourceIp`.
        
- step-name:: Select Condition Keys
    
    - step-description:: Choose global or service-specific keys.
        
    - step-importance:: Matches enforcement scope.
        
    - step-result:: Appropriate key set for policy.
        
    - step-pitfalls:: Using service-specific keys in unrelated services.
        
    - step-traceability:: Linked to service API reference.
        
    - step-example:: Use `s3:prefix` for S3 object key restrictions.
        
- step-name:: Write Condition Block
    
    - step-description:: Add `Condition` element with operators and keys.
        
    - step-importance:: Implements context-based control.
        
    - step-result:: Policy with dynamic enforcement.
        
    - step-pitfalls:: Incorrect operator for key type.
        
    - step-traceability:: Linked to policy repository.
        
    - step-example:: Require MFA with `Bool: aws:MultiFactorAuthPresent`.
        
- step-name:: Test Policy
    
    - step-description:: Use IAM Policy Simulator to validate behavior.
        
    - step-importance:: Prevents production issues.
        
    - step-result:: Verified policy logic.
        
    - step-pitfalls:: Skipping tests for edge cases.
        
    - step-traceability:: Linked to test plan.
        
    - step-example:: Simulate request without MFA to confirm deny.
        

### Reference

[[AWS]] - [[IAM Global Condition Keys Documentation]] [[AWS]] - [[Service-Specific Condition Keys Reference]]

### Glossary

[[Global Condition Key]]: A condition key usable across most AWS services. [[Service-Specific Condition Key]]: A condition key unique to a specific AWS service. [[IfExists Operator]]: Condition operator variant that ignores missing keys.

### Concepts

[[Global Condition Keys AWS]] [[ABAC in AWS IAM]] [[Session Tagging AWS]] [[IAM Best Practices AWS]]



title:: IAM Condition Keys AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: IAM Condition Keys AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: IAM Condition Keys AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: IAM Condition Keys AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: IAM Condition Keys AWS
category:: AWS Access Management
moc:: IAM Policies AWS

category:: AWS Access Management
moc:: IAM Policies AWS
title:: IAM Condition Keys AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: IAM Condition Keys AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: IAM Condition Keys AWS
