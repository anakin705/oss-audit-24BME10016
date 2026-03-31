#!/bin/bash
# =============================================================================
# Script 5: Open Source Constitution Builder
# Author: [Your Name] | Course: Open Source Software | VITyarthi
# Chosen Software: Linux Kernel (GPL v2)
# Concepts Used: read for user input, arrays, for loop, while loop,
#                string concatenation, writing to file with > and >>,
#                date, whoami, functions, aliases (demonstrated in comments),
#                case statement for licence selector, input validation
# =============================================================================

# --- Alias concept (demonstrated; aliases are defined at runtime in a shell session) ---
# alias build='./s5_constitution.sh'   → then type: build
# alias oss='cd ~/oss-audit && ls'     → quick nav shortcut
# These are shell shortcuts baked into ~/.bashrc or ~/.bash_profile

# --- Output file ---
OUTPUT_FILE="constitution_$(whoami)_$(date +%Y%m%d).txt"

# --- Collect preferred licence via case ---
choose_licence() {
    echo ""
    echo "  Which licence represents your philosophy?"
    echo "  1) GPL v2  — Strong copyleft, Linus Torvalds' choice"
    echo "  2) GPL v3  — Copyleft with anti-tivoisation clause"
    echo "  3) MIT     — Permissive: maximum freedom, no copyleft"
    echo "  4) Apache 2.0 — Permissive with patent protection"
    echo "  5) AGPL v3 — Copyleft that extends to network services"
    read -p "  Enter choice (1-5): " CHOICE

    case "$CHOICE" in
        1) CHOSEN_LIC="GNU General Public License v2 (GPL v2)"
           LIC_REASON="You believe that software freedom must be preserved in all derivatives. If someone builds on your work, they must keep it free." ;;
        2) CHOSEN_LIC="GNU General Public License v3 (GPL v3)"
           LIC_REASON="You want copyleft plus protection against DRM/hardware lock-in — no device manufacturer can ship your code and lock users out of modifying it." ;;
        3) CHOSEN_LIC="MIT License"
           LIC_REASON="You believe maximum permissiveness accelerates adoption. You want your code in the hands of as many people as possible, with no strings attached." ;;
        4) CHOSEN_LIC="Apache License 2.0"
           LIC_REASON="You want permissive sharing with explicit patent protection — contributors cannot later sue users for infringing patents in their contributions." ;;
        5) CHOSEN_LIC="GNU Affero General Public License v3 (AGPL v3)"
           LIC_REASON="You believe copyleft must extend to software run as a service. If someone uses your code to serve users over a network, they must share the source." ;;
        *) CHOSEN_LIC="Unknown / Custom Licence"
           LIC_REASON="Your licence philosophy is your own." ;;
    esac
}

# --- Input validation function ---
require_input() {
    local PROMPT="$1"
    local VARNAME="$2"
    local INPUT=""
    while [ -z "$INPUT" ]; do
        read -p "  $PROMPT " INPUT
        if [ -z "$INPUT" ]; then
            echo "  [!] This field cannot be empty. Please try again."
        fi
    done
    eval "$VARNAME=\"$INPUT\""
}

# ============================================================
echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║       Open Source Constitution Builder                     ║"
echo "║       Define your principles. Write them down. Keep them.  ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""
echo "  You will answer 6 questions."
echo "  Your answers will be woven into a personal open-source"
echo "  philosophy document and saved to: $OUTPUT_FILE"
echo ""

# --- Gather user input with validation ---
require_input "1. Your full name:" NAME
require_input "2. Name one FOSS tool you use most often:" TOOL
require_input "3. One word: what does 'freedom' mean to you in software?" FREEDOM
require_input "4. Name something you would build and release openly:" BUILD
require_input "5. Name a community, movement, or project you admire:" COMMUNITY
require_input "6. Complete this: 'Proprietary software is a problem because...'" PROBLEM

# --- Licence chooser ---
choose_licence

DATE=$(date '+%d %B %Y')
AUTHOR=$(whoami)

