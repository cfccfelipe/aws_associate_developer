## Lab Description

The goal of this task is to create an S3 bucket with versioning enabled and configure a lifecycle policy for managing object versions.

## Task Resources

Region-specific resources must be created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you will work with the following resources:

- **S3 Bucket `${bucket_name}`**: An S3 bucket with standard storage class and versioning enabled.
- **Lifecycle Policy `${bucket_lifecycle}`**: A policy that manages noncurrent versions of the files, moving them to cheaper storage and permanently deleting them when they are no longer needed.

## Objectives

You must complete the following steps:

1. Create an S3 bucket `${bucket_name}`. Remember to enable versioning.
2. Upload a couple of arbitrary .txt files to the bucket.
3. Configure a lifecycle policy `${bucket_lifecycle}` that moves noncurrent versions of S3 bucket objects to the Standard-IA storage class after **30 days**, and permanently deletes them after **50 days**.

## Task Verification

To ensure everything has been done correctly, verify the following:

1. The bucket `${bucket_name}` exists and is not empty.
2. Versioning is enabled for the bucket.
3. The lifecycle policy is correctly configured.