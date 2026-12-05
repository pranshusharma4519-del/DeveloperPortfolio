#!/bin/bash
# Author: Pranshu Sharma
# Purpose: Print a formatted system information report

NAME="Pranshu Sharma"
ROLL="2601010025"

echo "=============================================="
echo "Name: $NAME | Roll No: $ROLL | Date: $(date)"
echo "=============================================="

echo
echo "------ CPU INFORMATION ------"
echo "Model: $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2}')"
echo "Cores: $(lscpu | awk '/^CPU\(s\):/ {print $2}')"

echo
echo "------ MEMORY INFORMATION ------"
free -h | awk '/^Mem:/ {print "Total: " $2; print "Used:  " $3}'

echo
echo "------ TOP 3 PROCESSES BY CPU ------"
echo "PID   COMMAND          %CPU"
ps -eo pid,comm,%cpu | tail -n +2 | sort -k3 -nr | head -3

echo
echo "Report generated successfully."
