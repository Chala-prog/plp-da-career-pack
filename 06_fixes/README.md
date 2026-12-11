# 06_fixes: remaining portfolio cleanup

Live GitHub check (11 Dec 2026): capstone stale-file cleanup and both `.gitignore` files are complete; the profile repo and README exist. The script changes are only partly reflected remotely: A4, QuickNotes, and career-pack cleanup remain. This script does not overwrite your README text; review the gaps below before running it again.

| Repo | What the script does |
|---|---|
| `plp-capstone-retail-and-E-commerce-performance-chala-wakshuma` | cleanup is complete; no further stale paths from the script list were found |
| `plp-da-a4-student-eda-and-board-report` | still needs `check_repo (1).py` deleted and the live dashboard link added; notebook outputs are incomplete (11/16 and 3/9 code cells) |
| `quicknotes-system-design` | still has three byte-identical root copies of `docs/*.md`; README needs the "Design at a glance" block |
| `Chala-prog` (profile) | repo and README are live; verify pins and profile links manually |
| `plp-da-career-pack` (this repo) | 9 duplicate root files and two superseded QuickNotes drafts remain; step 5 removes them |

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
- A4 notebook output refresh (current GitHub outputs: 11/16 and 3/9 code cells).
- Fill each pinned repo's About box and topics; verify pin order and links in a private window.
- LinkedIn post proof and mock-interview reflection remain personal follow-ups.
