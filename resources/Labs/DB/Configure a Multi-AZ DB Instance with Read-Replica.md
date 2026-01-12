## Lab Description

The goal of this task is to configure a Multi-AZ database instance with a read-replica and integrate it with two applications running on an EC2 instance. The applications will interact with the database to generate and retrieve data, ensuring availability and performance even during failover scenarios.

## Task Resources

Region-specific resources will be created in the `${aws_region}` region for the RDS instance and EC2 instance. For more details on regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you will work with the following resources:

- **RDS Instance**: `${db_instance_id}` running in the `${aws_region}` region. Initially, it is a single-AZ instance containing a pre-created database with a table and sample data (`addressbook` table).
- **EC2 Instance**: `${ec2_instance_id}` running Amazon Linux 2023, located in the `${aws_region}` region. This instance has two applications installed:
- `data-collector` running on port 8080, exposing statistics about the database. It is located in `/usr/local/bin/data-collector`.
- `data-generator`, which continuously updates the database. It is located in `/usr/local/bin/data-generator`.
- **Security Group**:
- Allows MySQL traffic (port 3306) within the VPC.
- Allows HTTP traffic (port 8080) from any IP address.
- **IAM Role**: Provides Systems Manager (SSM) access to the EC2 instance.
- **Log Files**:
- `data-collector`: `/var/log/data-collector.log`
- `data-generator`: `/var/log/data-generator.log`

## Objectives

In this task, you need to:

1. **Configure Multi-AZ for RDS**:  
    - Convert the existing RDS instance `${db_instance_id}` into a **Multi-AZ** configuration.
    
2. **Create a read-replica**:  
    - Create a read-replica in the same region as the primary RDS instance to improve read performance.  
    - Ensure that the read-replica uses the same instance class as the primary RDS instance and is **not publicly accessible**.  
    - **IMPORTANT:** The name of the read-replica **must be** `db-replica`. In the **Additional monitoring settings** section, uncheck **Enable Enhanced Monitoring**.
    
      
    
    #### Important Note
    
      
    
    <The name of the read-replica **must be** `db-replica`. In the **Additional monitoring settings** section, uncheck the **Enable Enhanced Monitoring**.
    
      
    
3. **Reconfigure Applications**:  
    - Update the `data-collector` application to use the read-replica endpoint instead of the primary database endpoint.
    
    - Use **Session Manager** to access the EC2 instance.
    - Edit the `data-collector` file by replacing the `ENDPOINT` line to use the read-replica endpoint.
    - Restart the `data-collector` app systemd service after updating the file.
4. **Trigger and Validate Failover**:  
    - Trigger a **Reboot with Failover** option for the Multi-AZ DB instance and ensure that:  
    - Ensure that the `data-generator` application continues updating the database during and after the failover.
    

**Note:**Temporary errors in the logs during the failover process are expected. The key requirement is that the application automatically resumes operations after the failover is complete.

- Logs show no permanent interruptions in the application's behavior.

## Task Verification

To verify that you have successfully completed the task:

1. **Database Configuration**:  
    - Confirm that the RDS instance has been converted to Multi-AZ with a standby instance.  
    - Verify that a read-replica has been created.
    
2. **Application Connectivity**:  
    - Ensure that `data-collector` fetches data from the read-replica and the logs reflect the correct database endpoint.  
    - Verify that `data-generator` continues updating the database during and after failover.
    
3. **Failover Validation**:  
    - Confirm that the RDS primary instance switched to the standby instance during failover.  
    - Ensure no permanent interruptions occurred in the `data-generator` logs.