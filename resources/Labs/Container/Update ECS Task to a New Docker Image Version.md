## Lab Description

The goal of this task is to manage the Elastic Container Service (ECS) and deploy a new version of a web application.

The following diagram shows the entire architecture of the current task:

![ecs_task_update_diagram](https://static.cdn.epam.com/uploads/ff98f61bfbe78a2b8af157b824208523/EPM-CMTR/module_aws_typ0_sandbox/ecs_task_update/images/ecs_task_update.png)

## Task Resources

Region-specific resources are created in the `us-east-1` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you should work with the following resources:

- **ECS Cluster `cmtr-0oqfemca-ecs-tu-ecs_cluster`**.
- **ECR Repository `cmtr-0oqfemca-ecs-tu-ecr_repository`**: Contains two webapp Docker image versions — `v1` and `v2`.
- **ECS Service `ECS_task_update_service`**: Used to run containers in the ECS cluster via the `ec2` capacity provider.
- **ECS Task definitions**: Contains `nginx_v1` and `nginx_v2`.
- **EC2 instance with `44.220.146.20` public IP**: The EC2 instance is registered in the ECS cluster and `v1` web app is currently running on this instance. Point your browser to the public IP to see the `v1` web page.

## Objectives

Update the `ECS_task_update_service` service to deploy the `v2` Docker image on the EC2 instance that is registered in the ECS cluster.

## Task Verification

To verify that the task has been completed successfully, point your browser to `44.220.146.20` IP address to see if the web application is updated to version 2.

## Deployment Time

It takes up to 2 minutes to deploy task resources.