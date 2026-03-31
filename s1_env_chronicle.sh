#!/bin/bash
# =============================================================================
# Script 1: Environment Chronicle
# Author: [Your Name] | Course: Open Source Software | VITyarthi
# Chosen Software: Linux Kernel (GPL v2)
# Concepts Used: Variables, echo, command substitution $(), arrays,
#                formatted output, arithmetic, conditional display
# =============================================================================

# --- Student & software identity ---
STUDENT_NAME="[Your Name]"
REG_NO="[Your Reg No]"
SOFTWARE_CHOICE="Linux Kernel"
SOFTWARE_LICENSE="GNU General Public License v2 (GPL v2)"
SOFTWARE_AUTHOR="Linus Torvalds"
RELEASE_YEAR="1991"

# --- Gather system information via command substitution ---
HOSTNAME=$(hostname 2>/dev/null || echo "unknown")
KERNEL=$(uname -r 2>/dev/null || echo "unknown")
ARCH=$(uname -m 2>/dev/null || echo "unknown")
OS_NAME=$(uname -s 2>/dev/null || echo "unknown")
CURRENT_USER=$(whoami 2>/dev/null || echo "unknown")
HOME_DIR="${HOME:-unknown}"
SHELL_NAME=$(basename "${SHELL:-unknown}")
SHELL_VERSION=$("${SHELL:-bash}" --version 2>/dev/null | head -1 | awk '{print $4}' || echo "unknown")
DATETIME=$(date '+%d %B %Y  %H:%M:%S' 2>/dev/null || echo "unknown")
UPTIME_STR=$(uptime -p 2>/dev/null || uptime 2>/dev/null | sed 's/.*up /up /' | cut -d',' -f1 || echo "unknown")
CPU_CORES=$(nproc 2>/dev/null || grep -c ^processor /proc/cpuinfo 2>/dev/null || echo "?")
LOAD_AVG=$(uptime 2>/dev/null | awk -F'load average:' '{print $2}' | xargs || echo "N/A")

# --- Detect distro across Git Bash / Linux ---
if command -v lsb_release &>/dev/null; then
    DISTRO=$(lsb_release -ds 2>/dev/null)
elif [ -f /etc/os-release ]; then
    DISTRO=$(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')
else
    DISTRO="$OS_NAME (lsb_release unavailable)"
fi

# --- Detect available memory (Linux only, graceful skip on Git Bash) ---
if [ -f /proc/meminfo ]; then
    MEM_TOTAL=$(awk '/MemTotal/{printf "%.0f MB", $2/1024}' /proc/meminfo)
    MEM_FREE=$(awk '/MemAvailable/{printf "%.0f MB", $2/1024}' /proc/meminfo)
    MEM_LINE="  Memory    : ${MEM_TOTAL} total  |  ${MEM_FREE} available"
else
    MEM_LINE="  Memory    : N/A (not available in this environment)"
fi

# --- Array of fun open-source facts to display randomly ---
FACTS=(
    "Git was written by Linus Torvalds in just 10 days (April 2005)."
    "Linux powers ~96% of the world's top 1 million web servers."
    "The GPL v2 ensures modified versions must also remain free."
    "Over 15,000 developers have contributed to the Linux kernel."
    "Android, the world's most used OS, is built on the Linux kernel."
    "The term 'open source' was coined at a strategy meeting in 1998."
)
# Pick a pseudo-random fact using seconds as seed
FACT_INDEX=$(( $(date +%S) % ${#FACTS[@]} ))
SELECTED_FACT="${FACTS[$FACT_INDEX]}"

# --- Banner ---
echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║          Open Source Audit — Environment Chronicle          ║"
echo "╠══════════════════════════════════════════════════════════════╣"
printf "║  %-28s %-30s  ║\n" "Student :" "$STUDENT_NAME"
printf "║  %-28s %-30s  ║\n" "Reg No  :" "$REG_NO"
printf "║  %-28s %-30s  ║\n" "Software:" "$SOFTWARE_CHOICE"
printf "║  %-28s %-30s  ║\n" "License :" "$SOFTWARE_LICENSE"
echo "╠══════════════════════════════════════════════════════════════╣"
echo "║                   [ SYSTEM SNAPSHOT ]                       ║"
echo "╠══════════════════════════════════════════════════════════════╣"
printf "║  %-28s %-30s  ║\n" "Hostname  :" "$HOSTNAME"
printf "║  %-28s %-30s  ║\n" "OS / Distro :" "$DISTRO"
printf "║  %-28s %-30s  ║\n" "Kernel  :" "$KERNEL"
printf "║  %-28s %-30s  ║\n" "Arch    :" "$ARCH"
printf "║  %-28s %-30s  ║\n" "CPU Cores :" "$CPU_CORES"
printf "║  %-28s %-30s  ║\n" "User    :" "$CURRENT_USER"
printf "║  %-28s %-30s  ║\n" "Home Dir  :" "$HOME_DIR"
printf "║  %-28s %-30s  ║\n" "Shell   :" "$SHELL_NAME v$SHELL_VERSION"
printf "║  %-28s %-30s  ║\n" "Uptime  :" "$UPTIME_STR"
printf "║  %-28s %-30s  ║\n" "Load Avg  :" "$LOAD_AVG"
echo "$MEM_LINE"
printf "║  %-28s %-30s  ║\n" "Date/Time :" "$DATETIME"
echo "╠══════════════════════════════════════════════════════════════╣"
echo "║                  [ GPL v2 — YOUR RIGHTS ]                   ║"
echo "╠══════════════════════════════════════════════════════════════╣"
echo "║  This system runs Linux — ${SOFTWARE_AUTHOR}, ${RELEASE_YEAR}                   ║"
echo "║  GPL v2 guarantees four freedoms:                           ║"
echo "║    0. Freedom to RUN the software for any purpose           ║"
echo "║    1. Freedom to STUDY and modify the source code           ║"
echo "║    2. Freedom to REDISTRIBUTE copies                        ║"
echo "║    3. Freedom to DISTRIBUTE your modified versions          ║"
echo "╠══════════════════════════════════════════════════════════════╣"
echo "║  [ Open Source Fact of the Moment ]"
echo "║  >> $SELECTED_FACT"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""
