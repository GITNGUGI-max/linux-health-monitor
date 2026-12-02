# AWS Infrastructure Architecture

## Overview

The Linux Health Monitor is deployed on an existing AWS EC2 Ubuntu instance. The architecture combines operating system monitoring, automated backups, cloud security and infrastructure observability.

## Infrastructure Components

| Component | Configuration |
|---|---|
| AWS Region | Africa (Cape Town) |
| EC2 | t3.small |
| Operating System | Ubuntu 24.04 LTS |
| VPC | Custom VPC |
| VPC CIDR | 10.20.0.0/16 |
| Public Subnet | 10.20.1.0/24 |
| Storage | 20 GiB EBS |
| Authentication | IAM temporary credentials |
| Object Storage | Amazon S3 Standard |
| Encryption | SSE-S3 (AES-256) |
| Monitoring | Amazon CloudWatch |

## Networking

The EC2 instance operates within a public subnet connected to an Internet Gateway. Route tables provide internal VPC communication and internet connectivity.

Security groups allow public HTTP and HTTPS traffic while restricting SSH access to a trusted IPv4 address.

## Security

The EC2 instance uses an IAM role to access Amazon S3 without storing permanent AWS credentials.

A customer-managed IAM policy grants only the `s3:PutObject` permission for the designated backup prefix.

Public access to the S3 bucket is blocked.

## Automation

- Bash performs disk, memory and network health checks.
- Cron executes health checks every five minutes.
- Logrotate manages daily rotation and seven archived logs.
- Gzip compresses rotated logs.
- AWS CLI uploads compressed backups to S3.
- An S3 lifecycle rule expires backups after 30 days.

## CloudWatch Monitoring

EC2 basic monitoring provides CPU utilisation, network traffic, CPU credit balance and infrastructure health metrics.

A CloudWatch alarm monitors EC2 system and instance status-check failures using two one-minute evaluation periods.

## Cost Optimisation

- Reuse an existing EC2 instance.
- Use basic CloudWatch monitoring.
- Compress monitoring logs before uploading.
- Automatically expire old S3 objects.
- Avoid unnecessary NAT gateways and load balancers.
- Use Standard CPU credit mode to avoid surplus CPU credit charges.

## Validation

Manual S3 uploads, IAM permission restrictions, log rotation, compressed backup recovery and CloudWatch alarm evaluation were successfully tested.

## Known Limitations

- The first scheduled daily S3 backup awaits verification.
- Failed daily uploads require manual recovery or additional retry automation.
- CloudWatch email notifications are not yet configured.
- The deployment uses a single EC2 instance and Availability Zone.
- Applications sharing the instance role may access its granted permissions.

## Future Improvements

- Amazon SNS email notifications.
- Infrastructure provisioning using Terraform.
- CI/CD using GitHub Actions.
- Automated backup retry and recovery.
- CloudWatch Agent integration.
- Additional application and container health checks.
