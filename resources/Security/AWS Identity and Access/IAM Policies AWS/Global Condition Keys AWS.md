---
title: Global Condition Keys AWS
type: concept
importance: high
complexity: low
priority: NaN
urgency: medium
category: AWS Identity and Access
status:
  - open
  - important
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#iam"
  - "#global"
  - "#conditionkeys"
  - "#aws"
audience:
  - Cloud Security Architect
  - Policy Author
moc: IAM Policies AWS
moc_reason: extends
moc_strength: core
previous: "[[IAM Condition Keys AWS]]"
next: "[[ABAC in AWS IAM]]"
next_reason: extends
created_date: 2025-09-07
created_time: 08:51
t_element:
  - "**aws:PrincipalArn** – ARN of the principal making the request."
  - "**aws:PrincipalOrgID** – AWS Organization ID of the principal."
  - "**aws:SourceIp** – IP address from which the request originated."
  - "**aws:SourceVpc** / **aws:SourceVpce** – VPC or VPC endpoint from which the request originated."
  - "**aws:RequestedRegion** – AWS Region targeted by the request."
  - "**aws:MultiFactorAuthPresent** – Boolean indicating if MFA was used."
  - "**aws:MultiFactorAuthAge** – Time since MFA was last used."
  - "**aws:ResourceTag/tag-key** – Tag on the resource."
  - "**aws:PrincipalTag/tag-key** – Tag on the principal."
  - "**aws:RequestTag/tag-key** – Tag being passed in the request."
  - "**aws:TagKeys** – Keys of tags being modified in the request."
  - "**aws:SourceAccount** – AWS account ID making the request."
  - "**aws:SourceArn** – ARN of the resource making the request (used for cross-service access)."
t_case_of_use:
  - "**Enforce MFA** – Require MFA for sensitive API calls."
  - "**Restrict by Organization** – Allow access only to principals in your AWS Organization."
  - "**Network Perimeter Control** – Limit access to requests from specific IP ranges or VPCs."
  - "**ABAC Enforcement** – Match principal and resource tags for dynamic access control."
t_choice:
  - Select keys that align with your security model (network, identity, tags, org).
  - Use `IfExists` for optional keys to avoid unintended denies.
t_judgment: Determine which keys are reliably populated in your environment.
t_insight:
  - Global condition keys provide reusable, cross-service access controls.
  - Not all keys are present in every request; plan for absence.
  - Combining multiple keys strengthens defense-in-depth.
t_best_practice:
  - Validate key availability for targeted API actions.
  - Use `ForAllValues` or `ForAnyValue` for multi-valued keys.
  - Combine with service-specific keys for precision.
t_pitfall:
  - Assuming keys are always present in the request context.
  - Misusing set operators with single-valued keys.
  - Over-restricting with static values that block legitimate automation.
t_results:
  - Consistent enforcement of organization-wide access rules.
  - Reduced policy duplication across services.
  - Easier governance in multi-account environments.
t_challenge:
  - Understanding when keys are populated.
  - Coordinating key usage across diverse services.
  - Avoiding unintended denies in automated workflows.
t_step-name:
  - Identify Control Objective
  - Select Appropriate Keys
  - Implement in Policy
  - Test and Monitor
t_step-description:
  - Define the security or compliance requirement.
  - Choose from the list of global condition keys.
  - Add `Condition` block with chosen keys and operators.
  - Validate policy behavior and monitor CloudTrail logs.
t_step-importance:
  - Guides key selection.
  - Ensures applicability across services.
  - Enforces control in AWS.
  - Confirms effectiveness.
t_step-result:
  - Clear mapping between requirement and key.
  - Key list for policy.
  - Policy with global condition enforcement.
  - Verified enforcement without false positives.
t_step-pitfalls:
  - Vague objectives leading to wrong key choice.
  - Selecting keys unsupported by target actions.
  - Incorrect operator usage.
  - Skipping validation in production.
t_step-traceability:
  - Linked to security policy.
  - Linked to AWS IAM docs.
  - Linked to policy repository.
  - Linked to audit plan.
t_step-example:
  - Require MFA for all console logins.
  - "`aws:PrincipalOrgID`."
  - "Restrict region with `StringEquals: aws:RequestedRegion`."
  - Simulate request from disallowed IP.
t_context: Global Condition Keys AWS are a predefined set of IAM condition keys prefixed with `aws:` that can be used across most AWS services in IAM and resource-based policies. They enable context-aware access control by evaluating attributes from the request context, such as principal identity, tags, network origin, organization membership, and MFA status.
t_summary: Global condition keys apply to multiple AWS services and are evaluated in the `Condition` element of a policy. They allow policy authors to enforce organization-wide controls without service-specific syntax. While they are available across AWS, some keys are only populated in certain request contexts. Using `IfExists` operators can prevent unintended denies when a key is absent. Common use cases include enforcing MFA, restricting access by IP or VPC, limiting actions to specific AWS Organizations, and implementing ABAC.
---

### Context

context:: [[Global Condition Keys AWS]] are a predefined set of IAM condition keys prefixed with `aws:` that can be used across most AWS services in IAM and resource-based policies. They enable context-aware access control by evaluating attributes from the request context, such as principal identity, tags, network origin, organization membership, and MFA status.

### Summary

summary:: Global condition keys apply to multiple AWS services and are evaluated in the `Condition` element of a policy. They allow policy authors to enforce organization-wide controls without service-specific syntax. While they are available across AWS, some keys are only populated in certain request contexts. Using `IfExists` operators can prevent unintended denies when a key is absent. Common use cases include enforcing MFA, restricting access by IP or VPC, limiting actions to specific AWS Organizations, and implementing ABAC.

