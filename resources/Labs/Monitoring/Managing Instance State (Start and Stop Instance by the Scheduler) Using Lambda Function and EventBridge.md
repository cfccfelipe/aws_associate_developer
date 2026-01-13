## Lab Description

The goal of this task is to manage the state of EC2 instances by configuring an EventBridge scheduler and target input for a Lambda function. This setup will enable automated start and stop actions for the EC2 instances.

The following diagram illustrates the entire architecture of the task:

![diagram](https://static.cdn.epam.com/uploads/ff98f61bfbe78a2b8af157b824208523/EPM-CMTR/module_aws_typ0_sandbox/eventbridge_lambda_ec2_state_manage/images/scheme.png)

## Task Resources

Region-specific resources are created in the `us-east-1` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you should work with the following resources:

- **IAM Role `cmtr-0oqfemca-eventbridge-lesm-iam_role`**: This role is utilized by the Lambda function to perform actions on the EC2 instances.
- **IAM Policy `cmtr-0oqfemca-eventbridge-lesm-iam_policy`**: This policy is attached to the aforementioned IAM role.
- **Managed EC2 Instance `i-05005cf02d605e85b`**: This instance is tagged as `managed: yes`.
- **Unmanaged EC2 Instance `i-0a59bb6fa9b47fc39`**: This instance is tagged as `managed: no`. This instance serves as the target for the Lambda function.
- **EventBridge Rule `cmtr-0oqfemca-eventbridge-lesm-event_rule-start`**: This rule is designed to trigger the Lambda function to start the EC2 instances.
- **EventBridge Rule `cmtr-0oqfemca-eventbridge-lesm-event_rule-stop`**: This rule is designed to trigger the Lambda function to stop the EC2 instances.
- **Lambda Function `cmtr-0oqfemca-eventbridge-lesm-lambda`**: This function is responsible for starting or stopping the EC2 instances.

## Objectives

In two moves, you need to configure the scheduler and target input (refer to the Lambda code to find out the input format) for each EventBridge rule (start and stop).

One "move" is the _creation_, _updating_, or _deletion_ of an AWS resource. Some validation steps may pass without any action, but to complete the task, you must ensure that all steps are passed.

## Task Verification

To verify that the task has been completed successfully, check the CloudWatch logs for the log group `/aws/lambda/cmtr-0oqfemca-eventbridge-lesm-lambda`.

## Deployment Time

It takes up to 2 minutes to deploy task resources.