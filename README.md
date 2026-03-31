# 🐧 The Open Source Audit — Linux Kernel

> OSS NGMC Capstone Project | VITyarthi | Open Source Software Course

---

## 👤 Student Details

| Field | Details |
|---|---|
| **Student Name** | [Your Name] |
| **Registration Number** | [Your Reg No] |
| **Slot** | [Your Slot] |
| **Date of Submission** | March 2026 |

---

## 🖥️ Chosen Software

**Software:** Linux Kernel  
**License:** GNU General Public License v2 (GPL v2)  
**Category:** Operating System Kernel  
**Official Site:** https://kernel.org  

> *"I'm doing a (free) operating system — just a hobby, won't be big and professional like GNU."*  
> — Linus Torvalds, August 25, 1991

The Linux kernel is the most influential open-source software ever created. Torvalds posted it to a Usenet newsgroup as a student project. Today it powers 96% of the world's top web servers, all 500 of the world's fastest supercomputers, every Android phone, and most of the cloud infrastructure the internet runs on. It is maintained by approximately 4,300 developers from 500+ companies, and its GPL v2 licence — a deliberate, principled choice — ensures that all derivatives must remain free.

---

## 💻 Environment

Scripts were developed and tested on **Windows 11 using Git Bash** and validated on **Ubuntu (WSL2)**. All scripts are written to be fully compatible with both environments through graceful fallbacks.

| Detail | Value |
|---|---|
| Shell | GNU Bash (Git Bash / native Linux) |
| Tested on | Windows 11 + Git Bash 2.x, Ubuntu 22.04 WSL2 |
| Compatible with | Ubuntu, Debian, Kali Linux, Fedora, macOS (with coreutils) |

---

## 📁 Repository Structure

```
oss-audit-[rollnumber]/
│
├── s1_env_chronicle.sh        # Script 1: Environment Chronicle
├── s2_foss_scanner.sh         # Script 2: FOSS Ecosystem Scanner
├── s3_permission_auditor.sh   # Script 3: Permission & Integrity Auditor
├── s4_log_intel.sh            # Script 4: Multi-Log Intelligence Analyzer
├── s5_constitution.sh         # Script 5: Open Source Constitution Builder
└── README.md                  # This file
```

---

## 📜 Script Descriptions

### Script 1 — Environment Chronicle (`s1_env_chronicle.sh`)
A rich system identity report that goes beyond a basic snapshot. Displays hostname, OS/distro, kernel version, architecture, CPU core count, memory usage (where available), shell version, uptime, load average, and a rotating open-source fact drawn from an array using time-based pseudo-randomness. Explains all four GPL v2 freedoms and connects the OS itself to the software being audited.

**Concepts used:** Variables, `echo`, command substitution `$()`, arrays, formatted `printf`, arithmetic `$(())`, `uname`, `whoami`, `hostname`, `date`, `nproc`, `/proc/meminfo`, conditional display with `if-else`

---

### Script 2 — FOSS Ecosystem Scanner (`s2_foss_scanner.sh`)
Scans an array of five core FOSS packages (`git`, `python3`, `curl`, `vim`, `gcc`) rather than a single package. Uses a reusable shell function to check each package against `dpkg`, `rpm`, or `command -v` depending on the environment. A `for` loop iterates the array, and a `case` statement maps each package to its SPDX licence. Explains why each of these tools is part of the Linux ecosystem.

**Concepts used:** Arrays, `for` loop, `case` statement, `if-then-elif-else`, function definitions, `dpkg -s`, `rpm -qi`, `command -v`, pipe with `grep`, formatted `printf`

---

### Script 3 — Permission & Integrity Auditor (`s3_permission_auditor.sh`)
Audits three categories of paths: system directories, kernel interface paths (`/boot`, `/proc`, `/sys`), and user config paths (`~/.ssh`, `~/.gitconfig`). Tracks a security score: world-writable directories are flagged. A SUID binary scan uses `find` piped into a `while-read` loop to list potentially privileged binaries. Connects file permissions directly to the kernel's role as permission enforcer.

**Concepts used:** `for` loop, arrays, `if-then-else`, `while IFS= read -r`, function definitions, `ls -ld`, `du -sh`, `awk`, `cut`, `find -perm`, permission string parsing, counter variables

---

### Script 4 — Multi-Log Intelligence Analyzer (`s4_log_intel.sh`)
A significantly enhanced log analyzer that goes beyond single-keyword counting. Reads the log file once in a `while-read` loop and simultaneously classifies every line into ERROR / WARNING / INFO / Other using `if-elif` chains, populates a rolling 5-element array of recent matches, and computes a match-rate percentage with `awk`. A second pass using `sort | uniq -c | sort -rn | head -5` finds the most repeated matching lines. Accepts three arguments: log file, keyword (default: `error`), and optional `--summary-only` mode.

**Concepts used:** `while IFS= read -r`, `for` loop, `if-then-elif`, counter variables, arrays, `$1`/`$2`/`$3` arguments, `grep -i`, `sort`, `uniq -c`, `tail`, `wc -l`, `awk`, input validation, do-while simulation

