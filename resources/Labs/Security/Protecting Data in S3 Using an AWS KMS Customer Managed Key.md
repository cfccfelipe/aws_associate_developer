#### Focus Tools: Amazon S3, AWS KMS

`Amazon Simple Storage Service (Amazon S3)` is an object storage service that offers industry-leading scalability, data availability, security, and performance. This means customers of all sizes and industries can use it to store and protect any amount of data for a range of use cases, such as websites, mobile applications, backup and restore, archive, enterprise applications, IoT devices, and big data analytics. Amazon S3 provides easy-to-use management features, so you can organize your data and configure finely-tuned access controls to meet your specific business, organizational, and compliance requirements. Amazon S3 is designed for 99.999999999% (11 9s) of durability, and stores data for millions of applications for companies all around the world.

`AWS Key Management Service (KMS)` provides a secure way to manage encryption keys. Using KMS customer-managed keys gives you full control over the encryption process and allows you to define access policies and rotate keys for enhanced security.

---

#### The Goal of the Task

The goal of this task is to encrypt the contents of an S3 bucket using a KMS key automatically created in your account and to add a new object to the encrypted bucket. An IAM role must also be configured to work with the KMS key.

---

#### Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you should work with the following resources:

- **IAM Role `${iam_role}`**: A role with full access to IAM and S3 services. CloudMentor will assume this role during the task validation.
- **S3 Buckets `${s3_bucket_1}` and `${s3_bucket_2}`**: The first bucket contains an object, which you need to copy to the second bucket.
- **KMS Key `${kms_key_arn}`**: This key can only be used to encrypt objects in the second bucket; encrypting objects and the bucket itself with other keys is prohibited.

---

#### Task Flow

In three moves, you must:

1. Grant all the necessary permissions for the `${iam_role}` role to work with the key. Do not grant full administrator access! 
2. Enable server-side encryption for the `${s3_bucket_2}` bucket using the AWS KMS key with the `${kms_key_arn}` ARN.
3. Check to make sure you can put a new encrypted object in the encrypted bucket. To do this, copy the _confidential_credentials.csv_ file from the `${s3_bucket_1}` bucket to the `${s3_bucket_2}` bucket using AWS CLI or by downloading an object from `${s3_bucket_1}` and uploading it to `${s3_bucket_2}`. As a result, the copied file _confidential_credentials.csv_ should be encrypted.

One move is to _create_, _update_, or _delete_ an AWS resource. Some verification steps may pass without any action being applied, but to complete the task you must ensure that all the steps are passed.