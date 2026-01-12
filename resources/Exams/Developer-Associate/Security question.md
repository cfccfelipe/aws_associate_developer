[SET 2] Domain 2: Security

Lesson Notes

22. TechBank Solutions is implementing a multi-factor authentication system for their mobile banking application.

The system must support SMS, authenticator apps, and hardware security keys. What is the MOST secure and user-friendly approach?

A. Use Amazon Cognito User Pools with MFA enabled and configure multiple authentication methods.

B. Implement custom MFA logic using Lambda functions and DynamoDB for user preferences.

C. Use AWS IAM with hardware security key requirements for all users.

D. Use Amazon SNS for SMS delivery and custom authentication flow.

Answer

Correct Answer: A

✔ A is correct: Cognito User Pools provides built-in support for multiple MFA methods including SMS, authenticator apps, and hardware security keys. It offers a secure, managed solution with user-friendly enrollment and verification flows.

✖ B: Custom MFA implementation requires significant development effort and increases security risks compared to using managed services.

✖ C: IAM is for AWS resource access, not for application-level user authentication and MFA.

✖ D: SNS alone doesn't provide the complete MFA solution and would require extensive custom development.

___

23. A healthcare startup needs to implement encryption for sensitive customer data stored in Amazon DynamoDB.

The data must be encrypted at rest and the encryption keys must be managed by AWS with automatic rotation. What is the MOST appropriate configuration?

A. Enable DynamoDB encryption at rest with AWS owned KMS keys.

B. Enable DynamoDB encryption at rest with AWS managed KMS keys.

C. Enable DynamoDB encryption at rest with customer managed KMS keys.

D. Implement client-side encryption using the AWS SDK before storing data.

Answer

___

24. An e-commerce platform is implementing an API that needs to authenticate users and authorize access to specific resources based on user roles and permissions.

The API should support fine-grained access control and audit logging. What is the MOST efficient approach?

A. Use API Gateway with Lambda authorizers and store user permissions in DynamoDB.

B. Use Amazon Cognito User Pools with custom attributes for role-based access control.

C. Implement custom authentication and authorization in each Lambda function.

D. Use AWS IAM roles and policies for API-level authorization.

Answer

Correct Answer: A

✔ A is correct: Lambda authorizers can efficiently validate tokens and check user permissions from DynamoDB. This approach provides fine-grained access control, good performance through caching, and comprehensive audit capabilities.

✖ B: Cognito custom attributes are limited and don't provide the same level of flexibility as a dedicated permissions system.

✖ C: Implementing auth logic in each function violates DRY principle and increases complexity.

✖ D: IAM roles are for AWS service access, not for application-level user authorization.

___

25. PayFlow Inc needs to securely store and manage API keys, database passwords, and other sensitive configuration data for their Lambda functions.

The secrets should be automatically rotated and accessible only to authorized functions. What is the BEST solution?

A. Store secrets as encrypted environment variables in Lambda functions.

B. Use AWS Secrets Manager with automatic rotation and IAM access control.

C. Store secrets in AWS Systems Manager Parameter Store as SecureString parameters.

D. Use DynamoDB with encryption enabled to store secret data.

Answer

Correct Answer: B

✔ B is correct: Secrets Manager provides automatic rotation, encryption at rest, IAM-based access control, and seamless integration with Lambda functions. It's specifically designed for secret management with comprehensive security features.

✖ A: Environment variables don't provide automatic rotation and are less secure than dedicated secret management services.

✖ C: Parameter Store doesn't provide automatic rotation for all secret types and has fewer features than Secrets Manager.

✖ D: DynamoDB is not designed for secret storage and doesn't provide the same level of security features.

___

26. A software development team is implementing a web application that needs to prevent SQL injection attacks.

The application uses API Gateway and Lambda functions that connect to an Amazon RDS database. What security measures should be implemented?

A. Configure AWS WAF rules to block SQL injection patterns in requests.

B. Use parameterized queries and input validation in Lambda functions.

C. Enable RDS encryption at rest and in transit.

D. Use VPC endpoints for secure database connections.

Answer

Correct Answer: B

✔ B is correct: SQL injection prevention requires parameterized queries to prevent malicious SQL execution and input validation to sanitize user input. This must be implemented at the application level in Lambda functions.

✖ A: WAF can help with some SQL injection patterns but cannot catch all variations and should not be the primary defense.

✖ C: Encryption prevents data exposure but doesn't prevent SQL injection attacks.

✖ D: VPC endpoints provide network security but don't prevent application-level SQL injection.

___

27. GameSphere Studios needs to implement secure communication between a Lambda function and an Amazon ElastiCache Redis cluster. The Lambda function is in a VPC and the Redis cluster is in a private subnet. What is the MOST secure approach?

A. Use a NAT Gateway to allow the Lambda function to access the Redis cluster.

B. Place the Lambda function in the same VPC and private subnet as the Redis cluster.

C. Use VPC endpoints for ElastiCache and configure the Lambda function to use them.

D. Use an internet gateway to allow the Lambda function to connect to Redis.

Answer

Correct Answer: B

✔ B is correct: Placing the Lambda function in the same VPC and private subnet as the Redis cluster provides the most secure communication as traffic never leaves the private network. This eliminates exposure to the internet.

✖ A: NAT Gateway routes traffic through the internet, which is less secure than VPC-internal communication.

✖ C: VPC endpoints are for AWS services like S3 and DynamoDB, not for ElastiCache.

✖ D: Using an internet gateway exposes the connection to the internet, which is a security risk.

___

28. A document management system is implementing a feature that allows users to upload files to S3. The application needs to prevent malware uploads and ensure files are scanned before being made available.

What security measures should be implemented?

A. Use S3 bucket policies to restrict file types and implement virus scanning in Lambda.

B. Use presigned URLs for uploads and implement server-side file scanning with AWS services.

C. Implement client-side file validation and use IAM roles for S3 access.

D. Use CloudFront with signed URLs and implement file scanning at the edge.

