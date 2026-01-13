## Lab Description

The goal of this task is to configure the load balancer setup for a multi-tier application architecture.

The following diagram shows the entire architecture of the current task:

![ELB Diagram](https://static.cdn.epam.com/uploads/ff98f61bfbe78a2b8af157b824208523/EPM-CMTR/module_aws_typ0_sandbox/ec2_elb_setup/images/elb_diagram.png)

## Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you should use the following resources:

- **Web Server Instances**:
    
- **`${tcp_client_instance_id}`**: Handles `/customers` requests on HTTP port `${http_port}`.
    
- **`${udp_client_instance_id}`**: Handles `/orders` requests on HTTP port `${http_port}`.
    
- **Backend Service Instances**:
    
- **`${tcp_server_instance_id}`**: Handles traffic on TCP port `${tcp_port}`.
    
- **`${udp_server_instance_id}`**: Handles traffic on UDP port `${udp_port}`.
    
- **Security Groups `${webserver_sg}`, `${tcpserver_sg}`, `${udpserver_sg}`, `${elb_sg}`**: Each attached to the corresponding EC2 instance.
    
- **Application Load Balancer `${app_lb}`**: An Internet-facing load balancer.
- **Network Load Balancer `${network_lb}`**: An internal network load balancer.
- **Target Groups `${target_group_customers}`, `${target_group_orders}`**: Two target groups for the application load balancer.
- **Target Groups `${target_group_tcp_servers}`, `${target_group_udp_servers}`**: Two target groups for the network load balancer.
- **VPC `${sg_vpc}`**: This VPC contains all resources for this task.

Each web server and backend service instance has the `${management_port}` port open to handle load balancer health checks.

## Objectives

In this task, you must:

1. Attach the appropriate EC2 instances to all four load balancer target groups.
2. Create two new listeners for the `${network_lb}` network load balancer: one for TCP traffic on `${tcp_port}`, and another for UDP traffic on `${udp_port}`.
3. Configure the existing listener for the `${app_lb}` application load balancer:  
    - Listen for traffic on port `${elb_port}`.  
    - Forward `/customers` requests to `${target_group_customers}`.  
    - Forward `/orders` requests to `${target_group_orders}`.  
    - Redirect all other requests to the `/orders` endpoint with _HTTP 302_ status.

## Task Verification

To verify the setup, point your browser (or _curl_ utility) to the following addresses:

- `http://${app_lb_dns}/customers` — must return the Customer service response.
- `http://${app_lb_dns}/orders` — must return the Orders service response.
- `http://${app_lb_dns}/` — the default path, must return the Orders service response.