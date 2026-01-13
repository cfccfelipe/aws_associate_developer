`AWS Identity and Access Management (AWS IAM)` provides fine-grained access control across all of AWS. With IAM, you can control access to services and resources under specific conditions. Use IAM policies to manage permissions for your workforce and systems to ensure least privilege. IAM is offered at no additional charge. For more information, see [What is IAM?](https://docs.aws.amazon.com/IAM/latest/UserGuide/introduction.html). [IAM roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html) provide a way to access AWS by relying on temporary security credentials. Each role has a set of permissions for making AWS service requests, and a role is not associated with a specific user or group. Instead, trusted entities such as identity providers or AWS services assume roles. [IAM policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html) define permissions for the entities you attach them to. For example, to grant access to an IAM role, attach a policy to the role. The permissions defined in the policy determine whether requests are allowed or denied. You also can attach policies to some resources, such as Amazon S3 buckets, to grant direct, cross-account access. You can also attach policies to an AWS organization or organizational unit to restrict access across multiple accounts.

`Amazon Simple Storage Service (Amazon S3)` is an object storage service that offers industry-leading scalability, data availability, security, and performance. This means customers of all sizes and industries can use it to store and protect any amount of data for a range of use cases, such as websites, mobile applications, backup and restore, archive, enterprise applications, IoT devices, and big data analytics. Amazon S3 provides easy-to-use management features, so you can organize your data and configure finely-tuned access controls to meet your specific business, organizational, and compliance requirements. Amazon S3 is designed for 99.999999999% (11 9s) of durability, and stores data for millions of applications for companies all around the world.

---

#### The Goal of the Task

The goal of this task is to explore the process of evaluating policies and to configure both identity-based policy and resource-based policy for a specific role.

---

#### Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you will work with the following resources:

- **IAM Role `${iam_role}`**: You will grant specific permissions for this role and check to make sure they are applied successfully.
- **S3 Bucket `${s3_bucket}`**: A bucket with an existing policy.

---

#### Task Flow

In two moves, you must:

1. Grant full access to the Amazon S3 service for the `${iam_role}` role. **Please use an existing AWS policy; do not create your own.**
2. Update the resource-based S3 bucket policy to prohibit the deletion of any objects inside the `${s3_bucket}` bucket specifically for the `${iam_role}` role.

One move is to _create_, _update_, or _delete_ an AWS resource. Some verification steps may pass without any action, but to complete the task, you must ensure that all the steps are passed.

---

#### Verification

To ensure everything has been done correctly, use the policy simulator for the `${iam_role}` role and check to make sure you cannot delete objects in the `${s3_bucket}` bucket.