Answer

Correct Answer: B

✔ B is correct: Presigned URLs provide secure upload access, while server-side file scanning ensures all files are checked for malware before being made available. This approach provides comprehensive security without relying on client-side validation.

✖ A: Bucket policies can restrict file types but don't prevent malware. Lambda has limitations for complex file scanning.

✖ C: Client-side validation can be bypassed, and IAM roles don't provide file scanning capabilities.

✖ D: CloudFront edge locations are not suitable for file scanning operations.

___

29. A social media platform needs to implement secure session management for a serverless application using API Gateway and Lambda functions.

The application must prevent session hijacking and support session invalidation. What is the MOST secure approach?

A. Use JWT tokens stored in browser localStorage with encryption.

B. Use secure HTTP-only cookies with JWT tokens and implement server-side session tracking.

C. Use DynamoDB to store session data with encryption enabled.

D. Use ElastiCache for session storage with encryption and access control.

Answer

Correct Answer: B

✔ B is correct: Secure HTTP-only cookies prevent XSS attacks, JWT tokens provide stateless authentication, and server-side session tracking enables session invalidation. This approach provides security and flexibility for serverless architectures.

✖ A: localStorage is vulnerable to XSS attacks and doesn't support server-side session invalidation.

✖ C: DynamoDB has higher latency than in-memory solutions for session operations.

✖ D: ElastiCache is not suitable for serverless architectures and adds unnecessary complexity.

___

30. SecureBank International needs to implement comprehensive audit logging for an application that handles sensitive financial data.

The system must log all data access, modifications, and user actions with encryption and retention policies. What AWS services should be used?

A. Use CloudWatch Logs for application logs, CloudTrail for API access, and DynamoDB Streams for data changes.

B. Use AWS Config for resource monitoring and CloudWatch Logs for application events.

C. Implement custom logging to S3 with server-side encryption and lifecycle policies.

D. Use CloudTrail for all audit events and CloudWatch for monitoring and alerting.

Answer

Correct Answer: A

✔ A is correct: CloudWatch Logs provides encrypted application logging, CloudTrail logs AWS API calls, and DynamoDB Streams capture data changes. This combination provides comprehensive audit coverage with encryption and retention capabilities.

✖ B: AWS Config monitors resource configuration, not data access and modifications.

✖ C: Custom S3 logging adds complexity and doesn't provide the same level of integration as managed services.

✖ D: CloudTrail only logs AWS API calls, not application-level data access and modifications.

___

31. A telemedicine platform needs to implement secure communication between a client application and an API Gateway.

The API handles sensitive healthcare data and must comply with HIPAA requirements. What security measures should be implemented?

A. Use HTTPS with TLS 1.3, implement API key authentication, and enable request/response logging.

B. Use mutual TLS (mTLS) authentication and implement IP whitelisting.

C. Use AWS WAF to block malicious requests and implement rate limiting.

D. Use CloudFront with signed URLs and implement custom authentication.

Answer

Correct Answer: A

✔ A is correct: HTTPS with TLS 1.3 provides strong encryption in transit, API keys provide authentication, and logging ensures audit trails for HIPAA compliance. This approach meets security and compliance requirements.

✖ B: mTLS is not natively supported by API Gateway and IP whitelisting may not be practical for healthcare applications.

✖ C: WAF and rate limiting are important but don't provide the complete security solution for HIPAA compliance.

✖ D: CloudFront signed URLs are for content delivery, not for API authentication and security.

___

32. A legal services firm is implementing a feature that allows users to download sensitive documents from S3.

The files should only be accessible to authorized users and downloads should be logged for audit purposes. What is the MOST secure approach?

A. Use S3 bucket policies to restrict access and CloudTrail for download logging.

B. Use presigned URLs with short expiration times, user authentication, and CloudWatch Logs for audit trails.

C. Use CloudFront signed URLs with custom headers for access control.

D. Implement client-side encryption and store encrypted files in S3.

Answer

Correct Answer: B

✔ B is correct: Presigned URLs provide secure, time-limited access with user authentication. CloudWatch Logs captures download events for audit purposes. This approach provides security, access control, and comprehensive audit trails.

✖ A: Bucket policies don't provide the same level of granular control as presigned URLs, and CloudTrail doesn't log S3 object access by default.

✖ C: CloudFront signed URLs are for content delivery, not for secure document access with audit logging.

✖ D: Client-side encryption adds complexity and may not be necessary with proper access controls.

___

33. An online education platform is implementing a password reset system for their application. The system must be secure, user-friendly, and prevent unauthorized password resets.

What is the MOST secure approach using AWS services?

A. Use Amazon Cognito User Pools with built-in password reset functionality.

B. Implement custom password reset logic using Lambda functions and SES for email delivery.

C. Use AWS IAM for password management and SNS for notifications.

D. Store password reset tokens in DynamoDB with encryption enabled.

Answer

Correct Answer: A

✔ A is correct: Cognito User Pools provides secure, built-in password reset functionality with email verification, time-limited tokens, and audit logging. It's the most secure and maintainable approach.

✖ B: Custom implementation requires significant development effort and increases security risks compared to using managed services.

✖ C: IAM is for AWS resource access, not for application-level password management.

✖ D: DynamoDB storage with custom logic is less secure than Cognito's managed password reset features.

___

34. ShopSmart Retail is implementing a payment processing system that needs to handle credit card data securely. The system must comply with PCI DSS requirements and minimize the scope of compliance.

What security measures should be implemented?

A. Use AWS Payment Card Industry (PCI) services for all payment processing.

B. Implement tokenization and use AWS KMS for encrypting payment tokens.

C. Store encrypted credit card data in DynamoDB with customer managed KMS keys.

D. Use AWS Shield Advanced for DDoS protection and implement custom encryption.

Answer

Correct Answer: B

✔ B is correct: Tokenization replaces sensitive credit card data with non-sensitive tokens, reducing PCI DSS scope. AWS KMS provides encryption for tokens with automatic key management and audit trails.

