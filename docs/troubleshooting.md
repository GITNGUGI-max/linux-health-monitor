# Linux Infrastructure Troubleshooting

This document records six controlled troubleshooting exercises performed in an Ubuntu WSL2 environment.

## Troubleshooting Methodology

1. Identify the problem.
2. Gather evidence.
3. Determine the root cause.
4. Implement a corrective action.
5. Verify recovery.
6. Document the incident.

## Incident 001: Service Failure

**Problem:** Automated monitoring stopped generating logs.

**Root cause:** The cron service was inactive.

**Diagnostic commands:**

```bash
systemctl status cron
journalctl -u cron
crontab -l
stat logs/health-check.log
```

**Resolution:**

```bash
sudo systemctl start cron
```

**Verification:** Confirm that cron is active and new monitoring logs are generated.

## Incident 002: Permission Denied

**Problem:** The monitoring script could not append data to its log file.

**Root cause:** The file owner lacked write permission after the permissions were changed to 444.

**Diagnostic commands:**

```bash
whoami
id
ls -l logs/health-check.log
stat logs/health-check.log
```

**Resolution:**

```bash
chmod 644 logs/health-check.log
```

**Lesson:** Apply the principle of least privilege rather than granting unrestricted permissions.

## Incident 003: Application Port Conflict

**Problem:** A second HTTP server failed to start.

**Root cause:** TCP port 8085 was already occupied by another Python HTTP server.

**Diagnostic commands:**

```bash
ss -tulnp
sudo lsof -iTCP:8085 -sTCP:LISTEN
ps aux
curl -I http://127.0.0.1:8085
```

**Resolution:** Terminate the identified test process or configure the second application to use a different port.

**Lesson:** Identify the process occupying a port before terminating it.

## Incident 004: Network and DNS Troubleshooting

**Problem:** A simulated invalid domain could not be resolved.

**Diagnostic commands:**

```bash
ip -br addr
ip route
ping -c 3 8.8.8.8
getent hosts example.com
curl -I https://example.com
```

**Finding:** IP connectivity, DNS resolution and application availability are separate components that must be investigated independently.

**Lesson:** Successful ICMP connectivity does not guarantee HTTP or HTTPS availability.

## Incident 005: Disk Usage Investigation

**Problem:** Increased project storage consumption.

**Root cause:** A deliberately generated 100 MiB test file.

**Diagnostic commands:**

```bash
df -h
du -sh .
du -h --max-depth=1 . | sort -hr
find . -type f -size +50M
```

**Resolution:**

```bash
rm troubleshooting/disk-test/test-file.bin
```

**Lesson:** Identify files responsible for excessive storage consumption before removing unnecessary data.

## Incident 006: High Memory Usage

**Problem:** Simulated increase in memory consumption.

**Root cause:** A Python test process configured to allocate approximately 200 MiB of memory.

**Diagnostic commands:**

```bash
free -h
ps aux --sort=-%mem
top
```

**Resolution:** Terminate the identified Python test process using SIGTERM or Ctrl+C.

**Lesson:** Available memory is a better indicator of memory pressure than completely free memory alone.

## Conclusion

These exercises demonstrate practical Linux troubleshooting, service management, process inspection, networking, resource monitoring and secure permission management through controlled infrastructure incidents.
