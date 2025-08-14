#!/bin/bash


# ----------------------------------------
# Script: RAM_status.sh
# Purpose: Check available RAM and warn if it's below threshold.
# ----------------------------------------

# Threshold for minimum acceptable free RAM (in MB)
THRESHOLD=145

# Get available (free) RAM in MB using 'free' command
# 'free -m' shows memory in MB, and we use the 'available' column
AVAILABLE_RAM=$(free -mt | grep Total | awk '{print $4}')

# Display available RAM
echo "Available RAM: ${AVAILABLE_RAM} MB"

# Check if available RAM is less than or equal to threshold
if [ "$AVAILABLE_RAM" -le "$THRESHOLD" ]; then
    echo "⚠️ Warning: Available RAM is less than ${THRESHOLD} MB"
else
    echo "✅ System has sufficient RAM"
fi

