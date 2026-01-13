# AWS Developer Associate Additional Deployment Questions

## Domain: Deployment

### Question 18
You are using AWS SAM to define a Lambda function and configure CodeDeploy to manage deployment patterns. With the new Lambda function working as per expectation which of the following will shift traffic from the original Lambda function to the new Lambda function in the shortest time frame?

A. Canary10Percent5Minutes
B. Linear10PercentEvery10Minutes
C. Canary10Percent15Minutes
D. Linear10PercentEvery5Minute

**Correct Answer: A**

**Explanation:**
With the Canary Deployment Preference type, Traffic is shifted in two intervals. With Canary10Percent5Minutes, 10 percent of traffic is shifted in the first interval while remaining all traffic is shifted after 5 minutes.

Option B is incorrect as Linear10PercentEvery10Minutes will add 10 percent traffic linearly to a new version every 10 minutes. So, after 100 minutes all traffic will be shifted to the new version.
Option C is incorrect as Canary10Percent15Minutes will send 10 percent traffic to the new version and 15 minutes later complete deployment by sending all traffic to the new version.
Option D is incorrect as Linear10PercentEvery5Minute will add 10 percent traffic linearly to the new version every 5 minutes. So, after 50 minutes all traffic will be shifted to the new version.

---

### Question 22
Your company has asked you to maintain an application using Elastic Beanstalk. They have mentioned that when updates are made to the application, the infrastructure maintains its full capacity. Which of the following deployment methods should you use for this requirement?

A. All at once
B. Rolling
C. Immutable
D. Rolling with additional batch

**Correct Answers: C and D**

**Explanation:**
Since the only requirement is that the infrastructure should maintain its full capacity, So answers should be both C & D.

You can use an immutable deployment policy when updating your application or environment configuration on Elastic Beanstalk. This policy is well suited for updates in production environments where you want to minimize downtime and reduce the risk from failed deployments. It ensures that the impact of a failed deployment is limited to a single instance and allows your application to serve traffic at full capacity throughout the update.

You can also use a rolling with additional batch policy when updating your application. This policy ensures that the impact of a failed deployment is limited to a single batch of instances and allows your application to serve traffic at full capacity throughout the update.

Option A is incorrect because All at once is used to deploy the new version to all instances simultaneously. All instances in your environment are out of service for a short time while the deployment occurs.
Option B is incorrect because Rolling is used to deploy the new version in batches. Each batch is taken out of service during the deployment phase, reducing your environment's capacity by the number of instances in a batch.

---

### Question 27
You have created an Amazon DynamoDB table with a Global Secondary Index. Which of the following can be used to get the latest results quickly with the least impact on RCU (Read Capacity Unit)?

A. Query with ConsistentRead
B. Scan with ConsistentRead
C. Query with EventualRead
D. Scan with EventualRead

**Correct Answer: C**

**Explanation:**
Global Secondary Index does not support Consistent read. It only supports Eventual Read. For other tables, Query with Consistent Read will provide the latest results without scanning the whole table.

Option A is incorrect as Global Secondary Index does not support Consistent read.
Option B is incorrect as Scan will impact performance as it will scan the whole table.
Option D is incorrect as Scan will impact performance as it will scan the whole table.

---

### Question 30
Which of the following is true with respect to strongly consistent read requests from an application to a DynamoDB with a DAX cluster?

A. All requests are forwarded to DynamoDB & results are cached
B. All requests are forwarded to DynamoDB & results are stored in Item Cache before passing to application
C. All requests are forwarded to DynamoDB & results are stored in Query Cache before passing to application
D. All requests are forwarded to DynamoDB & results are not cached

**Correct Answer: D**

**Explanation:**
For strongly consistent read request from an application, DAX Cluster pass all request to DynamoDB & does not cache for these requests.

Option A is incorrect as Partly correct as for consistent read request from an application, DAX Cluster pass all requests to DynamoDB & does not cache for these requests.
Option B is incorrect as Only for GetItem and BatchGetItem eventual consistent read request, Data is stored in Item Cache.
Option C is incorrect as Only for Query and Scan eventual consistent read request, Data is stored in Query Cache.

---

### Question 32
As an API developer, you have just configured an API with the AWS API gateway service. You are testing out the API and getting the below response whenever an action is made to an undefined API resource.

{ "message": "Missing Authentication Token" }

