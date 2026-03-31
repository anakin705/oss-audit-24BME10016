#!/bin/bash
# =============================================================================
# Script 3: Filesystem Permission & Integrity Auditor
# Author: [Your Name] | Course: Open Source Software | VITyarthi
# Chosen Software: Linux Kernel (GPL v2)
# Concepts Used: for loop, arrays, if-then-else, while loop,
#                ls, du, awk, cut, find, permission scoring
# =============================================================================

# --- Directories to audit (works on both Git Bash and native Linux) ---
SYSTEM_DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/share/doc")
# --- Kernel-related paths (will gracefully skip if not present) ---
KERNEL_DIRS=("/boot" "/lib/modules" "/proc" "/sys")
# --- User config paths ---
USER_DIRS=("$HOME" "$HOME/.config" "$HOME/.ssh" "$HOME/.gitconfig")

# --- Security scoring: track dirs with world-write permissions ---
RISKY_COUNT=0
TOTAL_CHECKED=0

# --- Function: evaluate a single path and print a formatted row ---
audit_path() {
    local PATH_IN="$1"
    local LABEL="$2"

    if [ -d "$PATH_IN" ]; then
        local PERMS OWNER SIZE RISK
        PERMS=$(ls -ld "$PATH_IN" 2>/dev/null | awk '{print $1}')
        OWNER=$(ls -ld "$PATH_IN" 2>/dev/null | awk '{print $3":"$4}')
        SIZE=$(du -sh "$PATH_IN" 2>/dev/null | cut -f1)
        SIZE="${SIZE:-N/A}"

        # Flag world-writable directories (last 'w' in permissions string)
        if echo "$PERMS" | grep -q '.\{8\}w'; then
            RISK="⚠ WORLD-WRITE"
            RISKY_COUNT=$((RISKY_COUNT + 1))
        else
            RISK="OK"
        fi

        TOTAL_CHECKED=$((TOTAL_CHECKED + 1))
        printf "  %-28s %-12s %-12s %-8s %s\n" \
            "$PATH_IN" "$PERMS" "$OWNER" "$SIZE" "[$RISK]"

    elif [ -f "$PATH_IN" ]; then
        local PERMS OWNER SIZE
        PERMS=$(ls -l "$PATH_IN" 2>/dev/null | awk '{print $1}')
        OWNER=$(ls -l "$PATH_IN" 2>/dev/null | awk '{print $3":"$4}')
        SIZE=$(du -sh "$PATH_IN" 2>/dev/null | cut -f1)
        SIZE="${SIZE:-N/A}"
        TOTAL_CHECKED=$((TOTAL_CHECKED + 1))
        printf "  %-28s %-12s %-12s %-8s %s\n" \
            "$PATH_IN" "$PERMS" "$OWNER" "$SIZE" "[FILE-OK]"
    else
        printf "  %-28s %-12s\n" "$PATH_IN" "[does not exist]"
    fi
}

# ============================================================
echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║      Filesystem Permission & Integrity Auditor              ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""

# --- Section 1: System directories ---
echo "[ SYSTEM DIRECTORIES ]"
printf "  %-28s %-12s %-12s %-8s %s\n" "Path" "Permissions" "Owner:Group" "Size" "Status"
printf "  %-28s %-12s %-12s %-8s %s\n" "----" "-----------" "-----------" "----" "------"
for DIR in "${SYSTEM_DIRS[@]}"; do
    audit_path "$DIR" "system"
done

echo ""
echo "[ KERNEL & SYSTEM INTERFACE PATHS ]"
printf "  %-28s %-12s %-12s %-8s %s\n" "Path" "Permissions" "Owner:Group" "Size" "Status"
printf "  %-28s %-12s %-12s %-8s %s\n" "----" "-----------" "-----------" "----" "------"
for DIR in "${KERNEL_DIRS[@]}"; do
    audit_path "$DIR" "kernel"
done

echo ""
echo "[ USER CONFIGURATION PATHS ]"
printf "  %-28s %-12s %-12s %-8s %s\n" "Path" "Permissions" "Owner:Group" "Size" "Status"
printf "  %-28s %-12s %-12s %-8s %s\n" "----" "-----------" "-----------" "----" "------"
for PATH_ITEM in "${USER_DIRS[@]}"; do
    audit_path "$PATH_ITEM" "user"
done

echo ""
echo "──────────────────────────────────────────────────────────────"
echo "  SECURITY SUMMARY"
echo "──────────────────────────────────────────────────────────────"
echo "  Total paths checked : $TOTAL_CHECKED"
echo "  World-writable dirs : $RISKY_COUNT"
if [ "$RISKY_COUNT" -gt 0 ]; then
    echo "  ⚠  WARNING: World-writable directories allow any user to"
    echo "     create, modify, or delete files — a significant security risk."
    echo "     Fix with: chmod o-w <directory>"
else
    echo "  ✓  No world-writable directories found in the scanned paths."
fi

echo ""
echo "──────────────────────────────────────────────────────────────"
echo "  SETUID BINARY SCAN (top 10)"
echo "  [SUID binaries run with the file owner's privileges — root abuse risk]"
echo "──────────────────────────────────────────────────────────────"
SUID_BINS=$(find /usr/bin /usr/sbin /bin /sbin -perm -4000 2>/dev/null | head -10)
if [ -n "$SUID_BINS" ]; then
    SUID_COUNT=$(echo "$SUID_BINS" | wc -l)
    echo "  Found $SUID_COUNT SUID binaries (showing up to 10):"
    # while-read loop to process each binary
    echo "$SUID_BINS" | while IFS= read -r BIN; do
        printf "  %-40s %s\n" "$BIN" "$(ls -l "$BIN" 2>/dev/null | awk '{print $1, $3}')"
    done
else
    echo "  No SUID binaries found in standard dirs (or scan not applicable here)."
fi

echo ""
echo "──────────────────────────────────────────────────────────────"
echo "  CONNECTION TO THE LINUX KERNEL"
echo "  The kernel is the authority over ALL of these permissions."
echo "  When you call ls -l, the kernel enforces what you can see."
echo "  When you run chmod, you're making a syscall the kernel processes."
echo "  Open source means: the code enforcing these rules is readable"
echo "  by anyone. You can audit the auditor."
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""
