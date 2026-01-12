"""Flashcard system with spaced repetition for AWS services"""

import json
from dataclasses import asdict, dataclass
from datetime import datetime, timedelta
from pathlib import Path
from typing import List


@dataclass
class Flashcard:
    """Represents a single flashcard"""

    id: str
    category: str
    service: str
    description: str
    key_points: List[str]
    next_review: str  # ISO format date
    interval_days: int = 1
    ease_factor: float = 2.5
    reviews: int = 0
    correct_streak: int = 0

    def to_dict(self):
        return asdict(self)


class FlashcardSystem:
    """Manages flashcards with spaced repetition algorithm"""

    def __init__(self, db_path: Path):
        self.db_path = db_path
        self.flashcards: List[Flashcard] = []
        self.load_flashcards()

    def load_flashcards(self):
        """Load flashcards from database"""
        if self.db_path.exists():
            with open(self.db_path, "r", encoding="utf-8") as f:
                data = json.load(f)
                self.flashcards = [
                    Flashcard(**card) for card in data.get("flashcards", [])
                ]

    def save_flashcards(self):
        """Save flashcards to database"""
        data = {
            "version": "1.0",
            "flashcards": [card.to_dict() for card in self.flashcards],
        }
        with open(self.db_path, "w", encoding="utf-8") as f:
            json.dump(data, f, indent=2, ensure_ascii=False)

    def get_due_cards(self) -> List[Flashcard]:
        """Get cards due for review today"""
        today = datetime.now().date().isoformat()
        return [card for card in self.flashcards if card.next_review <= today]

    def update_card(self, card_id: str, quality: int):
        """
        Update card based on review quality (1-5)
        1: Complete blackout, 2: Incorrect, 3: Correct with difficulty,
        4: Correct after hesitation, 5: Perfect recall
        """
        card = next((c for c in self.flashcards if c.id == card_id), None)
        if not card:
            return

        card.reviews += 1

        # Update ease factor (SM-2 algorithm)
        card.ease_factor = max(
            1.3,
            card.ease_factor + (0.1 - (5 - quality) * (0.08 + (5 - quality) * 0.02)),
        )

        # Calculate next interval
        if quality < 3:
            # Incorrect - reset
            card.interval_days = 1
            card.correct_streak = 0
        else:
            # Correct - increase interval
            card.correct_streak += 1
            if card.correct_streak == 1:
                card.interval_days = 1
            elif card.correct_streak == 2:
                card.interval_days = 6
            else:
                card.interval_days = int(card.interval_days * card.ease_factor)

        # Set next review date
        next_date = datetime.now().date() + timedelta(days=card.interval_days)
        card.next_review = next_date.isoformat()

        self.save_flashcards()


