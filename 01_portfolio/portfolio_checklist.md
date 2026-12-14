# Portfolio checklist

## Status board (verified on GitHub, 13 Dec 2026)
| Item | Status | Evidence / what is left |
|---|---|---|
| Profile repo `Chala-prog/Chala-prog` | **Done** | Page renders the README; 3 repos pinned (capstone, QuickNotes, A4) |
| Capstone `.gitignore`; stale files removed | **Done** | 0 stale files tracked; `.gitignore` blocks raw data, database and salt |
| A4 `.gitignore`; duplicate file; dashboard link | **Done** | `check_repo (1).py` removed; live link in README |
| A4 notebook outputs | **Done (verified)** | 11/16 and 3/9 code cells have saved output; the others save charts to `figures/` |
| QuickNotes README; root duplicates; design block | **Done** | Root has no duplicate `.md`; "Design at a glance" in README |
| Career-pack root clean | **Done** | No duplicate files at the root |
| `reports/` folder in the career pack | **Fix**: 7 capstone files uploaded here by mistake | `06_fixes/MOVE_REPORTS_TO_CAPSTONE.sh` moves them to the capstone and removes the folder |
| Capstone PDFs, slides, Excel carry the new dashboard link | **Fix**: still the old link | same script as above |
| Repo About descriptions and topics (4 repos) | **To do** | `01_portfolio/repo_about_boxes.md` (paste-ready) |
| Profile name and bio | **To do** | same file, section 1 |
| LinkedIn headline and post (proof) | **To do** (cannot be verified from GitHub) | `03_linkedin/linkedin_evidence.md` |
| Mock interview and reflection | **To do** (must describe a real interview) | `05_mock_interview/` |
| Written interview answers | **Done** | `04_interview/README.md` |

# Task 1 - Portfolio: make every repo recruiter-ready, then pin three

Recruiters give a repo about 30 seconds. They look at: the **one-line summary**, a **result with a number**, a **picture**, and whether it **runs**. Everything below serves those four things.

## A. Repo-by-repo README audit (A1-A5 + capstone)
Open each repository on GitHub and tick every box. Use `assignment_readme_template.md` (same folder) to fix gaps.

| Check | A1 | A2 | A3 | A4 | A5 | Capstone |
|---|---|---|---|---|---|---|
| Title says what it is (not "assignment 3") | | | | | | done |
| One-line summary with the business question | | | | | | done |
| Headline result with a number | | | | | | done (+1.5%, 25% = 70%, 344 customers) |
| At least one chart or screenshot in the README | | | | | | done |
| Data source, licence and date accessed | | | | | | done |
| Tools/skills list | | | | | | done |
| How to run (3-5 commands) works from a clean clone | | | | | | done (`python run_all.py`) |
| Folder structure explained | | | | | | done |
| Limitations stated honestly | | | | | | done |
| No raw/sensitive data, passwords or API keys committed | | | | | | `.gitignore` in place |
| Repo "About" box filled: description, website, topics | | | | | | do this |

**Repo "About" box (right side of the repo page > gear icon).** Add a one-line description, the dashboard/website link, and 5-8 topics. For the capstone:
- Description: `Retail analytics: RFM segmentation, SQL + Python analysis and Looker Studio dashboard on 1.07M transactions (UCI Online Retail II)`
- Website: `https://datastudio.google.com/s/qc5gYRzlBsY`
- Topics: `data-analytics` `python` `sql` `pandas` `rfm-analysis` `customer-segmentation` `looker-studio` `sqlite`

## B. Pinned repositories (decided)
**Pinned:** (1) capstone, (2) `plp-da-a4-student-eda-and-board-report`, (3) `quicknotes-system-design`. Order them in that sequence. See `pinned_repos_review.md` for the fixes each repo still needs, and `quicknotes_README_improved.md` for a drop-in README.

### How the choice was scored (use for any future swap)
To change pins: https://github.com/Chala-prog > **Customize your pins** > tick up to 6 > drag to order. Score each candidate out of 5:
| Criterion | Question |
|---|---|
| Shows different skills from the capstone | e.g. pure SQL, or visualisation, or statistics, rather than a second RFM project |
| Has a clear result | Can you state a number in one sentence? |
| Reproducible | Does it run from a clean clone? |
| Clean | Readable code, no stray files, README complete |
| Relevant to the roles you apply for | Matches the job adverts' keywords (SQL, Python, Excel, dashboards) |

## C. Profile polish (status 13 Dec 2026)
- [ ] Profile photo, **display name** and **bio** (`Junior Data Analyst | Python · SQL · pandas · Data Visualisation`): name and bio are empty, see `repo_about_boxes.md`
- [x] LinkedIn link on the profile
- [x] Special profile README repo `Chala-prog/Chala-prog` created and published
- [x] `plp-da-career-pack` public with this pack's contents
- [x] No empty or unfinished repos pinned (3 pinned, all complete)
- [ ] Repo About descriptions and topics (4 repos): see `repo_about_boxes.md`

## D. Final test (do this last)
Open your profile in a **private/incognito window** (what a recruiter sees). Can someone understand who you are, what you built and where to click in 30 seconds? Click every link.
- [x] Profile README renders and the three pinned repos show (checked 13 Dec)
- [ ] Name and bio show; About descriptions show on each repo
- [ ] LinkedIn profile and post open from the evidence page
