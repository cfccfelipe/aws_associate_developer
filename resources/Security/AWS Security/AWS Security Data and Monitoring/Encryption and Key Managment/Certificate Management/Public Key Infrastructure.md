---
title: Public Key Infrastructure
type: concept
importance: high
complexity: high
priority: NaN
urgency: high
category: Encryption and Key Managment
status:
  - open
  - mark
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#pki"
  - "#security"
  - "#cryptography"
  - "#certificates"
audience:
  - Cloud Security Architect
  - Compliance Officer
  - DevSecOps Engineer
moc: Certificate Management
moc_reason: explains
moc_strength: core
previous: "[[Certificate Management]]"
next: "[[AWS Certificate Manager]]"
next_reason: extends
created_date: 2025-09-06
created_time: 20:40
t_element:
  - "**Certificate Authority (CA)** – Entity that issues and manages digital certificates."
  - "**Root CA** – The top-level CA in a trust hierarchy."
  - "**Intermediate CA** – Subordinate CA that issues certificates on behalf of the root."
  - "**Digital Certificate** – Document binding a public key to an entity, signed by a CA."
  - "**Certificate Revocation List (CRL)** – List of invalidated certificates."
  - "**Online Certificate Status Protocol (OCSP)** – Real-time certificate status checking."
  - "**Trust Store** – Repository of trusted root certificates."
t_case_of_use:
  - "**TLS/SSL for Web Applications** – Secure HTTPS connections using ACM-issued certificates."
  - "**Mutual TLS Authentication** – Authenticate clients and servers in IoT or API workloads."
  - "**Code Signing** – Verify authenticity of software packages."
t_choice:
  - Decide between public CA (internet trust) or private CA (internal trust).
  - Determine certificate validity periods and renewal processes.
t_judgment: Select revocation method (CRL vs. OCSP) based on performance and compliance.
t_insight:
  - PKI is the foundation for secure identity and encryption in AWS.
  - Proper CA hierarchy design improves security and scalability.
  - Certificate lifecycle management is critical for maintaining trust.
t_best_practice:
  - Use short-lived certificates to reduce exposure risk.
  - Automate certificate issuance and renewal.
  - Protect CA private keys with HSMs or CloudHSM.
t_pitfall:
  - Allowing expired or revoked certificates to remain in use.
  - Weak CA key protection undermines entire trust hierarchy.
  - Poorly managed trust stores can lead to unauthorized trust.
t_results:
  - Secure, authenticated communications.
  - Compliance with encryption and identity verification standards.
  - Reduced risk of man-in-the-middle attacks.
t_challenge:
  - Managing PKI across hybrid and multi-cloud environments.
  - Balancing certificate validity with operational overhead.
  - Ensuring timely revocation and distribution of CRLs.
t_step-name:
  - Design CA Hierarchy
  - Deploy CA Infrastructure
  - Issue Certificates
  - Manage Certificate Lifecycle
  - Distribute Trust Anchors
t_step-description:
  - Define root and intermediate CAs for trust delegation.
  - Use ACM Private CA or integrate external CA.
  - Generate and sign certificates for entities.
  - Monitor, renew, and revoke certificates as needed.
  - Provide trusted root and intermediate certificates to clients.
t_step-importance:
  - Establishes scalable, secure trust model.
  - Enables certificate issuance.
  - Binds identities to public keys.
  - Maintains trust and compliance.
  - Enables verification of issued certificates.
t_step-result:
  - Documented PKI architecture.
  - Operational CA.
  - Trusted certificates in use.
  - Valid, trusted certificates.
  - Clients trust issued certificates.
t_step-pitfalls:
  - Using root CA for direct certificate issuance.
  - Misconfigured CA permissions.
  - Issuing without proper identity verification.
  - Missing renewal deadlines.
  - Distributing to unauthorized parties.
t_step-traceability:
  - Linked to PKI design documentation.
  - Linked to CA deployment records.
  - Linked to issuance logs.
  - Linked to lifecycle management policy.
  - Linked to trust store management.
t_step-example:
  - Root CA offline, intermediate CA online for issuance.
  - Create ACM Private CA in AWS Console.
  - ACM issues TLS certificate for API Gateway.
  - Automate renewal with ACM.
  - Deploy root CA cert to IoT devices.
t_context: Public Key Infrastructure (PKI) is the framework of policies, roles, hardware, software, and procedures needed to create, manage, distribute, use, store, and revoke digital certificates. In AWS, PKI underpins services like ACM, ACM Private CA, and IoT Core, enabling secure authentication, encryption, and integrity verification.
t_summary: PKI uses asymmetric cryptography to bind public keys to entities via digital certificates issued by trusted Certificate Authorities (CAs). It establishes trust hierarchies, enabling secure communications and identity verification across networks. AWS provides managed PKI capabilities through ACM and ACM Private CA, integrating with workloads for TLS/SSL, code signing, and device authentication.
t_example: An ACM Private CA issues client certificates for IoT devices, enabling mutual TLS authentication with AWS IoT Core.
---

### Context

context:: [[Public Key Infrastructure]] (PKI) is the framework of policies, roles, hardware, software, and procedures needed to create, manage, distribute, use, store, and revoke digital certificates. In AWS, PKI underpins services like ACM, ACM Private CA, and IoT Core, enabling secure authentication, encryption, and integrity verification.