def create_aws_flashcards() -> List[Flashcard]:
    """Create flashcards from AWS services"""
    today = datetime.now().date().isoformat()

    flashcards = [
        # Analytics
        Flashcard(
            id="athena",
            category="Analytics",
            service="Amazon Athena",
            description="Serverless SQL queries on S3",
            key_points=[
                "Query S3 data using standard SQL",
                "Serverless - pay per query",
                "Supports various formats (CSV, JSON, Parquet, ORC)",
                "Integrates with AWS Glue Data Catalog",
            ],
            next_review=today,
        ),
        Flashcard(
            id="kinesis",
            category="Analytics",
            service="Amazon Kinesis",
            description="Real-time data streaming and processing",
            key_points=[
                "Kinesis Data Streams: Real-time data ingestion",
                "Kinesis Firehose: Load streaming data to destinations",
                "Kinesis Analytics: SQL queries on streaming data",
                "Shards determine throughput capacity",
            ],
            next_review=today,
        ),
        # Application Integration
        Flashcard(
            id="appsync",
            category="Application Integration",
            service="AWS AppSync",
            description="Managed GraphQL API service",
            key_points=[
                "Build scalable GraphQL APIs",
                "Real-time data synchronization",
                "Offline data access",
                "Integrates with DynamoDB, Lambda, RDS",
            ],
            next_review=today,
        ),
        Flashcard(
            id="eventbridge",
            category="Application Integration",
            service="Amazon EventBridge",
            description="Serverless event bus service",
            key_points=[
                "Connect applications using events",
                "Event-driven architecture",
                "Built-in support for AWS services",
                "Custom event buses for applications",
            ],
            next_review=today,
        ),
        Flashcard(
            id="sns",
            category="Application Integration",
            service="Amazon SNS",
            description="Pub/sub messaging and notifications",
            key_points=[
                "Publisher-subscriber pattern",
                "Fan-out messages to multiple subscribers",
                "Supports SMS, email, HTTP, Lambda, SQS",
                "Message filtering available",
            ],
            next_review=today,
        ),
        Flashcard(
            id="sqs",
            category="Application Integration",
            service="Amazon SQS",
            description="Fully managed message queuing",
            key_points=[
                "Decouples application components",
                "Standard queue: At-least-once delivery, best effort ordering",
                "FIFO queue: Exactly-once processing, strict ordering",
                "Visibility timeout prevents duplicate processing",
            ],
            next_review=today,
        ),
        Flashcard(
            id="stepfunctions",
            category="Application Integration",
            service="AWS Step Functions",
            description="Serverless workflow orchestration",
            key_points=[
                "Visual workflow designer",
                "Coordinate distributed applications",
                "Error handling and retry logic",
                "Supports heartbeat and timeout for long-running tasks",
            ],
            next_review=today,
        ),
        # Compute
        Flashcard(
            id="lambda",
            category="Compute",
            service="AWS Lambda",
            description="Serverless compute - run code without servers",
            key_points=[
                "Pay only for compute time used",
                "Automatic scaling",
                "Initialize connections outside handler for reuse",
                "Cold starts occur when new execution environment created",
                "15-minute max execution time",
            ],
            next_review=today,
        ),
        Flashcard(
            id="elasticbeanstalk",
            category="Compute",
            service="AWS Elastic Beanstalk",
            description="PaaS for deploying web applications",
            key_points=[
                "Handles deployment, capacity, load balancing, auto-scaling",
                "Supports multiple languages and platforms",
                "Deployment options: All at once, Rolling, Rolling with batch, Immutable",
                "You maintain control of underlying resources",
            ],
            next_review=today,
        ),
        Flashcard(
            id="sam",
            category="Compute",
            service="AWS SAM",
            description="Serverless Application Model - extends CloudFormation",
            key_points=[
                "Simplified syntax for serverless resources",
                "SAM CLI for local testing",
                "Transforms into CloudFormation",
                "Built-in best practices for serverless",
            ],
            next_review=today,
        ),
        # Containers
        Flashcard(
            id="ecr",
            category="Containers",
            service="Amazon ECR",
            description="Fully managed Docker container registry",
            key_points=[
                "Store, manage, deploy container images",
                "Integrated with ECS and EKS",
                "Encryption at rest and in transit",
                "Image scanning for vulnerabilities",
            ],
            next_review=today,
        ),
        Flashcard(
            id="ecs",
            category="Containers",
            service="Amazon ECS",
            description="Container orchestration service",
            key_points=[
                "Run Docker containers on AWS",
                "EC2 launch type: You manage infrastructure",
                "Fargate launch type: Serverless containers",
                "Task definitions define containers",
            ],
            next_review=today,
        ),
        Flashcard(
            id="eks",
            category="Containers",
            service="Amazon EKS",
            description="Managed Kubernetes service",
            key_points=[
                "Run Kubernetes on AWS",
                "Certified Kubernetes conformant",
                "Integrates with AWS services",
                "Node groups can be EC2 or Fargate",
            ],
            next_review=today,
        ),
        # Database
        Flashcard(
            id="dynamodb",
            category="Database",
            service="Amazon DynamoDB",
            description="Fully managed NoSQL database",
            key_points=[
                "Key-value and document database",
                "Single-digit millisecond latency",
                "DynamoDB Streams capture item-level changes",
                "Global tables for multi-region replication",
                "On-demand or provisioned capacity",
            ],
            next_review=today,
        ),
        Flashcard(
            id="rds",
            category="Database",
            service="Amazon RDS",
            description="Managed relational database service",
            key_points=[
                "Supports MySQL, PostgreSQL, MariaDB, Oracle, SQL Server",
                "Automated backups and patching",
                "Multi-AZ for high availability",
                "Read replicas for scaling reads",
            ],
            next_review=today,
        ),
        Flashcard(
            id="aurora",
            category="Database",
            service="Amazon Aurora",
            description="MySQL and PostgreSQL compatible relational database",
            key_points=[
                "5x faster than MySQL, 3x faster than PostgreSQL",
                "Up to 15 read replicas",
                "Continuous backup to S3",
                "Aurora Serverless for variable workloads",
            ],
            next_review=today,
        ),
        Flashcard(
            id="elasticache",
            category="Database",
            service="Amazon ElastiCache",
            description="In-memory caching service",
            key_points=[
                "Supports Redis and Memcached",
                "Sub-millisecond latency",
                "Use for session storage, caching, real-time analytics",
                "Redis supports persistence and advanced data structures",
            ],
            next_review=today,
        ),
        # Developer Tools
        Flashcard(
            id="codepipeline",
            category="Developer Tools",
            service="AWS CodePipeline",
            description="Continuous delivery service",
            key_points=[
                "Automate release pipelines",
                "Stages, actions, and transitions",
                "Integrates with GitHub, CodeCommit, etc.",
                "Manual approvals supported",
            ],
            next_review=today,
        ),
        Flashcard(
            id="codebuild",
            category="Developer Tools",
            service="AWS CodeBuild",
            description="Fully managed build service",
            key_points=[
                "Compiles code, runs tests, produces artifacts",
                "Buildspec.yml defines build commands",
                "Pay only for build time used",
                "Supports Docker for custom build environments",
            ],
            next_review=today,
        ),
        Flashcard(
            id="codedeploy",
            category="Developer Tools",
            service="AWS CodeDeploy",
            description="Automated deployment service",
            key_points=[
                "Deploy to EC2, Lambda, ECS, on-premises",
                "Deployment strategies: In-place, Blue/Green, Canary, Linear",
                "AppSpec file defines deployment",
                "Automatic rollback on failure",
            ],
            next_review=today,
        ),
        Flashcard(
            id="xray",
            category="Developer Tools",
            service="AWS X-Ray",
            description="Distributed application tracing",
            key_points=[
                "Trace requests through distributed systems",
                "Service map visualization",
                "Identify performance bottlenecks",
                "Annotations and metadata for filtering",
            ],
            next_review=today,
        ),
        # Management & Governance
        Flashcard(
            id="cloudformation",
            category="Management & Governance",
            service="AWS CloudFormation",
            description="Infrastructure as Code service",
            key_points=[
                "Define infrastructure in JSON/YAML templates",
                "Stacks manage collections of resources",
                "Intrinsic functions: Ref, GetAtt, Sub, Join",
                "Change sets preview changes before execution",
                "Drift detection identifies manual changes",
            ],
            next_review=today,
        ),
        Flashcard(
            id="cloudwatch",
            category="Management & Governance",
            service="Amazon CloudWatch",
            description="Monitoring and observability service",
            key_points=[
                "Metrics, logs, alarms, dashboards",
                "Custom metrics with PutMetricData API",
                "Log groups and log streams",
                "CloudWatch Logs Insights for querying",
                "Alarms can trigger actions (SNS, Auto Scaling, etc.)",
            ],
            next_review=today,
        ),
        Flashcard(
            id="cloudtrail",
            category="Management & Governance",
            service="AWS CloudTrail",
            description="AWS API call logging and auditing",
            key_points=[
                "Records API calls for auditing",
                "Logs delivered to S3",
                "Integration with CloudWatch Logs",
                "Multi-region and organization trails available",
            ],
            next_review=today,
        ),
        Flashcard(
            id="systemsmanager",
            category="Management & Governance",
            service="AWS Systems Manager",
            description="Operational hub for AWS resources",
            key_points=[
                "Parameter Store: Secure storage for config and secrets",
                "Session Manager: Secure shell access without SSH keys",
                "Run Command: Execute commands at scale",
                "Patch Manager: Automate OS patching",
            ],
            next_review=today,
        ),
        # Networking
        Flashcard(
            id="apigateway",
            category="Networking",
            service="Amazon API Gateway",
            description="Create and manage APIs",
            key_points=[
                "RESTful and WebSocket APIs",
                "Stage variables for environment configs",
                "Integrates with Lambda, HTTP endpoints, AWS services",
                "Request/response transformation",
                "API keys and usage plans for throttling",
            ],
            next_review=today,
        ),
        Flashcard(
            id="cloudfront",
            category="Networking",
            service="Amazon CloudFront",
            description="Content Delivery Network (CDN)",
            key_points=[
                "Global edge locations for low latency",
                "Cache static and dynamic content",
                "Origin can be S3, HTTP server, MediaStore",
                "Lambda@Edge for edge computing",
            ],
            next_review=today,
        ),
        Flashcard(
            id="route53",
            category="Networking",
            service="Amazon Route 53",
            description="Scalable DNS and domain registration",
            key_points=[
                "Routing policies: Simple, Weighted, Latency, Failover, Geolocation",
                "Health checks for endpoint monitoring",
                "Alias records for AWS resources",
                "Traffic flow for complex routing",
            ],
            next_review=today,
        ),
        # Security
        Flashcard(
            id="iam",
            category="Security",
            service="AWS IAM",
            description="Identity and Access Management",
            key_points=[
                "Users, groups, roles, policies",
                "Policies: Identity-based and resource-based",
                "Principle of least privilege",
                "MFA for additional security",
                "Policy evaluation: Explicit deny > Allow > Implicit deny",
            ],
            next_review=today,
        ),
        Flashcard(
            id="cognito",
            category="Security",
            service="Amazon Cognito",
            description="User authentication and authorization",
            key_points=[
                "User Pools: User directory with sign-up/sign-in",
                "Identity Pools: Grant AWS credentials to users",
                "Social and enterprise identity federation",
                "JWT tokens for authentication",
            ],
            next_review=today,
        ),
        Flashcard(
            id="kms",
            category="Security",
            service="AWS KMS",
            description="Key Management Service for encryption",
            key_points=[
                "Create and manage encryption keys",
                "Customer Master Keys (CMKs): AWS managed or customer managed",
                "Envelope encryption for large data",
                "Integrated with most AWS services",
                "Key policies control access",
            ],
            next_review=today,
        ),
        Flashcard(
            id="secretsmanager",
            category="Security",
            service="AWS Secrets Manager",
            description="Manage and rotate secrets",
            key_points=[
                "Store database credentials, API keys, etc.",
                "Automatic rotation for RDS credentials",
                "Encryption with KMS",
                "Fine-grained access control with IAM",
                "Versioning of secrets",
            ],
            next_review=today,
        ),
        Flashcard(
            id="sts",
            category="Security",
            service="AWS STS",
            description="Security Token Service for temporary credentials",
            key_points=[
                "AssumeRole: Cross-account access",
                "AssumeRoleWithWebIdentity: Federated users",
                "GetSessionToken: MFA-protected API calls",
                "Temporary credentials expire automatically",
            ],
            next_review=today,
        ),
        # Storage
        Flashcard(
            id="s3",
            category="Storage",
            service="Amazon S3",
            description="Object storage service",
            key_points=[
                "Virtually unlimited storage",
                "Storage classes: Standard, IA, One Zone-IA, Glacier",
                "Versioning for object history",
                "Lifecycle policies for automatic transitions",
                "Pre-signed URLs for temporary access",
                "Cross-region replication (CRR)",
            ],
            next_review=today,
        ),
        Flashcard(
            id="ebs",
            category="Storage",
            service="Amazon EBS",
            description="Block storage for EC2 instances",
            key_points=[
                "Persistent block storage volumes",
                "Volume types: gp3, gp2, io2, io1, st1, sc1",
                "Snapshots for backups (stored in S3)",
                "Encryption at rest and in transit",
            ],
            next_review=today,
        ),
        Flashcard(
            id="efs",
            category="Storage",
            service="Amazon EFS",
            description="Elastic File System - shared file storage",
            key_points=[
                "NFS file system for Linux",
                "Multiple EC2 instances can access simultaneously",
                "Automatic scaling",
                "Storage classes: Standard and Infrequent Access",
            ],
            next_review=today,
        ),
    ]

    return flashcards


def initialize_flashcard_database(db_path: Path):
    """Create initial flashcard database"""
    flashcards = create_aws_flashcards()

    data = {"version": "1.0", "flashcards": [card.to_dict() for card in flashcards]}

    with open(db_path, "w", encoding="utf-8") as f:
        json.dump(data, f, indent=2, ensure_ascii=False)

    print(f"Created flashcard database with {len(flashcards)} cards")


if __name__ == "__main__":
    from config import FLASHCARDS_DB

    initialize_flashcard_database(FLASHCARDS_DB)
