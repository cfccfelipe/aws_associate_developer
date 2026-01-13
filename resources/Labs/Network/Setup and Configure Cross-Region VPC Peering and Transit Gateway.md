## Lab Description

The goal of this task is to create a network architecture that will allow for interconnection between three different VPCs located in three separate regions. The VPCs in Region-A and Region-B should connect directly using VPC peering, while the VPC in Region-C will connect to VPCs in Region-A and Region-B via transit gateway peering.

## Task Resources

Once the task is initiated, a CloudFormation stack will be deployed in each of the three regions. The following resources will be created by the CloudFormation stacks:

Region-A (`${region_a}`):

- **VPC**: `${vpc_a}` with CIDR block `${cidr_vpc_a}`
- **Public Subnet**: `${public_subnet_name_vpc_a}`
- **Public Route Table**: `${public_rt_a}`
- **EC2 Instance**: `${ec2_instance_id_vpc_a}`

Region-B (`${region_b}`):

- **VPC**: `${vpc_b}` with CIDR block `${cidr_vpc_b}`
- **Public Subnet**: `${public_subnet_name_vpc_b}`
- **Public Route Table**: `${public_rt_b}`
- **EC2 Instance**: `${ec2_instance_id_vpc_b}`

Region-C (`${region_c}`):

- **VPC**: `${vpc_c}` with CIDR block `${cidr_vpc_c}`
- **Public Subnet**: `${public_subnet_name_vpc_c}`
- **Public Route Table**: `${public_rt_c}`
- **EC2 Instance**: `${ec2_instance_id_vpc_c}`

## Objectives

In this task, you must:

1. Establish a VPC peering connection between `${vpc_a}` (requester) and `${vpc_b}` (accepter).
2. Update the route tables `${public_rt_a}` and `${public_rt_b}` for the VPC peering connection.
3. Create one transit gateway in each region and attach it to the corresponding VPC.
4. Configure the transit gateway peering connections:  
    - Between transit gateway in Region-C and transit gateway in Region-A  
    - Between transit gateway in Region-C and transit gateway in Region-B
5. Add peering connections to the transit gateway attachments.
6. Update the transit gateway route tables by adding static routes for the peering connections' CIDR blocks.
7. Update the route tables `${public_rt_a}`, `${public_rt_b}`, and `${public_rt_c}` for the transit gateway peering connections.
8. Test the connectivity between the EC2 instances using their private IP addresses.

**Note**: You may use either EC2 Instance Connect or AWS Session Manager to connect to your EC2 instances.

## Task Verification

To ensure everything is done correctly, use `ping` command to test the connectivity between EC2 instances using their private IP addresses.

**Note**: Before verifying the task, ensure that there is no more than one transit gateway in each region created.