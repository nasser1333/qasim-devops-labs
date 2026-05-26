#!/bin/bash

THRESHOLD=80

df -P -x tmpfs -x devtmpfs | tail -n +2 | while read -r filesystem size used available use_percent mountpoint
do
    usage=${use_percent%\%}

    if [ "$usage" -gt "$THRESHOLD" ]; then
        echo "ALERT: $mountpoint is ${usage}% full"
    else
        echo "OK: $mountpoint is ${usage}% full"
    fi
done