✖ A: AWS doesn't provide specific PCI services; compliance is the customer's responsibility.

✖ C: Storing encrypted credit card data still requires full PCI DSS compliance.

✖ D: Shield Advanced protects against DDoS attacks but doesn't address PCI DSS requirements for data handling.

___

35. A logistics company is implementing secure communication between microservices in a serverless architecture using Lambda functions.

The services need to authenticate each other and encrypt all communications. What is the MOST secure approach?

A. Use API Gateway with Lambda authorizers for service-to-service authentication.

B. Use AWS IAM roles and policies for Lambda function authentication.

C. Implement custom authentication tokens and encryption in each Lambda function.

D. Use AWS App Mesh for service-to-service communication with encryption.

Answer

Correct Answer: B

✔ B is correct: IAM roles and policies provide built-in authentication and authorization for Lambda functions. This approach leverages AWS's security infrastructure and provides comprehensive audit trails.

✖ A: API Gateway is for external API access, not for internal service-to-service communication.

✖ C: Custom authentication adds complexity and potential security vulnerabilities compared to using IAM.

✖ D: App Mesh is for containerized applications, not for serverless Lambda functions.

___

36. A consulting firm needs to implement a secure file sharing system that allows users to share files with specific permissions and time limits.

The system must prevent unauthorized access and provide audit trails. What is the MOST secure approach?

A. Use S3 bucket policies with user-specific permissions and CloudTrail for audit logging.

B. Generate presigned URLs with specific permissions, expiration times, and CloudWatch Logs for audit trails.

C. Use CloudFront signed URLs with custom headers for access control.

D. Implement custom sharing logic with DynamoDB access control and S3 encryption.

Answer

Correct Answer: B

✔ B is correct: Presigned URLs provide secure, time-limited access with specific permissions. CloudWatch Logs captures access events for audit purposes. This approach provides fine-grained control and comprehensive audit trails.

✖ A: Bucket policies don't provide the same level of granular control and time limitations as presigned URLs.

✖ C: CloudFront signed URLs are for content delivery, not for secure file sharing with audit logging.

✖ D: Custom implementation adds complexity and potential security vulnerabilities compared to using managed services.

___

37. MedPharm Solutions needs to implement secure logging for Lambda functions that process sensitive healthcare data.

The logs must be encrypted, accessible only to authorized personnel, and retained for compliance purposes. What is the MOST secure configuration?

A. Use CloudWatch Logs with encryption enabled, IAM access control, and retention policies.

B. Implement custom logging to S3 with server-side encryption and lifecycle policies.

C. Use DynamoDB to store encrypted log entries with access control.

D. Disable logging for functions that process sensitive data to prevent exposure.

Answer

Correct Answer: A

✔ A is correct: CloudWatch Logs provides encryption at rest and in transit, IAM-based access control, retention policies, and audit trails. It's the most secure and manageable logging solution for Lambda functions.

✖ B: Custom S3 logging adds complexity and doesn't provide the same level of integration and features as CloudWatch Logs.

✖ C: DynamoDB is not designed for logging and would be inefficient for this use case.

✖ D: Disabling logging reduces observability and makes troubleshooting difficult, which can create security risks.

___

38. A travel booking platform is implementing an application that needs to handle user sessions securely in a serverless environment.

The application must prevent session hijacking, support session invalidation, and provide audit trails. What security measures should be implemented?

A. Use secure, HTTP-only cookies with JWT tokens, implement server-side session tracking in DynamoDB, and use CloudWatch Logs for audit trails.

B. Store session tokens in browser localStorage with encryption and implement client-side session validation.

C. Use JWT tokens with long expiration times for convenience and implement IP-based validation.

D. Use ElastiCache for session storage with encryption and implement custom session management.

Answer

Correct Answer: A

✔ A is correct: Secure HTTP-only cookies prevent XSS attacks, JWT tokens provide stateless authentication, DynamoDB enables server-side session tracking and invalidation, and CloudWatch Logs provides audit trails. This approach is suitable for serverless architectures.

✖ B: localStorage is vulnerable to XSS attacks and client-side validation can be bypassed.

✖ C: Long expiration times increase security risks and IP-based validation can be problematic.

✖ D: ElastiCache is not suitable for serverless architectures and adds unnecessary complexity.

___[SET 1] Domain 2: Security

Lesson Notes

22. SecureBank is implementing user authentication for their online banking application using Amazon Cognito.

The application needs to support social login providers (Google, Facebook) and also allow customers to sign up with email and password. What is the MOST secure configuration for this setup?

A. Use Cognito User Pools with identity providers configured for Google and Facebook, and enable email/password sign-up.

B. Use Cognito Identity Pools with web identity providers and custom authentication.

C. Use Cognito User Pools with only social login providers, requiring users to authenticate through them.

D. Implement custom authentication using Lambda functions and store user credentials in DynamoDB.

Answer

Correct Answer: A

✔ A is correct: Cognito User Pools provides built-in security features including MFA, password policies, and account recovery. It supports both social identity providers and native user pools, giving users flexibility while maintaining security.

✖ B: Identity Pools are for granting AWS resource access, not for user authentication. This approach would be overly complex for basic user authentication.

✖ C: Limiting to only social login providers reduces user choice and may not meet all business requirements.

✖ D: Custom authentication requires significant development effort and increases security risks compared to using managed services.

___

23. HealthData Corp needs to implement encryption for sensitive patient records stored in an Amazon S3 bucket.

The data must be encrypted at rest and in transit, and the encryption keys must be managed by AWS. What is the MOST appropriate encryption configuration?

A. Enable server-side encryption with Amazon S3-managed keys (SSE-S3).

B. Enable server-side encryption with AWS KMS-managed keys (SSE-KMS).

C. Enable server-side encryption with customer-provided keys (SSE-C).

D. Implement client-side encryption using the AWS SDK.

Answer

Correct Answer: B

