# PhotoShare — Cloud-Native Photo Sharing App on AWS

A scalable, containerized photo-sharing web application deployed on AWS using a multi-AZ architecture, tiered security groups, event-driven serverless processing, and real-time monitoring.

## Architecture Overview

![AWS PhotoShare Architecture](./architecture.png)

## Key AWS Services Used

- **Networking:** Custom VPC (`photoshare-vpc`), Public Subnets across `us-east-1a` & `us-east-1b`, layered Security Groups (`photoshare-sg`, `photoshare-web-sg`, `db-sg`).
- **Load Balancing & Compute:** Application Load Balancer (`photoshare-alb`), Target Group (`photoshare-tg`), EC2 (`t3.micro`, Amazon Linux 2023) running Docker & Docker Compose.
- **Storage & Serverless:** Amazon S3 bucket (`S3 object create events`), AWS Lambda (`Python 3.14`, `lambda_handler.py`) for automated metadata extraction.
- **Database & Secrets:** Amazon RDS (MySQL) with credentials managed via AWS Secrets Manager (`photoshare/db/credentials`).
- **IAM & Security:** Least-privilege IAM roles (`iam_role_ec2`, `iam_role_lambda`) — zero hardcoded AWS keys.
- **Monitoring:** CloudWatch Dashboard (`PhotoShare-Monitor`) and Error Alarm (`PhotoShare-Lambda-Error-Alarm`).

## Verification

- **Web App Health:** `curl http://<ALB_DNS>/health`
- **S3 → Lambda Trigger:** Upload a test image to S3 and check logs with `aws logs tail /aws/lambda/photoshare-metadata-extractor --since 5m`.
- **Alarm Check:** `aws cloudwatch describe-alarms --alarm-names PhotoShare-Lambda-Error-Alarm`
