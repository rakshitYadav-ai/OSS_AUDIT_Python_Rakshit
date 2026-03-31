#!/bin/bash
# Script 4: Log File Analyzer
# Author: Rakshit Yadav | Reg: 24BAI10078
# Course: Open Source Software (OSS NGMC)
# Usage:   ./script4_log_analyzer.sh <logfile> [keyword]
# Example: ./script4_log_analyzer.sh /var/log/syslog error
# Description: Reads a log file line by line, counts keyword occurrences,
#              retries if the file is empty, and prints the last 5 matches.

# --- Command-line arguments (positional parameters) ---
LOGFILE=$1            # $1 = first argument: path to the log file
KEYWORD=${2:-"error"} # $2 = second argument; default to "error" if not provided
COUNT=0               # Counter variable to track keyword matches
RETRY_LIMIT=3         # Maximum retry attempts if file is empty
ATTEMPT=0             # Current attempt counter

echo "============================================================"
echo "         LOG FILE ANALYZER"
echo "============================================================"
echo "  Log File : ${LOGFILE:-'(none provided)'}"
echo "  Keyword  : '$KEYWORD'"
echo "------------------------------------------------------------"
echo ""

# --- Validate: check that a log file argument was actually provided ---
if [ -z "$LOGFILE" ]; then
    # -z tests if the string length is zero (empty)
    echo "[ERROR] No log file specified."
    echo "Usage: $0 <logfile> [keyword]"
    exit 1   # Exit with a non-zero code to indicate failure
fi

# --- Validate: check that the file exists ---
if [ ! -f "$LOGFILE" ]; then
    # ! -f means "file does NOT exist"
    echo "[ERROR] File '$LOGFILE' not found."
    exit 1
fi

# --- Do-while style retry: retry up to RETRY_LIMIT times if file is empty ---
# Bash has no native do-while, so we simulate it with a while loop and a break
while [ $ATTEMPT -lt $RETRY_LIMIT ]; do
    ATTEMPT=$((ATTEMPT + 1))   # Arithmetic increment using $(( ))

    if [ ! -s "$LOGFILE" ]; then
        # -s tests if file exists AND has a size greater than zero
        echo "[WARN] Log file is empty. Attempt $ATTEMPT of $RETRY_LIMIT. Waiting 2s..."
        sleep 2
    else
        break   # File has content — exit the retry loop immediately
    fi
done

# --- Final empty-file check after all retries are exhausted ---
if [ ! -s "$LOGFILE" ]; then
    echo "[ERROR] File is still empty after $RETRY_LIMIT attempts. Exiting."
    exit 1
fi

# --- while-read loop: read the log file one line at a time ---
# IFS= prevents stripping of leading/trailing whitespace from each line
# -r prevents backslash sequences from being interpreted
while IFS= read -r LINE; do
    # if-then inside the loop: check if the line contains the keyword
    # grep -iq: -i = case-insensitive, -q = quiet (no output, just exit code)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))   # Increment the counter for each matching line
    fi
done < "$LOGFILE"   # Feed the file into the while loop via input redirection

# --- Print the final count summary ---
echo "  Result: Keyword '$KEYWORD' found $COUNT time(s) in $LOGFILE"
echo ""

# --- Print the last 5 matching lines using grep piped to tail ---
echo "  Last 5 matching lines:"
echo "  ----------------------"
# grep finds all matching lines; tail -5 keeps only the final 5
grep -i "$KEYWORD" "$LOGFILE" | tail -5 | while IFS= read -r MATCH_LINE; do
    echo "  > $MATCH_LINE"
done

# Handle the case where there were zero matches
if [ "$COUNT" -eq 0 ]; then
    echo "  (No lines matched the keyword '$KEYWORD')"
fi

echo ""
echo "============================================================"
