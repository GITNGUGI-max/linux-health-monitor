#!/bin/bash

echo "Script name: $0"
echo "First argument: $1"
echo "Second argument: $2"
echo "Number of arguments: $#"
echo "All arguments: $*"


server_name="${1:-localhost}"

echo "Monitoring server: $server_name"
