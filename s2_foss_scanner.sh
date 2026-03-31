#!/bin/bash
# =============================================================================
# Script 2: FOSS Ecosystem Scanner
# Author: [Your Name] | Course: Open Source Software | VITyarthi
# Chosen Software: Linux Kernel (GPL v2)
# Concepts Used: if-then-elif-else, case statement, for loop, arrays,
#                dpkg/rpm/command -v, pipe with grep, function definitions
# =============================================================================

# --- Array of core FOSS packages to scan ---
PACKAGES=("git" "python3" "curl" "vim" "gcc")
PRIMARY="linux-image-$(uname -r 2>/dev/null)"   # The kernel package itself

# --- Helper function: detect package manager and check installation ---
check_package() {
    local pkg="$1"
    local status="NOT FOUND"
    local version="N/A"
    local license="N/A"

    if command -v dpkg &>/dev/null; then
        if dpkg -l "$pkg" 2>/dev/null | grep -q "^ii"; then
            status="INSTALLED"
            version=$(dpkg -s "$pkg" 2>/dev/null | grep '^Version' | awk '{print $2}')
        fi

    elif command -v rpm &>/dev/null; then
        if rpm -q "$pkg" &>/dev/null; then
            status="INSTALLED"
            version=$(rpm -q --queryformat '%{VERSION}' "$pkg" 2>/dev/null)
        fi

    else
        # Git Bash / minimal env — fall back to command -v
        if command -v "$pkg" &>/dev/null; then
            status="AVAILABLE (via PATH)"
            version=$("$pkg" --version 2>/dev/null | head -1 | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -1)
        fi
    fi

    echo "$status|$version"
}

# --- Helper function: print GPL compatibility note ---
license_note() {
    local pkg="$1"
    case "$pkg" in
        git)
            echo "GPL v2 — Same license as the Linux kernel. Copyleft: derivatives must stay free."
            ;;
        python3|python)
            echo "PSF License — Permissive. Compatible with GPL. Use freely in commercial work."
            ;;
        curl)
            echo "MIT/curl License — Permissive. No copyleft obligations."
            ;;
        vim)
            echo "Vim License (GPL-compatible) — Free to use; charityware: encourage donations."
            ;;
        gcc)
            echo "GPL v3 with Runtime Exception — Compiler is free; compiled output is your own."
            ;;
        *)
            echo "Open source — check SPDX identifier for exact freedoms."
            ;;
    esac
}

# ============================================================
echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║          FOSS Ecosystem Scanner — Multi-Package Audit        ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""

# --- Detect package manager once, display it ---
if command -v dpkg &>/dev/null; then
    PKG_MGR="dpkg/apt (Debian family)"
elif command -v rpm &>/dev/null; then
    PKG_MGR="rpm/dnf (Red Hat family)"
else
    PKG_MGR="Git Bash / minimal env (using PATH fallback)"
fi
echo "  Package Manager Detected : $PKG_MGR"
echo "  Scan Date                : $(date '+%d %B %Y %H:%M')"
echo ""
printf "%-14s %-16s %-14s %-40s\n" "Package" "Status" "Version" "License Note"
printf "%-14s %-16s %-14s %-40s\n" "-------" "------" "-------" "------------"

# --- for loop: iterate through each package in the array ---
for PKG in "${PACKAGES[@]}"; do
    RESULT=$(check_package "$PKG")
    STATUS=$(echo "$RESULT" | cut -d'|' -f1)
    VERSION=$(echo "$RESULT" | cut -d'|' -f2)
    LIC=$(license_note "$PKG")

    # Colour-like prefix based on status
    if [ "$STATUS" = "INSTALLED" ] || [[ "$STATUS" == AVAILABLE* ]]; then
        MARKER="[OK]"
    else
        MARKER="[--]"
    fi

    printf "%s %-10s %-16s %-14s %-40s\n" "$MARKER" "$PKG" "$STATUS" "${VERSION:-N/A}" "$LIC"
done

echo ""
echo "──────────────────────────────────────────────────────────────"
echo "  ECOSYSTEM PHILOSOPHY — Why These Tools Exist Together"
echo "──────────────────────────────────────────────────────────────"

# --- case: in-depth philosophy for chosen primary software ---
CHOSEN="linux-kernel"
case "$CHOSEN" in
    linux-kernel)
        echo ""
        echo "  THE LINUX KERNEL (1991 — Present)"
        echo "  Linus Torvalds, a Finnish student, posted a message to a Usenet"
        echo "  newsgroup: 'I'm doing a free operating system — just a hobby, won't"
        echo "  be big and professional like GNU.' He was wrong in the best possible way."
        echo ""
        echo "  The kernel is now maintained by ~4,300 developers from 500+ companies."
        echo "  It runs every Android phone, 96% of the world's top web servers,"
        echo "  and all 500 of the world's fastest supercomputers."
        echo ""
        echo "  The GPL v2 was a deliberate, principled choice. Torvalds wanted to"
        echo "  ensure that anyone who modified the kernel and distributed it had to"
        echo "  share those modifications back. Not out of charity — out of fairness."
        echo "  If you benefit from the commons, you contribute to the commons."
        ;;
esac

echo ""
echo "  ALL OF THE ABOVE TOOLS ARE PART OF THE LINUX ECOSYSTEM:"
echo "   • gcc      — the compiler that builds the kernel itself"
echo "   • git      — born when the kernel team lost access to a proprietary VCS"
echo "   • python3  — the scripting language of most Linux system automation"
echo "   • curl     — how Linux systems fetch packages, talk to APIs, and update"
echo "   • vim      — the text editor present on virtually every Linux server"
echo ""
echo "  None of these tools are accidents. Each one filled a gap the"
echo "  open-source community refused to leave to proprietary vendors."
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""
