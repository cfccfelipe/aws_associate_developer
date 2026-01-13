---
title: SAML Federation AWS
type: concept
importance: high
complexity: medium
priority: NaN
urgency: high
category: AWS Temporary Access Control
status:
  - open
  - done
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#saml"
  - "#federation"
  - "#sso"
  - "#aws"
audience:
  - Cloud Security Architect
  - DevOps Engineer
  - Compliance Officer
moc: AWS Identity Federation
moc_reason: part_of
moc_strength: core
previous: "[[AWS Identity Federation]]"
next: "[[OIDC Federation AWS]]"
next_reason: extends
created_date: 2025-09-07
created_time: 08:28
t_step-name:
  - Configure IdP
  - Create SAML Provider in AWS
  - Create IAM Role for SAML Federation
  - Test Federation
t_step-description:
  - Set up AWS as a service provider in your IdP.
  - Upload IdP metadata to IAM.
  - Define trust policy for the SAML provider and attach permission policies.
  - Log in via IdP and access AWS.
t_step-importance:
  - Establishes trust relationship.
  - Registers IdP in AWS.
  - Grants federated access.
  - Validates configuration.
t_step-result:
  - IdP can issue SAML assertions for AWS.
  - SAML provider ARN created.
  - Role ready for assumption via SAML.
  - Successful SSO and role assumption.
t_step-pitfalls:
  - Incorrect metadata exchange.
  - Using expired metadata.
  - Over-permissive policies.
  - Assertion attribute mismatches.
t_step-traceability:
  - Linked to IdP integration docs.
  - Linked to IAM configuration logs.
  - Linked to IAM role repository.
  - Linked to test plan.
t_step-example:
  - Add AWS app in Okta with SAML 2.0.
  - "`aws iam create-saml-provider --saml-metadata-document file://metadata.xml --name CorpIdP`"
  - 'Trust policy with `Principal: { "Federated": "arn:aws:iam::123456789012:saml-provider/CorpIdP" }`'
  - User logs in via ADFS and lands in AWS console.
t_context: SAML Federation AWS refers to the use of the Security Assertion Markup Language 2.0 (SAML 2.0) standard to enable identity federation between an external Identity Provider (IdP) and AWS. It allows users authenticated in the IdP to access AWS resources without creating IAM users, by assuming IAM roles via AWS STS.
t_summary: SAML 2.0 federation in AWS enables Single Sign-On (SSO) to the AWS Management Console and programmatic access to AWS APIs. The IdP authenticates the user and issues a SAML assertion containing identity and attribute information. AWS validates the assertion, maps it to an IAM role, and issues temporary security credentials. This approach centralizes authentication in the IdP, supports MFA at the IdP level, and reduces the need for long-term AWS credentials.
t_example: An engineer logs into the corporate Okta portal, selects the AWS app, and is redirected to the AWS console with a 1-hour session tied to a specific IAM role.
---

### Context

context:: [[SAML Federation AWS]] refers to the use of the **Security Assertion Markup Language 2.0 (SAML 2.0)** standard to enable identity federation between an external **Identity Provider (IdP)** and AWS. It allows users authenticated in the IdP to access AWS resources without creating IAM users, by assuming IAM roles via AWS STS.

### Summary

summary:: SAML 2.0 federation in AWS enables **Single Sign-On (SSO)** to the AWS Management Console and programmatic access to AWS APIs. The IdP authenticates the user and issues a **SAML assertion** containing identity and attribute information. AWS validates the assertion, maps it to an IAM role, and issues **temporary security credentials**. This approach centralizes authentication in the IdP, supports MFA at the IdP level, and reduces the need for long-term AWS credentials.

### Elements

- **Identity Provider (IdP)** – External system that authenticates users (e.g., Microsoft Entra ID, Okta, ADFS, Ping Identity).
- **Service Provider (SP)** – AWS, which consumes the SAML assertion.
- **SAML Assertion** – XML document containing authentication and authorization data.
- **IAM Role for SAML Federation** – Role assumed by federated users, defined with a trust policy for the IdP.
- **AWS STS AssumeRoleWithSAML** – API that exchanges the SAML assertion for temporary credentials.
- **Session Duration** – Configurable via IdP attribute `SessionDuration` (up to AWS limits).
- **Session Tags** – Attributes passed in the SAML assertion to tag the session for ABAC.

