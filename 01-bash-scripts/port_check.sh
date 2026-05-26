#!/bin/bash

# Check if server was provided
if [ -z "$1" ]; then
    echo "Please provide a server name or IP."
    echo "Example: ./port_check.sh google.com 80"
    exit 1
fi

# Check if port was provided
if [ -z "$2" ]; then
    echo "Please provide a port number."
    echo "Example: ./port_check.sh google.com 80"
    exit 1
fi

SERVER="$1"
PORT="$2"

echo "Checking if port $PORT is open on $SERVER..."

if echo > /dev/tcp/$SERVER/$PORT 2>/dev/null; then
    echo "OK: Port $PORT is open on $SERVER"
else
    echo "FAILED: Port $PORT is closed or unreachable on $SERVER"
fi