You want to customize the error response and make it more user-readable. How can you achieve this?

A. By setting up the appropriate method in the API gateway
B. By setting up the appropriate method integration request in the API gateway
C. By setting up the appropriate gateway response in the API gateway
D. By setting up the appropriate gateway request in the API gateway

**Correct Answer: C**

**Explanation:**
Set up Gateway Responses to Customize Error Responses. If API Gateway fails to process an incoming request, it returns the client an error response without forwarding the request to the integration backend. By default, the error response contains a short descriptive error message.

For some of the error responses, API Gateway allows customization by API developers to return the responses in different formats. For the Missing Authentication Token example, you can add a hint to the original response payload with the possible cause, as in this example: {"message":"Missing Authentication Token", "hint":"The HTTP method or resources may not be supported."}.

---

### Question 33
Your team has currently developed an application using Docker containers. As the development lead, you now need to host this application in AWS. You also need to ensure that the AWS service has orchestration services built-in. Which of the following can be used for this purpose?

A. Consider building a Kubernetes cluster on EC2 Instances
B. Consider building a Kubernetes cluster on your on-premise infrastructure
C. Consider using the Elastic Container Service
D. Consider using the Simple Storage service to store your docker containers

**Correct Answer: C**

**Explanation:**
Amazon Elastic Container Service (Amazon ECS) is a highly scalable, fast, container management service that makes it easy to run, stop, and manage Docker containers on a cluster. You can host your cluster on a serverless infrastructure that Amazon ECS manages by launching your services or tasks using the Fargate launch type. You can host your tasks on a cluster of Amazon Elastic Compute Cloud (Amazon EC2) instances that you manage by using the EC2 launch type for more control.

Options A and B are invalid since these would involve additional maintenance activities.
Option D is incorrect since this is Object-based storage.

---

### Question 36
You are part of a development team that is in charge of creating Cloudformation templates. These templates need to be created across multiple accounts with the least amount of effort. Which of the following would assist in accomplishing this?

A. Creating Cloudformation ChangeSets
B. Creating Cloudformation StackSets
C. Make use of Nested stacks
D. Use Cloudformation artifacts

**Correct Answer: B**

**Explanation:**
AWS CloudFormation StackSets extends the functionality of stacks by enabling you to create, update, or delete stacks across multiple accounts and regions with a single operation. Using an administrator account, you define and manage an AWS CloudFormation template and use the template as the basis for provisioning stacks into selected target accounts across specified regions.

Option A is incorrect since this is used to make changes to the running resources in a stack.
Option C is incorrect since these are stacks created as part of other stacks.
Option D is incorrect since this is used in conjunction with Code Pipeline.

---

### Question 39
The Development team at New Epic Games are working on a new version of their top-rated car game. All their services are on AWS hence the management team has decided to explore AWS CodeStar along with GitHub & AWS CodeDeploy to launch the new version.

While testing, the application is experiencing continuous breaks even though the dependencies are being pointed to the latest version using the package.json file which is in the AWS CodeStar project. Which of the following solutions are required to resolve the problem?

A. Change the repository to AWS CodeCommit since AWS CodeStar does not support GitHub.
B. Set the dependencies to point to a specific version to avoid application breaks.
C. Change the deployment tool to Jenkins since it is well-supported by AWS CodeStar.
D. Package.json file needs to be updated with relevant read and write permissions through AWS IAM.

**Correct Answer: B**

**Explanation:**
As a best practice, AWS recommends setting your dependencies to point to a specific version. This is known as pinning the version. In fact, AWS does not recommend that you set the version to the latest because that can introduce changes that might break your application without notice.

Option A is incorrect because changing the repository will not help in correcting the application breaks and secondly AWS CodeStar does support GitHub as the second repository service.
Option C is incorrect because changing the deployment tool will not help in correcting the application breaks. The code has been deployed successfully, hence the problem lies somewhere else i.e. dependencies pointing.
Option D is incorrect because it has nothing to do with permissions. It is getting deployed but facing breaks that need to be corrected.

---

### Question 40
Mary is a Docker expert and has deployed multiple projects using AWS Cloud9 as the preferred IDE along with AWS CodeStar to streamline the CI/CD pipelines.

She is currently struggling to open a new environment for a new project which involves workloads on Docker. She is unable to connect to the EC2 environment in the project VPC which has been set up using the IPV4 CIDR block of 172.17.0.0./16

