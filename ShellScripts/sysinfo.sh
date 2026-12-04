#!/bin/bash
# Author: Neerav Manav
# Description: Prints a system information report

NAME="Neerav Manav"
ROLL="2601730009"

echo "=================================================="
echo " System Report | $NAME | Roll No: $ROLL"
echo " Date: $(date)"
echo "=================================================="
echo
echo "--- CPU ---"
echo "Model        : $(lscpu | awk -F: '/^Model name/ {sub(/^[ \t]+/, "", $2); print $2; exit}')"
echo "Cores/socket : $(lscpu | awk -F: '/^Core\(s\) per socket/ {gsub(/ /, "", $2); print $2}')"
echo "Logical CPUs : $(nproc)"
echo
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total        : " $2 "\nUsed         : " $3}'
echo
echo "--- Top 3 Processes by CPU ---"
echo "%CPU   PID   COMMAND"
ps -eo %cpu,pid,comm --no-headers | sort -k1 -nr | head -n 3
echo
echo "=================================================="
echo "Report generated successfully."
