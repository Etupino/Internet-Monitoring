#!/bin/bash
LOG_FILE="/var/log/internet_connectivity.log"
INTERVAL=60

while true; do
    if ping -c 1 google.com &> /dev/null; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') - Internet is connected" >> "$LOG_FILE"
    else
        echo "$(date '+%Y-%m-%d %H:%M:%S') - Internet is not connected" >> "$LOG_FILE"
    fi
    sleep $INTERVAL
done
