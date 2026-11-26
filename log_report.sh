#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
echo "Usage: $0 <path_to_logfile>" >&2
exit 1
fi

LOG_FILE="$1"

if [ ! -f "$LOG_FILE" ]; then
echo "Error: File '$LOG_FILE' not found." >&2
exit 1
fi

total_requests=$(wc -l < "$LOG_FILE")
errors_404=$(awk '$9 == 404 || $(NF-1) == 404 { count++ } END { print count + 0 }' "$LOG_FILE")

echo "Log Report for: $LOG_FILE"
echo "Total Requests: $total_requests"
echo "404 Errors    : $errors_404"
echo ""
echo "Top 3 IP Addresses:"
awk '{ print $1 }' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 3 | awk '{ printf "  %s (%d requests)\n", $2, $1 }'
