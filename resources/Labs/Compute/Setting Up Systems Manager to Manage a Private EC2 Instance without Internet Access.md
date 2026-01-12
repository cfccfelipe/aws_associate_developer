## Lab Description

The goals of this task are to learn how to connect to an EC2 instance via Session Manager and to explore a cloud environment with public and private hosts.

You will learn how to use AWS Session Manager to access an EC2 instance. Session Manager is a powerful alternative to using a bastion host to access a private network from an external environment. It increases security by minimizing the chances of penetration while also saving costs.

The following diagram shows the entire architecture of this task:

![](https://static.cdn.epam.com/uploads/ff98f61bfbe78a2b8af157b824208523/EPM-CMTR/module_aws_typ0_sandbox/ec2_session_manager_setup/images/ec2_session_manager.png)

## Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you should use the following resources:

- **Public EC2 Instance `${instance_public}`**: Located in a public subnet
- **Private EC2 Instance `${instance_private}`**: Located in a private subnet
- **IAM Role `${iam_role}`**: Used to complete this task
- **VPC `${vpc}`**: This VPC contains all resources for this task

## Objectives

In two moves, you must configure access to the `${instance_private}` EC2 instance via Session Manager.

After all moves, you need to reboot `${instance_private}` EC2 instance.

One "move" is the _creation_, _update_, or _deletion_ of an AWS resource. Some verification steps may pass without any action, but to complete the task, you must ensure all the steps are passed.

## Task Verification

To verify that the task has been completed successfully, use Session Manager to connect to the private instance. To deepen your knowledge, explore the entire task infrastructure and try to reach the private instance using a ping command from the public instance.