✔ B is correct: SSE-KMS provides encryption at rest using AWS KMS-managed keys, which offers additional security features like key rotation, audit trails, and fine-grained access control. It's the most secure option when AWS manages the keys.

✖ A: SSE-S3 is less secure as it uses S3-managed keys with limited audit capabilities.

✖ C: SSE-C requires you to manage and provide your own keys, which doesn't meet the requirement for AWS-managed keys.

✖ D: Client-side encryption adds complexity and doesn't leverage AWS's managed encryption services.

___

24. FinTech API is implementing an API that needs to authenticate users and authorize access to specific financial resources.

The API should validate JWT tokens and check user permissions. What is the MOST efficient approach using AWS services?

A. Use API Gateway Lambda authorizers to validate JWT tokens and check permissions in DynamoDB.

B. Use Amazon Cognito User Pools with API Gateway Lambda authorizers.

C. Implement custom JWT validation in each Lambda function backing the API.

D. Use AWS IAM roles and policies for API authorization.

Answer

Correct Answer: B

✔ B is correct: Cognito User Pools generates and validates JWT tokens, while Lambda authorizers can efficiently check user permissions. This approach leverages managed services and provides good performance through caching.

✖ A: While this would work, it doesn't leverage Cognito's built-in JWT capabilities and requires more custom code.

✖ C: Implementing JWT validation in each function violates the DRY principle and increases complexity.

✖ D: IAM roles are for AWS service access, not for application-level user authorization.

___

25. CloudOps Inc needs to securely store database credentials for a Lambda function that connects to an Amazon RDS instance. The credentials should be automatically rotated every 30 days. What is the BEST solution?

A. Store credentials as encrypted environment variables in the Lambda function.

B. Use AWS Secrets Manager with automatic rotation for RDS credentials.

C. Store credentials in AWS Systems Manager Parameter Store as SecureString.

D. Use IAM database authentication for the RDS instance.

Answer

Correct Answer: B

✔ B is correct: Secrets Manager provides automatic rotation for RDS credentials, encryption at rest, and seamless integration with Lambda functions. It's specifically designed for this use case.

✖ A: Environment variables don't provide automatic rotation and are less secure than dedicated secret management services.

✖ C: Parameter Store doesn't provide automatic rotation for RDS credentials.

✖ D: IAM database authentication is good for security but doesn't address credential storage and rotation.

___

26. WebApp Security is implementing a web application that needs to prevent cross-site scripting (XSS) attacks. The application uses API Gateway and Lambda functions. What security measures should be implemented?

A. Configure AWS WAF rules to block XSS patterns in requests.

B. Implement input validation and output encoding in Lambda functions.

C. Use HTTPS for all API Gateway endpoints.

D. Enable CORS configuration in API Gateway.

Answer

Correct Answer: B

✔ B is correct: XSS prevention requires input validation to sanitize user input and output encoding to prevent malicious scripts from executing. This must be implemented at the application level in Lambda functions.

✖ A: WAF can help with some XSS patterns but cannot catch all variations and should not be the primary defense.

✖ C: HTTPS prevents man-in-the-middle attacks but doesn't prevent XSS.

✖ D: CORS controls cross-origin requests but doesn't prevent XSS attacks.

___

27. DataVault needs to implement secure communication between a Lambda function and an Amazon RDS instance in a private subnet. The Lambda function is in a different VPC. What is the MOST secure approach?

A. Use a NAT Gateway to allow the Lambda function to access the RDS instance.

B. Create a VPC endpoint for RDS and configure the Lambda function to use it.

C. Place the Lambda function in the same VPC as the RDS instance.

D. Use an internet gateway to allow the Lambda function to connect to RDS.

Answer

Correct Answer: C

✔ C is correct: Placing the Lambda function in the same VPC as the RDS instance provides the most secure communication as traffic never leaves the private network. This eliminates exposure to the internet.

✖ A: NAT Gateway routes traffic through the internet, which is less secure than VPC-internal communication.

✖ B: VPC endpoints are for AWS services like S3 and DynamoDB, not for RDS.

✖ D: Using an internet gateway exposes the connection to the internet, which is a security risk.

___

28. FileShare Pro is implementing a feature that allows users to upload files to S3. The application needs to prevent users from uploading malicious files and ensure only authorized users can access their files.

What security measures should be implemented?

A. Use S3 bucket policies to restrict access and implement file scanning in Lambda.

B. Use presigned URLs for uploads and downloads with short expiration times.

C. Implement client-side file validation and use IAM roles for S3 access.

D. Use CloudFront with signed URLs and implement server-side file validation.

Answer

Correct Answer: B

✔ B is correct: Presigned URLs provide secure, time-limited access to S3 objects without exposing AWS credentials. They can be configured with specific permissions and expiration times, providing fine-grained access control.

✖ A: Bucket policies are useful but don't prevent malicious file uploads. File scanning adds complexity and may not catch all threats.

✖ C: Client-side validation can be bypassed, and IAM roles don't provide user-level access control for S3 objects.

✖ D: CloudFront signed URLs are for content delivery, not for secure file uploads.

___

29. SessionManager needs to implement secure session management for a web application. The application uses multiple EC2 instances behind a load balancer. What is the MOST secure approach for session storage?

A. Store session data in local instance memory with sticky sessions on the load balancer.

B. Store session data in Amazon ElastiCache with encryption enabled.

C. Store session data in DynamoDB with encryption at rest.

D. Use JWT tokens stored in browser cookies.

Answer

Correct Answer: B

✔ B is correct: ElastiCache provides fast, encrypted session storage accessible from all instances. It's designed for session management and provides better security than local storage or cookies.

✖ A: Local memory storage doesn't survive instance failures, and sticky sessions create availability issues.

✖ C: DynamoDB has higher latency than ElastiCache for session operations.

✖ D: JWT tokens in cookies can be vulnerable to XSS attacks and don't provide server-side session invalidation.

___

