#!/bin/bash

# Get the used disk space (in MB) of the root partition
used_space=$(df -hm | grep "/dev/root" | awk '{print $3}')

# Threshold in MB
THRESHOLD=5500

# Email address to send alert
EMAIL="anuragsaroj1127@gmail.com"

# Check if used space exceeds the threshold
if [ "$used_space" -lt "$THRESHOLD" ]; then
    echo "Warning: Your disk space is low. Sending mail..." | mail -s "Disk Space Alert" "$EMAIL"
    echo "Mail sent successfully to end user."
else
    echo "No problem."
fi

