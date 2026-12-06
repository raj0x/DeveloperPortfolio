#!/usr/bin/env bash
# Author: Raj Gupta
# Purpose: Collect the Linux machine profile and required command outputs.

set -euo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LINUX_DIR="$ROOT_DIR/Linux"
mkdir -p "$LINUX_DIR"

for command_name in lscpu free lsblk df ps uname; do
    if ! command -v "$command_name" >/dev/null 2>&1; then
        echo "Error: '$command_name' is not installed or unavailable." >&2
        exit 1
    fi
done

CPU_MODEL="$(lscpu | awk -F: '/^Model name:/ {sub(/^[[:space:]]+/, "", $2); print $2; exit}')"
PHYSICAL_CORES="$(lscpu | awk -F: '/^Core\(s\) per socket:/ {gsub(/[[:space:]]/, "", $2); cores=$2} /^Socket\(s\):/ {gsub(/[[:space:]]/, "", $2); sockets=$2} END {if (cores != "" && sockets != "") print cores*sockets; else print "Not available"}')"
LOGICAL_CPUS="$(nproc 2>/dev/null || echo 'Not available')"
RAM_TOTAL="$(free -h | awk '/^Mem:/ {print $2}')"
RAM_AVAILABLE="$(free -h | awk '/^Mem:/ {print $7}')"
OS_NAME="$(. /etc/os-release 2>/dev/null; printf '%s' "${PRETTY_NAME:-Unknown Linux distribution}")"
KERNEL_VERSION="$(uname -r)"
UNAME_FULL="$(uname -a)"
LSBLK_DETAILS="$(lsblk -o NAME,SIZE,TYPE,ROTA,MODEL,MOUNTPOINTS 2>/dev/null || lsblk)"
ROOT_SOURCE="$(findmnt -n -o SOURCE / 2>/dev/null || printf 'Not available')"
ROOT_USAGE="$(df -h / | awk 'NR==2 {print $2 " total, " $3 " used, " $4 " available"}')"
ROOT_DEVICE=""
ROOT_PARENT=""
ROTATIONAL=""
DISK_MODEL=""
DISK_SIZE=""

if [[ "$ROOT_SOURCE" == /dev/* ]] && command -v lsblk >/dev/null 2>&1; then
    ROOT_DEVICE="${ROOT_SOURCE%%\[*}"
    ROOT_PARENT="$(lsblk -no PKNAME "$ROOT_DEVICE" 2>/dev/null | head -n1 | tr -d '[:space:]' || true)"
    if [[ -n "$ROOT_PARENT" ]]; then
        ROOT_DEVICE="/dev/$ROOT_PARENT"
    fi
    ROTATIONAL="$(lsblk -ndo ROTA "$ROOT_DEVICE" 2>/dev/null | head -n1 | tr -d '[:space:]' || true)"
    DISK_MODEL="$(lsblk -ndo MODEL "$ROOT_DEVICE" 2>/dev/null | head -n1 | sed 's/^[[:space:]]*//;s/[[:space:]]*$//' || true)"
    DISK_SIZE="$(lsblk -ndo SIZE "$ROOT_DEVICE" 2>/dev/null | head -n1 | tr -d '[:space:]' || true)"
fi
case "$ROTATIONAL" in
    0) DISK_TYPE="SSD / non-rotational device" ;;
    1) DISK_TYPE="HDD / rotational device" ;;
    *) DISK_TYPE="Could not determine from Linux device metadata; inspect lsblk output below" ;;
esac

cat > "$LINUX_DIR/system_profile.md" <<EOF
# Linux System Profile

| Component | Specification |
|---|---|
| CPU model | ${CPU_MODEL:-Not reported by lscpu} |
| Number of physical cores | $PHYSICAL_CORES |
| Logical CPUs | $LOGICAL_CPUS |
| Total RAM | ${RAM_TOTAL:-Not available} |
| Available RAM | ${RAM_AVAILABLE:-Not available} |
| Primary storage device | ${ROOT_DEVICE:-$ROOT_SOURCE} |
| Primary storage size | ${DISK_SIZE:-$ROOT_USAGE} |
| Primary storage model | ${DISK_MODEL:-Not reported} |
| Primary storage type | $DISK_TYPE |
| Root filesystem usage | $ROOT_USAGE |
| Operating system | $OS_NAME |
| Kernel version | $KERNEL_VERSION |

> Note: These values describe the Linux environment where the commands were run. In WSL or a virtual machine, Linux may report virtualized hardware or storage. Do not treat an unknown disk type as confirmed SSD/HDD; inspect the device details or ask your instructor how to report a virtual disk.

### Full kernel/system identification (uname -a)

$UNAME_FULL

### Storage device details (lsblk)

~~~text
$LSBLK_DETAILS
~~~

## Binary Number Representation

### Decimal 75 to binary

~~~text
75 ÷ 2 = 37 remainder 1
37 ÷ 2 = 18 remainder 1
18 ÷ 2 =  9 remainder 0
 9 ÷ 2 =  4 remainder 1
 4 ÷ 2 =  2 remainder 0
 2 ÷ 2 =  1 remainder 0
 1 ÷ 2 =  0 remainder 1
~~~

Read the remainders from bottom to top: **75 = 1001011₂**.

### Binary 110101 to decimal

~~~text
1 × 2⁵ = 32
1 × 2⁴ = 16
0 × 2³ =  0
1 × 2² =  4
0 × 2¹ =  0
1 × 2⁰ =  1
Total = 53
~~~

Therefore, **110101₂ = 53₁₀**.

### Why computers use binary

Computers use binary because electronic circuits can reliably represent two states, such as ON and OFF, represented by 1 and 0.
EOF

{
    echo "DeveloperPortfolio - Linux command outputs"
    echo "Captured: $(date '+%Y-%m-%d %H:%M:%S %Z')"
    echo
    echo '===== ls -la ~ ====='
    ls -la "$HOME"
    echo
    echo '===== ps aux | head -10 ====='
    ps aux | head -10
    echo
    echo '===== df -h ====='
    df -h
    echo
    echo '===== free -h ====='
    free -h
} > "$LINUX_DIR/commands_output.txt"

echo "Created: Linux/system_profile.md"
echo "Created: Linux/commands_output.txt"
echo "Review the disk type carefully, especially if this is WSL or a virtual machine."
