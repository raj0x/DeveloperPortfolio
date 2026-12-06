#!/usr/bin/env bash
# Author: Raj Gupta
# Purpose: Display a concise system information report.

set -o pipefail

STUDENT_NAME="${STUDENT_NAME:-Raj Gupta}"
ROLL_NUMBER="${ROLL_NUMBER:-UPDATE_ROLL_NUMBER}"

if ! command -v lscpu >/dev/null 2>&1 || ! command -v free >/dev/null 2>&1; then
    echo "Error: this script requires lscpu and free. Run it in Linux/Ubuntu." >&2
    exit 1
fi

CPU_MODEL="$(lscpu | awk -F: '/^Model name:/ {sub(/^[[:space:]]+/, "", $2); print $2; exit}')"
CORE_COUNT="$(lscpu | awk -F: '/^Core\(s\) per socket:/ {gsub(/[[:space:]]/, "", $2); cores=$2} /^Socket\(s\):/ {gsub(/[[:space:]]/, "", $2); sockets=$2} END {if (cores != "" && sockets != "") print cores*sockets; else print "Not available"}')"
MEMORY_TOTAL="$(free -h | awk '/^Mem:/ {print $2}')"
MEMORY_USED="$(free -h | awk '/^Mem:/ {print $3}')"
CURRENT_DATE="$(date '+%Y-%m-%d')"

printf '%s\n' "=========================================="
printf 'Student: %s\n' "$STUDENT_NAME"
printf 'Roll Number: %s\n' "$ROLL_NUMBER"
printf 'Date: %s\n' "$CURRENT_DATE"
printf '%s\n' "=========================================="
printf 'CPU Model: %s\n' "${CPU_MODEL:-Not available}"
printf 'Number of Cores: %s\n' "$CORE_COUNT"
printf 'Total Memory: %s\n' "${MEMORY_TOTAL:-Not available}"
printf 'Used Memory: %s\n' "${MEMORY_USED:-Not available}"
printf '\nTop 3 processes by CPU usage:\n'
ps -eo pid,comm,%cpu --sort=-%cpu | awk 'NR > 1 {print}' | head -n 3
printf '\n%s\n' "Report generated successfully."
