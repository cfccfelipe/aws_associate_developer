# AWS Developer Associate Additional Security Questions

## Domain: Security

### Question 21
Your company currently stores its objects in S3. The current request rate is around 11000 GET requests per second. There is now a mandate for objects to be encrypted at rest. So you enable encryption using KMS. There are now performance issues being encountered. What could be the main reason behind this?

A. Amazon S3 will now throttle the requests since they are now being encrypted using KMS
B. You need to also enable versioning to ensure optimal performance
C. You are now exceeding the throttle limits for KMS API calls
D. You need to also enable CORS to ensure optimal performance

**Correct Answer: C**

**Explanation:**
This is also mentioned in the AWS Documentation. You can make API requests directly or by using an integrated AWS service that makes API requests to AWS KMS on your behalf. The limit applies to both kinds of requests.

For example, you might store data in Amazon S3 using server-side encryption with AWS KMS (SSE-KMS). Each time you upload or download an S3 object that's encrypted with SSE-KMS, Amazon S3 makes a GenerateDataKey (for uploads) or Decrypt (for downloads) request to AWS KMS on your behalf. These requests count toward your limit, so AWS KMS throttles the requests if you exceed a combined total of 5500 (or 10,000) uploads or downloads per second of S3 objects encrypted with SSE-KMS.

Option A is incorrect because S3 will not throttle requests just because encryption is enabled.
Options B and D are incorrect because these will not help increase performance.

---

### Question 28
All the objects stored in the Amazon S3 bucket need to be encrypted at rest. You are creating a bucket policy for the same. Which header needs to be included in the bucket policy to enforce server-side encryption with SSE-S3 for a specific bucket?

A. Set "x-amz-server-side-encryption-customer-algorithm" as AES256 request header
B. Set "x-amz-server-side-encryption-bucket" as AES256 request header
C. Set "x-amz-server-side-encryption-context" as AES256 request header
D. Set "x-amz-server-side-encryption" as AES256 request header

**Correct Answer: D**

**Explanation:**
To enable server-side encryption for all objects within a bucket, a request should include the "x-amz-server-side-encryption" header to request server-side encryption. A bucket policy can be created to deny all other requests.

Option A is incorrect as "x-amz-server-side-encryption-customer-algorithm" is an invalid header for encrypting objects in a bucket with SSE-S3.
Option B is incorrect as "x-amz-server-side-encryption-bucket" is an invalid header for encrypting objects in a bucket with SSE-S3.
Option C is incorrect as "x-amz-server-side-encryption-context" is an invalid header for encrypting objects in a bucket with SSE-S3.

---

### Question 38
Your team is deploying a set of applications onto AWS. These applications work with multiple databases. You need to ensure that the database passwords are stored securely. Which of the following is the ideal way to store the database passwords?

A. Store them in separate Lambda functions which can be invoked via HTTPS
B. Store them as secrets in AWS Secrets Manager
C. Store them in separate DynamoDB tables
D. Store them in separate S3 buckets

**Correct Answer: B**

**Explanation:**
AWS Secrets Manager is an AWS service that makes it easier for you to manage secrets. Secrets can be database credentials, passwords, third-party API keys, and even arbitrary text. You can store and control access to these secrets centrally by using the Secrets Manager console, the Secrets Manager command-line interface (CLI), or the Secrets Manager API and SDKs.

Option A is incorrect because the Lambda function is a compute service and not used for storing credentials.
Option C is incorrect because DynamoDB is a NoSQL database service and not suitable for storing credentials.
Option D is incorrect because the S3 bucket is used to store objects and is not particularly designed to store credentials. It may have some security issues.
