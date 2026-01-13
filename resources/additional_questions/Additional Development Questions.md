# AWS Developer Associate Additional Development Questions

## Domain: Development with AWS Services

### Question 16
A developer is building an application that needs access to an S3 bucket. An IAM role is created with the required permissions to access the S3 bucket. Which API call should the Developer use in the application so that the code can access to the S3 bucket?

A. IAM:AccessRole
B. STS:GetSessionToken
C. IAM:GetRoleAccess
D. STS:AssumeRole

**Correct Answer: D**

**Explanation:**
This is given in the AWS Documentation. A role specifies a set of permissions that you can use to access AWS resources. In that sense, it is similar to an IAM user. An application assumes a role to receive permissions to carry out required tasks and interact with AWS resources. The role can be in your own account or any other AWS account.

To assume a role, an application calls the AWS STS AssumeRole API operation and passes the ARN of the role to use. When you call AssumeRole, you can optionally pass a JSON policy. This allows you to restrict permissions for the role's temporary credentials.

Option A is incorrect because IAM does not have this API.
Option B is incorrect because STS:GetSessionToken is used if you want to use MFA to protect programmatic calls to specific AWS API operations like Amazon EC2 StopInstances.
Option C is incorrect because IAM does not have this API.

---

### Question 17
A company is writing a Lambda function that will run in multiple stages, such a dev, test, and production. The function is dependent upon several external services, and it must call different endpoints for these services based on the function's deployment stage. What Lambda feature will enable the developer to ensure that the code references the correct endpoints when running in each stage?

A. Tagging
B. Concurrency
C. Aliases
D. Environment variables

**Correct Answer: D**

**Explanation:**
You can create different environment variables in the Lambda function that can be used to point to the different services.

Option A is invalid since this can only be used to add metadata for the function.
Option B is invalid since this is used for managing the concurrency of execution.
Option C is invalid since this is used for managing the different versions of your Lambda function.

---

### Question 19
You are using S3 buckets to store images. These S3 buckets invoke a lambda function on upload. The Lambda function creates thumbnails of the images and stores them in another S3 bucket. An AWS CloudFormation template is used to create the Lambda function with the resource "AWS::Lambda::Function". Which of the following attributes is the method name that Lambda calls to execute the function?

A. FunctionName
B. Layers
C. Environment
D. Handler

**Correct Answer: D**

**Explanation:**
The handler is the name of the method within a code that Lambda calls to execute the function.

Option A is incorrect as the version number changes when the functions are "published", so FunctionName is incorrect.
Option B is incorrect as it's a list of function layers added to the Lambda function execution environment.
Option C is incorrect as these are variables that are accessible during Lambda function execution.

---

### Question 24
Your application is developed to pick up metrics from several servers and push them off to CloudWatch. At times, the application gets client 429 errors. Which of the following can be done from the programming side to resolve such errors?

A. Use the AWS CLI instead of the SDK to push the metrics
B. Ensure that all metrics have a timestamp before sending them across
C. Use exponential backoff in your requests
D. Enable encryption for the requests

**Correct Answer: C**

**Explanation:**
The main reason for such errors is that throttling occurs when many requests are sent via API calls. The best way to mitigate this is to stagger the rate at which you make the API calls.

In addition to simple retries, each AWS SDK implements an exponential backoff algorithm for better flow control. The idea behind exponential backoff is to use progressively longer waits between retries for consecutive error responses.

Option A is invalid because this accounts for the same thing. It's basically the number of requests that is the issue.
Option B is invalid because any way you have to add the timestamps when sending the requests.
Option D is invalid because this would not help in the issue.

---

### Question 31
You are a developer for your company. You are working on creating Cloudformation templates for different environments. You want to be able to base the creation of the environments on the values passed at runtime to the template. How can you achieve this?

A. Specify an Outputs section
B. Specify a parameters section
C. Specify a metadata section
D. Specify a transform section

**Correct Answer: B**

**Explanation:**
You can use the Parameters section to take in values at runtime. You can then use the values of those parameters to define how the template gets executed.

The AWS Documentation mentions: Parameters (optional) - "Values to pass to your template at runtime (when you create or update a stack). You can refer to parameters from the Resources and Outputs sections of the template".

Option A is invalid since this is used to describes the values that are returned whenever you view your stack's properties.
Option C is invalid since this is used to specify objects that provide additional information about the template.
Option D is invalid since this is used to specify options for the SAM Model.

---

### Question 35
There is a new Lambda Function developed using AWS CloudFormation Templates. Which of the following attributes can be used to test the new Function with migrating 5% of traffic to the new version?

A. aws lambda create-alias --name alias name --function-name function-name --routing-config AdditionalVersionWeights={"2"=0.05}
B. aws lambda create-alias --name alias name --function-name function-name --routing-config AdditionalVersionWeights={"2"=5}
C. aws lambda create-alias --name alias name --function-name function-name --routing-config AdditionalVersionWeights={"2"=0.5}
D. aws lambda create-alias --name alias name --function-name function-name --routing-config AdditionalVersionWeights={"2"=5%}

**Correct Answer: A**

**Explanation:**
Routing-Config parameter of the Lambda alias allows one to point to two different versions of the Lambda function and determine what percentage of incoming traffic is sent to each version. In the above case, a new version will be created to test the new function with 5% of the traffic, while the original version will be used for the remaining 95% of traffic.

Option B is incorrect since 5% of traffic needs to shift to a new function. The routing-config parameter should be 0.05 & not 5.
Option C is incorrect since 5% of traffic needs to shift to a new function. The routing-config parameter should be 0.05 & not 0.5.
Option D is incorrect since 5% of traffic needs to shift to a new function. The routing-config parameter should be 0.05 & not 5%.

---

### Question 44
The engineers at EpicONE Games are trying to work out the cache memory and the node provisioning sizing for their AWS ElastiCache cluster. They are clearly looking at high throughput, low latency, and about 35 to 45 million users per session for their new upcoming war game. They have been advised to spread the memory over more nodes with smaller capacities rather than using fewer capacity nodes. They are looking at 35 GB of cache memory for the cluster.

One of the engineers has proposed the following options and you are required to work with the team and help them to choose the right sizing by selecting the correct option.

A. Use cache.t2.medium type of nodes with each having 3.22 GiB memory, 2 cores, and a quantity of 11 nodes giving 35.42 GiB in total meeting the requirement.
B. Start with one cache.m5.large node. Monitor memory usage, CPU utilization, and cache hit rate with ElastiCache metrics that further get published to CloudWatch.
C. The node size does not impact the performance and fault tolerance at all. You could start with the t2 type of instances keeping the cost to a minimum and then add the nodes as the requirement increases.
D. The number of nodes in the cluster is not a key factor when it comes to cluster availability.

**Correct Answer: A**

**Explanation:**
AWS ElastiCache clusters contain one or more nodes with the cluster's data portioned across them. Because of this, cluster memory needs and node's memory are related. The total memory capacity of the cluster is calculated by multiplying the number of nodes in the cluster by the RAM capacity of the node after deducting the system overhead.

Option B is incorrect because this method is used when we are not sure of how much capacity is needed. Trials can only be estimated and based on the estimation, the configuration can be worked out.
Option C is incorrect because the node size "does" impact your cluster costs, performance, and fault tolerance.
Option D is incorrect because the number of nodes is an important factor to consider, to reduce the availability impact, spread the memory, and compute capacity over more nodes with smaller capacity rather than using fewer high-capacity nodes.
