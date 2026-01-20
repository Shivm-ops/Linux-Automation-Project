#!/bin/bash

echo "--- Disk Usage Monitoring ---"
# 'df -h' shows disk space in human-readable format (GB/MB)
df -h | grep "^/dev" 

echo ""
echo "--- File Permission Check ---"
echo "Enter a filename to check its permissions:"
read filename

if [ -f "$filename" ]; then
    # 'ls -l' lists file details including permissions
    ls -l $filename
else
    echo "File does not exist."
fi
