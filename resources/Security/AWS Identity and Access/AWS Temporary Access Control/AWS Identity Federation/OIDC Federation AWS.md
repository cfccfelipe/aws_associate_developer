---
title: OIDC Federation AWS
type: concept
importance: high
complexity: medium
priority: NaN
urgency: high
category: AWS Temporary Access Control
status:
  - open
  - mark
  - done
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#oidc"
  - "#federation"
  - "#sso"
  - "#aws"
audience:
  - Cloud Security Architect
  - DevOps Engineer
  - Compliance Officer
  - Application Developer
moc: AWS Identity Federation
moc_reason: part_of
moc_strength: core
previous: "[[SAML Federation AWS]]"
next: "[[STS Temporary Credentials]]"
next_reason: extends
created_date: 2025-09-07
created_time: 08:30
t_step-name:
  - Create OIDC Identity Provider in AWS
  - Create IAM Role for OIDC Federation
  - Obtain JWT from IdP
  - Assume Role with Web Identity
t_step-description:
  - Register the IdP URL and thumbprint in IAM.
  - Define trust policy for the OIDC provider and attach permission policies.
  - Authenticate with IdP to receive JWT.
  - Call `AssumeRoleWithWebIdentity` with JWT.
t_step-importance:
  - Establishes trust anchor.
  - Grants federated access.
  - Proof of identity.
  - Exchanges token for AWS credentials.
t_step-result:
  - OIDC provider ARN created.
  - Role ready for assumption via OIDC.
  - Valid JWT for AWS STS.
  - Temporary credentials issued.
t_step-pitfalls:
  - Incorrect thumbprint or URL.
  - Over-permissive policies.
  - Expired token.
  - Mismatched `aud` claim.
t_step-traceability:
  - Linked to IAM configuration logs.
  - Linked to IAM role repository.
  - Linked to IdP logs.
  - Linked to STS logs.
t_step-example:
  - "`aws iam create-open-id-connect-provider --url https://token.actions.githubusercontent.com --thumbprint-list --client-id-list sts.amazonaws.com`"
  - Trust policy with `Condition` on `token.actions.githubusercontent.com:sub`.
  - GitHub Actions job obtains JWT from GitHub OIDC endpoint.
  - "`aws sts assume-role-with-web-identity --role-arn arn:aws:iam::123456789012:role/DeployRole --role-session-name GitHubDeploy --web-identity-token file://token.jwt`"
t_context: OIDC Federation AWS refers to the use of the OpenID Connect (OIDC) standard to establish trust between an external OIDC-compatible Identity Provider (IdP) and AWS. It allows workloads or users authenticated by the IdP to obtain temporary AWS credentials via AWS STS, without storing long-term AWS access keys.
t_summary: OIDC federation in AWS is commonly used for machine-to-machine authentication (e.g., CI/CD pipelines, serverless apps, automated scripts) and for human user authentication in certain scenarios. The IdP issues a JSON Web Token (JWT) after authentication, which AWS validates against a registered OIDC identity provider configuration. AWS then maps the authenticated principal to an IAM role and issues temporary credentials. This approach is widely used with GitHub Actions, Kubernetes service accounts (via IRSA), and other OIDC-compatible systems.
t_example: A GitHub Actions workflow uses OIDC to request temporary AWS credentials for deploying to S3, with the trust policy restricted to a specific repo and branch.
---

### Context

context:: [[OIDC Federation AWS]] refers to the use of the **OpenID Connect (OIDC)** standard to establish trust between an external OIDC-compatible **Identity Provider (IdP)** and AWS. It allows workloads or users authenticated by the IdP to obtain **temporary AWS credentials** via AWS STS, without storing long-term AWS access keys.

### Summary

summary:: OIDC federation in AWS is commonly used for **machine-to-machine** authentication (e.g., CI/CD pipelines, serverless apps, automated scripts) and for **human user** authentication in certain scenarios. The IdP issues a **JSON Web Token (JWT)** after authentication, which AWS validates against a registered OIDC identity provider configuration. AWS then maps the authenticated principal to an IAM role and issues temporary credentials. This approach is widely used with GitHub Actions, Kubernetes service accounts (via IRSA), and other OIDC-compatible systems.

### Elements

- **OIDC Identity Provider in IAM** – AWS resource representing the external IdP.
- **Provider URL** – HTTPS endpoint of the IdP’s OIDC discovery document.
- **Audience (aud)** – Identifier expected in the JWT, often `sts.amazonaws.com`.
- **JSON Web Token (JWT)** – Token containing claims like `sub`, `aud`, `exp`.
- **IAM Role for OIDC Federation** – Role with trust policy allowing the OIDC provider.
- **AWS STS AssumeRoleWithWebIdentity** – API to exchange JWT for temporary credentials.
- **Session Duration** – Configurable, typically shorter for automation security.
- **Condition Keys** – Used in trust policies to restrict which identities can assume the role.

