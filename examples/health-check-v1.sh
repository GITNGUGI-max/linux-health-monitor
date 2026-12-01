#!/bin/bash

# Application information

app_name="Linux Health Monitor"
version="1.0"

# Collect system information

server_name=$(hostname)
current_user=$(whoami)
current_date=$(date)
system_uptime=$(uptime -p)
directory=$(pwd)
kernel_version=$(uname -r)
CPU_architecture=$(uname -m)
processing_units=$(nproc)
disk_usage=$(df -h /)
memory_usage=$(free -h)
disk_threshold="${1:-80}"
memory_threshold="${2:-85}"
disk_percent=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
memory_percent=$(free | awk '/^Mem:/ {printf "%.0f\n", ($2-$7)/$2 * 100}')
filesystems=("/" "/mnt/c")
# Display system information

echo "================================"
echo "$app_name - Version $version"
echo "================================"

echo "Hostname: $server_name"
echo "Current user: $current_user"
echo "Date: $current_date"
echo "Uptime: $system_uptime"
echo "Directory: $directory"
echo "Linux Kernel Version: $kernel_version"
echo "CPU architecture: $CPU_architecture"
echo "Number of processing units: $processing_units"
echo "Disk usege of the root filesystem: $disk_usage"
printf "\nMemory usage:\n%s\n" "$memory_usage"
echo "================================"

echo "================================"
echo "DISK HEALTH CHECK"
echo "================================"

for filesystem in "${filesystems[@]}"; do

    disk_percent=$(df -h "$filesystem" | awk 'NR==2 {print $5}' | tr -d '%')

    echo "Filesystem: $filesystem"
    echo "Current disk usage: $disk_percent%"
    echo "Warning threshold: $disk_threshold%"

    if [ "$disk_percent" -ge "$disk_threshold" ]; then
        echo "WARNING: Disk usage is too high"
    else
        echo "OK: Disk usage is normal"
    fi

    echo "--------------------------------"

done
