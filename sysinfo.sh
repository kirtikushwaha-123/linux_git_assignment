#!/usr/bin/env bash
set -euo pipefail

OUTPUT_FILE="sysinfo_$(date +%F).txt"

{
echo "=========================================="
echo "System Information Report"
echo "=========================================="
echo "Hostname      : $(hostname)"
echo "Date & Time   : $(date '+%Y-%m-%d %H:%M:%S %Z')"
echo "Logged-in User: ${USER:-$(whoami)}"
echo ""

echo "--- Disk Usage (/) ---"
df -h /
echo ""

echo "--- Memory Usage ---"
free -h
echo ""

echo "--- Top 5 Processes by Memory ---"
ps -eo pid,comm,%mem,%cpu --sort=-%mem | head -n 6
echo "=========================================="
} | tee "$OUTPUT_FILE"