### Cases of Use

- **SSO to AWS Console** – Users log in via corporate portal and are redirected to AWS without re-entering credentials.
- **Programmatic Access** – CLI or SDK access using temporary credentials from SAML federation.
- **Attribute-Based Access Control (ABAC)** – Use SAML attributes to dynamically assign permissions.
- **Cross-Account Federation** – Federate into multiple AWS accounts from a single IdP.

example:: An engineer logs into the corporate Okta portal, selects the AWS app, and is redirected to the AWS console with a 1-hour session tied to a specific IAM role.

### Decision-Making

- **Protocol Choice** – Use SAML 2.0 when IdP supports it and you need enterprise-grade SSO.
- **Role Mapping** – Map IdP groups or attributes to specific IAM roles.
- **Session Duration** – Balance convenience with security; shorter sessions reduce risk.

### Takeaways

- SAML federation eliminates the need for IAM users for each person.
- Centralizes authentication and MFA in the IdP.
- Supports ABAC via session tags.

### Best Practices

- Use MFA at the IdP for all federated logins.
- Limit role trust policies to the specific SAML provider ARN.
- Pass only necessary attributes in the SAML assertion.
- Monitor role assumptions via CloudTrail.

### Pitfalls

- Misconfigured trust policies allowing unintended IdPs.
- Overly broad role permissions.
- Not validating SAML assertions properly.

### Expected Results

- Seamless SSO experience for users.
- Reduced credential management overhead.
- Improved security posture via centralized authentication.

### Challenges

- Coordinating attribute mapping between IdP and AWS.
- Managing multiple role mappings for large organizations.
- Debugging SAML assertion issues.

### Steps Workflow

- step-name:: Configure IdP
  - step-description:: Set up AWS as a service provider in your IdP.
  - step-importance:: Establishes trust relationship.
  - step-result:: IdP can issue SAML assertions for AWS.
  - step-pitfalls:: Incorrect metadata exchange.
  - step-traceability:: Linked to IdP integration docs.
  - step-example:: Add AWS app in Okta with SAML 2.0.

- step-name:: Create SAML Provider in AWS
  - step-description:: Upload IdP metadata to IAM.
  - step-importance:: Registers IdP in AWS.
  - step-result:: SAML provider ARN created.
  - step-pitfalls:: Using expired metadata.
  - step-traceability:: Linked to IAM configuration logs.
  - step-example:: `aws iam create-saml-provider --saml-metadata-document file://metadata.xml --name CorpIdP`

- step-name:: Create IAM Role for SAML Federation
  - step-description:: Define trust policy for the SAML provider and attach permission policies.
  - step-importance:: Grants federated access.
  - step-result:: Role ready for assumption via SAML.
  - step-pitfalls:: Over-permissive policies.
  - step-traceability:: Linked to IAM role repository.
  - step-example:: Trust policy with `Principal: { "Federated": "arn:aws:iam::123456789012:saml-provider/CorpIdP" }`

- step-name:: Test Federation
  - step-description:: Log in via IdP and access AWS.
  - step-importance:: Validates configuration.
  - step-result:: Successful SSO and role assumption.
  - step-pitfalls:: Assertion attribute mismatches.
  - step-traceability:: Linked to test plan.
  - step-example:: User logs in via ADFS and lands in AWS console.

### Reference

[SAML 2.0 federation – AWS IAM Documentation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_saml.html)  
[Enabling SAML 2.0 federated principals to access AWS Console](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_enable-console-saml.html)

### Glossary

[[SAML 2.0]]: Security Assertion Markup Language, XML-based standard for exchanging authentication and authorization data.  
[[IdP]]: Identity Provider, authenticates users and issues SAML assertions.  
[[SP]]: Service Provider, consumes SAML assertions to grant access.

### Concepts

[[AWS Identity Federation]]  
[[OIDC Federation AWS]]  
[[STS Temporary Credentials]]  
[[IAM Roles AWS]]  
[[AWS MFA]]
___