Which of the following solutions can be used to resolve the problem?

A. Enable Advance Networking for the EC2 instance which is being used for AWS Cloud9
B. Configure a new VPC for the instance backing the EC2 environment using a 192.168.0.0/16 as the CIDR block.
C. Upgrade the EC2 instance backing the environment from t2.micro to t3.large family type and then try reconnecting.
D. Change the IP address range of the existing VPC to 172.17.0.0/18.

**Correct Answer: B**

**Explanation:**
Docker uses a link layer device called a bridge network that enables containers that are connected to the same bridge network to communicate. AWS Cloud9 creates containers that use a default bridge for container communication. The default bridge typically uses the 172.17.0.0/16 subnet for container networking.

If the VPC subnet for your environment's instance uses the same address range that's already used by Docker, an IP address conflict might occur. So, when AWS Cloud9 tries to connect to its instance, that connection is routed by the gateway route table to the Docker bridge and this prevents AWS Cloud9 from connecting to the EC2 instance that backs the development environment. Hence changing the CIDR block will help resolve the issue.

Option A is incorrect because Advanced networking provides higher bandwidth, high packet-per-second performance with lower latencies. This will not help in resolving the issue.
Option C is incorrect because upgrading the instance type will not help. It is a connection issue and not the performance.
Option D is incorrect because you can't change the IP address range for an existing VPC or subnet.

---

### Question 41
A leading online learning platform provider having their 500+ courses distributed on 300+ micro services is experiencing High CPU usage during the JSON decentralization process used for application communications and bottlenecks resulting in server errors because of timeouts.

The manual code reviews are turning out to be time consuming and too laborious.

Please select the right option from the listed below to resolve the application communication latencies, high CPU usage and performance degradation.

A. Migrate the entire workload to AWS Elastic Kubernetes Services resulting in increased performance, automatic scaling and applications availability.
B. Move the code to a Test environment & Integrate Amazon CodeReview Profiler to evaluate the performance of JSON code and native object serialization.
C. Change the Application Load balance to Network Load balancer adding more listener's.
D. Upgrade the backend EC2 Instance family to the latest Amazon EC2 M5 type of instances providing 25 Gbps of network bandwidth using enhanced networking.

**Correct Answer: B**

**Explanation:**
Because all the issues are similar across multiple applications leading towards rechecking of the code, CodeGuru Profiler provides application insights, helps troubleshoot issues in the applications and is easy to maintain and scale.

Option A is incorrect because the question does not share any details of the existing infrastructure. It is pertaining towards application communication.
Option C is incorrect because Network Load balancer will not help in providing a solution to JSON decentralization.
Option D is incorrect because it has nothing to do with the underlying infrastructure.

---

### Question 42
The team at Wonder Web Studios are working on different versions of a new-age serverless Photo app called as newagephoto.com which is based on the Next.js modern framework. Their team consists of frontend, backend & mobile developers who are making use of AWS Amplify Studio to quickly and easily build this application.

One of their users is experiencing the following error in deleting the old fictional version of the app while using the console;

User: arn:aws:iam::123456789012:user/User9 is not authorized to perform: amplifybackend::RemoveAllBackends on resource: ver1photo-amplify-app

Please help this user in rectifying the problem by selecting the right option from the list below.

A. The policy for User9 needs to be updated to allow him to access the ver1photo-amplify-app resource using the amplifybackend:RemoveAllBackends action.
B. Add User9 to the administrative group so the user has full access to the project and set of permissions.
C. Use the Amplify Command Line Interface (CLI) to delete the resource and reinitialize the project.
D. Move the app to a new environment, integrate it with AWS Cognito, and set up new authentication level permissions to delete the app.

**Correct Answer: A**

**Explanation:**
Deleting an app or a backend in AWS Amplify Studio requires amplify & amplifybackend permissions. If the user's IAM policy provides only amplify permissions, he/she will get a permission error while trying to delete the app.

Option B is incorrect because adding the user to the administrative group gives more privileged permissions which are not necessary plus falters the AWS least privilege policy.
Option C is incorrect because this is a permission-related issue and the policy needs to be updated. No need to reinitialize the project.
Option D is incorrect because AWS Cognito is used for authentication and will not resolve the issue since it is permission level. Only the user's IAM policy needs to be updated.
