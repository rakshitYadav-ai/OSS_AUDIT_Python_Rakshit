#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Rakshit Yadav | Reg: 24BAI10078
# Course: Open Source Software (OSS NGMC)
# Description: Audits disk usage and permissions for key system directories,
#              then specifically checks Python's installation directories.

# --- Array of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/lib/python3")

echo "============================================================"
echo "         DISK AND PERMISSION AUDIT REPORT"
echo "============================================================"
# printf gives us aligned columns unlike plain echo
printf "%-22s %-28s %-10s\n" "Directory" "Permissions (type owner grp)" "Size"
echo "------------------------------------------------------------"

# --- for loop: iterate over every directory in the array ---
# ${DIRS[@]} expands to all array elements; quotes handle spaces in paths
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # ls -ld: list directory itself (not contents), long format
        # awk '{print $1, $3, $4}': extract fields — permissions, owner, group
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')
        # du -sh: disk usage in human-readable format (-s = summary, -h = human)
        # cut -f1: take only the size field (first tab-separated column)
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        printf "%-22s %-28s %-10s\n" "$DIR" "$PERMS" "${SIZE:-N/A}"
    else
        # Directory does not exist on this system
        printf "%-22s %s\n" "$DIR" "-- does not exist on this system --"
    fi
done

echo "============================================================"
echo ""

# --- Python-specific directory check ---
echo "  Python Installation Directory Check:"
echo "  -------------------------------------"

# Dynamically detect the installed Python version using command substitution
PY_VERSION=$(python3 -c "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')" 2>/dev/null)

if [ -n "$PY_VERSION" ]; then
    # -n tests if the string is non-empty (i.e., Python was found)
    echo "  Python version detected: $PY_VERSION"

    # Construct the paths using the detected version number
    PY_LIB="/usr/lib/python${PY_VERSION}"
    PY_PKG="/usr/lib/python3/dist-packages"

    # Check the standard library directory
    if [ -d "$PY_LIB" ]; then
        LIB_PERMS=$(ls -ld "$PY_LIB" | awk '{print $1, $3, $4}')
        LIB_SIZE=$(du -sh "$PY_LIB" 2>/dev/null | cut -f1)
        echo "  Stdlib dir   : $PY_LIB"
        echo "    Permissions: $LIB_PERMS | Size: $LIB_SIZE"
    else
        echo "  Stdlib dir   : $PY_LIB (not found)"
    fi

    # Check the third-party packages directory
    if [ -d "$PY_PKG" ]; then
        PKG_PERMS=$(ls -ld "$PY_PKG" | awk '{print $1, $3, $4}')
        echo "  Packages dir : $PY_PKG"
        echo "    Permissions: $PKG_PERMS"
    else
        echo "  Packages dir : $PY_PKG (not found)"
    fi
else
    echo "  [!!] Python3 is not found or not in PATH."
fi

echo ""
echo "============================================================"
