# plp-da-career-pack: Data Analytics Job-Search Toolkit

**Owner:** Chala Wakshuma | GitHub: [@Chala-prog](https://github.com/Chala-prog) | LinkedIn: [linkedin.com/in/chala-wakshuma-a3b681184](https://www.linkedin.com/in/chala-wakshuma-a3b681184)

A job-search toolkit that turns six weeks of data-analytics work into evidence employers can find and understand. The headline project is the capstone: **[Retail & E-commerce Performance](https://github.com/Chala-prog/plp-capstone-retail-and-E-commerce-performance-chala-wakshuma)** ([live dashboard](https://datastudio.google.com/s/qc5gYRzlBsY)), an analysis of 1.07M retail transactions showing that 25% of customers generate 70% of spend and that 344 high-value customers had lapsed (£951k → £179k a year).

## Pinned projects (evidence base)
| Pin | Repository | Headline evidence |
|---|---|---|
| 1 | [Retail & E-commerce Performance capstone](https://github.com/Chala-prog/plp-capstone-retail-and-E-commerce-performance-chala-wakshuma) | 1.07M transactions; 25% of customers = 70% of spend; 344 lapsed high-value customers |
| 2 | [Student EDA & Board Report (A4)](https://github.com/Chala-prog/plp-da-a4-student-eda-and-board-report) | 1,200 students; study hours r = 0.70; one-page board report; Looker Studio dashboard |
| 3 | [QuickNotes System Design](https://github.com/Chala-prog/quicknotes-system-design) | PostgreSQL schema, REST API spec and load estimate for 1M users |

## Senior analyst insight: what hiring managers look for, and where to find the evidence

> **SENIOR ANALYST INSIGHT · What hiring managers actually look for**
>
> When I review junior analyst candidates, I look for three things. First, can they frame a problem? A project that starts with a clear business question beats a technically impressive project with no purpose. Second, can they be trusted with data? A cleaning log and honest limitations tell me they will not embarrass the team in front of leadership. Third, can they explain their work simply? If you can walk me through your capstone in plain language, then show me the code behind any number I point at, you are ready. Tools change every few years; these three habits will carry your whole career.


A senior analyst reviewing junior candidates looks for three things: **frame the problem, be trusted with data, explain it simply.** Tools change; these habits last.
| Habit | Evidence in my work |
|---|---|
| **Frame a problem** | Capstone project brief (stakeholder, decision, five analytical questions, success measures); A4 storyboard written before any plotting |
| **Be trusted with data** | Six-dimension audit and a cleaning log where every raw row is accounted for; privacy statement; honest limitations; a mistake I caught and corrected |
| **Explain it simply** | [90-second plain-language walkthrough](04_interview/hiring_manager_lens.md), two-page executive summary, one-page board report, and a [number-to-code map](04_interview/number_to_code_map.md) showing the file behind every CV figure |

## Status board (verified on GitHub, 11 Dec 2026)
| Task | Status | Where |
|---|---|---|
| 1. Portfolio: READMEs, pins | **Done and verified:** profile repo live; `.gitignore` in capstone and A4; capstone stale files removed; QuickNotes README rewritten; A4 notebooks are fully executed (see note below). **Left:** A4 duplicate file and dashboard link; QuickNotes duplicate docs and design block; duplicates in this repo; dashboard link update (new share link) in capstone and profile | [`06_fixes/`](06_fixes), [`01_portfolio/portfolio_checklist.md`](01_portfolio/portfolio_checklist.md) |
| 2. CV projects section | Done | [`02_cv/`](02_cv) |
| 3. LinkedIn headline and post | Text, headline and post image ready; **screenshots and post link to add** | [`03_linkedin/linkedin_evidence.md`](03_linkedin/linkedin_evidence.md), [`03_linkedin/evidence/`](03_linkedin/evidence) |
| 4. Interview answers | Done: 5 technical, 2 STAR, SQL examples | [`04_interview/README.md`](04_interview/README.md) |
| 5. Mock interview | Plan, question sheet, rubric and live notes ready; **reflection to complete after the interview** | [`05_mock_interview/`](05_mock_interview) |

*Note on A4 notebooks:* an earlier note here said their outputs were incomplete. That was a miscount. Re-running both notebooks gives the same result: 11 of 16 and 3 of 9 code cells have saved output; the rest are chart-saving and calculation cells that write images to `figures/` and print nothing. No re-run is needed.

## What is in this repository
| Task | Folder / file | What it contains |
|---|---|---|
| 1. Portfolio | [`01_portfolio/`](01_portfolio) | README audit checklist for A1-A5 and the capstone, assignment README template, steps to pin three repos, GitHub profile README |
| 2. CV | [`02_cv/`](02_cv) | "Data Analytics Projects" section (Word + Markdown): quantified, action-tool-result bullets and a fill-in table for A1-A5 |
| 3. LinkedIn | [`03_linkedin/`](03_linkedin) | Headline options, About section, Featured/skills checklist, post text and the chart image |
| 4. Interview prep | [`04_interview/`](04_interview) | 5 technical answers, 2 STAR answers, runnable `sql_examples.sql` |
| 5. Mock interview | [`05_mock_interview/`](05_mock_interview) | 20-minute plan, interviewer question sheet, scoring rubric, reflection template |

## Your action list (things only you can do)
- [x] Profile repo `Chala-prog/Chala-prog` created and README published.
- [x] Dashboard link updated to https://datastudio.google.com/s/qc5gYRzlBsY (this pack; capstone and profile via the script and `capstone_dashboard_link_update.zip`).
- [ ] Run `DRY_RUN=1 bash 06_fixes/apply_fixes.sh`, then `bash 06_fixes/apply_fixes.sh` (Git Bash; no Python needed; full guide: `06_fixes/HOW_TO_RUN_APPLY_FIXES.md`), or follow `06_fixes/MANUAL_CLEANUP_NO_TERMINAL.md`.
- [ ] Upload `capstone_dashboard_link_update.zip` contents to the capstone repo (PDFs, slides and Excel embed the link).
- [ ] Fill each pinned repo's About description and topics; verify pins in a private window.
- [ ] Paste `02_cv/cv_data_analytics_projects.docx` into your CV; optionally add A1-A3.
- [ ] Update your LinkedIn headline (text in `03_linkedin/evidence/headline.txt`) and publish the post; add screenshots and the post link to `03_linkedin/linkedin_evidence.md`.
- [ ] Practise `04_interview/`; hold the mock interview; complete `05_mock_interview/mock_interview_reflection.md`.

## Honest-evidence rule
Every number about the capstone, A4 and QuickNotes comes from the repositories themselves (read on 10 Dec 2026). For assignments A1-A3 (not pinned) the pack contains templates only: add only numbers that appear in your own repos, and only claim what you can explain.

## Repository structure
```
README.md
01_portfolio/    portfolio_checklist.md, pinned_repos_review.md, assignment_readme_template.md, github_profile_README.md
02_cv/           cv_data_analytics_projects.docx / .md
03_linkedin/     linkedin_profile_updates.md, linkedin_post_capstone.md, linkedin_evidence.md, capstone_chart_linkedin.png, evidence/
04_interview/    README.md (answers at a glance), technical_answers.md, hiring_manager_lens.md, number_to_code_map.md, behavioural_star_answers.md, sql_examples.sql
05_mock_interview/ mock_interview_plan.md, live_notes_sheet.md, mock_interview_reflection.md
06_fixes/        apply_fixes.sh + ready-to-commit files for the other four repos
```

## Closing note

> Congratulations on reaching the end of the programme. Six weeks ago many of you had never written a line of code. Now you can take raw, messy data and turn it into decisions. Keep practising, keep building and keep sharing your work. Africa's digital economy needs exactly the skills you now have.

## Licence
Documents: CC BY 4.0. Capstone data: UCI Online Retail II, CC BY 4.0 (Chen, 2012).