**Usage:**
```bash
# Create a test log on Git Bash or Linux:
echo -e "INFO: kernel booting\nERROR: module failed\nWARNING: low memory\nERROR: disk timeout" > test.log
./s4_log_intel.sh test.log error

# Summary only:
./s4_log_intel.sh test.log error --summary-only

# On Linux with a real log:
./s4_log_intel.sh /var/log/syslog kernel
```

---

### Script 5 — Open Source Constitution Builder (`s5_constitution.sh`)
An interactive document generator that asks six validated questions and an interactive licence selector (GPL v2, GPL v3, MIT, Apache 2.0, AGPL v3). A `case` statement maps the licence choice to a philosophy explanation. All answers are woven into a multi-article personal constitution document written to a timestamped file using `>` and `>>`. Input validation uses a `while` loop to reject empty responses. The alias concept is demonstrated with commented examples.

**Concepts used:** `read -p`, `while` loop for input validation, `case` statement, function definitions, string concatenation, `>` (create) and `>>` (append) file redirection, `date`, `whoami`, `cat`, arrays for alias examples

---

## ⚙️ Dependencies

### On Git Bash (Windows)
All scripts work out of the box with Git for Windows. No extra installation required.
- Download: https://git-scm.com/download/win
- Select **"Use Git Bash as default shell"** during installation

### On Linux (Ubuntu/Debian)
```bash
sudo apt update
sudo apt install git lsb-release coreutils grep gawk findutils
```

---

## 🚀 How to Run

### Step 1 — Make scripts executable
```bash
chmod +x s1_env_chronicle.sh s2_foss_scanner.sh s3_permission_auditor.sh s4_log_intel.sh s5_constitution.sh
```

### Step 2 — Run each script
```bash
# Script 1: Environment Chronicle
./s1_env_chronicle.sh

# Script 2: FOSS Ecosystem Scanner
./s2_foss_scanner.sh

# Script 3: Permission & Integrity Auditor
./s3_permission_auditor.sh

# Script 4: Log Intelligence Analyzer
echo -e "INFO: ok\nERROR: module fail\nERROR: timeout\nWARNING: low disk\nINFO: reboot" > test.log
./s4_log_intel.sh test.log error
./s4_log_intel.sh test.log error --summary-only

# Script 5: Constitution Builder (interactive)
./s5_constitution.sh
```

---

## 🧠 Shell Concepts Coverage

| Concept | Script(s) |
|---|---|
| Variables & command substitution `$()` | 1, 2, 3, 4, 5 |
| Arrays & array iteration | 1, 2, 3, 4 |
| `if-then-elif-else` conditional logic | 1, 2, 3, 4, 5 |
| `case` statement | 2, 5 |
| `for` loop | 2, 3, 4 |
| `while IFS= read -r` loop | 3, 4 |
| Input validation `while` loop | 5 |
| Do-while simulation | 4 |
| Function definitions | 2, 3, 5 |
| Counter variables & arithmetic `$(())` | 1, 4 |
| Command-line arguments `$1`, `$2`, `$3` | 4 |
| `read -p` for interactive user input | 5 |
| File writing with `>` and `>>` | 5 |
| `grep`, `awk`, `cut`, `tail`, `wc` | 2, 3, 4 |
| `sort`, `uniq -c` for frequency analysis | 4 |
| `find -perm` for SUID scanning | 3 |
| Aliases (concept demonstrated in comments) | 5 |
| Formatted output with `printf` | 1, 2, 3 |
| Pseudo-random selection from array | 1 |

---

## 📚 Key Learning

Through this project I understood:
- Why Linus Torvalds chose the GPL v2 — not just as a licence, but as a statement that the kernel's openness must propagate to all derivatives
- How the Linux kernel relates to every other tool in this project: `gcc` compiles it, `git` tracks its changes, the kernel enforces the permissions `s3` audits, and its own logging system is what `s4` analyzes
- How the LibreOffice/OpenOffice.org case demonstrates that open source licensing and open source governance are not the same thing — a lesson the Linux kernel's own governance model (MAINTAINERS file, subsystem trees, Linus as BDFL) was designed to address
- How shell scripting is itself an open-source tradition: Bash, the GNU coreutils (`ls`, `grep`, `awk`, `du`), and the entire toolchain used here are GPL-licensed

---

## 🔗 References

- Linux Kernel Official: https://kernel.org
- GPL v2 Licence Text: https://spdx.org/licenses/GPL-2.0-only.html
- The Document Foundation (LibreOffice): https://documentfoundation.org
- GNU Project — Four Freedoms: https://gnu.org/philosophy/free-sw.html
- The Cathedral and the Bazaar: https://catb.org/~esr/writings/cathedral-bazaar/
- GNU Bash Manual: https://gnu.org/software/bash/manual

---

*"Given enough eyeballs, all bugs are shallow."* — Eric S. Raymond, The Cathedral and the Bazaar  
*"Software is like sex: it's better when it's free."* — Linus Torvalds
