`Amazon Simple Storage Service (Amazon S3)` is an object storage service that offers industry-leading scalability, data availability, security, and performance. This means customers of all sizes and industries can use it to store and protect any amount of data for a range of use cases, such as websites, mobile applications, backup and restore, archive, enterprise applications, IoT devices, and big data analytics. Amazon S3 provides easy-to-use management features, so you can organize your data and configure finely-tuned access controls to meet your specific business, organizational, and compliance requirements. Amazon S3 is designed for 99.999999999% (11 9s) of durability, and stores data for millions of applications for companies all around the world. One of its powerful features is **versioning**, which enables you to preserve, retrieve, and restore every version of an object stored in an S3 bucket. This can be particularly useful when you accidentally delete an important file and need to recover it quickly.

---

#### The Goal of the Task

The goal of this task is to restore an accidentally deleted file from the S3 bucket using AWS S3 bucket versioning.

---

#### Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you should work with the following resources:

- **S3 Bucket `${bucket_name}`**: An S3 bucket with versioning enabled. Please work with this bucket ONLY.
- **File `accidentally_deleted_file.csv`**: This file was accidentally deleted from the `${bucket_name}` S3 bucket.

---

#### Task Flow

You must restore the file `accidentally_deleted_file.csv` to the `${bucket_name}` S3 bucket using S3 versioning.

Note: Do not upload any files to the S3 bucket.

---

#### Verification

To ensure everything has been done correctly, you can use the AWS CLI or AWS Console to check that the required file exists in the `${bucket_name}` S3 bucke