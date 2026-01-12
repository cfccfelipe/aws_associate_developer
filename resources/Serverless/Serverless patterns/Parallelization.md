---
title: "[[Parallelization]]"
category: "[[Cloud architecture]]"
moc: "[[Serverless patterns]]"
moc_stage: Build
moc_verb: execute
tags:
  - "#topic"
  - "#parallel-processing"
  - "#map-reduce"
  - "#high-throughput"
audience:
  - developer
  - data-engineer
  - architect
previous: "[[Event thinking]]"
next: "[[Environment agility]]"
importance: "4"
urgency: "3"
complexity: "3"
priority: 2.8
status:
  - open
  - close
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - A "splitter" Lambda function is triggered when the 100 GB CSV file is uploaded to S3. This function reads the large file and splits it into thousands of smaller, 10 MB chunks, which are then saved back to a different prefix in the same S3 bucket.
  - The splitter function starts a Step Functions Distributed Map execution. This state takes the list of S3 chunks as input and launches a Lambda function for each chunk—potentially thousands of concurrent executions.
  - Each "mapper" Lambda function performs the complex calculations on its chunk of data and writes its partial result (e.g., a JSON file) to a temporary location in S3.
  - After all the mappers are finished, a final "reducer" Lambda function is invoked. This function lists all the partial results from S3, downloads them, and aggregates them into the final, consolidated market report.
t_step-traceability:
  - The challenge is processing a file larger than the Lambda's local storage. The strategic decision is to stream the file from S3, process it in chunks, and stream the output back to S3, avoiding memory and disk limitations. The key is to choose a chunk size that is small enough for quick processing but large enough to minimize overhead.
  - The dilemma is how to manage so many concurrent functions without overwhelming downstream services or hitting AWS account limits. The Distributed Map feature in Step Functions is chosen specifically for this, as it can iterate over millions of items and control the maximum concurrency of the child executions.
  - The system must be resilient to failures in individual processing tasks. Because each Lambda is stateless and idempotent, a failure in one execution (due to a timeout or error) can be retried by Step Functions independently without affecting the others.
  - The challenge is aggregating a large number of intermediate files efficiently. The reducer function can be given a larger memory allocation to handle this aggregation in-memory. For even larger results, a multi-level reduce or a database like Amazon Athena could be used.
t_step-result:
  - The single large file is transformed into thousands of smaller, manageable chunks, ready for parallel processing.
  - The calculation logic is executed in parallel across thousands of Lambda functions, each processing one small chunk of the original file.
  - Thousands of partial results are stored in S3, representing the completed "map" phase of the workflow.
  - The final market report is generated and saved to S3, meeting the 30-minute deadline.
t_summary: Why wait when you can conquer? Parallelization is the strategy of breaking a massive task into hundreds or thousands of smaller pieces and executing them all at once. With serverless, you can spin up a temporary army of functions to process data at incredible speeds, paying only for the seconds you use. It transforms hours of waiting into minutes of execution, making large-scale data processing accessible to everyone.
t_case_of_use: A financial analytics company needs to process a 100 GB CSV file containing millions of stock trades every night. The process involves reading the file, performing complex calculations on each trade, and aggregating the results. The current single-server process takes over 8 hours, missing the deadline for the morning market report. The goal is to reduce the processing time to under 30 minutes.
t_context: The primary objective is to drastically reduce the wall-clock time of a large-scale data processing job by leveraging massively parallel execution in AWS Lambda. The main priority is to achieve the 30-minute processing target while managing costs and avoiding throttling limits. A key roadblock is efficiently splitting the large input file and orchestrating the map and reduce phases of the job. The solution will use S3 to store the data and AWS Step Functions to manage the parallel workflow.
t_insight: Serverless turns the map-reduce pattern from a complex, framework-heavy task into a simple, scalable workflow.
t_lesson: Don't be constrained by the limits of a single machine. Decompose your problem to fit a massively parallel, serverless architecture.
t_results: The 8-hour data processing job was reduced to just 25 minutes, enabling the company to deliver its market report on time, every time.
t_thought: What other long-running, batch-processing jobs in our organization could be accelerated with this serverless map-reduce pattern?
t_element:
  - "[[AWS Step Functions Distributed Map]] - A feature designed to orchestrate large-scale parallel workloads by iterating over datasets in S3 and launching thousands of concurrent child workflows."
  - "[[S3 as a Shuffle Layer]] - Using Amazon S3 as the intermediate storage for inputs, outputs, and partial results in a distributed computing job."
  - "[[Partitioning Strategy]] - The method used to split a large dataset into smaller chunks. The strategy (e.g., by size, by key range) can significantly impact performance."
  - "[[Concurrency Controls]] - Mechanisms to limit the number of concurrent Lambda executions to avoid hitting account limits or overwhelming downstream systems."
t_best_practice:
  - Choose a partition key that distributes the workload evenly across your parallel functions.
  - Monitor your Lambda concurrency metrics and configure reserved concurrency to protect other critical functions in your account.
