#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 <path_to_access.log>"
    exit 1
fi

LOG_FILE=$1

#top 5 IP add
echo "--- Top 5 IP Addresses ---"
awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 5
echo ""

#top 5 most requested path
echo "--- Top 5 most requested path ---"
awk '{print $7}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 5
echo ""

#top 5 most received status code
echo "--- Top 5 most received status code ---"
awk '{print $9}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 5
echo ""

#top 5 user agents
echo "--- Top 5 user agents ---"
awk -F'"' '{print $6}' "$LOG_FILE" | sort | uniq -c | sort -rn | head -n 5
echo ""
