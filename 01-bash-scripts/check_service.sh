#!/bin/bash

SERVICE="$1"

if [ -z "$SERVICE" ]; then
    echo "Please provide a service name."
    echo "Example: ./check_service.sh nginx"
    exit 1
fi

if systemctl is-active --quiet "$SERVICE"; then
    echo "OK - $SERVICE is running"
else
    echo "$SERVICE is stopped. Restarting..."
    sudo systemctl restart "$SERVICE"
fi

echo "Final status:"
systemctl is-active "$SERVICE"

