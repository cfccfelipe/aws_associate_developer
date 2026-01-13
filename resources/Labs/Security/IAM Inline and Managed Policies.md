## Lab Description

The goal of this task is to learn how to use customer-managed policies and inline policies.

## Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you will work with the following resources:

- **IAM User: `${user}`**
- **Customer Managed Policy: `${policy_managed}`**
- **IAM Roles: `${role_managed}` and `${role_inline}`**

The managed policy `${policy_managed}` must have the following permissions:

- Assume role (this permission is granted by default)
- List all S3 buckets
- List all content in the S3 bucket
- List all roles
- List all users

The inline policy for the `${role_inline}` role must have the following permissions:

- List all S3 buckets
- List all content in the S3 bucket

## Objectives

In four moves, you must:

1. Configure the managed policy `${policy_managed}`.
2. Attach the managed policy `${policy_managed}` to the IAM user `${user}`.
3. Attach the managed policy `${policy_managed}` to the IAM role `${role_managed}`.
4. Create an inline policy for the IAM role `${role_inline}`.

One "move" is the _creation_, _updating_, or _deletion_ of an AWS resource. Some validation steps may pass without any action, but to complete the task, you must ensure that all steps are passed.