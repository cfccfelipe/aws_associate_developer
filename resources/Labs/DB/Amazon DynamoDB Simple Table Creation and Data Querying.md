## Lab Description

The goals of this task are to set up a DynamoDB table, insert a record with sample data, and query that record.

## Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you will work with the following resource:

- **DynamoDB table `${table_name}`**

## Objectives

#### 1. Create a DynamoDB table named `${table_name}` with the following configuration:

- **Partition key**:
- **Field name**: `id`
- **Data type**: `String`

#### 2. Create item in table `${table_name}`:

- **Required field (`${partition_key_name}`)**:
- Value: `${username}`
- **Attribute 1**:
- Type: `String`
- Name: `Name`
- Value: `${attribute_name}`
- **Attribute 2**:
- Type: `Boolean`
- Name: `Active`
- Value: `true`
- **Attribute 3**:
- Type: `List`
- Name: `Roles`
- Values (list of strings):
    - `${role_1}`
    - `${role_2}`

## Task Verification

To make sure everything has been done correctly, retrieve the inserted item from the DynamoDB table you created.

## Deployment Time

It takes up to 2 minutes to deploy task resources.