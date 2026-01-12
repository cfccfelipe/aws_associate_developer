---
title: Asymmetric Encryption AWS
type: concept
importance: high
complexity: medium
priority: NaN
urgency: high
category: Encryption and Key Managment
status:
  - open
  - done
phase: draft
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#encryption"
  - "#asymmetric"
  - "#security"
  - "#kms"
audience:
  - Cloud Security Architect
  - Application Security Engineer
  - DevSecOps Engineer
moc: Encryption Fundamentals
moc_reason: explains
moc_strength: core
previous: "[[Symmetric Encryption AWS]]"
next: "[[Envelope Encryption AWS]]"
next_reason: extends
created_date: 2025-09-06
created_time: 20:36
t_element:
  - "**Public Key** – Used to encrypt data or verify signatures; can be shared openly."
  - "**Private Key** – Used to decrypt data or create signatures; must be kept secure."
  - "**Algorithms** – RSA (2048, 3072, 4096 bits), ECC (P-256, P-384, P-521)."
  - "**Key Management** – Keys generated and stored in KMS or CloudHSM."
  - "**Use Cases** – Secure key exchange, digital signatures, certificate-based authentication."
  - "**Integration** – Works with AWS Certificate Manager, ACM Private CA, and custom applications."
t_case_of_use:
  - "**Secure Key Exchange** – Encrypt a symmetric key with a public key for safe transmission."
  - "**Digital Signatures** – Sign data with a private key to prove authenticity."
  - "**TLS/SSL Certificates** – Use asymmetric keys for secure web communication."
t_choice:
  - Select algorithm and key size based on security and performance needs.
  - Decide between KMS-managed or CloudHSM-managed keys.
t_judgment: Determine whether keys will be used for encryption, signing, or both.
t_insight:
  - Asymmetric encryption enables secure communication without sharing secret keys.
  - Private key protection is critical—compromise undermines all security guarantees.
  - AWS services integrate asymmetric keys for encryption and authentication workflows.
t_best_practice:
  - Use the smallest key size that meets security requirements to optimize performance.
  - Store private keys only in secure, managed services like KMS or CloudHSM.
  - Rotate keys periodically and retire compromised keys immediately.
t_pitfall:
  - Using asymmetric encryption for large data sets is inefficient—use it to protect symmetric keys instead.
  - Exposing private keys compromises all encrypted data and signatures.
  - Not enforcing access controls on key usage.
t_results:
  - Secure, authenticated communication channels.
  - Compliance with encryption and signature requirements.
  - Reduced risk of key compromise through managed services.
t_challenge:
  - Balancing key size for security vs. performance.
  - Managing key lifecycle across multiple accounts and regions.
  - Ensuring compatibility with partner systems and protocols.
t_step-name:
  - Create Asymmetric CMK
  - Distribute Public Key
  - Encrypt or Sign Data
  - Decrypt or Verify
  - Monitor and Audit
t_step-description:
  - Use KMS or CloudHSM to generate an asymmetric key pair.
  - Export or share the public key for encryption or signature verification.
  - Use the public key to encrypt or the private key to sign.
  - Use the private key to decrypt or the public key to verify signatures.
  - Track key usage via CloudTrail and audit logs.
t_step-importance:
  - Establishes the key material for encryption/signing.
  - Enables secure communication without exposing the private key.
  - Protects confidentiality or ensures authenticity.
  - Completes the secure communication or validation process.
  - Ensures compliance and detects misuse.
t_step-result:
  - Key pair stored securely in AWS.
  - Public key available to authorized parties.
  - Encrypted data or digital signature.
  - Plaintext data or verified authenticity.
  - Audit-ready records of key operations.
t_step-pitfalls:
  - Choosing wrong key spec for intended use.
  - Sharing with unauthorized recipients.
  - Using wrong key for the operation.
  - Attempting decryption with public key.
  - Not enabling logging in all regions.
t_step-traceability:
  - Linked to key inventory.
  - Linked to key distribution logs.
  - Linked to encryption/signing logs.
  - Linked to decryption/verification logs.
  - Linked to compliance reports.
t_step-example:
  - "`aws kms create-key --key-spec RSA_2048 --key-usage ENCRYPT_DECRYPT`"
  - "`aws kms get-public-key --key-id `"
  - Encrypt data key before sending to partner.
  - Verify signed document with sender's public key.
  - Review `Sign` and `Verify` API calls.
t_context: Asymmetric Encryption AWS uses a pair of cryptographic keys—a public key and a private key—for encryption, decryption, and digital signatures. In AWS, it is supported by AWS KMS and AWS CloudHSM for scenarios requiring secure key exchange, authentication, and non-repudiation.
t_summary: "Asymmetric encryption in AWS separates encryption and decryption operations between two keys: the public key (shared) and the private key (kept secret). This model enables secure communication without sharing secret keys and supports digital signatures for verifying authenticity. AWS implements asymmetric encryption using algorithms like RSA and ECC, with keys managed in KMS or CloudHSM for compliance and security."
t_example: A Lambda function encrypts a data key with an RSA public key stored in KMS, then sends it to a partner who decrypts it with their private key.
---

### Context

context:: [[Asymmetric Encryption AWS]] uses a pair of cryptographic keys—a public key and a private key—for encryption, decryption, and digital signatures. In AWS, it is supported by [[AWS KMS]] and [[AWS CloudHSM]] for scenarios requiring secure key exchange, authentication, and non-repudiation.

