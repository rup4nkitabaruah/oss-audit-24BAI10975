# OSS Audit — Git
**Student:** Rupankita Baruah
**Roll Number:** 24BAI10975
**Course:** Open Source Software
**Chosen Software:** Git (License: GNU GPL v2)

---

## About This Project
A structured audit of Git — the open source distributed version
control system created by Linus Torvalds in 2005.

---

## Scripts

| Script | File | Purpose |
|--------|------|---------|
| 1 | scripts/script1_system_report.sh | Shows system info and OS details |
| 2 | scripts/script2_package_inspector.sh | Checks if Git is installed |
| 3 | scripts/script3_disk_auditor.sh | Audits directory permissions |
| 4 | scripts/script4_log_analyzer.sh | Scans log files for keywords |
| 5 | scripts/script5_manifesto.sh | Generates OSS philosophy file |

---

## How to Run

### Step 1 — Clone this repo
```bash
git clone https://github.com/rup4nkitabaruah/oss-audit-24BAI10975
cd oss-audit-24BAI10975
```

### Step 2 — Make scripts executable
```bash
chmod +x scripts/*.sh
```

### Step 3 — Run each script
```bash
./scripts/script1_system_report.sh
./scripts/script2_package_inspector.sh
./scripts/script3_disk_auditor.sh
./scripts/script4_log_analyzer.sh /var/log/system.log error
./scripts/script5_manifesto.sh
```

---

## Dependencies
- bash (pre-installed on Mac and Linux)
- git, awk, grep, du, uname


