#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Rakshit Yadav | Reg: 24BAI10078
# Course: Open Source Software (OSS NGMC)
# Description: Checks if a FOSS package is installed, retrieves version info,
#              and uses a case statement to print its open-source philosophy.

PACKAGE="python3"   # The package we are auditing for this project

echo "====================================="
echo "   FOSS Package Inspector"
echo "====================================="
echo ""

# --- if-then-else: Check if the package is installed ---
# Try dpkg (Debian/Ubuntu) first, then rpm (RHEL/Fedora) as fallback
if dpkg -l "$PACKAGE" &>/dev/null 2>&1 || rpm -q "$PACKAGE" &>/dev/null 2>&1; then
    echo "[OK] $PACKAGE is INSTALLED on this system."
    echo ""

    # --- Nested if: Determine which package manager is available ---
    if dpkg -l "$PACKAGE" &>/dev/null 2>&1; then
        # pipe: dpkg -l output | grep for installed line | awk to extract version field
        VERSION=$(dpkg -l "$PACKAGE" | grep "^ii" | awk '{print $3}')
        echo "  Version : $VERSION"
        echo "  Manager : dpkg (Debian/Ubuntu)"
    elif rpm -q "$PACKAGE" &>/dev/null 2>&1; then
        # rpm -qi gives detailed info; grep + awk extracts specific fields
        VERSION=$(rpm -qi "$PACKAGE" | grep "^Version" | awk '{print $3}')
        LICENSE_INFO=$(rpm -qi "$PACKAGE" | grep "^License" | awk '{print $3}')
        echo "  Version : $VERSION"
        echo "  License : $LICENSE_INFO"
        echo "  Manager : rpm (RHEL/Fedora)"
    fi

    # Universal check using python3 binary directly
    PY_VER=$(python3 --version 2>&1)
    echo "  Python  : $PY_VER"
    echo "  Binary  : $(which python3)"

else
    # Package is not installed — guide the user on how to install it
    echo "[!!] $PACKAGE is NOT installed on this system."
    echo "     Install it using one of the following:"
    echo "       sudo apt install python3     (Debian/Ubuntu)"
    echo "       sudo dnf install python3     (Fedora/RHEL)"
fi

echo ""

# --- case statement: Print a philosophy note based on package name ---
# The case statement matches the value of $PACKAGE against patterns
case $PACKAGE in
    python3|python)
        echo "Philosophy: Python — written to make programming accessible to everyone."
        echo "            'Beautiful is better than ugly. Simple is better than complex.' — PEP 20"
        ;;
    httpd|apache2)
        echo "Philosophy: Apache — the web server that built the open internet."
        ;;
    mysql|mariadb)
        echo "Philosophy: MySQL — open source at the heart of millions of applications."
        ;;
    git)
        echo "Philosophy: Git — born when proprietary tools failed the open-source community."
        ;;
    firefox)
        echo "Philosophy: Firefox — a nonprofit's answer to a corporate-dominated web."
        ;;
    vlc)
        echo "Philosophy: VLC — built by students who just wanted to watch video freely."
        ;;
    *)
        # Wildcard: catches any package name not listed above
        echo "Philosophy: Every open-source tool carries a story of freedom and sharing."
        ;;
esac

echo ""
echo "====================================="
