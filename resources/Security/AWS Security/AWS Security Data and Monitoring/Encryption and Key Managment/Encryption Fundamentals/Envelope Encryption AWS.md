---
title: Envelope Encryption AWS
type: concept
importance: high
complexity: medium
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
  - "#encryption"
  - "#envelope"
  - "#security"
  - "#kms"
audience:
  - Cloud Security Architect
  - Application Security Engineer
  - DevSecOps Engineer
moc: Encryption Fundamentals
moc_reason: explains
moc_strength: core
previous: "[[Asymmetric Encryption AWS]]"
next: "[[Hash Functions AWS]]"
next_reason: extends
created_date: 2025-09-06
created_time: 20:37
t_element:
  - "**Data Key** – Symmetric key used to encrypt the actual data."
  - "**Master Key (CMK)** – Key in KMS or CloudHSM used to encrypt the data key."
  - "**Plaintext Data Key** – Temporarily available in memory for encryption/decryption."
  - "**Encrypted Data Key (EDK)** – Data key encrypted with the master key."
  - "**Encryption Context** – Optional metadata binding encryption to a specific context."
  - "**Key Rotation** – Rotating the master key only requires re-encrypting the data keys, not the data."
t_case_of_use:
  - "**S3 Server-Side Encryption (SSE-KMS)** – Each object encrypted with a unique data key, which is encrypted with a CMK."
  - "**Application-Level Encryption** – Use AWS Encryption SDK to implement envelope encryption in custom apps."
  - "**Database Encryption** – RDS uses envelope encryption for storage and backups."
t_choice:
  - Decide whether to use AWS-managed or customer-managed CMKs.
  - Determine where encryption/decryption of data keys will occur (service-side vs. client-side).
t_judgment: Select algorithms and key sizes for data keys based on performance and compliance.
t_insight:
  - Envelope encryption improves scalability by avoiding direct use of master keys for bulk data.
  - It limits the exposure of master keys, reducing risk.
  - Key rotation is simplified—only data keys need re-encryption.
t_best_practice:
  - Never store plaintext data keys; discard them immediately after use.
  - Use encryption context to bind data keys to specific operations or resources.
  - Enable CloudTrail logging for all KMS operations.
t_pitfall:
  - Retaining plaintext data keys in logs or memory dumps.
  - Mismanaging encrypted data keys can lead to data loss.
  - Using the same data key for multiple unrelated datasets.
t_results:
  - Secure, scalable encryption for large datasets.
  - Simplified key rotation and compliance management.
  - Reduced risk of master key compromise.
t_challenge:
  - Managing encrypted data keys alongside encrypted data.
  - Ensuring encryption context is applied consistently.
  - Balancing performance with security requirements.
t_step-name:
  - Request Data Key
  - Encrypt Data
  - Store Encrypted Data Key
  - Decrypt Data
  - Rotate Master Key
t_step-description:
  - Use KMS `GenerateDataKey` to obtain a plaintext and encrypted data key.
  - Use the plaintext data key to encrypt the data locally or in the service.
  - Save the encrypted data key alongside the encrypted data.
  - Retrieve encrypted data key, decrypt it with KMS, then decrypt the data.
  - Enable automatic rotation or manually re-encrypt data keys with a new CMK.
t_step-importance:
  - Establishes the key material for encryption.
  - Protects the actual data.
  - Required for future decryption.
  - Restores original plaintext.
  - Maintains security over time.
t_step-result:
  - Data key pair ready for use.
  - Encrypted data and encrypted data key.
  - Data and key stored securely.
  - Data available for use.
  - Updated encrypted data keys without re-encrypting data.
t_step-pitfalls:
  - Storing plaintext key insecurely.
  - Forgetting to delete plaintext key from memory.
  - Losing the encrypted data key makes decryption impossible.
  - Not validating encryption context.
  - Skipping rotation for long-lived keys.
t_step-traceability:
  - Linked to KMS API logs.
  - Linked to encryption process logs.
  - Linked to storage metadata.
  - Linked to decryption logs.
  - Linked to key rotation policy.
t_step-example:
  - "`aws kms generate-data-key --key-id --key-spec AES_256`"
  - AWS Encryption SDK encrypts file with data key.
  - Store EDK in object metadata in S3.
  - "`aws kms decrypt --ciphertext-blob fileb://edk.bin`"
  - Re-encrypt EDKs with new CMK.
t_context: Envelope Encryption AWS is a layered encryption strategy where a data key encrypts the actual data, and that data key is itself encrypted (wrapped) with a master key. In AWS, this is implemented using AWS KMS or AWS CloudHSM to protect the master key, enabling secure and scalable encryption for large datasets.
t_summary: Envelope encryption separates the encryption of data from the encryption of keys. AWS services generate a unique data key for each encryption operation, encrypt the data with it, and then encrypt the data key with a master key (CMK). This approach improves performance, limits key exposure, and simplifies key rotation without re-encrypting all data.
t_example: An application requests a data key from KMS, encrypts a file locally with the plaintext key, stores the encrypted file alongside the encrypted data key, and discards the plaintext key.
---

### Context

context:: [[Envelope Encryption AWS]] is a layered encryption strategy where a data key encrypts the actual data, and that data key is itself encrypted (wrapped) with a master key. In AWS, this is implemented using [[AWS KMS]] or [[AWS CloudHSM]] to protect the master key, enabling secure and scalable encryption for large datasets.