### Summary

summary:: Asymmetric encryption in AWS separates encryption and decryption operations between two keys: the public key (shared) and the private key (kept secret). This model enables secure communication without sharing secret keys and supports digital signatures for verifying authenticity. AWS implements asymmetric encryption using algorithms like RSA and ECC, with keys managed in KMS or CloudHSM for compliance and security.

### Elements

- element:: **Public Key** – Used to encrypt data or verify signatures; can be shared openly.
- element:: **Private Key** – Used to decrypt data or create signatures; must be kept secure.
- element:: **Algorithms** – RSA (2048, 3072, 4096 bits), ECC (P-256, P-384, P-521).
- element:: **Key Management** – Keys generated and stored in KMS or CloudHSM.
- element:: **Use Cases** – Secure key exchange, digital signatures, certificate-based authentication.
- element:: **Integration** – Works with AWS Certificate Manager, ACM Private CA, and custom applications.

### Cases of Use

- case_of_use:: **Secure Key Exchange** – Encrypt a symmetric key with a public key for safe transmission.
- case_of_use:: **Digital Signatures** – Sign data with a private key to prove authenticity.
- case_of_use:: **TLS/SSL Certificates** – Use asymmetric keys for secure web communication.

example:: A Lambda function encrypts a data key with an RSA public key stored in KMS, then sends it to a partner who decrypts it with their private key.

### Decision-Making

- choice:: Select algorithm and key size based on security and performance needs.
- choice:: Decide between KMS-managed or CloudHSM-managed keys.
- judgment:: Determine whether keys will be used for encryption, signing, or both.

### Takeaways

- insight:: Asymmetric encryption enables secure communication without sharing secret keys.
- insight:: Private key protection is critical—compromise undermines all security guarantees.
- insight:: AWS services integrate asymmetric keys for encryption and authentication workflows.

### Best Practices

- best_practice:: Use the smallest key size that meets security requirements to optimize performance.
- best_practice:: Store private keys only in secure, managed services like KMS or CloudHSM.
- best_practice:: Rotate keys periodically and retire compromised keys immediately.

### Pitfalls

- pitfall:: Using asymmetric encryption for large data sets is inefficient—use it to protect symmetric keys instead.
- pitfall:: Exposing private keys compromises all encrypted data and signatures.
- pitfall:: Not enforcing access controls on key usage.

### Expected Results

- results:: Secure, authenticated communication channels.
- results:: Compliance with encryption and signature requirements.
- results:: Reduced risk of key compromise through managed services.

### Challenges

- challenge:: Balancing key size for security vs. performance.
- challenge:: Managing key lifecycle across multiple accounts and regions.
- challenge:: Ensuring compatibility with partner systems and protocols.

### Steps Workflow

- step-name:: Create Asymmetric CMK
  - step-description:: Use KMS or CloudHSM to generate an asymmetric key pair.
  - step-importance:: Establishes the key material for encryption/signing.
  - step-result:: Key pair stored securely in AWS.
  - step-pitfalls:: Choosing wrong key spec for intended use.
  - step-traceability:: Linked to key inventory.
  - step-example:: `aws kms create-key --key-spec RSA_2048 --key-usage ENCRYPT_DECRYPT`

- step-name:: Distribute Public Key
  - step-description:: Export or share the public key for encryption or signature verification.
  - step-importance:: Enables secure communication without exposing the private key.
  - step-result:: Public key available to authorized parties.
  - step-pitfalls:: Sharing with unauthorized recipients.
  - step-traceability:: Linked to key distribution logs.
  - step-example:: `aws kms get-public-key --key-id <key-id>`

- step-name:: Encrypt or Sign Data
  - step-description:: Use the public key to encrypt or the private key to sign.
  - step-importance:: Protects confidentiality or ensures authenticity.
  - step-result:: Encrypted data or digital signature.
  - step-pitfalls:: Using wrong key for the operation.
  - step-traceability:: Linked to encryption/signing logs.
  - step-example:: Encrypt data key before sending to partner.

- step-name:: Decrypt or Verify
  - step-description:: Use the private key to decrypt or the public key to verify signatures.
  - step-importance:: Completes the secure communication or validation process.
  - step-result:: Plaintext data or verified authenticity.
  - step-pitfalls:: Attempting decryption with public key.
  - step-traceability:: Linked to decryption/verification logs.
  - step-example:: Verify signed document with sender's public key.

- step-name:: Monitor and Audit
  - step-description:: Track key usage via CloudTrail and audit logs.
  - step-importance:: Ensures compliance and detects misuse.
  - step-result:: Audit-ready records of key operations.
  - step-pitfalls:: Not enabling logging in all regions.
  - step-traceability:: Linked to compliance reports.
  - step-example:: Review `Sign` and `Verify` API calls.

### Reference

[[AWS]] - [[KMS Asymmetric Keys Documentation]]  
[[AWS]] - [[CloudHSM Documentation]]

### Glossary

[[Public Key]]: Key used to encrypt data or verify signatures.  
[[Private Key]]: Key used to decrypt data or create signatures.  
[[RSA]]: Widely used asymmetric encryption algorithm.  
[[ECC]]: Elliptic Curve Cryptography, efficient asymmetric algorithm.

### Concepts

[[Symmetric Encryption AWS]]  
[[Envelope Encryption AWS]]  
[[Digital Signatures AWS]]  
[[Public Key Infrastructure]]  
[[AWS Certificate Manager]]
___
