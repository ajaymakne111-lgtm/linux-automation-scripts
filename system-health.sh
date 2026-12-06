#!/bin/bash

echo "===== SYSTEM HEALTH REPORT ====="

echo "Hostname:"
hostname

echo ""
echo "Uptime:"
uptime

echo ""
echo "Memory:"
free -h

echo ""
echo "Disk:"
df -h

echo ""
echo "CPU:"
top -bn1 | grep "load average"

echo ""
echo "Top Processes:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head
