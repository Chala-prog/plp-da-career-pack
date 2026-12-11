# plp-da-career-pack: Data Analytics Job-Search Toolkit

**Owner:** Chala Wakshuma | GitHub: [@Chala-prog](https://github.com/Chala-prog) | LinkedIn: [linkedin.com/in/chala-wakshuma-a3b681184](https://www.linkedin.com/in/chala-wakshuma-a3b681184)

A job-search toolkit that turns six weeks of data-analytics work into evidence employers can find and understand. The headline project is the capstone: **[Retail & E-commerce Performance](https://github.com/Chala-prog/plp-capstone-retail-and-E-commerce-performance-chala-wakshuma)** ([live dashboard](https://datastudio.google.com/s/kVu4JE7gFjY)), an analysis of 1.07M retail transactions showing that 25% of customers generate 70% of spend and that 344 high-value customers had lapsed (£951k → £179k a year).

## Pinned projects (evidence base)
| Pin | Repository | Headline evidence |
|---|---|---|
| 1 | [Retail & E-commerce Performance capstone](https://github.com/Chala-prog/plp-capstone-retail-and-E-commerce-performance-chala-wakshuma) | 1.07M transactions; 25% of customers = 70% of spend; 344 lapsed high-value customers |
| 2 | [Student EDA & Board Report (A4)](https://github.com/Chala-prog/plp-da-a4-student-eda-and-board-report) | 1,200 students; study hours r = 0.70; one-page board report; Looker Studio dashboard |
| 3 | [QuickNotes System Design](https://github.com/Chala-prog/quicknotes-system-design) | PostgreSQL schema, REST API spec and load estimate for 1M users |

## What hiring managers look for, and where to find the evidence
A senior analyst reviewing junior candidates looks for three things: **frame the problem, be trusted with data, explain it simply.** Tools change; these habits last.
| Habit | Evidence in my work |
|---|---|
| **Frame a problem** | Capstone project brief (stakeholder, decision, five analytical questions, success measures); A4 storyboard written before any plotting |
| **Be trusted with data** | Six-dimension audit and a cleaning log where every raw row is accounted for; privacy statement; honest limitations; a mistake I caught and corrected |
| **Explain it simply** | [90-second plain-language walkthrough](04_interview/hiring_manager_lens.md), two-page executive summary, one-page board report, and a [number-to-code map](04_interview/number_to_code_map.md) showing the file behind every CV figure |

## Status board (verified on GitHub, 11 Dec 2026)
| Task | Status | Where |
|---|---|---|
| 1. Portfolio: READMEs, pins | **Partly done:** profile README live; capstone cleanup and both `.gitignore` files verified. **Remaining:** A4 duplicate, dashboard link and notebook outputs; QuickNotes design summary and duplicate docs; career-pack duplicates; About boxes and pin check | [`06_fixes/`](06_fixes), [`portfolio_checklist.md`](portfolio_checklist.md) |
| 2. CV projects section | Done (QuickNotes bullet matches the current docs) | [`02_cv/`](02_cv) |
| 3. LinkedIn headline and post | Text ready; **proof to add** (screenshots and post link) | [`03_linkedin/linkedin_evidence.md`](03_linkedin/linkedin_evidence.md) |
| 4. Interview answers | Done: 5 technical, 2 STAR, SQL examples | [`04_interview/README.md`](04_interview/README.md) |
| 5. Mock interview | Plan, question sheet, rubric and live notes ready; **reflection to complete after the interview** | [`05_mock_interview/`](05_mock_interview) |

## What is in this repository
| Task | Folder / file | What it contains |
|---|---|---|
| 1. Portfolio | [`01_portfolio/`](01_portfolio) | README audit checklist for A1-A5 and the capstone, assignment README template, steps to pin three repos, GitHub profile README |
| 2. CV | [`02_cv/`](02_cv) | "Data Analytics Projects" section (Word + Markdown): quantified, action-tool-result bullets and a fill-in table for A1-A5 |
| 3. LinkedIn | [`03_linkedin/`](03_linkedin) | Headline options, About section, Featured/skills checklist, post text and the chart image |
| 4. Interview prep | [`04_interview/`](04_interview) | 5 technical answers, 2 STAR answers, runnable `sql_examples.sql` |
| 5. Mock interview | [`05_mock_interview/`](05_mock_interview) | 20-minute plan, interviewer question sheet, scoring rubric, reflection template |

## Your action list (things only you can do)
0. [x] Profile repo `Chala-prog/Chala-prog` created and README is live.
0. [ ] Finish the verified remaining cleanup: A4 duplicate/dashboard link/notebook outputs, QuickNotes duplicate docs/design block, and career-pack duplicate files. See [`portfolio_checklist.md`](portfolio_checklist.md) and [`06_fixes/MANUAL_CLEANUP_NO_TERMINAL.md`](06_fixes/MANUAL_CLEANUP_NO_TERMINAL.md); the capstone stale-file cleanup is already complete.
1. [ ] Complete the remaining fixes in `pinned_repos_review.md` and fill each pinned repo's "About" box.
2. [x] Pins chosen: capstone, A4, QuickNotes (order them in that sequence).
3. [x] Profile repo `Chala-prog/Chala-prog` exists and its README is live; verify profile links and pins in a private window.
4. [ ] Paste `02_cv/cv_data_analytics_projects.docx` (already contains all three pinned projects) into your CV; optionally add A1-A3.
5. [ ] Update your LinkedIn headline and About; publish the post with `capstone_chart_linkedin.png`.
6. [ ] Practise `04_interview/` answers aloud; run `sql_examples.sql` once.
7. [ ] Do the 20-minute mock interview; write the reflection (`05_mock_interview/mock_interview_reflection.md`).

## Honest-evidence rule
Every number about the capstone, A4 and QuickNotes comes from the repositories themselves (re-checked on 11 Dec 2026). For assignments A1-A3 (not pinned) the pack contains templates only: add only numbers that appear in your own repos, and only claim what you can explain.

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

## Licence
Documents: CC BY 4.0. Capstone data: UCI Online Retail II, CC BY 4.0 (Chen, 2012).