t_pitfall:
  - Avoid making your reducer a single point of failure or bottleneck. For very large aggregations, consider a multi-level reduce.
  - Forgetting to clean up intermediate files in S3 after the job is complete can lead to significant and unnecessary storage costs.
---
#### The Hook (Self-awareness)

summary:: Why wait when you can conquer? Parallelization is the strategy of breaking a massive task into hundreds or thousands of smaller pieces and executing them all at once. With serverless, you can spin up a temporary army of functions to process data at incredible speeds, paying only for the seconds you use. It transforms hours of waiting into minutes of execution, making large-scale data processing accessible to everyone.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A financial analytics company needs to process a 100 GB CSV file containing millions of stock trades every night. The process involves reading the file, performing complex calculations on each trade, and aggregating the results. The current single-server process takes over 8 hours, missing the deadline for the morning market report. The goal is to reduce the processing time to under 30 minutes.

context:: The primary objective is to drastically reduce the wall-clock time of a large-scale data processing job by leveraging massively parallel execution in AWS Lambda. The main priority is to achieve the 30-minute processing target while managing costs and avoiding throttling limits. A key roadblock is efficiently splitting the large input file and orchestrating the map and reduce phases of the job. The solution will use S3 to store the data and AWS Step Functions to manage the parallel workflow.

Workflow Steps:

  - step-description:: A "splitter" Lambda function is triggered when the 100 GB CSV file is uploaded to S3. This function reads the large file and splits it into thousands of smaller, 10 MB chunks, which are then saved back to a different prefix in the same S3 bucket.
  - step-traceability:: The challenge is processing a file larger than the Lambda's local storage. The strategic decision is to stream the file from S3, process it in chunks, and stream the output back to S3, avoiding memory and disk limitations. The key is to choose a chunk size that is small enough for quick processing but large enough to minimize overhead.
  - step-result:: The single large file is transformed into thousands of smaller, manageable chunks, ready for parallel processing.

  - step-description:: The splitter function starts a Step Functions Distributed Map execution. This state takes the list of S3 chunks as input and launches a Lambda function for each chunk—potentially thousands of concurrent executions.
  - step-traceability:: The dilemma is how to manage so many concurrent functions without overwhelming downstream services or hitting AWS account limits. The Distributed Map feature in Step Functions is chosen specifically for this, as it can iterate over millions of items and control the maximum concurrency of the child executions.
  - step-result:: The calculation logic is executed in parallel across thousands of Lambda functions, each processing one small chunk of the original file.

  - step-description:: Each "mapper" Lambda function performs the complex calculations on its chunk of data and writes its partial result (e.g., a JSON file) to a temporary location in S3.
  - step-traceability:: The system must be resilient to failures in individual processing tasks. Because each Lambda is stateless and idempotent, a failure in one execution (due to a timeout or error) can be retried by Step Functions independently without affecting the others.
  - step-result:: Thousands of partial results are stored in S3, representing the completed "map" phase of the workflow.

  - step-description:: After all the mappers are finished, a final "reducer" Lambda function is invoked. This function lists all the partial results from S3, downloads them, and aggregates them into the final, consolidated market report.
  - step-traceability:: The challenge is aggregating a large number of intermediate files efficiently. The reducer function can be given a larger memory allocation to handle this aggregation in-memory. For even larger results, a multi-level reduce or a database like Amazon Athena could be used.
  - step-result:: The final market report is generated and saved to S3, meeting the 30-minute deadline.

---
#### The Resolution (Strategic Retention)

insight:: Serverless turns the map-reduce pattern from a complex, framework-heavy task into a simple, scalable workflow.
lesson:: Don't be constrained by the limits of a single machine. Decompose your problem to fit a massively parallel, serverless architecture.
results:: The 8-hour data processing job was reduced to just 25 minutes, enabling the company to deliver its market report on time, every time.
thought:: What other long-running, batch-processing jobs in our organization could be accelerated with this serverless map-reduce pattern?

---
#### The Toolkit (Knowledge Application)

element:: [[AWS Step Functions Distributed Map]] - A feature designed to orchestrate large-scale parallel workloads by iterating over datasets in S3 and launching thousands of concurrent child workflows.
element:: [[S3 as a Shuffle Layer]] - Using Amazon S3 as the intermediate storage for inputs, outputs, and partial results in a distributed computing job.
element:: [[Partitioning Strategy]] - The method used to split a large dataset into smaller chunks. The strategy (e.g., by size, by key range) can significantly impact performance.
element:: [[Concurrency Controls]] - Mechanisms to limit the number of concurrent Lambda executions to avoid hitting account limits or overwhelming downstream systems.
best_practice:: Choose a partition key that distributes the workload evenly across your parallel functions.
best_practice:: Monitor your Lambda concurrency metrics and configure reserved concurrency to protect other critical functions in your account.
pitfall:: Avoid making your reducer a single point of failure or bottleneck. For very large aggregations, consider a multi-level reduce.
pitfall:: Forgetting to clean up intermediate files in S3 after the job is complete can lead to significant and unnecessary storage costs.
