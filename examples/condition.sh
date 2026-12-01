#!/bin/bash

disk_usage=90
threshold=80
if [ "$disk_usage" -ge 90 ]; then
	echo "CRITICAL: Disk space is full"
elif [ "$disk_usage" -ge "$threshold" ]; then
        echo "WARNING: Disk usage is too high"
else
	echo "Ok. Disk usage is normal"
fi
