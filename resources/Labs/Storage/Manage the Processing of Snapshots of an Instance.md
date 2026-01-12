## Lab Description

The goal of this task is to create snapshots of an Instance, which has MySQL server running on it. To ensure there is no Data corruption, use Data Lifecycle Manager, To ensure MySQL server is stopped before making of snapshot and resumed after it. You need to provide proper pre and post script to the DLM policy.

### Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details on regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you should use the following resources:

- **EC2 Instance `${instance_id}`**: An instance with a MySQL server running on it.
- **IAM role `${iam_role_name}`**: Use this role for Data Lifecycle Manager custom policy

### Objectives

In two moves, you must:

1. Create AWS Systems Manager (ssm) document which stops or starts mysql service based on the current status of the mysql.
2. Create a custom data lifecycle policy, which will target provided Instance using Instances name `${instance_name}`. Intervals should be 1 hour and only last 3 snapshots should be kept. Don't forget to assign previously created ssm document. Add a `Name` tag with the value `${policy_name}` to this policy..

One "move" is the _creation_, _update_, or _deletion_ of an AWS resource. Some verification steps may pass without any action being applied, but to complete the task you must ensure that all the steps are passed.

**Note:** You will also have access to the ${instance_id} machine through SSM access. You can use the terminal to prepare your SSM document.

### Task Verification

Check if the Lifecycle Manager Policy has been created with: aws dlm get-lifecycle-policies --resource-types INSTANCE  
Grab PolicyId of your policy and get more detailed information with: aws dlm get-lifecycle-policy --policy-id "${policy_id}"