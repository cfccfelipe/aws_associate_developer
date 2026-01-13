## Lab Description

The goal of this task is to create a simple ECS Anywhere Cluster and register an external Linux OS Virtual Machine to it.

## Task Resources

Region-specific resources must be created in the `us-east-1` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you will work with the following resources:

- **ECS Anywhere Cluster `cmtr-0oqfemca-cluster`**
- **IAM Role `ecsExternalInstanceRole`**: This role will be created automatically during ECS cluster creation. If not, you'll need to create it manually
- **Linux Virtual Machine**: You'll set this up locally to act as an ECS Anywhere instance

**Hint:** If you are unsure how to run a local Linux Virtual Machine, refer to this [tutorial](https://ubuntu.com/tutorials/how-to-run-ubuntu-desktop-on-a-virtual-machine-using-virtualbox#1-overview).

If you want to deregister ECS external instance, check this [guide](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-anywhere-deregistration.html).

## Objectives

In this task, you need to:

1. Create a new ECS Anywhere cluster named `cmtr-0oqfemca-cluster`.
2. Create an IAM role named `ecsExternalInstanceRole`, if necessary.
3. Set up a Linux Virtual Machine and register it to the ECS cluster.

Note: please, do not start the task if you did not install LinuxOS Virtual Machine (Search an download a LinuxOS image of your preference. Please take into consideration [AWS Recommended OS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-anywhere.html#ecs-anywhere-supported-os))  
Note: please, do not register more than 1 instance with the cluster.

## Task Verification

To verify that the task has been completed successfully:

1. Confirm that all resources are created with the correct configuration.
2. Verify that your Virtual Machine has successfully joined the ECS cluster.