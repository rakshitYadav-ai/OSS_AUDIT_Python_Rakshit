# oss-audit-24BAI10078

**The Open Source Audit — Capstone Project**  
Course: Open Source Software (OSS NGMC)

| Field | Details |
|---|---|
| Student Name | Rakshit Yadav |
| Registration Number | 24BAI10078 |
| Chosen Software | Python Programming Language |
| License | PSF License (Python Software Foundation) |

---

## About This Project

This repository contains the shell scripts and supporting files for the Open Source Audit capstone project. The audit covers Python's origin story, its PSF license, its Linux footprint, the broader FOSS ecosystem it belongs to, and a critical comparison against its proprietary alternative (MATLAB).

The full written report is submitted separately as a PDF via the VITyarthi portal.

---

## Repository Structure

```
oss-audit-24BAI10078/
├── README.md
├── script1_system_identity.sh
├── script2_package_inspector.sh
├── script3_disk_auditor.sh
├── script4_log_analyzer.sh
└── script5_manifesto_generator.sh
```

---

## Script Descriptions

### Script 1 — System Identity Report (`script1_system_identity.sh`)
Displays a formatted welcome screen showing the Linux distribution name, kernel version, logged-in user, home directory, system uptime, current date/time, and the open-source license covering the OS.

**Key concepts:** Variables, command substitution `$()`, `echo` formatting, `uname`, `whoami`, `uptime`, `date`.

---

### Script 2 — FOSS Package Inspector (`script2_package_inspector.sh`)
Checks whether Python 3 is installed on the system, retrieves its version and license info using `dpkg` or `rpm`, and uses a `case` statement to print a philosophy note based on the package name.

**Key concepts:** `if-then-else`, `case` statement, `dpkg -l` / `rpm -qi`, pipe with `grep` and `awk`.

---

### Script 3 — Disk and Permission Auditor (`script3_disk_auditor.sh`)
Loops through a predefined list of important system directories and reports the permissions, owner/group, and disk usage of each. Also checks Python's specific installation directories.

**Key concepts:** Arrays, `for` loop, `[ -d ]` directory test, `ls -ld`, `du -sh`, `awk`, `cut`, `printf` for aligned output.

---

### Script 4 — Log File Analyzer (`script4_log_analyzer.sh`)
Reads a log file line by line, counts how many lines contain a keyword (default: "error"), retries if the file is empty, and prints a summary plus the last 5 matching lines.

**Usage:**
```bash
./script4_log_analyzer.sh /var/log/syslog error
./script4_log_analyzer.sh /var/log/auth.log warning
```

**Key concepts:** Positional parameters (`$1`, `$2`), `while IFS= read -r` loop, counter variables `$(( ))`, `if-then` inside loop, `grep -i`, `tail -5`, do-while retry pattern.

---

### Script 5 — Open Source Manifesto Generator (`script5_manifesto_generator.sh`)
Interactively asks the user three questions and composes a personalised open-source philosophy statement, saving it to a `.txt` file named after the current user.

**Key concepts:** `read -p` for interactive input, string concatenation, `>` and `>>` for file writing, `date` command, `cat` to display output, alias concept explained in comments.

---

## How to Run the Scripts on Linux

### Step 1 — Clone the repository
```bash
git clone https://github.com/<your-username>/oss-audit-24BAI10078.git
cd oss-audit-24BAI10078
```

### Step 2 — Make the scripts executable
```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
```

### Step 3 — Run each script

**Script 1:**
```bash
./script1_system_identity.sh
```

**Script 2:**
```bash
./script2_package_inspector.sh
```

**Script 3:**
```bash
./script3_disk_auditor.sh
```

**Script 4** (requires a log file path as argument):
```bash
./script4_log_analyzer.sh /var/log/syslog error
# or use any log file on your system:
./script4_log_analyzer.sh /var/log/auth.log failed
```

**Script 5:**
```bash
./script5_manifesto_generator.sh
# Follow the interactive prompts — a manifesto_<username>.txt file will be created.
```

---

## Dependencies

All scripts use standard Linux tools available on any modern distribution. No additional packages need to be installed to run them.

| Tool | Purpose | Available on |
|---|---|---|
| `bash` | Script interpreter | All Linux distros |
| `uname`, `whoami`, `uptime`, `date` | System info | All Linux distros |
| `lsb_release` | Distro name | Debian/Ubuntu (fallback via `/etc/os-release`) |
| `dpkg` | Package info | Debian/Ubuntu |
| `rpm` | Package info | RHEL/Fedora/CentOS |
| `python3` | Python version query | Must be installed separately |
| `ls`, `du`, `awk`, `cut`, `grep`, `tail` | File/text processing | All Linux distros |

To install Python 3 if not already present:
```bash
# Debian/Ubuntu
sudo apt update && sudo apt install python3

# Fedora/RHEL
sudo dnf install python3
```

---

## Notes

- Scripts 1–3 and 5 run without arguments.
- Script 4 requires at least one argument (the log file path). The keyword argument is optional and defaults to `"error"`.
- All scripts include inline comments explaining each section, as required by the course rubric.
- Scripts are compatible with bash 4.x and above.

---

*Submitted for Open Source Software (OSS NGMC) — VIT*
