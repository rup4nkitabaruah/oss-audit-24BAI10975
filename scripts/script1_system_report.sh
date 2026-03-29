#!/bin/bash
# Script 1: System Identity Report
# Author: Rupankita Baruah | Roll: 24BAI10975
# Course: Open Source Software
# Purpose: Displays system information and audit header

# --- Variables ---
STUDENT_NAME="Rupankita Baruah"
SOFTWARE_CHOICE="Git"

# Collect system info using command substitution $()
KERNEL=$(uname -r)
USER_NAME=$(whoami)
HOME_DIR=$HOME
UPTIME=$(uptime)
CURRENT_DATE=$(date '+%d %B %Y, %H:%M:%S')

# On Mac, get OS version differently than Linux
OS_INFO=$(sw_vers -productName 2>/dev/null || cat /etc/os-release \
| grep PRETTY_NAME | cut -d= -f2 | tr -d '"')

# --- Display formatted output ---
echo "=============================================="
echo "      OPEN SOURCE AUDIT — SYSTEM REPORT      "
echo "=============================================="
echo "Student      : $STUDENT_NAME"
echo "Software     : $SOFTWARE_CHOICE"
echo "----------------------------------------------"
echo "OS           : $OS_INFO"
echo "Kernel Ver   : $KERNEL"
echo "Logged User  : $USER_NAME"
echo "Home Dir     : $HOME_DIR"
echo "Uptime       : $UPTIME"
echo "Date & Time  : $CURRENT_DATE"
echo "----------------------------------------------"
echo "License Note : Git is licensed under GNU GPL v2"
echo "This means the source code is free to read,"
echo "modify, and redistribute under same license."
echo "=============================================="

