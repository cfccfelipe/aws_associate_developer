The architecture for this task was visualized using `Infrastructure Composer`, a tool for visually designing infrastructure in AWS. After successfully deploying your CloudFormation stack, we encourage you to explore Infrastructure Composer to better understand and visualize the infrastructure you’ve created.

---

#### Focus Tool: AWS Cloudformation

`AWS Cloudformation` is a service that gives developers and businesses an easy way to create a collection of related AWS and third-party resources, and provision and manage them in an orderly and predictable fashion. For more information, see [AWS CloudFormation Documentation](https://docs.aws.amazon.com/cloudformation/)

---

#### The Goal of the Task

To create a basic infrastructure with CloudFormation.

---

#### Task Resources

In this task, you will create a CloudFormation stack that deploys the following infrastructure:  
- A VPC with two public subnets in different Availability Zones.  
- An Internet Gateway and public route tables for each subnet.  
- Two EC2 instances in separate subnets, each running an `httpd` server.  
- A Security Group to allow SSH (port 22) and HTTP (port 80) traffic.  
- An IAM role with the `AmazonSSMManagedInstanceCore` policy, attached to the EC2 instances.

The detailed list of resources and their configurations is provided in the [Task Flow](https://njkegf74r4msq6xzxhunjf5z5q0ouqhi.lambda-url.eu-central-1.on.aws/v1/home#task-flow) section.

---

#### Task Flow

In six moves, you must:

1. Create an IAM role for CloudFormation, attach the AdministratorAccess policy to it, and ensure this role is used during the deployment of the CloudFormation stack.
2. Create a `CloudFormation template` file locally and save it as a `.yml` file.
3. `CloudFormation stack template` should have a parameter, `Maintainer`, which will have the value `${maintainer}`.
4. Pass the `Maintainer` parameter, as a `TAG`, to resources created with the stack.
5. The `CloudFormation template` will create the below resources:  
    - A `VPC`, called `${vpc}`  
    - A `Public Subnet`, called `${subnet1}`, in the `${az_a}` AZ.  
    - A `Public Subnet`, called `${subnet2}`, in the `${az_b}` AZ.  
    - An `Internet Gateway` called `${igw}`.  
    - A `Public Route Table`, called `${rt1}`.  
    - A `Public Route`, which will connect `${rt1}` to the `${igw}` Internet Gateway.  
    - A `SubnetRouteTableAssociation`, which will connect `${subnet1}` to `${rt1}`.  
    - A `Public Route Table`, called `${rt2}`.  
    - A `Public Route`, which will connect `${rt2}` to the `${igw}` Internet Gateway.  
    - A `SubnetRouteTableAssociation`, which will connect `${subnet2}` to `${rt2}`.  
    - A `Security Group`, called `${sg}`, which will allow traffic on `port 22` for `SSH` and on `port 80` for `HTTP`.  
    - An `EC2` instance, `${instance1}`, in `${subnet1}`, with `httpd` installed.  
    - The `httpd` server is configured to start and server will return message `${message_a}`.  
    - An `EC2` instance, `${instance2}`, in `${subnet2}`, with `httpd` installed.  
    - The `httpd` server is configured to start and server will return message `${message_b}`.  
    - An `IAM role`, called `${iam_role}` and with `AmazonSSMManagedInstanceCore` policy, to be attached to the `EC2` instances.  
    - An `IAM Instance profile` for the `${iam_role}` IAM role.
6. Create a `CloudFormation stack`, `${cf_stack}`, using the previously created CloudFormation template. Ensure the stack is successfully deployed, as it is required for validation.

---

#### Verification

To ensure you have completed the task correctly:  
- Confirm that the CloudFormation stack `cmtr-${custom_identifier}-basic-infra` is created successfully without errors.  
- Check in the AWS Console that all resources defined in the template (VPC, Subnets, Internet Gateway, Route Tables, Security Group, EC2 instances, IAM role, and Instance Profile) are deployed.  
- Connect to each EC2 instance using Session Manager and verify that the httpd server is running and returns the expected message:  
- Instance `${instance1}`: `${message_a}`  
- Instance `${instance2}`: `${message_b}`

Some validation steps can be passed without any action applied. To complete the task, make sure that all the steps are passed.