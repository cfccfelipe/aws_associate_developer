## Lab Description

The goal of this task is to learn how to set up proper security group configurations. You will need to allow instances to reach each other via TCP port 80 and the ICMP protocol.

## Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you should work with the following resources:

- **VPC `${sg_vpc}`**: This contains all resources for this task.
- **EC2 Instances `${instance_public1}` and `${instance_private1}`**: Located in public and private subnets, respectively.
- **Security Groups `${public1_sg}` and `${private1_sg}`**: Attached accordingly.
- **Session Manager Connectivity Security Group `${session_manager_connectivity}`**: This SG is used for SSM. Do not edit this group.

**Note:** Use Session Manager to access the EC2 instances.

## Objectives

In four moves, you have to configure two-way HTTP (port _80_) and ICMP traffic between the security groups.

One "move" is the _creation_, _updating_, or _deletion_ of an AWS resource. Some validation steps may pass without any action, but to complete the task, you must ensure that all steps are passed.

## Task Verification

To verify your configuration, connect to the instances and use the `ping` and `curl` commands to check that ICMP and HTTP traffic between the instances is allowed.