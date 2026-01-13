## Lab Description

The goal of this task is to create an EFS file system and attach it to two EC2 instances located in different Availability Zones (AZs).

## Task Resources

Region-specific resources must be created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you will work with the following resources:

- **VPC `${vpc}`**: All the resources in this lab must be created within this VPC.
- **IAM Role `${iam_role}`**: An IAM role with the `AmazonSSMManagedInstanceCore` policy attached.
- **Security Group for EC2 `${security_group_ec2}`**: A security group configured for EC2 instances.
- **Security Group for EFS `${security_group_efs}`**: A security group configured to allow access on port _2049_ (TCP) from `${vpc_cidr}`.
- **EFS File System `${efs_name}`**: An Elastic File System that must be attached to the EC2 instances.
- **EC2 Instances `${ec2_instance1}` and `${ec2_instance2}`**: Two `t2.micro` EC2 instances in different AZs. The `${iam_role}` role and the `${security_group_ec2}` security group must be attached to each EC2 instance.

## Objectives

You must complete the following steps:

1. Create an IAM role and an instance profile named `${iam_role}`.
2. Create a security group named `${security_group_ec2}` within the `${vpc}` VPC.
3. Create and configure a security group named `${security_group_efs}` within the `${vpc}` VPC.
4. Create an EFS file system named `${efs_name}`.
5. Create two mount targets for the EFS if they do not already exist: one for `${aws_region}a` and one for `${aws_region}b`, ensuring both are associated with the `${security_group_efs}` security group.
6. Create an EC2 instance named `${ec2_instance1}` within the public subnet of `${aws_region}a`, attaching the IAM role and security group.
7. Mount the EFS at the `/mnt/efs` directory on the `${ec2_instance1}` instance.
8. Create an EC2 instance named `${ec2_instance2}` within the public subnet of `${aws_region}b`, attaching the IAM role and security group.
9. Mount the EFS at the `/mnt/efs` directory on the `${ec2_instance2}` instance.
10. On `${ec2_instance1}`, create a simple file named `test-file.txt` in the `/mnt/efs` directory and write the text "_Hello, World!_" into it.
11. On `${ec2_instance2}`, verify the existence of `test-file.txt` in the `/mnt/efs` directory and confirm that you can read its contents.

## Task Verification

To verify that you have successfully completed the task, ensure that you can view and read the file from both EC2 instances.