30. AuditTrail Corp is implementing an application that needs to handle sensitive user data. The application must comply with data protection regulations and provide audit trails for data access. What AWS services should be used for logging and monitoring?

A. Use CloudWatch Logs for application logs and CloudTrail for API access logs.

B. Use DynamoDB Streams to log all data access events.

C. Implement custom logging in Lambda functions and store logs in S3.

D. Use AWS Config to monitor data access patterns.

Answer

Correct Answer: A

✔ A is correct: CloudWatch Logs provides centralized logging with encryption and retention policies, while CloudTrail logs all AWS API calls including data access. This combination provides comprehensive audit trails.

✖ B: DynamoDB Streams are for data change notifications, not for comprehensive audit logging.

✖ C: Custom logging adds complexity and doesn't provide the same level of integration and features as managed services.

✖ D: AWS Config monitors resource configuration changes, not data access patterns.

___

31. SecureAPI needs to implement secure communication between a client application and an API Gateway. The API handles sensitive financial data and must prevent man-in-the-middle attacks. What security measures should be implemented?

A. Use HTTPS with TLS 1.2 or higher and implement API key authentication.

B. Use mutual TLS (mTLS) authentication between the client and API Gateway.

C. Implement IP whitelisting in API Gateway.

D. Use AWS WAF to block malicious requests.

Answer

Correct Answer: A

✔ A is correct: HTTPS with TLS 1.2+ provides encryption in transit, preventing man-in-the-middle attacks. API keys provide additional authentication layer for API access control.

✖ B: mTLS is not natively supported by API Gateway and would require custom implementation.

✖ C: IP whitelisting is useful but doesn't prevent man-in-the-middle attacks on the connection itself.

✖ D: WAF protects against web attacks but doesn't provide transport layer security.

___

32. DocumentVault is implementing a feature that allows users to download files from S3. The files contain sensitive information and should only be accessible to authorized users. What is the MOST secure approach?

A. Make the S3 bucket public and use signed URLs for access control.

B. Use presigned URLs with short expiration times and implement user authentication.

C. Use S3 bucket policies to restrict access based on user roles.

D. Implement client-side encryption and store encrypted files in S3.

Answer

Correct Answer: B

✔ B is correct: Presigned URLs provide secure, time-limited access without exposing AWS credentials. Combined with user authentication, this provides fine-grained access control while maintaining security.

✖ A: Public buckets are a security risk and should be avoided for sensitive data.

✖ C: Bucket policies are useful but don't provide the same level of granular control as presigned URLs.

✖ D: Client-side encryption adds complexity and may not be necessary if proper access controls are implemented.

___

33. PasswordSecure needs to implement secure password storage for user accounts. The application uses Amazon Cognito User Pools for authentication. What is the MOST secure approach for password handling?

A. Implement custom password hashing in Lambda functions before storing in Cognito.

B. Use Cognito's built-in password policies and let Cognito handle password storage.

C. Store encrypted passwords in DynamoDB with custom encryption keys.

D. Use AWS KMS to encrypt passwords before storing them.

Answer

Correct Answer: B

✔ B is correct: Cognito User Pools provides built-in password policies, secure password storage with industry-standard hashing, and automatic password validation. It's the most secure and maintainable approach.

✖ A: Custom password handling bypasses Cognito's security features and increases attack surface.

✖ C: DynamoDB storage with custom encryption is less secure than Cognito's managed password handling.

✖ D: KMS encryption is not necessary for password storage when using Cognito's built-in security.

___

34. PaymentSecure is implementing an application that needs to handle credit card data. The application must comply with PCI DSS requirements. What security measures should be implemented?

A. Store encrypted credit card data in DynamoDB with AWS KMS encryption.

B. Use AWS Payment Card Industry (PCI) services for all payment processing.

C. Implement tokenization and never store actual credit card data.

D. Use AWS Shield Advanced for DDoS protection.

Answer

Correct Answer: C

✔ C is correct: Tokenization replaces sensitive credit card data with non-sensitive tokens, reducing PCI DSS scope and compliance requirements. This is the most secure approach for handling payment data.

✖ A: Storing encrypted credit card data still requires full PCI DSS compliance.

✖ B: AWS doesn't provide specific PCI services; compliance is the customer's responsibility.

✖ D: Shield Advanced protects against DDoS attacks but doesn't address PCI DSS requirements for data handling.

___

35. MicroService Security needs to implement secure communication between microservices in a containerized application. The services are deployed on Amazon ECS.

What is the MOST secure approach for service-to-service communication?

A. Use public endpoints for all services and implement API key authentication.

B. Use private subnets and security groups to restrict communication between services.

C. Implement mutual TLS (mTLS) between all services.

D. Use AWS App Mesh for service-to-service communication with encryption.

Answer

Correct Answer: D

✔ D is correct: AWS App Mesh provides service-to-service communication with built-in encryption, authentication, and authorization. It's specifically designed for microservices security and observability.

✖ A: Public endpoints expose services to the internet, creating security risks.

✖ B: Security groups provide network-level security but don't provide application-level encryption and authentication.

✖ C: mTLS implementation across all services would be complex and difficult to manage.

___

36. SecureShare needs to implement a feature that allows users to share files with other users. The sharing should be secure and time-limited. What is the MOST secure approach using AWS services?

A. Use S3 bucket policies with user-specific permissions.

B. Generate presigned URLs with short expiration times and user authentication.

C. Use CloudFront signed URLs for file sharing.

D. Implement custom sharing logic with DynamoDB access control.

Answer

Correct Answer: B

✔ B is correct: Presigned URLs provide secure, time-limited access to S3 objects. They can be configured with specific permissions and expiration times, making them ideal for secure file sharing.

✖ A: Bucket policies don't provide the same level of granular control and time limitations as presigned URLs.

✖ C: CloudFront signed URLs are for content delivery, not for secure file sharing between users.

✖ D: Custom implementation adds complexity and potential security vulnerabilities compared to using managed services.

___

