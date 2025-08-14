#!/bin/bash

# ----------------------------------------
# Script: UserManagement.sh
# Purpose: Create a new user on the system with a random password.
# Usage: ./UserManagement.sh USERNAME [COMMENTS...]
# Note: Must be run as root.
# ----------------------------------------

# Check if the script is run by the root user
if [ $UID -ne 0 ]; then
    echo "Error: You must be root or use sudo to run this script."
    exit 1
fi

# Check if at least one argument (username) is provided
if [ $# -lt 1 ]; then
    echo "Usage: ${0} USERNAME [COMMENTS...]"
    echo "Example: ${0} johndoe 'John Doe - Developer'"
    exit 1
fi

# Store the first argument as the username
USER_NAME=$1

# Shift the arguments so that the remaining are the comments
shift
DESCRIPTION="$@"

# Generate a random password using current seconds and nanoseconds
PASSWORD=$(date +%S%N)

# Create the new user with the provided description
useradd -c "$DESCRIPTION" -m "$USER_NAME"

# Check if the user was created successfully
if [ $? -ne 0 ]; then
    echo "Error: Failed to create the user."
    exit 1
fi

# Set the user's password
##echo $password | passwd --stdin $USER_NAME  # for Red Hat-based Linux distributions
echo "${USER_NAME}:${PASSWORD}" | chpasswd    # for Debian family

# Check if the password was set successfully
if [ $? -ne 0 ]; then
    echo "Error: Failed to set the password."
    exit 1
fi

# Force the user to change the password on first login
passwd -e "$USER_NAME"

# Display the result
echo
echo "User created successfully!"
echo "--------------------------"
echo "Username : $USER_NAME"
echo "Password : $PASSWORD"
echo "Hostname : $(hostname)"

