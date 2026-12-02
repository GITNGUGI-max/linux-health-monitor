# AWS Cloud Infrastructure & Linux Health Monitor

A lightweight cloud infrastructure monitoring and automated backup solution built with Bash and deployed on AWS EC2.

The project demonstrates practical cloud engineering, Linux system administration, infrastructure security, automation, observability and cost optimisation.

## Features

- Automated Linux system health monitoring
- Disk and memory utilisation checks
- Network connectivity checks
- Configurable warning thresholds
- Structured logging and exit codes
- Cross-environment compatibility with Ubuntu and WSL
- Automated execution using cron
- Daily log rotation and compression
- Secure Amazon S3 backups
- Least-privilege IAM permissions
- Automated S3 lifecycle management
- CloudWatch infrastructure monitoring and alarms
- Backup recovery and integrity testing

## Technology Stack

| Technology | Purpose |
|---|---|
| Ubuntu Linux | Operating system |
| Bash | Monitoring and automation |
| Cron | Task scheduling |
| Logrotate | Log management |
| Gzip | File compression |
| AWS CLI | Cloud resource management |
| AWS IAM | Authentication and authorisation |
| Amazon EC2 | Compute infrastructure |
| Amazon VPC | Cloud networking |
| Amazon EBS | Persistent block storage |
| Amazon S3 | Object storage and backups |
| Amazon CloudWatch | Infrastructure monitoring |
| Git and GitHub | Version control |

## Architecture

```mermaid
flowchart TD
    A[Local Ubuntu - AWS CLI] --> B[AWS EC2 Ubuntu]
    C[Internet Gateway] --> D[Public Subnet]
    D --> E[Security Group]
    E --> B
    B --> F[Cron Scheduler]
    F --> G[Bash Health Monitor]
    G --> H[EBS Log Storage]
    H --> I[Logrotate]
    I --> J[Gzip Compression]
    J --> K[AWS CLI Backup]
    L[IAM Instance Role] -. Authorises .-> K
    K --> M[Private S3 Bucket]
    M --> N[30-Day Lifecycle Rule]
    B --> O[CloudWatch Metrics]
    O --> P[EC2 Status Check Alarm]
```

## Repository Structure

```text
linux-health-monitor/
├── health-check.sh
├── backup-logs.sh
├── config/
│   ├── crontab.example
│   ├── logrotate.conf
│   ├── s3-backup-policy.example.json
│   ├── s3-lifecycle.json
│   └── cloudwatch-alarm.example.json
├── docs/
│   └── aws-architecture.md
├── examples/
├── .gitignore
└── README.md
```

## Getting Started

Clone the repository:

```bash
git clone https://github.com/GITNGUGI-max/linux-health-monitor.git
cd linux-health-monitor
```

Configure executable permissions and create the log directory:

```bash
chmod +x health-check.sh backup-logs.sh
mkdir -p logs
```

Run the health monitor:

```bash
./health-check.sh
```

Run with custom disk and memory thresholds:

```bash
./health-check.sh 80 85
```

## Exit Codes

| Code | Meaning |
|---|---|
| 0 | All health checks passed |
| 1 | Health warning or monitoring failure |
| 2 | Invalid threshold arguments |

## AWS Deployment

1. Prepare an Ubuntu EC2 instance with appropriate networking and security groups.
2. Install Git and AWS CLI.
3. Clone the repository.
4. Create a private S3 bucket.
5. Configure an EC2 IAM role using the provided permissions policy example.
6. Configure cron and logrotate using the supplied templates.
7. Apply the S3 lifecycle configuration.
8. Configure the CloudWatch alarm using the supplied example.

Replace all environment-specific placeholders before applying configuration files.

## Running S3 Backups

Ensure a non-empty rotated log exists at `logs/health-check.log.1`.

Configure the destination bucket and region:

```bash
export S3_BUCKET="YOUR_BUCKET_NAME"
export AWS_REGION="af-south-1"
```

Execute the backup script:

```bash
./backup-logs.sh
```

The script compresses the rotated log, uploads it to S3 using the EC2 IAM role and removes the temporary compressed file.

## Example Deployment Results

The solution was deployed alongside existing applications on an AWS t3.small EC2 instance.

| Metric | Observed Result |
|---|---|
| CPU utilisation | Approximately 4.4% average |
| Memory utilisation | 41% |
| Disk utilisation | 39% |
| Network connectivity | All configured checks passed |
| CPU credit balance | 576 |
| EC2 status checks | All passed |
| CloudWatch alarm | OK |
| Backup compression | Approximately 90% reduction |
| Backup recovery | Passed |

These measurements represent observations from the test environment rather than guaranteed performance.

## Security Practices

- Least-privilege IAM permissions
- Temporary AWS credentials
- Private S3 storage
- Encryption at rest and in transit
- Restricted SSH access
- Secure log file permissions
- Environment-based configuration
- Exclusion of credentials and operational logs from Git

## Cost Optimisation

The project reuses existing cloud infrastructure, compresses backup files, automatically expires old objects and uses basic CloudWatch monitoring to minimise additional AWS expenditure.

## Known Limitations

The daily backup schedule is configured but awaits its first scheduled execution verification. The CloudWatch alarm is operational, but SNS notifications are not configured. The single-instance deployment is not highly available.

## Future Enhancements

- Terraform infrastructure as code
- GitHub Actions CI/CD
- Amazon SNS notifications
- Automated backup retries
- Docker container health monitoring
- CloudWatch Agent integration

## Author

Cloud Engineering and Infrastructure Automation portfolio project.

GitHub: https://github.com/GITNGUGI-max
