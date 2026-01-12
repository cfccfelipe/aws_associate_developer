## Lab Description

The goal of this task is to create and configure a managed MySQL database server using Amazon Relational Database Service (RDS) within AWS and verify its functionality by connecting to it from an EC2 instance.

## Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

Once the task is initiated, a CloudFormation stack will be deployed in the target AWS region. The following resources will be created by the CloudFormation stack:

- **VPC `${vpc}`**: All the resources in this task must be created in this VPC.
- **Public Subnet `${public_subnet}`**
- **DB Subnet Group `${db_subnet_group}`**
- **Instance Profile `${ssm_instance_profile}`**: This role enables the Session Manager connection to the EC2 instance

In order to complete the task, you will need to create a number of additional resources. You must tag each resource with a `Name` tag. The list of resources, along with their `Name` tags, is:

- **Security Group `${ec2_sg}`**: A security group for an EC2 instance
- **Security Group `${rds_sg}`**: A security group for an RDS Instance
- **Public EC2 Instance `${ec2}`**: An instance in the `${public_subnet}` subnet
- **RDS Instance `${rds}`**: A database instance in the `${DbSubnetGroupName}` subnet group

## Objectives

In this task, you must:

1. Create two security groups: `${ec2_sg}` and `${rds_sg}` for the EC2 instance and the RDS instance, respectively
2. Allow inbound traffic from the `${ec2_sg}` EC2 security group to the `${rds_sg}` RDS security group
3. Create an RDS Instance with the following specifications:  
    - Database creation method: **Standard create**  
    - Engine options: **MySQL**  
    - Templates: **Free tier**  
    - DB instance identifier: **`${rds}`**  
    - Master username: **cloud_mentor**  
    - Credentials management: **Self-managed**  
    - Master password: **Cloud_Mentor123**  
    - VPC: **`${vpc}`**  
    - Availability Zone: no preference  
    - DB Subnet group: **${DbSubnetGroupName}**  
    - Existing VPC security group: choose **`${rds_sg}`** (created in step 1)  
    - In the **Additional configuration** section, you need to uncheck the **Enable encryption** option  
    - Leave the rest of the default settings
4. Create RDS Snapshot (optional)
5. Launch an EC2 instance with the following specifications:  
    - Name: **`${ec2}`**  
    - AMI: **Amazon Linux 2023**  
    - Instance type: **t2.micro**  
    - Subnet: **`${public_subnet}`**  
    - Security group: **`${ec2_sg}`**  
    - Instance profile: **`${ssm_instance_profile}`** (to allow connection with AWS Session Manager)
6. Install the MySQL client on the EC2 instance

**Note**: You may choose any method for connecting to your EC2 instance. We recommend AWS Session Manager. For more information, see how to [Connect to an Amazon EC2 Instance by Using Session Manager](https://docs.aws.amazon.com/prescriptive-guidance/latest/patterns/connect-to-an-amazon-ec2-instance-by-using-session-manager.html).

## Task Verification

To make sure everything has been done correctly, connect to the public EC2 instance and use the MySQL client to access the database.

## Deployment Time

It should take about 5 minutes to deploy the task resources.