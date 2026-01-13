`Amazon API Gateway` is a fully managed service that makes it easy for developers to create, publish, maintain, monitor, and secure APIs at any scale. With a few clicks in the AWS Management Console, you can create an API that acts as a “front door” for applications to access data, business logic, or functionality from your back-end services, such as workloads running on Amazon EC2, code running on AWS Lambda, or any web application. Amazon API Gateway handles all the tasks involved in accepting and processing up to hundreds of thousands of concurrent API calls, including traffic management, authorization and access control, monitoring, and API version management

`Amazon Web Services (AWS) Lambda` is a serverless computing service that lets you run code without provisioning or managing servers. You pay only for the compute time you consume, so there is no charge when your code is not running. With Lambda, you can run code for virtually any type of application or backend service with zero administration. Just upload your code, and Lambda takes care of everything required to run and scale your code with high availability. You can set up your code to automatically trigger from other AWS services, or you can call it directly from any web or mobile app.

---

#### The Goal of the Task

The goal of this task is to grant the correct permissions to a Lambda function so that it can access the necessary resources and other resources can access it as well.

---

#### Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you will work with the following resources:

- **Lambda function `${lambda_function}`**: Returns a list of Lambda functions in the AWS account. This function has an execution role `${iam_role}` and a resource-based policy and serves as the HTTP API back end.
- **Lambda execution role `${iam_role}`**.
- **API Gateway `${apigatewayv2_api}`**: An HTTP API integrated with the `${lambda_function}` function.

---

#### Task Flow

You must achieve the following objectives in two moves:

1. Grant the correct permissions to the Lambda function so it can access the resources it needs based on the function code. Use the AWS managed policy that grants access to Lambda API actions, and follow the principle of least privilege. **Please use the existing AWS policy; do not create your own.**
2. Grant the correct permissions to the Lambda function so that the HTTP API can invoke it.

One move is to _create_, _update_, or _delete_ an AWS resource. Some verification steps may pass without any action being applied, but to complete the task you must ensure that all the steps are passed.

---

#### Verification

To make sure everything is set up correctly, test your API by using a web-browser to invoke it.