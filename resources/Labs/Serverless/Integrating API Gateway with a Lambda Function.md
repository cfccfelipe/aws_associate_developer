#### Architecture

![](https://static.cdn.epam.com/uploads/ff98f61bfbe78a2b8af157b824208523/EPM-CMTR/module_aws_typ0_sandbox/api_gw_with_lambda_proxy/images/lambda_apigw.png)

---

#### Focus Tools: Amazon API Gateway, AWS Lambda

`Amazon API Gateway` is a fully managed service that makes it easy for developers to create, publish, maintain, monitor, and secure APIs at any scale. With a few clicks in the AWS Management Console, you can create an API that acts as a “front door” for applications to access data, business logic, or functionality from your back-end services, such as workloads running on Amazon EC2, code running on AWS Lambda, or any web application. Amazon API Gateway handles all the tasks involved in accepting and processing up to hundreds of thousands of concurrent API calls, including traffic management, authorization and access control, monitoring, and API version management

`Amazon Web Services (AWS) Lambda` is a serverless computing service that lets you run code without provisioning or managing servers. You pay only for the compute time you consume, so there is no charge when your code is not running. With Lambda, you can run code for virtually any type of application or backend service with zero administration. Just upload your code, and Lambda takes care of everything required to run and scale your code with high availability. You can set up your code to automatically trigger from other AWS services, or you can call it directly from any web or mobile app.

---

#### The Goal of the Task

The goal of this task is to integrate API Gateway with a Lambda function.

---

#### Task Resources

Region-specific resources are created in the `us-east-1` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

The following infrastructure has been created for you:

- **API Gateway: `m4sp98dx37`**
- **Route ID: `pd9ss4l`**
- **Lambda function: `cmtr-0oqfemca-api-gwlp-lambda-contacts`**

---

#### Task Flow

The Lambda function code has already been deployed. Your task is to:

1. Integrate the `cmtr-0oqfemca-api-gwlp-lambda-contacts` Lambda function with the `m4sp98dx37` API gateway to handle requests from the existing `pd9ss4l` route.
2. Configure the `cmtr-0oqfemca-api-gwlp-lambda-contacts` function to return a list of contacts when invoked through `GET /contacts`:

```json
[
  {
    "id": 1,
    "name": "Elma Herring",
    "email": "elmaherring@unq.com",
    "phone": "+1 (913) 497-2020"
  },
  {
    "id": 2,
    "name": "Bell Burgess",
    "email": "bellburgess@unq.com",
    "phone": "+1 (887) 478-2693"
  },
  {
    "id": 3,
    "name": "Hobbs Ferrell",
    "email": "hobbsferrell@unq.com",
    "phone": "+1 (862) 581-3022"
  }
]
```

---

#### Verification

To make sure everything is set up correctly, check to make sure the updated Lambda function returns the list of contacts. This can be done in the AWS Management Console or via the AWS CLI.

---

#### Deployment Time

It should take about 2 minutes to deploy the task resources.