### Summary

summary:: Envelope encryption separates the encryption of data from the encryption of keys. AWS services generate a unique data key for each encryption operation, encrypt the data with it, and then encrypt the data key with a master key (CMK). This approach improves performance, limits key exposure, and simplifies key rotation without re-encrypting all data.

### Elements

- element:: **Data Key** – Symmetric key used to encrypt the actual data.
- element:: **Master Key (CMK)** – Key in KMS or CloudHSM used to encrypt the data key.
- element:: **Plaintext Data Key** – Temporarily available in memory for encryption/decryption.
- element:: **Encrypted Data Key (EDK)** – Data key encrypted with the master key.
- element:: **Encryption Context** – Optional metadata binding encryption to a specific context.
- element:: **Key Rotation** – Rotating the master key only requires re-encrypting the data keys, not the data.

### Cases of Use

- case_of_use:: **S3 Server-Side Encryption (SSE-KMS)** – Each object encrypted with a unique data key, which is encrypted with a CMK.
- case_of_use:: **Application-Level Encryption** – Use AWS Encryption SDK to implement envelope encryption in custom apps.
- case_of_use:: **Database Encryption** – RDS uses envelope encryption for storage and backups.

example:: An application requests a data key from KMS, encrypts a file locally with the plaintext key, stores the encrypted file alongside the encrypted data key, and discards the plaintext key.

### Decision-Making

- choice:: Decide whether to use AWS-managed or customer-managed CMKs.
- choice:: Determine where encryption/decryption of data keys will occur (service-side vs. client-side).
- judgment:: Select algorithms and key sizes for data keys based on performance and compliance.

### Takeaways

- insight:: Envelope encryption improves scalability by avoiding direct use of master keys for bulk data.
- insight:: It limits the exposure of master keys, reducing risk.
- insight:: Key rotation is simplified—only data keys need re-encryption.

### Best Practices

- best_practice:: Never store plaintext data keys; discard them immediately after use.
- best_practice:: Use encryption context to bind data keys to specific operations or resources.
- best_practice:: Enable CloudTrail logging for all KMS operations.

### Pitfalls

- pitfall:: Retaining plaintext data keys in logs or memory dumps.
- pitfall:: Mismanaging encrypted data keys can lead to data loss.
- pitfall:: Using the same data key for multiple unrelated datasets.

### Expected Results

- results:: Secure, scalable encryption for large datasets.
- results:: Simplified key rotation and compliance management.
- results:: Reduced risk of master key compromise.

### Challenges

- challenge:: Managing encrypted data keys alongside encrypted data.
- challenge:: Ensuring encryption context is applied consistently.
- challenge:: Balancing performance with security requirements.

### Steps Workflow

- step-name:: Request Data Key
  - step-description:: Use KMS `GenerateDataKey` to obtain a plaintext and encrypted data key.
  - step-importance:: Establishes the key material for encryption.
  - step-result:: Data key pair ready for use.
  - step-pitfalls:: Storing plaintext key insecurely.
  - step-traceability:: Linked to KMS API logs.
  - step-example:: `aws kms generate-data-key --key-id <CMK> --key-spec AES_256`

- step-name:: Encrypt Data
  - step-description:: Use the plaintext data key to encrypt the data locally or in the service.
  - step-importance:: Protects the actual data.
  - step-result:: Encrypted data and encrypted data key.
  - step-pitfalls:: Forgetting to delete plaintext key from memory.
  - step-traceability:: Linked to encryption process logs.
  - step-example:: AWS Encryption SDK encrypts file with data key.

- step-name:: Store Encrypted Data Key
  - step-description:: Save the encrypted data key alongside the encrypted data.
  - step-importance:: Required for future decryption.
  - step-result:: Data and key stored securely.
  - step-pitfalls:: Losing the encrypted data key makes decryption impossible.
  - step-traceability:: Linked to storage metadata.
  - step-example:: Store EDK in object metadata in S3.

- step-name:: Decrypt Data
  - step-description:: Retrieve encrypted data key, decrypt it with KMS, then decrypt the data.
  - step-importance:: Restores original plaintext.
  - step-result:: Data available for use.
  - step-pitfalls:: Not validating encryption context.
  - step-traceability:: Linked to decryption logs.
  - step-example:: `aws kms decrypt --ciphertext-blob fileb://edk.bin`

- step-name:: Rotate Master Key
  - step-description:: Enable automatic rotation or manually re-encrypt data keys with a new CMK.
  - step-importance:: Maintains security over time.
  - step-result:: Updated encrypted data keys without re-encrypting data.
  - step-pitfalls:: Skipping rotation for long-lived keys.
  - step-traceability:: Linked to key rotation policy.
  - step-example:: Re-encrypt EDKs with new CMK.

### Reference

[[AWS]] - [[KMS Envelope Encryption Documentation]]  
[[AWS]] - [[AWS Encryption SDK Documentation]]

### Glossary

[[Data Key]]: Symmetric key used to encrypt data in envelope encryption.  
[[Encrypted Data Key]]: Data key encrypted with a master key.  
[[Encryption Context]]: Metadata binding encryption to a specific context.

### Concepts

[[AWS KMS]]  
[[AWS CloudHSM]]  
[[Symmetric Encryption AWS]]  
[[Asymmetric Encryption AWS]]  
[[Application-Level Encryption AWS]]
___
