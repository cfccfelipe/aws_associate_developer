# AWS Developer Associate Additional Troubleshooting Questions

## Domain: Troubleshooting and Optimization

### Question 20
Before deploying an application to production, the developer team needs to test the application latency locally using X-ray daemon. For this testing they want to skip checking Amazon EC2 instance metadata. Which of the configuration settings can be done with daemon?

A. ~/xray-daemon$ ./xray -r
B. ~/xray-daemon$ ./xray -t
C. ~/xray-daemon$ ./xray -b
D. ~/xray-daemon$ ./xray -o

**Correct Answer: D**

**Explanation:**
~/xray-daemon$ ./xray -o command option can be used while running X-Ray daemon locally & not on Amazon EC2 instance. This will skip checking Amazon EC2 instance metadata.

Option A is incorrect as this command can be used to assume an IAM role while saving results in different accounts.
Option B is incorrect as this command can be used to bind a different TCP port for the X-Ray service.
Option C is incorrect as this command can be used to bind a different UDP port for the X-Ray service.

---

### Question 26
When calling an API operation on an EC2 Instance, the following error message was returned.

A client error (UnauthorizedOperation) occurred when calling the RunInstances operation: You are not authorized to perform this operation. Encoded authorization failure message: oGsbAaIV7wlfj8zUqebHUANHzFbmkzILlxyj__y9xwhIHk99U_cUq1FIeZnskWDjQ1wSHStVfdCEyZILGoccGpCiCIhORceWF9rRwFTnEcRJ3N9iTrPAE1WHveC5Z54ALPaWlEjHlLg8wCaB8d8lCKmxQuylCm0r1Bf2fHJRUjAYopMVmga8olFmKAl9yn_Z5rI120Q9p5ZIMX28zYM4dTu1cJQUQjosgrEejfiIMYDda8l7Ooko9H6VmGJXS62KfkRa5l7yE6hhh2bI...

What command can be used to decode this error message?

A. Use the command aws sts decode-authorization-message
B. Use the command aws get authorization-message
C. Use the IAM Policy simulator, enter the error message to get the human readable format
D. Use the command aws set authorization-message

**Correct Answer: A**

**Explanation:**
Decodes additional information about the authorization status of a request from an encoded message returned in response to an AWS request.

For example, if a user is not authorized to perform an action that he or she has requested, the request returns a Client.UnauthorizedOperation response (an HTTP 403 response). Some AWS actions additionally return an encoded message that can provide details about this authorization failure.

---

### Question 34
You are developing an application that is working with a DynamoDB table. During the development phase, you want to know how much of the Consumed capacity is being used for the queries being fired. How can this be achieved?

A. The queries by default sent via the program will return the consumed capacity as part of the result
B. Ensure to set the ReturnConsumedCapacity in the query request to TRUE
C. Ensure to set the ReturnConsumedCapacity in the query request to TOTAL
D. Use the Scan operation instead of the query operation

**Correct Answer: C**

**Explanation:**
By default, a Query operation does not return any data on how much read capacity it consumes. However, you can specify the ReturnConsumedCapacity parameter in a Query request to obtain this information. The following are the valid settings for ReturnConsumedCapacity:

• NONE—no consumed capacity data is returned. (This is the default).
• TOTAL—the response includes the aggregate number of read capacity units consumed.
• INDEXES—the response shows the aggregate number of read capacity units consumed, together with the consumed capacity for each table and index that was accessed.

---

### Question 37
Your team has started configuring CodeBuild to run builds in AWS. The source code is stored in a bucket. When the build is run, you are getting the below error.

Error: "The bucket you are attempting to access must be addressed using the specified endpoint…" When Running a Build.

Which of the following could be the cause of the error?

A. The bucket is not in the same region as the Code Build project.
B. Code should ideally be stored on EBS Volumes.
C. Versioning is enabled for the bucket.
D. MFA is enabled on the bucket.

**Correct Answer: A**

**Explanation:**
This error is specified in the AWS Documentation. The bucket must be in the same region as the CodeBuild project.

---

### Question 43
A leading Automobile dealer company that is expanding globally, facing problems to ensure a consistent state of provisioning and maintenance of environments.

Their current architecture is rolling out Kubernetes jobs through AWS EKS using Spot instances to create new microservices for a new environment requested by a user. However, Spot instances are deleting the underlying nodes and jobs are getting terminated, hence disrupting the entire chain of environment creation for different business units.

From the below solutions proposed, you have been asked to resolve the issue by selecting the right options. (Select TWO)

A. Replace Spot instances with Reserved which will ensure that the underlying infrastructure will not get terminated.
B. Integrate AWS API Gateway which will trigger Lambda functions to spin off new instances.
C. Integrate AWS SNS with AWS SQS with a Dead letter queue which will ensure job requests are being managed, stored, and processed seamlessly. Dead Letter queue will further enhance and bring in overall consistency.
D. Integrate Cloudwatch monitoring along with Lambda, to spin off new instances in the event of nodes that are getting terminated.

**Correct Answers: B and C**

**Explanation:**
Services like AWS SQS & AWS SNS bring in isolation & decouple the application. Even if there are messages which do not get consumed, the dead letter queue handles the lifecycle of these unconsumed messages.

Option A is incorrect since reserved instances will only bring in price changes. It does not bring any kind of advantages to the workflow.
Option D is incorrect since Cloudwatch & Lambda will only get into action once the nodes have failed. They will not be able to rectify the failures or bring any kind of consistency to the flow.
