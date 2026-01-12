## Lab Description

The goal of this task is to deploy Gitea application in AWS, with CloudFormation.

### Task Resources

In this task, you need to create a CloudFormation stack which will deploy the below infrastructure, from a CloudFormation template:

1. Create an `IAM role` for CloudFormation, and attach `AdministratorAccess` policy to it.
2. Create a `CloudFormation template` file locally and save it as a `${cf_stack_yml}` file.
3. The `CloudFormation template` will create the below resources:  
    - A `VPC`, called `${vpc}`.  
    - A `Public Subnet`, called `${pub_sub1}`, in the `${az_a}` AZ.  
    - A `Public Subnet`, called `${pub_sub2}`, in the `${az_b}` AZ.  
    - A `Private Subnet`, called `${priv_sub1}`, in the `${az_a}` AZ.  
    - A `Private Subnet`, called `${priv_sub2}`, in the `${az_b}` AZ.  
    - An `Internet Gateway` called `${igw}`.  
    - An `Elastic IP` attached to a `NAT Gateway`.  
    - A `NAT Gateway`, attached to `${pub_sub1}`.  
    - A `Private Route Table`, called `${private_rt1}`.  
    - A `Private Route`, which will connect `${private_rt1}` to the `NAT Gateway`.  
    - A `Public Route Table`, called `${public_rt1}`.  
    - A `Public Route`, which will connect `${public_rt1}` to the `${igw}` Internet Gateway.  
    - A `SubnetRouteTableAssociation`, which will connect `${pub_sub1}` to `${public_rt1}`.  
    - A `SubnetRouteTableAssociation`, which will connect `${pub_sub2}` to `${public_rt1}`.  
    - A `SubnetRouteTableAssociation`, which will connect `${priv_sub1}` to `${private_rt1}`.  
    - A `SubnetRouteTableAssociation`, which will connect `${priv_sub2}` to `${private_rt1}`.  
    - A `Security Group` for Load Balancer, called `${alb_sg}`, which will allow traffic on port `${http_port}`.  
    - A `Security Group` for EC2, called `${ec2_sg}`, which will allow traffic on port `${http_port}` and port `${ssh_port}`.  
    - A `Security Group` for RDS, called `${rds_sg}`, which will allow traffic on port `${rds_port}`.  
    - A `Security Group` for EFS, called `${efs_sg}`, which will allow traffic on port `${efs_port}`.  
    - An `Application Load Balancer`, called `${alb}`, which will use the `${alb_sg}` and will be placed in the `public subnets`.  
    - A `Target Group`, called `${tg}`, which will perform `HTTP` healthchecks on port `${http_port}`.  
    - A `RDS` MySQL database, called `${giteadb}`. Database should be `${db_type}`.  
    - A `Listener rule` for the Load Balancer, which will forward requests to `${tg}`.  
    - An `EFS`, called `${efs}`, with mount targets for `${priv_sub1}` and `${priv_sub2}`.  
    - An `IAM role`, called `${iam_role}`, with `AmazonSSMManagedInstanceCore` and `AdministratorAccess` policies attached.  
    - An `IAM instance profile`, called `${instance_profile}`, which will be used by the EC2 instances.  
    - A `Launch Template` for Autoscaling, which will launch `${ec2_type}` `EC2` Amazon Linux 2023 instances in the `${ec2_sg}` security group and will use the `${instance_profile}` instance profile. The EC2 instances should be scaled with the below specifications:
    - install `docker` and `docker-compose`.
    - mount the `${efs}` file system under the `${gitea_path}` path.
    - create a `docker-compose.yml` file in the `${gitea_path}` path.  
        The content of the `docker-compose` file should provide the steps to install a `Gitea` application inside a docker container. Each instance of `Gitea` should have access and store data to `${efs}` and use the `giteadb` RDS instance as it's database.
        
        (This is an example of userdata for a `Launch Template`)
        

```
         #!/bin/bash
            sudo yum update -y
            sudo yum install -y amazon-efs-utils aws-cli docker

            mkdir -p ${gitea_path}
            EFS_ID=$(aws efs describe-file-systems --region ${aws_region} --query "FileSystems[?Tags[?Key=='Name' && Value=='${efs}']].FileSystemId | [0]" --output text)
            mount -t efs -o tls $EFS_ID:/ ${gitea_path}
            echo "$EFS_ID:/ /gitea efs defaults,_netdev 0 0" >> /etc/fstab

            sudo service docker start
            sudo usermod -a -G docker ec2-user
            sudo curl -L https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m) -o /usr/local/bin/docker-compose
            sudo chmod +x /usr/local/bin/docker-compose

            RDS_ENDPOINT=$(aws rds describe-db-instances --db-instance-identifier ${giteadb} --query "DBInstances[*].Endpoint.Address" --output text --region ${aws_region})

            ALB_DNS=$(aws elbv2 describe-load-balancers --names ${alb} --query "LoadBalancers[0].DNSName" --output text --region ${aws_region})

            echo "version: '3.9'
            services:
              gitea:
                image: gitea/gitea:latest
                environment:
                  - DB_TYPE=mysql
                  - DB_HOST=$RDS_ENDPOINT:${rds_port}
                  - DB_NAME=giteadb
                  - DB_USER=gitea
                  - DB_PASSWD=gitea_passwd
                  - ROOT_URL=http://$ALB_DNS/
                volumes:
                  - /gitea:/data
                ports:
                  - "${http_port}:3000"
                restart: always" > /gitea/docker-compose.yml

            cd /gitea
            sudo docker-compose up -d
```

- An `Autoscaling Group`, which will use the launch template created previously. The Autoscaling Group will have at least 2 instances and maximum 4, and the instances will be launched in the `${tg}` target group.
- A `ScalePolicy`, which will scale up when any EC2 instance receives more than 10 requests per second.
- A `CloudWatch` dashboard, called `${dashboard}`, which should contain metrics for `RDS CPUUtilization`, `RDS DatabaseConnections`, `ALB HealthyHostCount`, `ALB RequestCount` and `EFS ClientConnections`.  
    4. In AWS, create a `Cloudformation stack` named `${cf_stack}` and use the template you created on your local machine.  
    5. After connecting to the `Gitea` application through the ALB DNS, perform the necessary steps to install Gitea. Once the application is configured properly and installed:
- Create a user in Gitea named `${giteauser}`.
- Create the first repo named `${giteaproject}`.

Some validation steps can be passed without any action applied. To complete the task, make sure that all the steps are passed.

## Deployment Time

It takes up to 2 minutes to deploy task resources.