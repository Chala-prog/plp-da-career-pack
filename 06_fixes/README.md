# 06_fixes: apply the remaining fixes to your other repositories

Already done by you (verified 11 Dec 2026): `.gitignore` in the capstone and A4; QuickNotes README rewritten. This script does what is **still** open and never overwrites your own text.

| Repo | What the script does |
|---|---|
| `plp-capstone-retail-and-E-commerce-performance-chala-wakshuma` | deletes stale files from earlier versions (`presentation/`, `SYNC_TO_GITHUB.txt`, old `docs/06_*`, etc.) |
| `plp-da-a4-student-eda-and-board-report` | deletes `check_repo (1).py`; adds the live dashboard link under the intro |
| `quicknotes-system-design` | deletes the three root duplicates of `docs/*.md`; inserts a "Design at a glance" block (numbers checked against your docs) before the first section |
| `Chala-prog` (profile) | already live; the script leaves it unchanged unless the README differs |
| `plp-da-career-pack` (this repo) | deletes the 9 duplicate files at the repo root and the two superseded QuickNotes drafts |

## Run
```bash
gh auth login                                  # once (or use a personal access token)
DRY_RUN=1 bash 06_fixes/apply_fixes.sh         # 1) preview: commits locally, pushes nothing
bash 06_fixes/apply_fixes.sh                   # 2) apply and push
```
**No terminal?** Use [`MANUAL_CLEANUP_NO_TERMINAL.md`](MANUAL_CLEANUP_NO_TERMINAL.md): the same fixes by clicking in GitHub.

## Still manual
- Optional screenshot of QuickNotes running, saved in that repo as `docs/screenshot.png` (re-run the script to link it).
- Re-run the two A4 notebooks so outputs are saved: `jupyter nbconvert --to notebook --execute --inplace student_eda.ipynb board_report.ipynb`.
- Repo About boxes and topics; pins; check everything in a private window.