### Elements 

- element:: **aws:PrincipalArn** – ARN of the principal making the request.
- element:: **aws:PrincipalOrgID** – AWS Organization ID of the principal.
- element:: **aws:SourceIp** – IP address from which the request originated.
- element:: **aws:SourceVpc** / **aws:SourceVpce** – VPC or VPC endpoint from which the request originated.
- element:: **aws:RequestedRegion** – AWS Region targeted by the request.
- element:: **aws:MultiFactorAuthPresent** – Boolean indicating if MFA was used.
- element:: **aws:MultiFactorAuthAge** – Time since MFA was last used.
- element:: **aws:ResourceTag/tag-key** – Tag on the resource.
- element:: **aws:PrincipalTag/tag-key** – Tag on the principal.
- element:: **aws:RequestTag/tag-key** – Tag being passed in the request.
- element:: **aws:TagKeys** – Keys of tags being modified in the request.
- element:: **aws:SourceAccount** – AWS account ID making the request.
- element:: **aws:SourceArn** – ARN of the resource making the request (used for cross-service access).

### Cases of Use

- case_of_use:: **Enforce MFA** – Require MFA for sensitive API calls.
- case_of_use:: **Restrict by Organization** – Allow access only to principals in your AWS Organization.
- case_of_use:: **Network Perimeter Control** – Limit access to requests from specific IP ranges or VPCs.
- case_of_use:: **ABAC Enforcement** – Match principal and resource tags for dynamic access control.

example:: 
```json
"Condition": {
  "StringEquals": {
    "aws:PrincipalOrgID": "o-1234567890"
  }
}
````
### Decision-Making

- choice:: Select keys that align with your security model (network, identity, tags, org).
    
- choice:: Use `IfExists` for optional keys to avoid unintended denies.
    
- judgment:: Determine which keys are reliably populated in your environment.
    

### Takeaways

- insight:: Global condition keys provide reusable, cross-service access controls.
    
- insight:: Not all keys are present in every request; plan for absence.
    
- insight:: Combining multiple keys strengthens defense-in-depth.
    

### Best Practices

- best_practice:: Validate key availability for targeted API actions.
    
- best_practice:: Use `ForAllValues` or `ForAnyValue` for multi-valued keys.
    
- best_practice:: Combine with service-specific keys for precision.
    

### Pitfalls

- pitfall:: Assuming keys are always present in the request context.
    
- pitfall:: Misusing set operators with single-valued keys.
    
- pitfall:: Over-restricting with static values that block legitimate automation.
    

### Expected Results

- results:: Consistent enforcement of organization-wide access rules.
    
- results:: Reduced policy duplication across services.
    
- results:: Easier governance in multi-account environments.
    

### Challenges

- challenge:: Understanding when keys are populated.
    
- challenge:: Coordinating key usage across diverse services.
    
- challenge:: Avoiding unintended denies in automated workflows.
    

### Steps Workflow

- step-name:: Identify Control Objective
    
    - step-description:: Define the security or compliance requirement.
        
    - step-importance:: Guides key selection.
        
    - step-result:: Clear mapping between requirement and key.
        
    - step-pitfalls:: Vague objectives leading to wrong key choice.
        
    - step-traceability:: Linked to security policy.
        
    - step-example:: Require MFA for all console logins.
        
- step-name:: Select Appropriate Keys
    
    - step-description:: Choose from the list of global condition keys.
        
    - step-importance:: Ensures applicability across services.
        
    - step-result:: Key list for policy.
        
    - step-pitfalls:: Selecting keys unsupported by target actions.
        
    - step-traceability:: Linked to AWS IAM docs.
        
    - step-example:: `aws:PrincipalOrgID`.
        
- step-name:: Implement in Policy
    
    - step-description:: Add `Condition` block with chosen keys and operators.
        
    - step-importance:: Enforces control in AWS.
        
    - step-result:: Policy with global condition enforcement.
        
    - step-pitfalls:: Incorrect operator usage.
        
    - step-traceability:: Linked to policy repository.
        
    - step-example:: Restrict region with `StringEquals: aws:RequestedRegion`.
        
- step-name:: Test and Monitor
    
    - step-description:: Validate policy behavior and monitor CloudTrail logs.
        
    - step-importance:: Confirms effectiveness.
        
    - step-result:: Verified enforcement without false positives.
        
    - step-pitfalls:: Skipping validation in production.
        
    - step-traceability:: Linked to audit plan.
        
    - step-example:: Simulate request from disallowed IP.
        

### Reference

AWS IAM Documentation – Global Condition Keys Amazon KMS – Global Condition Keys

### Glossary

[[Global Condition Key]]: A condition key usable across most AWS services. [[IfExists Operator]]: Condition operator variant that ignores missing keys. [[Set Operator]]: Operator like `ForAllValues` or `ForAnyValue` for multi-valued keys.

### Concepts

[[IAM Condition Keys AWS]] [[ABAC in AWS IAM]] [[Session Tagging AWS]] [[IAM Best Practices AWS]]



title:: Global Condition Keys AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: Global Condition Keys AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: Global Condition Keys AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: Global Condition Keys AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: Global Condition Keys AWS
category:: AWS Access Management
moc:: IAM Policies AWS

category:: AWS Access Management
moc:: IAM Policies AWS
title:: Global Condition Keys AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: Global Condition Keys AWS
category:: AWS Access Management
moc:: IAM Policies AWS
title:: Global Condition Keys AWS
