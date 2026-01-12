## Lab Description

The goal of this task is to configure file synchronization and cross-region replication between two S3 buckets using an EC2 instance. The instance will sync files from a local directory to a primary S3 bucket every minute.

## Task Resources

Region-specific resources will be created in the `${aws_region}` region for the primary S3 bucket and the EC2 instance. The secondary S3 bucket will be created in `${secondary_region}` region. For more details on regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you will work with the following resources:

- **EC2 Instance**: `${instance_id}` running Amazon Linux 2023, located in the `${aws_region}` region. This instance contains a pre-created log file for cron job at `/home/ec2-user/sync_s3.log`.
- **IAM Role for EC2**: `${iam_role}` attached to the instance.
- **Replication Role**: `${replication_role}` for replication between s3 buckets.
- **Primary S3 Bucket**: `${primary_s3_bucket}` located in `${aws_region}`.
- **Secondary S3 Bucket**: `${secondary_s3_bucket}` located in `${secondary_region}`.

## Objectives

In this task, you need to:

1. **Configure minimal permissions for S3 Buckets**:  
    - Create a **customer managed IAM policy** (Do not create **inline** policy!) that provides only the necessary permissions for the EC2 instance to sync files with the S3 bucket. Specifically:
    
    - Allow the EC2 instance to **list objects** in the primary S3 bucket.
    - Allow **uploading and retrieving objects** within the primary S3 bucket.
    - Assign this policy to the `${iam_role}` role to ensure secure and limited access.
2. **Configure versioning and lifecycle policies in both S3 buckets**:  
    - **Primary S3 Bucket**: Enable **versioning** and set a lifecycle rule to retain only the last **3 versions** of each object and delete older versions.  
    - **Secondary S3 Bucket**: Enable **versioning** and set a lifecycle rule to retain only the last **5 versions** of each object and delete older versions.
    
3. **Set up cross-region replication**:  
    - Ensure that files uploaded to the primary bucket are automatically replicated to the secondary bucket.
    
4. **Configure a cron job**:  
    - Set up a cron job for the `ec2-user` on the EC2 instance to synchronize files from the `/backups` directory to the primary S3 bucket **every minute**.
    
    > **Important:** The output of the cron job must be redirected to the pre-created log file `/home/ec2-user/sync_s3.log`. If this log file is not used, the task will not be counted as completed.
    

## Task Verification

To verify that you have successfully completed the task:

1. **Check cron job functionality**:  
    - New files added to `/backups` on the EC2 instance should be uploaded to `${primary_s3_bucket}` every minute.  
    - Check the `sync_s3.log` file and the bucket contents to verify synchronization.
    
2. **Confirm replication**:  
    - Files uploaded to primary bucket `${primary_s3_bucket}` should be automatically replicated to secondary bucket `${secondary_s3_bucket}` after a short delay.
    
3. **Verify lifecycle policies**:  
    - The primary bucket should retain only the last 3 versions of each object.  
    - The secondary bucket should retain only the last 5 versions of each object.