37. LogSecure needs to implement secure logging for a Lambda function that processes sensitive data. The logs should be encrypted and accessible only to authorized personnel. What is the MOST secure configuration?

A. Use CloudWatch Logs with encryption enabled and IAM access control.

B. Implement custom logging to S3 with server-side encryption.

C. Use DynamoDB to store encrypted log entries.

D. Disable logging for functions that process sensitive data.

Answer

Correct Answer: A

✔ A is correct: CloudWatch Logs provides encryption at rest and in transit, IAM-based access control, and audit trails. It's the most secure and manageable logging solution for Lambda functions.

✖ B: Custom S3 logging adds complexity and doesn't provide the same level of integration and features as CloudWatch Logs.

✖ C: DynamoDB is not designed for logging and would be inefficient for this use case.

✖ D: Disabling logging reduces observability and makes troubleshooting difficult, which can create security risks.

___

38. SessionGuard is implementing an application that needs to handle user sessions securely. The application must prevent session hijacking and ensure sessions expire appropriately.

What security measures should be implemented?

A. Use secure, HTTP-only cookies with the SameSite attribute and implement session timeouts.

B. Store session tokens in localStorage with encryption.

C. Use JWT tokens with long expiration times for convenience.

D. Implement IP-based session validation.

Answer

Correct Answer: A

✔ A is correct: Secure, HTTP-only cookies prevent XSS attacks, SameSite prevents CSRF attacks, and session timeouts ensure sessions expire appropriately. This is the most secure approach for session management.

✖ B: localStorage is vulnerable to XSS attacks and should not be used for sensitive session data.

✖ C: Long expiration times increase the window of opportunity for session hijacking.

✖ D: IP-based validation can be bypassed and may cause issues with legitimate users behind proxies or load balancers.

SET 3] Domain 2: Security

Lesson Notes

22. A secure key management system for a financial application needs to handle multiple encryption keys with different access levels and provide comprehensive audit trails. What is the MOST secure approach?

A. Use AWS KMS with customer managed keys and CloudTrail for audit logging.

B. Store encryption keys in DynamoDB with encryption enabled and custom access control.

C. Use AWS Secrets Manager for key storage with automatic rotation.

D. Implement custom key management using Lambda functions and S3 for storage.

Answer

Correct Answer: A

✔ A is correct: AWS KMS provides centralized key management with customer managed keys, fine-grained access control through IAM policies, and comprehensive audit trails through CloudTrail. It's specifically designed for secure key management.

✖ B: DynamoDB is not designed for key management and doesn't provide the same level of security features as KMS.

✖ C: Secrets Manager is for secret storage, not for encryption key management with different access levels.

✖ D: Custom implementation requires significant development effort and increases security risks compared to using managed services.

___

23. A data loss prevention (DLP) system for a cloud storage platform must scan files for sensitive data patterns and automatically apply encryption or access restrictions. What is the MOST effective approach?

A. Use AWS Macie with S3 bucket policies and Lambda functions for automated response.

B. Implement custom scanning logic in Lambda functions with DynamoDB for pattern storage.

C. Use AWS GuardDuty with custom rules for data protection.

D. Use CloudWatch Logs with custom metrics for data access monitoring.

Answer

Correct Answer: A

✔ A is correct: AWS Macie provides automated discovery of sensitive data using machine learning, while Lambda functions can implement automated responses like encryption or access restrictions based on Macie findings.

✖ B: Custom scanning logic requires significant development effort and may not provide the same level of accuracy as Macie's ML-based detection.

✖ C: GuardDuty is for threat detection, not for data loss prevention and sensitive data discovery.

✖ D: CloudWatch Logs provides monitoring but doesn't include data scanning and classification capabilities.

___

24. An enterprise application needs a single sign-on (SSO) solution that integrates with Active Directory and supports role-based access control across multiple AWS accounts. What is the MOST secure and scalable approach?

A. Use AWS SSO with AWS Organizations and Active Directory integration.

B. Use Amazon Cognito User Pools with custom federation logic.

C. Implement custom SSO using Lambda functions and DynamoDB for user management.

D. Use AWS IAM Identity Center with SAML providers.

Answer

Correct Answer: A

✔ A is correct: AWS SSO provides centralized access management across multiple AWS accounts, integrates with Active Directory, and supports role-based access control. It's specifically designed for enterprise SSO scenarios.

✖ B: Cognito User Pools is for application-level authentication, not for enterprise SSO across multiple AWS accounts.

✖ C: Custom implementation requires significant development effort and doesn't provide the same level of integration and security.

✖ D: IAM Identity Center is the new name for AWS SSO, but the integration with Active Directory and Organizations provides the complete solution.

___

25. A compliance monitoring system for a healthcare application must monitor data access patterns, detect unauthorized access attempts, and generate compliance reports. What AWS service combination should be used?

A. Use AWS Config with custom rules, CloudTrail for API monitoring, and CloudWatch for alerting.

B. Use AWS GuardDuty with custom threat detection rules and S3 for report storage.

C. Use CloudWatch Logs with custom metrics and Lambda functions for compliance checking.

D. Use AWS Security Hub with custom security standards and automated remediation.

Answer

Correct Answer: A

✔ A is correct: AWS Config monitors resource configuration compliance, CloudTrail logs all API access for audit purposes, and CloudWatch provides alerting and monitoring capabilities. This combination provides comprehensive compliance monitoring.

✖ B: GuardDuty is for threat detection, not for compliance monitoring and reporting.

✖ C: CloudWatch Logs with custom metrics doesn't provide the same level of compliance monitoring as dedicated compliance services.

✖ D: Security Hub is for security posture management, not specifically for healthcare compliance monitoring.

___

26. A microservices application needs a secure network architecture where services communicate securely within a VPC and access external APIs through a controlled gateway. What is the MOST secure network design?

A. Use private subnets for all services, NAT Gateway for outbound internet access, and VPC endpoints for AWS services.

B. Use public subnets for all services with security groups for access control.

