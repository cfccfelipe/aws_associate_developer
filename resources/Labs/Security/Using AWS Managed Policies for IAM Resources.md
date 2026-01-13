## Lab Description

The goal of this task is to configure two IAM roles by attaching AWS managed policies.

## Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you will work with the following resources:

- **Read-Only Role: `${iam_role_readonly}`**: This role will have read-only access to AWS resources.
- **Administrator Role: `${iam_role_administrator}`**: This role will have full administrative access to AWS resources.

## Objectives

In two moves, you must grant access for each role according to their names by using AWS managed policies. Please use existing AWS policies and do not create your own.

One "move" is the _creation_, _updating_, or _deletion_ of an AWS resource. Some validation steps may pass without any action, but to complete the task, you must ensure that all steps are passed.