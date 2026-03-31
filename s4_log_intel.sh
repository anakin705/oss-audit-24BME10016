#!/bin/bash
# =============================================================================
# Script 4: Multi-Log Intelligence Analyzer
# Author: [Your Name] | Course: Open Source Software | VITyarthi
# Chosen Software: Linux Kernel (GPL v2)
# Concepts Used: while-read loop, for loop, if-then-elif, counter variables,
#                $1/$2/$3 arguments, arrays, functions, grep, sort, uniq,
#                awk, tail, wc, input validation, do-while simulation
# Usage: ./s4_log_intel.sh <logfile> [keyword] [--summary-only]
# Example: ./s4_log_intel.sh /var/log/syslog error
#          ./s4_log_intel.sh test.log kernel --summary-only
# =============================================================================

# --- Arguments ---
LOGFILE="$1"
KEYWORD="${2:-error}"
MODE="${3:-full}"          # --summary-only skips line-by-line display

# --- Counters ---
TOTAL_LINES=0
MATCH_COUNT=0
WARNING_COUNT=0
ERROR_COUNT=0
INFO_COUNT=0

# --- Arrays to store last matching lines for multi-keyword display ---
LAST_MATCHES=()

# ============================================================
# Validate inputs with a retry-hint loop (do-while simulation)
# ============================================================
ATTEMPT=0
MAX_HINTS=1

if [ -z "$LOGFILE" ]; then
    echo ""
    echo "[!!] ERROR: No log file specified."
    echo "     Usage  : ./s4_log_intel.sh <logfile> [keyword] [--summary-only]"
    echo "     Example: ./s4_log_intel.sh /var/log/syslog error"
    echo ""
    echo "     To create a test log quickly:"
    echo "       echo -e 'INFO: kernel booting\nERROR: module failed to load\n"
    echo "       WARNING: low memory\nERROR: disk timeout\nINFO: service started' > test.log"
    echo "     Then run: ./s4_log_intel.sh test.log error"
    exit 1
fi

# Retry-hint loop (do-while style): runs exactly once if file missing
while [ $ATTEMPT -lt $MAX_HINTS ]; do
    ATTEMPT=$((ATTEMPT + 1))
    if [ ! -f "$LOGFILE" ]; then
        echo ""
        echo "[!!] ERROR: '$LOGFILE' not found."
        echo "     Hint  : Create a test log with:"
        echo "     echo -e 'INFO: started\\nERROR: fail\\nWARNING: mem\\nERROR: timeout' > test.log"
        echo "     Then run: ./s4_log_intel.sh test.log error"
        exit 1
    fi
done

if [ ! -s "$LOGFILE" ]; then
    echo "[!!] WARNING: '$LOGFILE' is empty. Nothing to analyse."
    exit 1
fi

# ============================================================
echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║          Multi-Log Intelligence Analyzer                    ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo "  Log File  : $LOGFILE"
echo "  Keyword   : '$KEYWORD' (case-insensitive)"
echo "  Mode      : $MODE"
echo "  Scan Time : $(date '+%d %B %Y %H:%M:%S')"
echo "──────────────────────────────────────────────────────────────"

# ============================================================
# Phase 1: Full pass — count categories with while-read loop
# ============================================================
while IFS= read -r LINE; do
    TOTAL_LINES=$((TOTAL_LINES + 1))

    # if-then-elif chain for severity classification
    if echo "$LINE" | grep -iq "^error\|[[:space:]]error\|ERROR"; then
        ERROR_COUNT=$((ERROR_COUNT + 1))
    elif echo "$LINE" | grep -iq "^warning\|[[:space:]]warning\|WARNING\|WARN"; then
        WARNING_COUNT=$((WARNING_COUNT + 1))
    elif echo "$LINE" | grep -iq "^info\|[[:space:]]info\|INFO"; then
        INFO_COUNT=$((INFO_COUNT + 1))
    fi

    # Count primary keyword matches
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        MATCH_COUNT=$((MATCH_COUNT + 1))
        # Keep last 5 matches in array
        LAST_MATCHES+=("$LINE")
        if [ ${#LAST_MATCHES[@]} -gt 5 ]; then
            LAST_MATCHES=("${LAST_MATCHES[@]:1}")
        fi
    fi

done < "$LOGFILE"

# ============================================================
# Phase 2: Top repeated lines (using sort + uniq + head)
# ============================================================
echo ""
echo "[ SEVERITY DISTRIBUTION ]"
printf "  %-15s %d lines\n" "ERROR:"   "$ERROR_COUNT"
printf "  %-15s %d lines\n" "WARNING:" "$WARNING_COUNT"
printf "  %-15s %d lines\n" "INFO:"    "$INFO_COUNT"
OTHER=$(( TOTAL_LINES - ERROR_COUNT - WARNING_COUNT - INFO_COUNT ))
printf "  %-15s %d lines\n" "Other/Raw:" "$OTHER"

echo ""
echo "[ KEYWORD ANALYSIS: '$KEYWORD' ]"
echo "  Total lines in file    : $TOTAL_LINES"
echo "  Lines matching keyword : $MATCH_COUNT"

# Percentage calculation with awk (avoids bash integer-only limits)
if [ "$TOTAL_LINES" -gt 0 ]; then
    PCT=$(awk "BEGIN {printf \"%.1f\", ($MATCH_COUNT/$TOTAL_LINES)*100}")
    echo "  Match rate             : ${PCT}%"
fi

echo ""
if [ "$MATCH_COUNT" -gt 0 ]; then
    if [ "$MODE" != "--summary-only" ]; then
        echo "[ LAST ${#LAST_MATCHES[@]} MATCHING LINES ]"
        for MATCH_LINE in "${LAST_MATCHES[@]}"; do
            echo "  >> $MATCH_LINE"
        done
        echo ""
    fi

    # Top 5 most-repeated matching lines
    echo "[ TOP 5 MOST REPEATED LINES CONTAINING '$KEYWORD' ]"
    grep -i "$KEYWORD" "$LOGFILE" | sort | uniq -c | sort -rn | head -5 | \
        awk '{count=$1; $1=""; printf "  (%dx) %s\n", count, $0}'
else
    echo "  No lines matched keyword '$KEYWORD'."
fi

echo ""
echo "[ FILE STATISTICS ]"
UNIQUE_LINES=$(sort -u "$LOGFILE" | wc -l)
echo "  Total lines  : $TOTAL_LINES"
echo "  Unique lines : $UNIQUE_LINES"
echo "  Duplicates   : $(( TOTAL_LINES - UNIQUE_LINES ))"
echo "  File size    : $(du -sh "$LOGFILE" | cut -f1)"

echo ""
echo "──────────────────────────────────────────────────────────────"
echo "  CONNECTION TO THE LINUX KERNEL"
echo "  The kernel writes to ring buffers readable via dmesg."
echo "  System logs in /var/log/syslog and /var/log/kern.log"
echo "  are produced by kernel subsystems and their drivers."
echo "  Log analysis is how engineers debug kernel panics, OOM"
echo "  events, driver failures, and security incidents."
echo "  The kernel's logging infrastructure is open source —"
echo "  you can read exactly what triggers every log line."
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""
