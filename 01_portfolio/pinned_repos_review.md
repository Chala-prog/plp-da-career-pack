# Review of your three pinned repositories (read on 10 Dec 2026)

Pinned: **Capstone**, **A4 Student EDA & Board Report**, **QuickNotes System Design**.

## Scorecard
| Repo | Clear title + one-liner | Result with a number | Picture in README | Runs from clean clone | Verdict |
|---|---|---|---|---|---|
| Capstone | yes | yes (+1.5%, 25% = 70%, 344 customers) | yes | yes (`python run_all.py`) | Strong: your lead project |
| A4 Student EDA & Board Report | yes | yes (r = 0.70, KES 71.8M, 85% from two products) | yes (board report image) | yes (documented seeds and commands) | Strong, 4 small fixes below |
| QuickNotes | partly | no number in README (the numbers are hidden in `docs/`) | no | broken "How to Run" | Content is good, README needs the replacement below |

## A. Capstone
Already complete. Remaining: add the repo "About" box (description, dashboard link, topics) and sync the latest files (see `SYNC_TO_GITHUB.txt` from the capstone pack).

## B. A4 Student EDA & Board Report: 4 small fixes
1. **Delete the duplicate file** `check_repo (1).py` (keep `check_repo.py` or move both to a `tools/` folder). Duplicates with "(1)" look careless.
2. **Add the live dashboard link to the README** (it is only in `dashboard.md`). Insert under the title: `**Live dashboard:** https://lookerstudio.google.com/reporting/0ba309f5-233e-4486-8cc6-c673a66defdd`
3. **Put the result before the table of requirements.** Move the "Final one-page board report" image and the 150-word Board Summary directly under the title; recruiters see the picture first and the requirements table (which is for your reviewer) lower down.
4. **Add a `.gitignore`** (`__pycache__/`, `.ipynb_checkpoints/`, `.DS_Store`) and the repo About box with topics: `exploratory-data-analysis` `python` `pandas` `data-storytelling` `looker-studio` `dashboard`.
Also: `student_eda.ipynb` and `board_report.ipynb` have only a few cells with saved outputs (11 of 45 and 3 of 23 code cells). Re-run them (`jupyter nbconvert --to notebook --execute --inplace ...`) and commit so GitHub shows the results without anyone running code.

## C. QuickNotes: replace the README
Problems in the current README:
- The "How to Run" section contains only a clone command, with the link syntax pasted inside the command, and no step that opens the app.
- No screenshot, and no numbers (the capacity figures and schema design are impressive but buried in `docs/`).
- It does not say the practice API does not save data (a reviewer who creates a note and reloads will think it is broken).

**Action:** copy `quicknotes_README_improved.md` over `README.md`, take a screenshot of the running app and save it as `docs/screenshot.png`, then fill the About box: description `System design and API integration for a notes service built for 1M daily users (PostgreSQL schema, REST API, JavaScript client)`; topics `system-design` `postgresql` `rest-api` `sql` `javascript` `database-design`.

## D. An honest note on the mix of pins
QuickNotes is a software-design project, and a data-analyst hiring manager will read it less closely than your analytics work. The improved README frames it as **SQL schema design, indexing, API and capacity thinking**, which are useful analyst-adjacent skills. If one of A1-A3 is a SQL, statistics or dashboard project, it may serve your target roles better in the third pin slot; keep QuickNotes pinned only if you want to show breadth or are also applying for data-engineering roles. Your call; the CV and profile are written so either choice works.
