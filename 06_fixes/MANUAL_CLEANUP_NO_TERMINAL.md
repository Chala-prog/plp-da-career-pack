# Clean-up without installing anything (browser only)

Use this if you cannot run `apply_fixes.sh`. There are two ways: **A) a terminal inside your browser (GitHub Codespaces)**, best for repos with many files; **B) clicking in GitHub**, fine for small repos. Do them in the order below. Each repo takes about 3 minutes.

## What is left to fix (re-checked 11 Dec 2026)
| Repo | Current status and remaining fix |
|---|---|
| Capstone | Cleanup complete; no stale paths from the script list remain |
| A4 | delete `check_repo (1).py`, add the dashboard link, rerun notebooks (outputs currently in 11/16 and 3/9 code cells), fill About box |
| QuickNotes | delete 3 byte-identical root copies of `docs/*.md`; insert the "Design at a glance" block; screenshot optional |
| Career pack (`plp-da-career-pack`) | delete 9 duplicate root files and 2 superseded drafts |
| Profile repo | **done**; verify pins and profile links in a private window |

---
## A) Browser terminal (GitHub Codespaces)
Free accounts get monthly Codespaces hours, which is plenty for this.
1. Open the repo on GitHub > green **Code** button > **Codespaces** tab > **Create codespace on main**. Wait for the editor to load (about 1 minute).
2. In the **Terminal** panel at the bottom, paste the block for that repo, press Enter, and read the output.
3. When finished: https://github.com/codespaces > the **...** next to the codespace > **Delete** (it stops using your free hours).

### Capstone (`plp-capstone-retail-and-E-commerce-performance-chala-wakshuma`)
```bash
git rm -r -q --ignore-unmatch 'sql/q[0-9]*_*.sql' 'src/step[1-5]_*.py' \
  docs/06_executive_summary.md docs/06_executive_summary.docx docs/06_executive_summary.pdf \
  presentation dashboard/dashboard_preview.png notebooks/retail_analysis_walkthrough.ipynb \
  outputs/excel SYNC_TO_GITHUB.txt
git status --short | head -30        # check: only deletions; sql/queries.sql and src/step0_get_data.py must NOT be listed
git commit -m "Remove stale files from earlier versions" && git push
```
### Career pack (`plp-da-career-pack`)
```bash
git rm -q --ignore-unmatch apply_fixes.sh hiring_manager_lens.md linkedin_evidence.md live_notes_sheet.md \
  number_to_code_map.md README_insert.md cv_data_analytics_projects.docx pinned_repos_review.md portfolio_checklist.md \
  01_portfolio/quicknotes_README_improved.md 06_fixes/quicknotes-system-design/README.md
git commit -m "Remove duplicate root files and outdated drafts" && git push
```
(The correct copies stay inside the numbered folders. The root `README.md` stays.)

---
## B) Click-only (small repos)

**To delete a file in GitHub:** open the file > the **...** menu (top right of the file view) > **Delete file** > scroll down > **Commit changes**.

### A4 (`plp-da-a4-student-eda-and-board-report`)
1. Delete `check_repo (1).py` (keep `check_repo.py`).
2. Open `README.md` > pencil icon. Under the sentence "Two engagements in one repository..." add a blank line and this line, then commit:
   `**Live dashboard:** https://lookerstudio.google.com/reporting/0ba309f5-233e-4486-8cc6-c673a66defdd`

### QuickNotes (`quicknotes-system-design`)
1. Delete the three files in the **root** (not in `docs/`): `api-design.md`, `architecture.md`, `data-model.md`. (They are identical copies of `docs/*.md`; the README links already point to `docs/`.)
2. Open `README.md` > pencil icon. Find the heading `## API client`. On the blank line **above** it, paste the whole text of `06_fixes/quicknotes-system-design/README_insert.md` (the "Design at a glance" table). Click **Preview** to check, then commit.
3. Optional: **Add file > Upload files**, put a screenshot of the running app in `docs/` named `screenshot.png`, and add `![QuickNotes screenshot](docs/screenshot.png)` under the title.

### Career pack (`plp-da-career-pack`) via clicks
Delete these 11 files (each: open > **...** > **Delete file** > commit; you can delete several and commit each time):
`apply_fixes.sh`, `hiring_manager_lens.md`, `linkedin_evidence.md`, `live_notes_sheet.md`, `number_to_code_map.md`, `README_insert.md`, `cv_data_analytics_projects.docx`, `pinned_repos_review.md`, `portfolio_checklist.md` (all at the **root**), plus `01_portfolio/quicknotes_README_improved.md` and `06_fixes/quicknotes-system-design/README.md`.

---
## Check when finished (private window)
- [x] Capstone: stale script targets are absent; `sql/queries.sql` and `run_all.py` remain.
- [ ] A4: remove `check_repo (1).py`, add dashboard URL, refresh notebook outputs, and fill About box.
- [ ] QuickNotes: remove the three duplicate root docs; add "Design at a glance" to README; optional screenshot.
- [ ] Career pack: remove 9 duplicate root files and 2 superseded drafts; retain README and numbered folders.
- [ ] Profile page shows your README and the 3 pinned repos.
Then update the "Status board" in `01_portfolio/portfolio_checklist.md`.
