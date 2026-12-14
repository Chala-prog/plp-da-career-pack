# Review of your three pinned repositories (re-checked on GitHub, 13 Dec 2026)

Pinned: **Capstone**, **A4 Student EDA & Board Report**, **QuickNotes System Design**.

## Scorecard
| Repo | Clear title + one-liner | Result with a number | Picture | Runs from clean clone | `.gitignore` | Verdict |
|---|---|---|---|---|---|---|
| Capstone | yes | yes (+1.5%, 25% = 70%, 344 customers) | yes | yes (`python run_all.py`) | **done** (blocks raw data, database, salt: tested) | Strong; move report files |
| A4 Student EDA & Board Report | yes | yes (r = 0.70, KES 71.8M, 85% from two products) | yes | yes | **done** | Strong |
| QuickNotes | yes | partly (numbers are in `docs/`, not on the README's first screen) | no | **yes**: README now has run steps | n/a (no generated files) | Good |

## A. Capstone: done except the report files
`.gitignore`, stale-file clean-up and the new dashboard link in all text files are done. The 7 report files with the new link (PDF, slides, Excel, image) are in the career pack's `reports/` folder by mistake; `06_fixes/MOVE_REPORTS_TO_CAPSTONE.sh` moves them to the capstone.

## B. A4: done
`.gitignore` added, `check_repo (1).py` removed, live dashboard link in the README. Notebooks are fully executed (11/16 and 3/9 code cells have output; the rest save charts to `figures/`). Only the About box is left (`repo_about_boxes.md`).

## C. QuickNotes: done
README rewritten, the three root duplicates removed, "Design at a glance" block added and checked against the docs (4 tables, 8 endpoints, 200,000 DAU, about 40 / 200 reads per second, 180 GB/year). Only the About box is left; a screenshot (`docs/screenshot.png`) is optional.

## D. Profile repo: done
`Chala-prog/Chala-prog` is live. Still to do on the profile itself: display name and bio.

## E. An honest note on the mix of pins
QuickNotes is a software-design project and an analyst hiring manager will read it less closely than your analytics work. The CV frames it as SQL schema design, indexing, API and load-estimation thinking. If one of A1-A3 is a SQL, statistics or dashboard project, it may serve the third pin better; keep QuickNotes if you also want to show breadth. Your call.
