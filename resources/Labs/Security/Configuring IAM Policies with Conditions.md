## Lab Description

The goals of this task are to explore and configure IAM policies with conditions for a given IAM instance profile and test it on an EC2 instance.

## Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you will work with the following resources:

- **EC2 Instance `${instance}`**: This instance has an IAM instance profile `${instance_profile}` attached to it.
- **IAM Instance Profile `${instance_profile}`**: This profile has an IAM role `${iam_role}` attached to it.
- **IAM Role `${iam_role}`**: You must attach all necessary permissions to this role. Note that it has a predefined set of permissions, which should not be modified.
- **S3 Bucket `${bucket}`**: Use this bucket to test your configuration.

## Objectives

In two moves, you must configure two additional inline policies for the instance profile:

1. The first policy, named `${deny_s3_policy}`, should deny all _Get_ and _List_ actions on the S3 bucket service when the request originates from the public IP address of the EC2 instance.
2. The second policy, named `${deny_ec2_policy}`, should deny all _Describe_ actions on the EC2 service when the request originates from the _eu-west-1_ region.

One "move" is the _creation_, _updating_, or _deletion_ of an AWS resource. Some validation steps may pass without any action, but to complete the task, you must ensure that all steps are passed.

## Task Verification

To verify your configuration, log in to the `${instance}` EC2 instance via Session Manager or EC2 Instance Connect and check your settings.