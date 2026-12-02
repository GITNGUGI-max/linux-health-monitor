#!/bin/bash

set -euo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:/snap/bin"

bucket="${S3_BUCKET:?Please set S3_BUCKET}"
region="${AWS_REGION:-af-south-1}"
project_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
log_file="$project_dir/logs/health-check.log.1"

timestamp=$(date -u +%Y%m%d-%H%M%S)
year=$(date -u +%Y)
month=$(date -u +%m)

object_key="portfolio-server/$year/$month/health-check-$timestamp.log.gz"

if [[ ! -s "$log_file" ]]; then
    echo "ERROR: Rotated log is missing or empty"
    exit 1
fi

backup_file=$(mktemp)

trap 'rm -f "$backup_file"' EXIT

gzip -c "$log_file" > "$backup_file"

echo "[$(date -u)] Starting S3 backup"

aws s3api put-object \
    --bucket "$bucket" \
    --key "$object_key" \
    --body "$backup_file" \
    --content-type application/gzip \
    --if-none-match '*' \
    --region "$region" \
    --no-cli-pager

echo "[$(date -u)] Backup successful"
echo "Destination: s3://$bucket/$object_key"
