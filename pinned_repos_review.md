# Review of your three pinned repositories (re-checked on GitHub, 11 Dec 2026)

Pinned: **Capstone**, **A4 Student EDA & Board Report**, **QuickNotes System Design**.

## Scorecard
| Repo | Clear title + one-liner | Result with a number | Picture | Runs from clean clone | `.gitignore` | Verdict |
|---|---|---|---|---|---|---|
| Capstone | yes | yes (+1.5%, 25% = 70%, 344 customers) | yes | yes (`python run_all.py`) | **done** (blocks raw data, database, salt: tested) | Strong; stale-file cleanup verified complete |
| A4 Student EDA & Board Report | yes | yes (r = 0.70, KES 71.8M, 85% from two products) | yes | yes | **done** | Strong; duplicate and dashboard link remain; notebook outputs incomplete |
| QuickNotes | yes | not on README first screen | no | **yes**: run steps and non-persistent API note are live | n/a (no generated files) | Good; duplicate design docs and summary block remain |

## A. Capstone: what is left
The `.gitignore` is in and correct. The stale-file cleanup is now reflected on GitHub: `presentation/`, `SYNC_TO_GITHUB.txt`, `dashboard/dashboard_preview.png`, `docs/06_executive_summary.*`, `notebooks/retail_analysis_walkthrough.ipynb`, `outputs/excel/`, old `sql/q*.sql`, and `src/step[1-5]_*.py` are absent. Current `sql/queries.sql` and `src/step0_get_data.py` remain.

## B. A4: what is left
The `.gitignore` is present, but the latest GitHub state still includes `check_repo (1).py` and the README has no live dashboard URL.
1. Delete `check_repo (1).py` (keep `check_repo.py`).
2. Add the live dashboard link under the README intro: `**Live dashboard:** https://lookerstudio.google.com/reporting/0ba309f5-233e-4486-8cc6-c673a66defdd`.
3. Re-run both notebooks and commit the saved outputs. Current GitHub snapshot has outputs in 11 of 16 code cells in `student_eda.ipynb` and 3 of 9 in `board_report.ipynb`: `jupyter nbconvert --to notebook --execute --inplace student_eda.ipynb board_report.ipynb`.
4. Fill the About box (topics: `exploratory-data-analysis` `python` `pandas` `data-storytelling` `looker-studio`).

## C. QuickNotes: what is left
The live README has run instructions, explains that JSONPlaceholder does not persist created notes, and links to the design docs. The additional design summary block is not present.
1. **Delete the three duplicate root files** (`api-design.md`, `architecture.md`, `data-model.md`). Their Git blob SHAs match the copies in `docs/`, so they are exact duplicates.
2. **Insert the "Design at a glance" block** from `06_fixes/quicknotes-system-design/README_insert.md` near the top of the README.
3. Optional: add a screenshot as `docs/screenshot.png` and link it from the README. No screenshot is currently listed in `docs/`.
The insert block summarizes the design docs: 4 tables; 8 endpoints; 200,000 DAU; about 40 / 200 reads per second; 180 GB/year.

## D. Career-pack cleanup
The career-pack root still contains 9 duplicate copies of files kept in numbered folders, plus two superseded QuickNotes drafts. The step 5 cleanup in `06_fixes/apply_fixes.sh` removes those copies; confirm the root is left with `README.md` and the numbered folders.

## E. Profile repo
`Chala-prog/Chala-prog` now exists and its README is live. Remaining: confirm the three selected repositories are pinned in the intended order and check the profile in a private window.

## F. An honest note on the mix of pins
QuickNotes is a software-design project and an analyst hiring manager will read it less closely than your analytics work. The CV frames it as SQL schema design, indexing, API and load-estimation thinking. If one of A1-A3 is a SQL, statistics or dashboard project, it may serve the third pin better; keep QuickNotes if you also want to show breadth. Your call.
