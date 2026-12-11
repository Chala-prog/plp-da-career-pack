# Portfolio checklist

## Status board (re-checked on GitHub, 11 Dec 2026)
| Item | Status | What is left | How |
|---|---|---|---|
| Profile repo `Chala-prog/Chala-prog` | **Done**: repo exists and README is live | Pin the 3 repos in the chosen order; verify in a private window | Profile page > Customize your pins |
| Capstone `.gitignore` and cleanup | **Done** (ignore rules verified; stale tracked files are now absent) | No remaining repository cleanup identified | n/a |
| A4 `.gitignore` | **Done** | Delete `check_repo (1).py`; add dashboard URL; rerun notebooks (outputs saved in 11/16 and 3/9 code cells); fill About box | script step 2 / manual guide, then run notebooks |
| QuickNotes README | Run instructions and API persistence caveat are live; summary block still missing | Delete 3 byte-identical root copies of `docs/*.md`; insert "Design at a glance"; optional screenshot | script step 3 or manual guide |
| Career-pack repo clean-up | **Still present:** 9 duplicate files at the root and 2 superseded QuickNotes drafts | Delete the duplicates and drafts; keep the canonical copies in numbered folders | script step 5 or manual guide |
| Pins (capstone, A4, QuickNotes) | Chosen; pinned state can only be checked on GitHub | Verify in a private window | n/a |
| LinkedIn headline and post | Cannot be verified from GitHub | Do it and add proof | `03_linkedin/linkedin_evidence.md` |
| Mock interview and reflection | Reflection still a template | Hold the interview, then complete it | `05_mock_interview/live_notes_sheet.md` |
| Written interview answers | **Done** | none | `04_interview/README.md` |

**Run all repo fixes in one command:** see `06_fixes/README.md`. Then tick the boxes below.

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
- Website: `https://datastudio.google.com/s/kVu4JE7gFjY`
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

## C. Profile polish (10 minutes)
- Profile photo, name, location (country), and a bio of one line: `Junior Data Analyst | Python · SQL · pandas · Data Visualisation`.
- Add your LinkedIn and dashboard in the profile links.
- The profile README is live in `Chala-prog/Chala-prog`; check the profile links and pin order in a private window.
- Create/keep `plp-da-career-pack` public with this pack's contents (it is itself evidence of professionalism).
- Delete or archive empty repos; unfinished repos pinned on a profile hurt more than help.

## D. Final test (do this last)
Open your profile in a **private/incognito window** (what a recruiter sees). Can someone understand who you are, what you built and where to click in 30 seconds? Click every link.
