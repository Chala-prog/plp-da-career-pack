# Review of your three pinned repositories (re-checked on GitHub, 11 Dec 2026)

Pinned: **Capstone**, **A4 Student EDA & Board Report**, **QuickNotes System Design**.

## Scorecard
| Repo | Clear title + one-liner | Result with a number | Picture | Runs from clean clone | `.gitignore` | Verdict |
|---|---|---|---|---|---|---|
| Capstone | yes | yes (+1.5%, 25% = 70%, 344 customers) | yes | yes (`python run_all.py`) | **done** (blocks raw data, database, salt: tested) | Strong; remove stale files |
| A4 Student EDA & Board Report | yes | yes (r = 0.70, KES 71.8M, 85% from two products) | yes | yes | **done** | Strong; 2 small fixes left |
| QuickNotes | yes | partly (numbers are in `docs/`, not on the README's first screen) | no | **yes**: README now has run steps | n/a (no generated files) | Good; 3 small improvements left |

## A. Capstone: what is left
`.gitignore` is in and correct, and all stale files are gone. The only remaining item is the **dashboard link**: the new share link is `https://datastudio.google.com/s/qc5gYRzlBsY`; it must replace the old one in the README, executive summary, slides, visual report and Excel (`capstone_dashboard_link_update.zip` has all of them).

## B. A4: what is left
1. Delete the duplicate file `check_repo (1).py` (keep `check_repo.py`).
2. Add the live dashboard link to the README (it is only in `dashboard.md`): `**Live dashboard:** https://lookerstudio.google.com/reporting/0ba309f5-233e-4486-8cc6-c673a66defdd`
3. ~~Re-run the notebooks~~ **Not needed (verified 11 Dec):** 11 of 16 and 3 of 9 code cells have saved output; the other cells save charts to `figures/` and print nothing. (An earlier version of this review miscounted cells.)
4. Fill the About box (topics: `exploratory-data-analysis` `python` `pandas` `data-storytelling` `looker-studio`).

## C. QuickNotes: what is left (the README rewrite is done)
Done by you: run instructions, the note that JSONPlaceholder does not save data, project structure, links to the three design documents, a "What I Learned" section.
Still to do:
1. **Delete the three duplicate files in the repo root** (`api-design.md`, `architecture.md`, `data-model.md`); they are byte-for-byte copies of the ones in `docs/` and will drift apart.
2. **Add a "Design at a glance" block** with the key numbers near the top of the README (`06_fixes/quicknotes-system-design/README_insert.md`): recruiters read the README, not `docs/`.
3. Optional: screenshot of the running app saved as `docs/screenshot.png`.
All facts in the insert block were checked against the current documents: 4 tables; 8 endpoints; 200,000 DAU; about 40 / 200 reads per second; 180 GB/year.

## D. Profile repo
**Done (11 Dec 2026):** `Chala-prog/Chala-prog` exists and its README is identical to `06_fixes/Chala-prog/README.md`. Remaining: pin the three repos and check the profile in a private window.

## E. An honest note on the mix of pins
QuickNotes is a software-design project and an analyst hiring manager will read it less closely than your analytics work. The CV frames it as SQL schema design, indexing, API and load-estimation thinking. If one of A1-A3 is a SQL, statistics or dashboard project, it may serve the third pin better; keep QuickNotes if you also want to show breadth. Your call.