### Cases of Use

- **CI/CD Pipelines** – GitHub Actions authenticating to AWS without stored secrets.
- **Kubernetes IRSA** – Pods assuming IAM roles via OIDC federation with EKS cluster’s IdP.
- **Serverless Functions** – Functions in other clouds or platforms accessing AWS resources.
- **Cross-Platform Integrations** – External services needing temporary AWS access.

example:: A GitHub Actions workflow uses OIDC to request temporary AWS credentials for deploying to S3, with the trust policy restricted to a specific repo and branch.

### Decision-Making

- **Protocol Choice** – Use OIDC for modern, token-based federation, especially for workloads.
- **Trust Policy Restrictions** – Use `StringEquals` on `sub` and `aud` claims to limit access.
- **Session Duration** – Keep short for automation; balance with job runtime.

### Takeaways

- OIDC federation removes the need for long-term AWS credentials in external systems.
- JWT claims allow fine-grained trust policy conditions.
- Ideal for automation and ephemeral workloads.

### Best Practices

- Restrict trust policies to specific `sub` and `aud` values.
- Rotate IdP signing keys and update AWS thumbprints.
- Monitor role assumptions via CloudTrail.
- Use short session durations for automation.

### Pitfalls

- Overly broad trust policies allowing unintended principals.
- Not validating JWT claims properly.
- Expired or mismatched IdP thumbprints causing failures.

### Expected Results

- Secure, secretless authentication for workloads and users.
- Reduced credential management overhead.
- Improved security posture for automation pipelines.

### Challenges

- Coordinating claim formats between IdP and AWS.
- Managing multiple OIDC providers in large organizations.
- Debugging JWT validation errors.

### Steps Workflow

- step-name:: Create OIDC Identity Provider in AWS
  - step-description:: Register the IdP URL and thumbprint in IAM.
  - step-importance:: Establishes trust anchor.
  - step-result:: OIDC provider ARN created.
  - step-pitfalls:: Incorrect thumbprint or URL.
  - step-traceability:: Linked to IAM configuration logs.
  - step-example:: `aws iam create-open-id-connect-provider --url https://token.actions.githubusercontent.com --thumbprint-list <thumbprint> --client-id-list sts.amazonaws.com`

- step-name:: Create IAM Role for OIDC Federation
  - step-description:: Define trust policy for the OIDC provider and attach permission policies.
  - step-importance:: Grants federated access.
  - step-result:: Role ready for assumption via OIDC.
  - step-pitfalls:: Over-permissive policies.
  - step-traceability:: Linked to IAM role repository.
  - step-example:: Trust policy with `Condition` on `token.actions.githubusercontent.com:sub`.

- step-name:: Obtain JWT from IdP
  - step-description:: Authenticate with IdP to receive JWT.
  - step-importance:: Proof of identity.
  - step-result:: Valid JWT for AWS STS.
  - step-pitfalls:: Expired token.
  - step-traceability:: Linked to IdP logs.
  - step-example:: GitHub Actions job obtains JWT from GitHub OIDC endpoint.

- step-name:: Assume Role with Web Identity
  - step-description:: Call `AssumeRoleWithWebIdentity` with JWT.
  - step-importance:: Exchanges token for AWS credentials.
  - step-result:: Temporary credentials issued.
  - step-pitfalls:: Mismatched `aud` claim.
  - step-traceability:: Linked to STS logs.
  - step-example:: `aws sts assume-role-with-web-identity --role-arn arn:aws:iam::123456789012:role/DeployRole --role-session-name GitHubDeploy --web-identity-token file://token.jwt`

### Reference

[OIDC federation – AWS IAM Documentation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_oidc.html)  
[Configuring OpenID Connect in AWS for GitHub Actions](https://docs.github.com/en/actions/how-tos/secure-your-work/security-harden-deployments/oidc-in-aws)  
[Create an OIDC identity provider in IAM](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_create_oidc.html)

### Glossary

[[OIDC]]: OpenID Connect, an identity layer on top of OAuth 2.0.  
[[JWT]]: JSON Web Token, a compact, URL-safe means of representing claims.  
[[aud]]: Audience claim in JWT, indicating the intended recipient.  
[[sub]]: Subject claim in JWT, identifying the principal.

### Concepts

[[AWS Identity Federation]]  
[[SAML Federation AWS]]  
[[STS Temporary Credentials]]  
[[IAM Roles AWS]]  
[[AWS MFA]]
___
