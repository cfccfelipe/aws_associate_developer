## Lab Description

The goal of this task is to implement a simple Lambda function. This function must accept an IP address as a parameter, which will be forwarded to the **IPinfo** service's [public AP](https://ipinfo.io/) to retrieve the associated city name. The resulting data should be formatted into a JSON structure and published to an SNS topic.

## Task Resources

Region-specific resources must be created in the `us-east-1` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you will work with the following resources:

- **SNS Topic `cmtr-0oqfemca-sns`**: A standard SNS topic for publishing city name notifications.
- **SQS Queue `cmtr-0oqfemca-sqs`**: A standard SQS queue that will receive messages from the SNS topic.
- **IAM Role `cmtr-0oqfemca-lambda_sns_role`**: An IAM role with `AmazonSNSFullAccess` and `AWSLambdaBasicExecutionRole` policies attached, used by the Lambda function.
- **Lambda Function `cmtr-0oqfemca-lambda`**: A Lambda function that processes IP addresses, retrieves city names from the **IPinfo** API, and publishes the results to the SNS topic.

## Objectives

You must complete the following steps:

1. Create a standard SNS topic named `cmtr-0oqfemca-sns`.
2. Subscribe your email `felipe_cortes@epam.com` to the SNS topic `cmtr-0oqfemca-sns`.
3. Create a standard SQS queue named `cmtr-0oqfemca-sqs`, leaving the rest of the settings as default. Subscribe this SQS queue to the SNS topic created in the previous step.
4. Create an IAM role `cmtr-0oqfemca-lambda_sns_role` and attach this role to the Lambda function.
5. Using any programming language, create a Lambda function named `cmtr-0oqfemca-lambda` that will receive an event in the format `{"ip_address": "8.8.8.8"}`, make a request to the **IPinfo** public API and extract the city name for the specified IP address. The calculated data should be sent to the `cmtr-0oqfemca-sns` SNS topic in the following JSON structure:

```json
{
  "ip_address": "<requested_ip_address>",
  "city": "<city_from_api_response>"
}
```

**Hint:** For more details about requesting data from the IPinfo API, see [this page](https://ipinfo.io/developers#json-response).

## Task Verification

To ensure everything is set up correctly, invoke the Lambda with the given payload. You should receive a message in your email `felipe_cortes@epam.com` and in the SQS queue. The message should contain the IP address and the city name.

## Deployment Time

It should take about 5 minutes to deploy the task resources.