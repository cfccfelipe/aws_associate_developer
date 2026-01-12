

## Lab Description

The goal of this task is to configure required permissions for a given user group and verify that users within this group have inherited these permissions.

See the following diagram for an overview of the lab:

![](https://static.cdn.epam.com/uploads/ff98f61bfbe78a2b8af157b824208523/EPM-CMTR/module_aws_typ0_sandbox/iam_groups/images/iam_groups.png)

## Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you should work with the following resources:

- **IAM Group `${group_developers}`**: An IAM user group.
- **IAM Users `${user_dev_0}`, `${user_dev_1}`, and `${user_dev_2}`**: These users are added to the `${group_developers}` group.

## Objectives

In one move, you must grant the correct permissions to the `${group_developers}` group so that each user in the group has full access to the EC2 service. Use an AWS-managed policy and follow the principle of least privilege. Do not create your own policy.

One "move" is the _creation_, _updating_, or _deletion_ of an AWS resource. Some validation steps may pass without any action, but to complete the task, you must ensure that all steps are passed.

## Task Verification

To make sure everything has been done correctly, you can create a console password for one of the users, sign in as this user, and verify that the `${group_developers}` group has full access to the EC2 service.