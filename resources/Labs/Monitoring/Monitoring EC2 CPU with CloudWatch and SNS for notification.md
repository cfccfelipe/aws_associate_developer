## Lab Description

The goal of this task is to create a simple monitoring case: notifying a platform team about one of their servers being overloaded.

## Task Resources

Region-specific resources must be created in the `us-east-1` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

The list of resources:

- **Instance name**: `cmtr-0oqfemca-instance`
- **Security group name**: `cmtr-0oqfemca-sg`
- **SNS topic**: `cmtr-0oqfemca-sns`
- **Alarm name**: `cmtr-0oqfemca-alarm`
- **VPC cidr**: `172.31.0.0/16`
- **VPC name**: `cmtr-0oqfemca-vpc`
- **Public subnet cidr B**: `172.31.0.0/20`
- **Public subnet cidr A**: `172.31.16.0/20`
- **Stack name**: `cmtr-0oqfemca-es2-sns-stack`

## Objectives

### In this task, you need to create:

1. A security group for EC2 instance with name `cmtr-0oqfemca-sg` which will allow SSH access to the Instance.
2. A single EC2 instance in `cmtr-0oqfemca-vpc` VPC with Auto-Assigned public IP address and use these parameters:  
    - name of the EC2 instance must be `cmtr-0oqfemca-instance`.  
    - use Amazon Linux 2023 AMI for software image and t2.micro for instance type.  
    - select the created security group `cmtr-0oqfemca-sg`  
    - add a simple script to the Instance UserData, which installs and runs the stress command for 30 minutes.
3. A standard SNS topic with name `cmtr-0oqfemca-sns` and subscription for your email address `felipe_cortes@epam.com`. Subscription should be confirmed
4. CloudWatch alarm with name `cmtr-0oqfemca-alarm` and with these parameters:  
    - use CPUUtilization metric for EC2 instance.  
    - must enter the alarm state when CPUUtilization is greater than the threshold of 60%.  
    - send a notification to the SNS topic when In Alarm state

## Task Verification

To verify that you have successfully completed the task:

1. Within 30 minutes after setting up the resources, you will receive a notification to your `felipe_cortes@epam.com` address about the overloaded CPU.
2. You can log in to the AWS console and in the CloudWatch dashboard check the alarm state and on the graph you can see that the value has reached the configured threshold.

# Deployment Time

It should take about 3-5 minutes to deploy the task resources.