### Summary

summary:: PKI uses asymmetric cryptography to bind public keys to entities via digital certificates issued by trusted Certificate Authorities (CAs). It establishes trust hierarchies, enabling secure communications and identity verification across networks. AWS provides managed PKI capabilities through ACM and ACM Private CA, integrating with workloads for TLS/SSL, code signing, and device authentication.

### Elements

- element:: **Certificate Authority (CA)** – Entity that issues and manages digital certificates.
- element:: **Root CA** – The top-level CA in a trust hierarchy.
- element:: **Intermediate CA** – Subordinate CA that issues certificates on behalf of the root.
- element:: **Digital Certificate** – Document binding a public key to an entity, signed by a CA.
- element:: **Certificate Revocation List (CRL)** – List of invalidated certificates.
- element:: **Online Certificate Status Protocol (OCSP)** – Real-time certificate status checking.
- element:: **Trust Store** – Repository of trusted root certificates.

### Cases of Use

- case_of_use:: **TLS/SSL for Web Applications** – Secure HTTPS connections using ACM-issued certificates.
- case_of_use:: **Mutual TLS Authentication** – Authenticate clients and servers in IoT or API workloads.
- case_of_use:: **Code Signing** – Verify authenticity of software packages.

example:: An ACM Private CA issues client certificates for IoT devices, enabling mutual TLS authentication with AWS IoT Core.

### Decision-Making

- choice:: Decide between public CA (internet trust) or private CA (internal trust).
- choice:: Determine certificate validity periods and renewal processes.
- judgment:: Select revocation method (CRL vs. OCSP) based on performance and compliance.

### Takeaways

- insight:: PKI is the foundation for secure identity and encryption in AWS.
- insight:: Proper CA hierarchy design improves security and scalability.
- insight:: Certificate lifecycle management is critical for maintaining trust.

### Best Practices

- best_practice:: Use short-lived certificates to reduce exposure risk.
- best_practice:: Automate certificate issuance and renewal.
- best_practice:: Protect CA private keys with HSMs or CloudHSM.

### Pitfalls

- pitfall:: Allowing expired or revoked certificates to remain in use.
- pitfall:: Weak CA key protection undermines entire trust hierarchy.
- pitfall:: Poorly managed trust stores can lead to unauthorized trust.

### Expected Results

- results:: Secure, authenticated communications.
- results:: Compliance with encryption and identity verification standards.
- results:: Reduced risk of man-in-the-middle attacks.

### Challenges

- challenge:: Managing PKI across hybrid and multi-cloud environments.
- challenge:: Balancing certificate validity with operational overhead.
- challenge:: Ensuring timely revocation and distribution of CRLs.

### Steps Workflow

- step-name:: Design CA Hierarchy
  - step-description:: Define root and intermediate CAs for trust delegation.
  - step-importance:: Establishes scalable, secure trust model.
  - step-result:: Documented PKI architecture.
  - step-pitfalls:: Using root CA for direct certificate issuance.
  - step-traceability:: Linked to PKI design documentation.
  - step-example:: Root CA offline, intermediate CA online for issuance.

- step-name:: Deploy CA Infrastructure
  - step-description:: Use ACM Private CA or integrate external CA.
  - step-importance:: Enables certificate issuance.
  - step-result:: Operational CA.
  - step-pitfalls:: Misconfigured CA permissions.
  - step-traceability:: Linked to CA deployment records.
  - step-example:: Create ACM Private CA in AWS Console.

- step-name:: Issue Certificates
  - step-description:: Generate and sign certificates for entities.
  - step-importance:: Binds identities to public keys.
  - step-result:: Trusted certificates in use.
  - step-pitfalls:: Issuing without proper identity verification.
  - step-traceability:: Linked to issuance logs.
  - step-example:: ACM issues TLS certificate for API Gateway.

- step-name:: Manage Certificate Lifecycle
  - step-description:: Monitor, renew, and revoke certificates as needed.
  - step-importance:: Maintains trust and compliance.
  - step-result:: Valid, trusted certificates.
  - step-pitfalls:: Missing renewal deadlines.
  - step-traceability:: Linked to lifecycle management policy.
  - step-example:: Automate renewal with ACM.

- step-name:: Distribute Trust Anchors
  - step-description:: Provide trusted root and intermediate certificates to clients.
  - step-importance:: Enables verification of issued certificates.
  - step-result:: Clients trust issued certificates.
  - step-pitfalls:: Distributing to unauthorized parties.
  - step-traceability:: Linked to trust store management.
  - step-example:: Deploy root CA cert to IoT devices.

### Reference

[[AWS]] - [[ACM Private CA Documentation]]  
[[AWS]] - [[AWS Certificate Manager Documentation]]

### Glossary

[[CA]]: Certificate Authority, entity that issues and manages digital certificates.  
[[CRL]]: Certificate Revocation List, list of revoked certificates.  
[[OCSP]]: Protocol for real-time certificate status checking.

### Concepts

[[Digital Signatures AWS]]  
[[AWS Certificate Manager]]  
[[Application-Level Encryption AWS]]  
[[AWS CloudHSM]]  
[[Asymmetric Encryption AWS]]
___
