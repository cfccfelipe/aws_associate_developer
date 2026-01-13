`Amazon Simple Storage Service (Amazon S3)` is an object storage service that offers industry-leading scalability, data availability, security, and performance. This means customers of all sizes and industries can use it to store and protect any amount of data for a range of use cases, such as websites, mobile applications, backup and restore, archive, enterprise applications, IoT devices, and big data analytics. Amazon S3 provides easy-to-use management features, so you can organize your data and configure finely-tuned access controls to meet your specific business, organizational, and compliance requirements. Amazon S3 is designed for 99.999999999% (11 9s) of durability, and stores data for millions of applications for companies all around the world.

`Amazon Simple Queue Service (Amazon SQS)` is a fully managed message queuing service that enables you to decouple and scale microservices, distributed systems, and serverless applications. SQS eliminates the complexity and overhead associated with managing and operating message oriented middleware, and empowers developers to focus on differentiating work. Using Amazon SQS, you can send, store, and receive messages between software components at any volume, without losing messages or requiring other services to be available. Get started with Amazon SQS in minutes using the AWS Management Console, AWS CLI, or SDK of your choice, and three simple commands.

`Amazon Web Services (AWS) Lambda` is a serverless computing service that lets you run code without provisioning or managing servers. You pay only for the compute time you consume, so there is no charge when your code is not running. With Lambda, you can run code for virtually any type of application or backend service with zero administration. Just upload your code, and Lambda takes care of everything required to run and scale your code with high availability. You can set up your code to automatically trigger from other AWS services, or you can call it directly from any web or mobile app.

---

#### The Goal of the Task

The goal of this task is to set up an event-driven architecture using AWS S3, SQS, and Lambda services. When a file is added to a specific folder (`input/`) in an S3 bucket, a notification will be sent to an SQS queue, triggering a Lambda function. The Lambda function will process the file and store the result in the output directory of the S3 bucket.

---

#### Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you should work with the following resources:

- **S3 Bucket `${bucket_name}`**: This bucket contains an `input/` folder where you will upload files.
- **SQS Queue `${queue_name}`**: This SQS queue needs to be configured as the notification destination for the S3 bucket and as the event source for the Lambda function.
- **Lambda Function `${lambda_function}`**: This Lambda function will poll for messages as they arrive in the SQS queue after S3 uploads, transform the files, and store the processed files in the S3 bucket's `output/` directory.

All necessary permissions and policies have already been set.

---

#### Task Flow

In three moves, you must:

1. Create an event notification in the S3 bucket with the prefix `input/` for all object creation events and set the `${queue_name}` SQS queue as the destination to publish the events.
2. Configure the Lambda function trigger in the SQS queue to execute the function each time messages arrive in the queue. Wait for the trigger to be created.
3. Upload any `.txt` file into the S3 bucket's `input/` folder.

**Note:** The `output/` folder will be created automatically.

One move is the _creation_, _update_, or _deletion_ of an AWS resource. Some verification steps may pass without any action, but to complete the task, you must ensure that all the steps are passed.

---

#### Verification

To ensure everything has been done correctly, check the `output/` folder in the S3 bucket. Your processed file should be present in a subfolder.