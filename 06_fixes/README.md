# 06_fixes: ready-to-apply fixes for your other repositories

These files are copied into your repos by one script, so you do not have to edit each by hand.

| Repo | Fix |
|---|---|
| `plp-capstone-retail-and-E-commerce-performance-chala-wakshuma` | `.gitignore` is now on GitHub; check/remove stale files from earlier versions if still present |
| `plp-da-a4-student-eda-and-board-report` | `.gitignore` is now on GitHub; remaining planned fixes: delete `check_repo (1).py` and add the live dashboard link to the README |
| `quicknotes-system-design` | replace README (results first, working "how to run", design decisions); optional screenshot |
| `Chala-prog` (profile repo) | profile README (**create the repo on GitHub first**: https://github.com/new, name exactly `Chala-prog`, Public, tick "Add a README") |

## Run
```bash
gh auth login                                  # once (or use a personal access token)
DRY_RUN=1 bash 06_fixes/apply_fixes.sh         # 1) check what would change (nothing is pushed)
bash 06_fixes/apply_fixes.sh                   # 2) apply and push
```
Windows: run in **Git Bash**. Afterwards open each repo in a private window and tick the Status board in `01_portfolio/portfolio_checklist.md`.

## Still manual (the script cannot do these)
- Take a screenshot of QuickNotes running and save it in that repo as `docs/screenshot.png`, then re-run the script.
- Re-run the two A4 notebooks so their outputs are saved: `jupyter nbconvert --to notebook --execute --inplace student_eda.ipynb board_report.ipynb`.
- Add each repo's About description and topics (see `01_portfolio/pinned_repos_review.md`).
- Pin the three repos on your profile and check them in a private window.
