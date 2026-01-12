## Lab Description

The goal of this task is to configure the user data for an EC2 instance using a launch template. User data must install Nginx and configure its website to display the information about the current instance.

When the site is accessed, it should display a message like the following:

```plain
WebServer (${instance_public_ip}) with ID: ${instance_id}
```

The `${instance_public_ip}` and the `${instance_id}` should be replaced with the actual values so that the final message looks like the following:

```plain
WebServer (18.193.67.243) with ID: i-01b00136a14890932
```

## Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you should use the following resources:

- **Launch Template `${launch_template}`**: This template is used to create new EC2 instances of the `${webserver}`.
- **Autoscaling Group `${autoscaling_group}`**: Uses the _default_ version of the launch template. Do not modify the configuration of the Auto Scaling group.
- **EC2 Instance `${webserver}`**: A pre-configured instance in the Auto Scaling group used as an example of the desired result. This instance will be destroyed when the Auto Scaling group is refreshed (e.g., when the task is verified).

**Hint**: You can connect to the instance using SSM or check the AMI in the launch template to determine the OS type and verify if your user data script worked as expected.

## Objectives

In two moves, you must:

1. Update the user data in the launch template `${launch_template}`.
2. Ensure the correct version of the launch template is used.

One move is the _creation_, _updating_, or _deletion_ of an AWS resource. Some verification steps may pass without any action, but to complete the task, you must ensure that all the steps are passed.

## Task Verification

To make sure everything has been done correctly, initiate an instance refresh of the Auto Scaling group. When the refresh is complete, point your browser to the public IP address of the `${webserver}` instance to see the message from Nginx.