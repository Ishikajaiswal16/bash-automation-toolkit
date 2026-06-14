#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 <log_file>"
    exit 1
fi

LOG_FILE=$1

if [ ! -f "$LOG_FILE" ]; then
    echo "File not found"
    exit 1
fi

INFO_COUNT=$(grep -c "INFO" "$LOG_FILE")
WARN_COUNT=$(grep -c "WARN" "$LOG_FILE")
ERROR_COUNT=$(grep -c "ERROR" "$LOG_FILE")

echo "=================================="
echo "Report Generated: $(date)"
echo "=================================="
echo "INFO  : $INFO_COUNT"
echo "WARN  : $WARN_COUNT"
echo "ERROR : $ERROR_COUNT"
