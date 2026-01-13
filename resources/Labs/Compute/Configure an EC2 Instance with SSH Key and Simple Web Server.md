## Lab Description

The goal of this task is to create an EC2 instance, with an SSH key attached and a simple web server deployed.

## Task Resources

Region-specific resources must be created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you will work with the following resources:

- **VPC `${vpc}`**: All the resources in this lab will be created in this VPC.
- **IAM Role for EC2 `${iam_role}`**: An instance profile with the `CloudWatchAgentServerPolicy` policy attached.
- **Security Group `${security_group}`**: A security group that allows port _80_ (TCP) access from anywhere, and port _22_ (TCP) access from your IP.
- **SSH Key Pair `${key_name}`**: An SSH key pair for the EC2 instance.
- **EC2 Instance `${ec2_instance}`**: A `t2.micro` EC2 instance with an SSH key attached and a simple web server deployed. An instance profile and security group must be attached to the EC2 instance as well.

## Objectives

In this task, you need to:

1. Create an IAM role and an instance profile, named `${iam_role}`.
2. Create a security group `${security_group}` within the `${vpc}` VPC.
3. Create a `${key_name}` SSH key pair.
4. Create an `${ec2_instance}` EC2 instance with the `${iam_role}` instance profile and the `${security_group}` security group attached.
5. Install a simple web server on the EC2 instance.

## Task Verification

To verify that you have successfully completed the task:

1. Connect to your EC2 instance via SSH and ensure that the web server (e.g., Apache or Nginx) is running.
2. Verify both the content and the server's status code:  
    - Open a web browser and navigate to the EC2 instance's public IP address to check if the website content is accessible and displays correctly.  
    - Use a command-line tool, such as **curl** or **wget**, to send an HTTP request to the EC2 instance's public IP address. Ensure the web server responds with a **200 OK** status code, confirming the successful page load.
    
    Example **curl** command:
    

```
      curl -I http://<EC2_PUBLIC_IP>
```

```
  The output should include:
```

```
      HTTP/1.1 200 OK
```

3. Check additional HTTP headers:  
    - Verify that the response headers contain appropriate values, such as Content-Type, confirming the correct content type (e.g., text/html).  
    - If a status code other than 200 OK (such as 403 or 500) is returned, investigate the web server's log files to identify the issue.