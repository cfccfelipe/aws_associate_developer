## Lab Description

The goal of this task is to create a simple ECS Anywhere task and run it on a custom Linux server acting as a node in your ECS Anywhere cluster. This will help you understand how AWS Elastic Container Service (ECS) can extend to on-premises or custom environments.

## Task Resources

Region-specific resources must be created in the `us-east-1` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you will work with the following key resources as part of setting up and running a simple ECS Anywhere cluster:

- **ECS Anywhere Cluster `cmtr-0oqfemca-cluster`**: An Amazon ECS cluster that includes both cloud-based and external (on-premises or custom) instances where ECS tasks can run.
- **IAM Role `ecsExternalInstanceRole`**: This role is automatically created when you register an external instance (e.g., your Linux virtual machine) to the ECS Anywhere cluster. It provides the necessary permissions for ECS to manage the external instance.
- **IAM Role `ecsTaskExecutionRole`**: You will create this role manually for ECS to pull container images from Amazon ECR (or other registries) and access necessary AWS services. This role must include the AmazonECSTaskExecutionRolePolicy.
- **EC2 Instance `cmtr-0oqfemca-ec2`**: Instance that you will use as an external ECS Anywhere instance in the cluster. This machine will be part of the ECS cluster and will run tasks defined in the ECS task definition. Use **EC2 Instance connect** for connect to EC2 instance
- **Linux Virtual Machine**: (This option is for you if you want a more challenging task) You can configure a local Linux-based virtual machine instead of an EC2 instance to function as an external ECS Anywhere instance.

By working with these resources, you will gain hands-on experience in extending Amazon ECS to hybrid environments through ECS Anywhere while learning how these components interact to execute containerized tasks.

**Hint:** If you are unsure how to run a local Linux Virtual Machine, refer to this [tutorial](https://ubuntu.com/tutorials/how-to-run-ubuntu-desktop-on-a-virtual-machine-using-virtualbox#1-overview).

If you want to deregister ECS external instance, check this [guide](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-anywhere-deregistration.html).

## Objectives

In this task, you will:

1. **Create an ECS Anywhere Cluster:**  
    - Name the cluster **`cmtr-0oqfemca-cluster`**.  
    - Use **Fargate** as the cluster infrastructure type for this task.
    
2. **Register instance:**  
    - Use **EC2 Instance Connect** for connect to EC2 instance  
    - Register the instance to the ECS cluster as an external instance using **ECS Anywhere**.
    
3. **Verify and Manage the IAM Role `ecsExternalInstanceRole`:**  
    - Confirm that the **`ecsExternalInstanceRole`** exists, as it is automatically created when adding external instances.  
    - Create the role manually if it is missing, and assign it the following permissions: `AmazonSSMManagedInstanceCore`, `AmazonEC2ContainerServiceforEC2Role`.
    
4. **Create the IAM Role `ecsTaskExecutionRole`:**  
    - Create an IAM role named **`ecsTaskExecutionRole`**.  
    - Attach the **`AmazonECSTaskExecutionRolePolicy`** to the role to enable ECS tasks to pull images from Amazon ECR and interact with required AWS services.
    
5. **Define a Task Definition with the Following Specifications:**  
    - **Task Definition Family**: **`nginx-ecs`**  
    - **Container Name**: **`0oqfemca-nginx`**  
    - **Image**: **`nginx`**  
    - **Network Mode**: **`bridge`**  
    - **Protocol**: **`tcp`**  
    - **Host Port**: **`5050`**  
    - **Container Port**: **`80`**  
    - **CPU**: **`256`**  
    - **Memory**: **`512`**  
    - **Tip**: Use the option **Create new task definition with JSON** to define the task with the **EXTERNAL** launch type.
    
6. **Create an ECS Service:**  
    - Create a new **ECS Service** that will deploy a container from the task definition created in Step 5.
    

## Task Verification

1. **Check ECS Resources in the AWS Console:**  
    - Open the ECS console and navigate to your cluster (**`cmtr-0oqfemca-cluster`**).  
    - Confirm that the cluster, task definition, and ECS service have been created with the correct settings.
    
2. **Verify instance Registration:**  
    - In the ECS cluster view, select the **"ECS Instances"** or **"External Instances"** tab.  
    - Ensure your instance appears as a registered external container instance.
    
3. **Test the Nginx Deployment:**  
    - Open a web browser and go to `http://34.207.81.129:5050`.  
    - You should see the default Nginx welcome page, indicating the container is running and accessible.
    

If all steps above are successful, your ECS Anywhere task is correctly deployed and running on your external instance.

## Deployment Time

It takes up to 2 minutes to deploy task resources.