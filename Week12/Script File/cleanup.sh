#!/bin/bash
# cleanup.sh - deletes .log files older than 7 days
# Usage: ./cleanup.sh <folder>

LOG_DIR=$1

# Error check 1: did the user give a folder?
if [ -z "$LOG_DIR" ]; then
    echo "ERROR: please give a folder. Example: ./cleanup.sh ~/testlogs"
    exit 1
fi

# Error check 2: does the folder exist?
if [ ! -d "$LOG_DIR" ]; then
    echo "ERROR: folder '$LOG_DIR' does not exist"
    exit 2
fi

echo "Cleaning $LOG_DIR ..."

# Find .log files older than 7 days, print their names, then delete them
if find "$LOG_DIR" -type f -name "*.log" -mtime +7 -print -delete; then
    echo "Cleanup completed."
else
    echo "ERROR: something went wrong during cleanup"
    exit 3
fi
