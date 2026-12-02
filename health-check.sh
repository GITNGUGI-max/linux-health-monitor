#!/bin/bash

app_name="Linux Health Monitor"
version="1.3"
health_status=0

disk_threshold="${1:-80}"
memory_threshold="${2:-85}"

filesystems=("/")

if mountpoint -q /mnt/c; then
    filesystems+=("/mnt/c")
fi

hosts=("8.8.8.8" "1.1.1.1" "127.0.0.1")


separator(){
	echo "======================================="
}

log_message() {
    local level="$1"
    local message="$2"

    printf "[%s] [%s] %s\n" \
        "$(date '+%Y-%m-%d %H:%M:%S')" \
        "$level" \
        "$message"
}

validate_threshold() {
    local value="$1"
    local name="$2"

    if ! [[ "$value" =~ ^([1-9][0-9]?|100)$ ]]; then
        log_message "ERROR:" "$name must be an integer between 1 and 100"
        exit 2
    fi
}

system_info() {
    separator
    echo "SYSTEM INFORMATION"
    separator

    echo "Hostname: $(hostname)"
    echo "Current user: $(whoami)"
    echo "Date: $(date)"
    echo "Uptime: $(uptime -p)"
    echo "Directory: $(pwd)"
    echo "Kernel version: $(uname -r)"
    echo "CPU architecture: $(uname -m)"
    echo "Processing units: $(nproc)"
}

check_disk() {

    local filesystem="$1"
    local disk_percent

    disk_percent=$(df -P "$filesystem" | awk 'NR==2 {print $5}' | tr -d '%')

    if ! [[ "$disk_percent" =~ ^[0-9]+$ ]]; then
        log_message "ERROR:" "Unable to check filesystem $filesystem"
	health_status=1
	return 1
    fi

    echo "Filesystem: $filesystem"
    echo "Current usage: $disk_percent%"
    echo "Warning threshold: $disk_threshold%"

    if [ "$disk_percent" -ge "$disk_threshold" ]; then
        log_message "WARNING:" "Disk usage is too high"
	health_status=1
    else
        log_message "OK:" "Disk usage is normal"
    fi

    separator
}

check_memory() {
    local memory_percent
    memory_percent=$(free | awk '/^Mem:/ {printf "%.0f\n", ($2-$7)/$2 * 100}')

    echo "Current memory usage: $memory_percent%"
    echo "Warning threshold: $memory_threshold%"

    if [ "$memory_percent" -ge "$memory_threshold" ]; then
        log_message "WARNING:" "Memory usage is too high"
	health_status=1
    else
        log_message "OK:" "Memory usage is normal"
    fi

    separator
}

check_network() {
    separator
    echo "NETWORK HEALTH CHECK"
    separator

    for host in "${hosts[@]}"; do
        echo "Checking host: $host"

        if ping -c 1 -W 2 "$host" > /dev/null 2>&1; then
            log_message "OK:" "$host is reachable"
        else
            log_message "WARNING:" "$host is unreachable"
            health_status=1
        fi

        separator
    done
}

validate_threshold "$disk_threshold" "Disk threshold"
validate_threshold "$memory_threshold" "Memory threshold"

separator
echo "$app_name - Version $version"
separator

system_info

separator
echo "DISK HEALTH CHECK"
separator

for filesystem in "${filesystems[@]}"; do
    check_disk "$filesystem"
done


separator
echo "MEMORY HEALTH CHECK"
separator

check_memory


check_network

separator
echo "OVERALL SYSTEM HEALTH"
separator

if [ "$health_status" -eq 0 ]; then
    log_message "OK:" "All health checks passed"
else
    log_message "WARNING:" "System health issues detected"
fi

exit "$health_status"
