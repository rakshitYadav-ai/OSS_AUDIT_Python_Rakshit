#!/bin/bash
# Script 1: System Identity Report
# Author: Rakshit Yadav | Reg: 24BAI10078
# Course: Open Source Software (OSS NGMC)
# Description: Displays a welcome screen with system information
#              including OS details, kernel version, user info, and license.

# --- Student Info Variables ---
STUDENT_NAME="Rakshit Yadav"
REG_NO="24BAI10078"
SOFTWARE_CHOICE="Python Programming Language"
OS_LICENSE="GPL v2 (Linux Kernel) / PSF License (Python)"

# --- Gather System Info using command substitution $() ---
KERNEL=$(uname -r)            # Get the current kernel version
# Try lsb_release first; fall back to /etc/os-release for compatibility
DISTRO=$(lsb_release -d 2>/dev/null | cut -f2- \
         || grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')
USER_NAME=$(whoami)           # Currently logged-in user
HOME_DIR=$HOME                # Home directory from environment variable
UPTIME=$(uptime -p)           # Human-readable system uptime
# Custom formatted date and time string
DATETIME=$(date '+%A, %d %B %Y — %H:%M:%S')

# --- Display the formatted report ---
echo "============================================================"
echo "         OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT        "
echo "============================================================"
echo ""
echo "  Student    : $STUDENT_NAME ($REG_NO)"
echo "  Software   : $SOFTWARE_CHOICE"
echo ""
echo "------------------------------------------------------------"
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  Logged in as : $USER_NAME"
echo "  Home Dir     : $HOME_DIR"
echo "  Uptime       : $UPTIME"
echo "  Date/Time    : $DATETIME"
echo "------------------------------------------------------------"
echo ""
# Print the open-source license message
echo "  This system runs Linux, covered under: $OS_LICENSE"
echo "  Python is released under the PSF License (permissive open source)."
echo ""
echo "============================================================"
