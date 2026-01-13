## Lab Description

The goal of this task is to create a secure, isolated network within AWS by utilizing different components of AWS VPC. This network could potentially be used to run web servers along with a database server.

## Task Resources

Region-specific resources must be created in the `${aws_region}` region. For more details on regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you should create a VPC with a number of resources inside it. You must tag each resource with a `Name` tag. The list of resources, along with their `Name` tags, is:

- **VPC**: `${vpc}`
- **Public Subnet**: `${public_subnet}`
- **Private Subnet**: `${private_subnet}`
- **Internet Gateway**: `${internet_gateway}`
- **Public Route Table**: `${route_public}`
- **Private Route Table**: `${route_private}`
- **Public EC2 Instance**: `${instance_public}`
- **Private EC2 Instance**: `${instance_private}`

## Objectives

1. Create the VPC with CIDR block: `${vpc_cidr}`.
2. Create a Public Subnet with CIDR block: `${public_subnet_cidr}`.
3. Create a Private Subnet with CIDR block: `${private_subnet_cidr}`.
4. Create an Internet Gateway and attach it to your VPC.
5. Create and configure the Route Table for the Public Subnet. Add a route that directs all traffic destined outside the VPC (0.0.0.0/0) to the Internet Gateway.
6. Create and configure the Route Table for the Private Subnet. Ensure that the Private Route Table does not allow direct internet access.
7. Launch the Public EC2 instance in the Public Subnet using the `${instance_type_public}` instance type and `Amazon Linux 2023` AMI. Assign the `${sg_public}` security group and an instance profile that allows AWS Session Manager connection (you may need to create a new instance profile).
8. Launch the Private EC2 instance in the Private Subnet using the `${instance_type_private}` instance type and `Amazon Linux 2023` AMI. Assign the `${sg_private}` security group.
9. Install `nginx` web server on the Public EC2 instance. No additional configuration for `nginx` is required.

**Note**: You may choose any method for connecting to your EC2 instance. We recommend using the AWS Session Manager. For more information, see how to [Connect to an Amazon EC2 Instance by Using Session Manager](https://docs.aws.amazon.com/prescriptive-guidance/latest/patterns/connect-to-an-amazon-ec2-instance-by-using-session-manager.html).

## Task Verification

To verify that you have successfully completed the task:

1. Ensure all resources are created with the correct tags and configurations.
2. Confirm that the Public Subnet has access both to the Private Subnet and to the Internet as well. You may connect to the Public EC2 instance terminal and use `ping` command to check the connectivity.
3. Connect to the Public EC2 instance terminal and verify that the `nginx` web server is installed and running. You may use `curl localhost` command to check the default web server page.