C. Use a mix of public and private subnets with internet gateway for all external access.

D. Use private subnets with VPC peering for cross-region communication.

Answer

Correct Answer: A

✔ A is correct: Private subnets provide network isolation, NAT Gateway allows controlled outbound internet access, and VPC endpoints enable secure access to AWS services without internet exposure. This design maximizes security while maintaining functionality.

✖ B: Public subnets expose services to the internet, creating unnecessary security risks.

✖ C: Internet gateway for all external access bypasses security controls and monitoring.

✖ D: VPC peering is for connecting VPCs, not for controlling external API access.

___

27. A secure backup system for customer data must encrypt backups, implement access controls, and provide disaster recovery capabilities. What is the MOST secure approach?

A. Use AWS Backup with KMS encryption, IAM access control, and cross-region replication.

B. Use S3 with lifecycle policies, server-side encryption, and custom backup scripts.

C. Use DynamoDB point-in-time recovery with encryption enabled.

D. Use RDS automated backups with encryption and custom retention policies.

Answer

Correct Answer: A

✔ A is correct: AWS Backup provides centralized backup management with KMS encryption, IAM-based access control, and cross-region replication for disaster recovery. It's specifically designed for secure, compliant backup solutions.

✖ B: S3 with lifecycle policies requires custom implementation and doesn't provide the same level of backup management features.

✖ C: DynamoDB point-in-time recovery is limited to DynamoDB and doesn't provide comprehensive backup management.

✖ D: RDS automated backups are database-specific and don't provide centralized backup management.

___

28. A financial services application needs a secure API gateway that prevents common web attacks, implements rate limiting, and provides detailed access logging. What security measures should be implemented?

A. Use API Gateway with AWS WAF integration, usage plans for rate limiting, and CloudWatch Logs for access logging.

B. Use Application Load Balancer with security groups and custom logging to S3.

C. Use CloudFront with Lambda@Edge for security and custom access control.

D. Use API Gateway with custom Lambda authorizers and DynamoDB for logging.

Answer

Correct Answer: A

✔ A is correct: API Gateway with WAF provides protection against common web attacks, usage plans implement rate limiting, and CloudWatch Logs provides comprehensive access logging. This combination provides complete API security.

✖ B: ALB doesn't provide the same level of API management features and security controls as API Gateway.

✖ C: CloudFront is for content delivery, not for API security and management.

✖ D: Custom Lambda authorizers add complexity and don't provide the same level of security features as WAF.

___

29. A mobile application needs a biometric authentication system that supports fingerprint, face recognition, and fallback to traditional authentication methods. What is the MOST secure and user-friendly approach?

A. Use Amazon Cognito User Pools with custom authentication challenges and Lambda triggers.

B. Implement custom biometric authentication using Lambda functions and DynamoDB.

C. Use AWS IAM with hardware security key requirements for all users.

D. Use third-party biometric services with Cognito federation.

Answer

Correct Answer: A

✔ A is correct: Cognito User Pools provides secure authentication infrastructure, custom authentication challenges enable biometric verification, and Lambda triggers allow integration with biometric services while maintaining security.

✖ B: Custom implementation requires significant development effort and increases security risks compared to using managed services.

✖ C: IAM is for AWS resource access, not for application-level biometric authentication.

✖ D: Third-party services may not provide the same level of integration and security as Cognito.

___

30. A threat detection system for cloud infrastructure must detect suspicious activities, provide real-time alerts, and enable automated response actions. What is the MOST effective approach?

A. Use AWS GuardDuty with CloudWatch Events for automated response and SNS for alerting.

B. Use CloudTrail with custom Lambda functions for threat analysis and DynamoDB for storage.

C. Use AWS Config with custom rules and CloudWatch for monitoring.

D. Use AWS Security Hub with custom security standards and automated remediation.

Answer

Correct Answer: A

✔ A is correct: GuardDuty provides ML-based threat detection, CloudWatch Events enables automated response actions, and SNS provides real-time alerting. This combination provides comprehensive threat detection and response capabilities.

✖ B: CloudTrail with custom analysis requires significant development effort and may not provide the same level of threat detection as GuardDuty.

✖ C: AWS Config monitors resource configuration, not for threat detection and suspicious activity monitoring.

✖ D: Security Hub is for security posture management, not specifically for real-time threat detection.

___

31. An enterprise application needs a data governance system that classifies data, enforces access policies, and provides data lineage tracking. What AWS service combination should be used?

A. Use AWS Lake Formation with AWS Glue Data Catalog, IAM for access control, and CloudTrail for audit logging.

B. Use DynamoDB with custom classification logic and CloudWatch for monitoring.

C. Use S3 with bucket policies and custom metadata for data classification.

D. Use AWS Config with custom rules for data governance compliance.

Answer

Correct Answer: A

✔ A is correct: Lake Formation provides data governance capabilities, Glue Data Catalog enables data classification and lineage tracking, IAM enforces access policies, and CloudTrail provides audit logging. This combination provides comprehensive data governance.

✖ B: DynamoDB is not designed for data governance and doesn't provide data lineage tracking capabilities.

✖ C: S3 with bucket policies provides basic access control but doesn't offer comprehensive data governance features.

✖ D: AWS Config monitors resource configuration, not for data governance and classification.

___

32. A secure deployment pipeline for containerized applications must scan container images for vulnerabilities, enforce security policies, and provide deployment approval workflows. What is the MOST secure approach?

A. Use AWS CodePipeline with ECR image scanning, AWS Config for policy enforcement, and manual approval stages.

B. Use GitHub Actions with custom security scanning and AWS deployment.

C. Use AWS CodeBuild with custom security scripts and S3 for artifact storage.

D. Use AWS CodeDeploy with custom deployment scripts and CloudWatch for monitoring.

Answer

Correct Answer: A

✔ A is correct: CodePipeline provides deployment orchestration, ECR image scanning detects vulnerabilities, AWS Config enforces security policies, and manual approval stages ensure deployment control. This combination provides secure deployment automation.

