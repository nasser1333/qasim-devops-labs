#!/bin/bash

# Make sure the user gave us a log file
if [ -z "$1" ]; then
    echo "Please provide a log file."
    echo "Example: ./log_error_summary.sh app.log"
    exit 1
fi

LOG_FILE="$1"

# Make sure the file exists
if [ ! -f "$LOG_FILE" ]; then
    echo "This file does not exist: $LOG_FILE"
    exit 1
fi

echo "Checking log file: $LOG_FILE"
echo

# Count ERROR lines
echo "Number of ERROR messages:"
grep -c "ERROR" "$LOG_FILE"

echo

# Count WARN lines
echo "Number of WARN messages:"
grep -c "WARN" "$LOG_FILE"

echo

# Show the most repeated lines
echo "Most repeated messages:"
sort "$LOG_FILE" | uniq -c | sort -nr | head -5
