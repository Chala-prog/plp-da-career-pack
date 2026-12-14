# 06_fixes: portfolio fix scripts

**Status (13 Dec 2026):** `apply_fixes.sh` has been applied (repos are clean). One job remains: `MOVE_REPORTS_TO_CAPSTONE.sh` (see below). Kept for reproducibility.

## `MOVE_REPORTS_TO_CAPSTONE.sh` (run from the root of your local clone, after `git pull`)
```bash
DRY_RUN=1 bash 06_fixes/MOVE_REPORTS_TO_CAPSTONE.sh   # preview
bash 06_fixes/MOVE_REPORTS_TO_CAPSTONE.sh             # apply and push
```
The 7 capstone report files with the new dashboard link (`executive_summary.pdf/.docx`, `slides.pdf/.pptx`, `visual_report.pdf`, `stakeholder_summary.xlsx`, `dashboard.png`) were uploaded to this repo instead of the capstone. The script copies them to the capstone, then deletes `reports/` here.

# Earlier fixes (already applied)

Verified on GitHub: profile repo live; `.gitignore` in capstone and A4; capstone stale files removed. This script does what is **still** open and never overwrites your own text. **It needs no Python**, so it works in Git Bash on Windows (an earlier version used `python3`, which often fails on Windows and stopped the run after step 1).

| Repo | What the script does |
|---|---|
| `plp-capstone-retail-and-E-commerce-performance-chala-wakshuma` | replaces the old dashboard link in text files with `https://datastudio.google.com/s/qc5gYRzlBsY` (PDFs/PPTX/XLSX: upload `capstone_dashboard_link_update.zip`) |
| `plp-da-a4-student-eda-and-board-report` | deletes `check_repo (1).py`; adds the live dashboard link under the intro (notebooks need no change) |
| `quicknotes-system-design` | deletes the three root duplicates of `docs/*.md`; inserts the "Design at a glance" block before the first section |
| `Chala-prog` (profile) | updates the dashboard link only |
| `plp-da-career-pack` (this repo) | deletes the duplicate root files and the two obsolete QuickNotes drafts; updates the link |

## Run
**Full step-by-step guide (install Git, sign in, run, verify, troubleshoot): [`HOW_TO_RUN_APPLY_FIXES.md`](HOW_TO_RUN_APPLY_FIXES.md).** Short version:
```bash
gh auth login                                  # once (or use a personal access token)
DRY_RUN=1 bash 06_fixes/apply_fixes.sh         # 1) preview: commits locally, pushes nothing
bash 06_fixes/apply_fixes.sh                   # 2) apply and push
```
Each step runs on its own and a summary lists any step that failed. If one fails, send me the message printed above the "FAILED" line.

**No terminal?** Use [`MANUAL_CLEANUP_NO_TERMINAL.md`](MANUAL_CLEANUP_NO_TERMINAL.md).

## Capstone: upload the regenerated reports (the link is inside these files)
Unzip `capstone_dashboard_link_update.zip` and upload its files into the capstone repo with the same folder names (GitHub > **Add file > Upload files**, choose the files, commit). It contains the text files with the new link and these binaries: `reports/executive_summary.pdf/.docx`, `reports/slides.pdf/.pptx`, `reports/visual_report.pdf`, `reports/stakeholder_summary.xlsx`, `reports/dashboard.png`.

## Still manual
- Optional screenshot of QuickNotes running as `docs/screenshot.png` (re-run the script to link it).
- Repo About boxes and topics; pins; check everything in a private window.
