

**AWS Cloud Infrastructure & Linux Health Monitor**

A cloud-based infrastructure monitoring and automated backup solution deployed on AWS EC2 using Bash, AWS CLI, IAM, S3 and CloudWatch.

The solution performs automated disk, memory and network health checks, manages log retention using cron and logrotate, and securely uploads compressed backups to Amazon S3 using least-privilege IAM permissions. CloudWatch provides infrastructure monitoring, historical performance metrics and EC2 status-check alarms.

Designed with security, reliability, automation and cost optimisation in mind.

## Features

- System information reporting
- Filesystem and disk usage monitoring
- Memory utilization monitoring
- Network connectivity checks
- Configurable warning thresholds
- Command-line input validation
- Timestamped logging
- Health status reporting through exit codes
- Automated monitoring using cron
- Automatic log rotation and compression

## Technologies

- Ubuntu Linux
- Bash
- Cron
- Systemd
- Logrotate
- ShellCheck
- Git

## Project Structure

```text
linux-health-monitor/
├── health-check.sh
├── config/
│   ├── crontab.example
│   └── logrotate.conf
├── docs/
│   └── troubleshooting.md
├── examples/
├── .gitignore
└── README.md
```

## Installation

Clone the repository:

```bash
git clone https://github.com/GITNGUGI-max/linux-health-monitor.git
cd linux-health-monitor
```

Create the logging directory and make the script executable:

```bash
mkdir -p logs
chmod +x health-check.sh
```

Review the filesystems and network hosts configured in the script. The `/mnt/c` filesystem is specific to WSL environments and should be removed or replaced when running on a standard Linux server.

## Usage

Run the monitor with default thresholds:

```bash
./health-check.sh
```

Run with custom disk and memory thresholds:

```bash
./health-check.sh 75 85
```

Default thresholds:

| Resource | Threshold |
|---|---|
| Disk usage | 80% |
| Memory usage | 85% |

## Exit Codes

| Code | Description |
|---|---|
| 0 | All health checks passed |
| 1 | One or more health issues detected |
| 2 | Invalid threshold input |

## Example Output

```text
Linux Health Monitor - Version 1.2

DISK HEALTH CHECK
Current usage: 79%
Warning threshold: 80%
[OK:] Disk usage is normal

MEMORY HEALTH CHECK
Current memory usage: 12%
[OK:] Memory usage is normal

NETWORK HEALTH CHECK
[OK:] 8.8.8.8 is reachable
[OK:] 1.1.1.1 is reachable

OVERALL SYSTEM HEALTH
[OK:] All health checks passed
```

## Automated Monitoring

Ensure cron is installed and running.

```bash
sudo systemctl enable --now cron
```

Edit the user's crontab:

```bash
crontab -e
```

Use the configuration provided in `config/crontab.example`, replacing the example paths and username with your own.

The monitor is configured to execute every five minutes.

## Log Management

Monitoring results are stored in:

```text
logs/health-check.log
```

Follow monitoring results in real time:

```bash
tail -F logs/health-check.log
```

The project includes a logrotate configuration that supports:

- Daily log rotation
- Seven retained archives
- Compression of older logs
- Automatic creation of replacement log files

Customize the paths, username and group in `config/logrotate.conf` before installing it in `/etc/logrotate.d/`.

## Testing and Validation

Check Bash syntax:

```bash
bash -n health-check.sh
```

Perform static analysis:

```bash
shellcheck health-check.sh
```

Test invalid input:

```bash
./health-check.sh abc 85
echo $?
```

Test health warnings:

```bash
./health-check.sh 75 5
echo $?
```

## Practical Troubleshooting

The project includes six simulated infrastructure incidents covering:

- Service failure
- File permission errors
- Application port conflicts
- Network and DNS failures
- High disk usage
- High memory usage

See [Troubleshooting Documentation](docs/troubleshooting.md) for details.

## Skills Demonstrated

- Linux system administration
- Bash scripting and automation
- Infrastructure monitoring
- Process and service management
- Linux permissions and access control
- Network troubleshooting
- Resource utilization analysis
- Scheduled task management
- Logging and log management

## Author

Daniel Maina Ngugi

Built as a practical project to develop Linux administration, infrastructure automation and cloud engineering skills.
