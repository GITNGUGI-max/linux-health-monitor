#!/bin/bash

log_message() {
    local level="$1"
    local message="$2"

    printf "[%s] [%s] %s\n" \
        "$(date '+%Y-%m-%d %H:%M:%S')" \
        "$level" \
        "$message"
}

log_message "INFO" "System is healthy"
log_message "WARNING" "Disk usage is too high"
log_message "ERROR" "Unable to connect to server"