# ============================================================
# Write the constitution with > and >>
# ============================================================
echo "════════════════════════════════════════════════════════════════" > "$OUTPUT_FILE"
echo "  MY OPEN SOURCE CONSTITUTION" >> "$OUTPUT_FILE"
echo "  Author    : $NAME  (@$AUTHOR)" >> "$OUTPUT_FILE"
echo "  Generated : $DATE" >> "$OUTPUT_FILE"
echo "  Licence I stand behind: $CHOSEN_LIC" >> "$OUTPUT_FILE"
echo "════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "── ARTICLE I: ON TOOLS AND DEPENDENCE ──────────────────────" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# String concatenation: build paragraph from inputs
echo "Every day I rely on $TOOL — a tool built in the open and" >> "$OUTPUT_FILE"
echo "shared freely by people who never asked to be paid for sharing." >> "$OUTPUT_FILE"
echo "That tool exists because someone chose transparency over" >> "$OUTPUT_FILE"
echo "secrecy. I choose not to take that for granted." >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "── ARTICLE II: ON FREEDOM ──────────────────────────────────" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "To me, freedom in software means $FREEDOM." >> "$OUTPUT_FILE"
echo "The GNU Project defines four freedoms: to run, to study," >> "$OUTPUT_FILE"
echo "to redistribute, and to distribute modified versions." >> "$OUTPUT_FILE"
echo "These are not preferences. They are prerequisites for" >> "$OUTPUT_FILE"
echo "a technology ecosystem that serves people rather than" >> "$OUTPUT_FILE"
echo "extracting value from them." >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "── ARTICLE III: ON WHAT I WILL BUILD ───────────────────────" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "I intend to build $BUILD and release it freely." >> "$OUTPUT_FILE"
echo "Not because I must — but because the greatest software ever" >> "$OUTPUT_FILE"
echo "written was not locked behind a paywall. Linus Torvalds did" >> "$OUTPUT_FILE"
echo "not sell Linux. He posted it to a mailing list in 1991 and" >> "$OUTPUT_FILE"
echo "wrote: 'I'm doing a free operating system — just a hobby,'" >> "$OUTPUT_FILE"
echo "That hobby now runs the internet, every supercomputer on" >> "$OUTPUT_FILE"
echo "earth, and the phone in your pocket." >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "── ARTICLE IV: ON COMMUNITY ────────────────────────────────" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "I draw inspiration from $COMMUNITY." >> "$OUTPUT_FILE"
echo "Open source is proof that people will collaborate across" >> "$OUTPUT_FILE"
echo "borders, time zones, and institutions for something they" >> "$OUTPUT_FILE"
echo "believe in — without contracts, mandates, or salaries." >> "$OUTPUT_FILE"
echo "Eric S. Raymond wrote: 'Given enough eyeballs, all bugs" >> "$OUTPUT_FILE"
echo "are shallow.' Community is the security model." >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "── ARTICLE V: ON PROPRIETARY SOFTWARE ──────────────────────" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "Proprietary software is a problem because $PROBLEM." >> "$OUTPUT_FILE"
echo "Control over software is control over the people who use it." >> "$OUTPUT_FILE"
echo "When the source is closed, you cannot verify what it does," >> "$OUTPUT_FILE"
echo "cannot fix what it breaks, cannot share what it provides." >> "$OUTPUT_FILE"
echo "The LibreOffice story showed what happens when a corporation" >> "$OUTPUT_FILE"
echo "acquires community work and treats it as an asset: the" >> "$OUTPUT_FILE"
echo "community leaves. Community cannot be owned." >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "── ARTICLE VI: LICENCE DECLARATION ─────────────────────────" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "I choose the $CHOSEN_LIC for my work." >> "$OUTPUT_FILE"
echo "$LIC_REASON" >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "── COMMITMENT ───────────────────────────────────────────────" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "I, $NAME, commit to building in the open when I can," >> "$OUTPUT_FILE"
echo "contributing back when I benefit, and advocating for" >> "$OUTPUT_FILE"
echo "software freedom in every professional context I enter." >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "  Signed: $NAME | $DATE" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"

# --- Display result ---
echo ""
echo "[✓] Constitution saved to: $OUTPUT_FILE"
echo ""
echo "--- YOUR OPEN SOURCE CONSTITUTION ---"
cat "$OUTPUT_FILE"
echo ""
echo "╚══════════════════════════════════════════════════════════════╝"
