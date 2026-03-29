#!/bin/bash
# Script 4: Log File Analyzer
# Author: Your Name | Roll: 22BCE1234
# Usage: ./script4_log_analyzer.sh <logfile> [keyword]
# Purpose: Counts how many times a keyword appears in a log file

# $1 = first argument (log file path)
# $2 = second argument (keyword, defaults to "error")
LOGFILE=$1
KEYWORD=${2:-"error"}
COUNT=0

echo "=============================================="
echo "            LOG FILE ANALYZER                "
echo "=============================================="

# Validate that user gave a file argument
if [ -z "$LOGFILE" ]; then
    echo "Usage: $0 <logfile> [keyword]"
    echo "Example: $0 /var/log/system.log error"
    exit 1
fi

# Check if the file actually exists
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File not found → $LOGFILE"
    echo "Tip: On Mac try /var/log/system.log"
    exit 1
fi

# Check if file is empty
if [ ! -s "$LOGFILE" ]; then
    echo "Warning: The log file is empty. Nothing to scan."
    exit 0
fi

echo "Scanning : $LOGFILE"
echo "Keyword  : $KEYWORD"
echo "----------------------------------------------"

# while read loop: reads the file one line at a time
while IFS= read -r LINE; do
    # if-then: check if this line contains the keyword
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        # Increment counter each time keyword is found
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

echo "Result   : '$KEYWORD' found $COUNT times"
echo ""
echo "--- Last 5 Matching Lines ---"
grep -i "$KEYWORD" "$LOGFILE" | tail -5

echo "=============================================="