✖ B: GitHub Actions with custom scanning requires significant development effort and doesn't provide the same level of AWS integration.

✖ C: CodeBuild with custom scripts doesn't provide the same level of security scanning and policy enforcement.

✖ D: CodeDeploy focuses on deployment strategies, not on security scanning and policy enforcement.

___

33. A customer data platform needs a data privacy system that supports data anonymization, consent management, and data subject rights (GDPR compliance). What is the MOST effective approach?

A. Use AWS Glue with custom data transformation jobs, DynamoDB for consent tracking, and Lambda functions for data subject requests.

B. Use Amazon Macie for data discovery and custom Lambda functions for privacy controls.

C. Use S3 with custom encryption and DynamoDB for privacy metadata.

D. Use AWS Config with custom privacy rules and CloudWatch for monitoring.

Answer

___

34. A cloud infrastructure needs a security operations center (SOC) that provides centralized security monitoring, incident response automation, and security metrics dashboards. What is the MOST effective approach?

A. Use AWS Security Hub with AWS Config, CloudTrail, and CloudWatch for centralized monitoring and automated response.

B. Use CloudWatch Logs with custom Lambda functions for security analysis and S3 for data storage.

C. Use AWS GuardDuty with custom threat detection and DynamoDB for incident tracking.

D. Use AWS Config with custom rules and CloudWatch for security monitoring.

Answer

Correct Answer: A

✔ A is correct: Security Hub provides centralized security findings, AWS Config monitors compliance, CloudTrail logs API activity, and CloudWatch enables automated response and dashboards. This combination provides comprehensive SOC capabilities.

✖ B: CloudWatch Logs with custom analysis requires significant development effort and doesn't provide the same level of security integration.

✖ C: GuardDuty is for threat detection, not for comprehensive SOC operations and metrics dashboards.

✖ D: AWS Config alone doesn't provide the same level of security monitoring and incident response capabilities.

___

35. A microservices architecture needs a zero-trust security model that implements least-privilege access, continuous verification, and micro-segmentation. What is the MOST secure approach?

A. Use AWS App Mesh with IAM roles for service authentication, security groups for network segmentation, and CloudTrail for access logging.

B. Use API Gateway with Lambda authorizers and DynamoDB for access control.

C. Use AWS WAF with custom rules and CloudWatch for monitoring.

D. Use AWS Shield Advanced with custom DDoS protection and monitoring.

Answer

Correct Answer: A

✔ A is correct: App Mesh provides service-to-service authentication and authorization, IAM roles implement least-privilege access, security groups provide micro-segmentation, and CloudTrail provides continuous verification through audit logging.

✖ B: API Gateway with Lambda authorizers is for external API access, not for internal service-to-service zero-trust security.

✖ C: WAF protects against web attacks but doesn't implement zero-trust principles for internal services.

✖ D: Shield Advanced protects against DDoS attacks but doesn't implement zero-trust security model.

___

36. A financial services application needs an automated compliance auditing system that checks regulatory compliance, generates audit reports, and provides remediation recommendations.

What is the MOST effective approach?

A. Use AWS Config with custom compliance rules, CloudTrail for audit data, and Lambda functions for automated remediation.

B. Use AWS Security Hub with custom security standards and CloudWatch for monitoring.

C. Use CloudWatch Logs with custom compliance checking and S3 for report storage.

D. Use AWS GuardDuty with custom threat detection and DynamoDB for compliance tracking.

Answer

Correct Answer: A

✔ A is correct: AWS Config monitors resource compliance with custom rules, CloudTrail provides audit data, and Lambda functions enable automated remediation. This combination provides comprehensive compliance auditing and reporting.

✖ B: Security Hub is for security posture management, not specifically for regulatory compliance auditing.

✖ C: CloudWatch Logs with custom checking requires significant development effort and doesn't provide the same level of compliance integration.

✖ D: GuardDuty is for threat detection, not for regulatory compliance auditing and reporting.

___

37. A remote workforce needs a secure VPN solution that provides secure access to VPC resources, supports multiple authentication methods, and provides access logging. What is the MOST secure and scalable approach?

A. Use AWS Client VPN with Active Directory integration, CloudWatch Logs for access logging, and IAM for access control.

B. Use AWS Site-to-Site VPN with custom authentication and CloudTrail for monitoring.

C. Use AWS Direct Connect with custom security groups and CloudWatch for monitoring.

D. Use third-party VPN services with AWS integration and custom logging.

Answer

Correct Answer: A

✔ A is correct: AWS Client VPN provides secure remote access to VPC resources, Active Directory integration supports enterprise authentication, CloudWatch Logs provides access logging, and IAM enables fine-grained access control.

✖ B: Site-to-Site VPN is for connecting networks, not for remote user access.

✖ C: Direct Connect is for dedicated network connections, not for remote user VPN access.

✖ D: Third-party VPN services may not provide the same level of AWS integration and security features.

___

38. A compliance system needs a data retention and archival system that automatically archives data based on retention policies, provides legal hold capabilities, and ensures data immutability.

What is the MOST secure approach?

A. Use S3 with lifecycle policies, S3 Object Lock for immutability, and Lambda functions for legal hold management.

B. Use DynamoDB with TTL and custom archival logic with S3 for storage.

C. Use AWS Glacier with custom retention policies and CloudWatch for monitoring.

D. Use RDS with automated backups and custom retention scripts.

Answer

Correct Answer: A

✔ A is correct: S3 lifecycle policies provide automated archival, S3 Object Lock ensures data immutability for compliance, and Lambda functions enable legal hold management. This combination provides comprehensive data retention and compliance capabilities.

✖ B: DynamoDB TTL doesn't provide the same level of retention policy management and immutability features.

✖ C: Glacier is for long-term storage but doesn't provide the same level of retention policy management and legal hold capabilities.

✖ D: RDS automated backups are database-specific and don't provide comprehensive data retention management.

___