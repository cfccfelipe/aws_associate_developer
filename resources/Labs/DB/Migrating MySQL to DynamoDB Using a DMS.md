## Pre-requirements

> Amazon DynamoDB is a serverless, NoSQL, fully managed database with single-digit millisecond performance at any scale. DynamoDB addresses your needs to overcome scaling and operational complexities of relational databases. DynamoDB is purpose-built and optimized for operational workloads that require consistent performance at any scale.

**The goal of this task is** to explore an on-premises database migration using AWS Database Migration Service (DMS) to migrate data from a MySQL database on Amazon EC2 to Amazon DynamoDB.

Region-specific resources are created in the `${aws_region}` region. To see more details about regional services, visit [https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

In this task, you should work with the following resources:  
Amazon EC2 host with the MySQL database: simulate on-premise side of migration architecture.  
DMS VPC: This VPC will host DMS replication instance.  
Replication Instance: DMS Replication instance that will facilitate database migration from source MySQL server on EC2 to Amazon DynamoDB

At the beginning of this task, the following infrastructure is prepared for you, which includes:  
- `${ec2_db_instance_name}` Amazon EC2 host used to host source database  
- `${source_db_name}` MySQL source database name  
- `${source_db_port}` MySQL DB port  
- `${source_db_master_user}` MySQL DB user name  
- `${source_db_master_password}` MySQL DB user password  
- `${dms_replication_role_name}` IAM role name  
- `${dms_replication_instance_name}` DMS Replication Instance  
- `${target_db_name}` DynamoDB table

> Note: In the DynamoDB database, you will see an additional table named `awsdms_full_load_exceptions`. This is a system table created by AWS DMS and should be ignored. Do not modify or delete it!

Additionally, some tasks may require overall understanding of [Adjacency list design pattern](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/bp-adjacency-graphs.html#bp-adjacency-lists)

### Steps:

1. Create DMS source endpoint `${source_dms_endpoint}`
2. Create DMS target endpoint `${target_dms_endpoint}`
3. Using table mappings templates, create table mappings rules for 3 migration tasks.  
    3.1. Download [historical-migration01.json.tpl](https://njkegf74r4msq6xzxhunjf5z5q0ouqhi.lambda-url.eu-central-1.on.aws/v1/$%7Bdms_replication_task1_mapp_tpl_url%7D) for DMS migration task `${dms_replication_task1}`  
    3.2. Explore source DB to obtain all movies unique IDs and create the migration list (Check template file find comments and examples)  
    3.3. Replace the string “REPLACE THIS STRING BY MOVIES LIST” in the template with movies list you created.  
    3.4. Create two more Table Mappings JSONs documents with the migration list for `${dms_replication_task2}` and `${dms_replication_task3}` like used above using templates [historical-migration02.json.tpl](https://njkegf74r4msq6xzxhunjf5z5q0ouqhi.lambda-url.eu-central-1.on.aws/v1/$%7Bdms_replication_task2_mapp_tpl_url%7D) and [historical-migration03.json.tpl](https://njkegf74r4msq6xzxhunjf5z5q0ouqhi.lambda-url.eu-central-1.on.aws/v1/$%7Bdms_replication_task3_mapp_tpl_url%7D) respectively.
4. Create DMS migration task `${dms_replication_task1}`  
    Select JSON editor option to cofigure table mappings and add the JSON composed in step 3
5. Create DMS migration task `${dms_replication_task2}`  
    Select JSON editor option to cofigure table mappings and add the JSON composed in step 3
6. Create DMS migration task `${dms_replication_task3}`  
    Select JSON editor option to cofigure table mappings and add the JSON composed in step 3

### Deployment Time

Deployment of task resources takes up to 20 minutes.