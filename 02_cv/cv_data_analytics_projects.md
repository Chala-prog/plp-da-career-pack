# Task 2 - CV: "Data Analytics Projects" section

Paste the Word version (`cv_data_analytics_projects.docx`) into your CV, below Education or above Experience if you are early-career. Keep the CV to **one page**.

## The formula
**Action verb + what you did + tool(s) + quantified result (+ so what).**
Weak: *"Did RFM analysis in Python."*
Strong: *"Segmented 5,851 customers with RFM scoring in Python and SQL, showing 25% of customers generate 70% of spend and identifying 344 high-value customers whose spend fell from £951k to £179k."*

## Capstone entry (ready to paste; every number is from your repository)
**Retail & E-commerce Performance Capstone** | Python, SQL (SQLite), pandas, SciPy, Looker Studio, Excel | github.com/Chala-prog/plp-capstone-retail-and-E-commerce-performance-chala-wakshuma
- Cleaned and reconciled **1.07M** e-commerce transaction lines in Python (pandas) with a reusable cleaning function and audit log, removing **34,335** duplicates and netting **1,331** order/cancellation reversals that would have inflated revenue by an 80,995-unit phantom sale.
- Segmented **5,851** customers with RFM scoring in Python and SQL, showing that **25%** of customers generate **70%** of spend and identifying **344** high-value customers whose annual spend fell from **£951k to £179k**; sized a win-back campaign at **£34k-£128k** net gain.
- Wrote **10** SQL queries (JOIN, GROUP BY ... HAVING, LAG/NTILE/RANK window functions) and tested year-on-year growth with a paired t-test, showing the **+1.5%** revenue rise was not statistically significant (**p = 0.65**) and redirecting the plan from acquisition to retention.
- Built a Looker Studio dashboard (6 KPI scorecards, trend, 3 breakdowns, filters) and a filterable Excel summary for a non-technical stakeholder; **pseudonymised** customer IDs (salted HMAC-SHA256) and suppressed small groups to protect privacy.
- Delivered a fully reproducible repository (one-command pipeline, 3 executed notebooks, pytest tests, Colab runner) so another analyst can re-create every number and chart.

**Shorter version (if space is tight - use 3 bullets): bullets 1, 2 and 3 only.**

## Assignment entries (A1-A5): fill in from YOUR repositories
I can't see your assignment repos, so I have not invented results for them. Fill the table, then turn each row into one bullet. Use only numbers that appear in the repo.

| Assignment | What you did (verb + task) | Tool(s) | Number (rows, % change, time saved, accuracy ...) | Bullet |
|---|---|---|---|---|
| A1 | | | | |
| A2 | | | | |
| A3 | | | | |
| A4 | | | | |
| A5 | | | | |

*Example of a finished bullet:* "Cleaned and analysed 12,000 mobile-money transactions in Python and SQL, identifying a sign-up change associated with a 3-point lift in conversion."

## Skills line (ATS-friendly, copy the exact keywords from job ads you target)
**Technical:** Python (pandas, NumPy, SciPy, Matplotlib), SQL (SQLite; JOINs, window functions, CTEs), Excel (filters, formulas, pivot-style summaries), Looker Studio, Git/GitHub, Jupyter
**Analytics:** data cleaning and quality audits, RFM segmentation, KPI design, A/B-style hypothesis testing, time-series trend analysis, stakeholder reporting

## CV rules of thumb
1. One page, one column, no photo/graphics (applicant-tracking systems read plain text).
2. Put links as plain text (`github.com/Chala-prog`, LinkedIn URL).
3. Every bullet starts with a past-tense verb: *cleaned, segmented, built, tested, reduced, identified*.
4. Never claim a skill you cannot explain in an interview. Everything above is explained in `04_interview/`.
5. Tailor: copy 3-5 keywords from the job advert into your skills line and top bullets.
