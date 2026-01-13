## Lab Description

The goal of this task is to explore the foundational features of Amazon DynamoDB by creating and managing DynamoDB tables and items, as well as configuring backup solutions to ensure data is protected.

## Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

The following resources have already been set up for you:

- **DynamoDB table `${table1_name}`**, which contains:
    
- **Item 1: `${sample_item1}`**
    
- **Item 2: `${sample_item2}`**

You will need to create the following resources yourself:

- **DynamoDB Table `${table2_name}`:** A table with the same structure as the `${table1_name}` table.
- **AWS Backup Vault: `${backup_vault_name}`**
- **AWS Backup Plan: `${backup_plan_name}`**
- **AWS Backup Rule: `${backup_plan_rule_name}`**
- **AWS Backup Assignment: `${backup_selection_name}`**
- **AWS IAM Policy `${managed_policy_name}`:** A custom policy that allows DynamoDB tables to be created, listed, and deleted but prevents the deletion of DynamoDB backups.

## Objectives

In this task, you need to:

1. Create a new DynamoDB table named `${table2_name}`.
    
2. Update, insert, and delete items in the DynamoDB tables:
    

- Update `${sample_item1}` in `${table1_name}` to `${sample_item3}`.
- Move the `${sample_item2}` from `${table1_name}` to `${table2_name}` and then delete it from `${table1_name}`.

3. Create a global secondary index for the `${table2_name}` based on the `PostedBy` attribute.
    
4. Enable point-in-time recovery for the `${table1_name}` table.
    
5. Set up a nightly scheduled backup for `${table2_name}` using AWS Backup, utilizing the following resources:
    

- Backup Vault: **`${backup_vault_name}`**
- Backup Plan: **`${backup_plan_name}`**
- Backup Rule: **`${backup_plan_rule_name}`**
- Resource Assignment: **`${backup_selection_name}`**

6. Create a custom IAM policy `${managed_policy_name}` to restrict the deletion of DynamoDB backups.

## Deployment Time

It takes up to 2 minutes to deploy task resources.