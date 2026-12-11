# Task 2 - CV: "Data Analytics Projects" section (updated with your three pinned repos)

Paste the Word version (`cv_data_analytics_projects.docx`, the compact one-page version) into your CV. Use the **extended** bullets below only if you have room. Every number comes from your repositories, so you can defend each one in an interview.

## The formula
**Action verb + what you did + tool(s) + quantified result (+ so what).**

## Compact version (recommended: fits a one-page CV)
**Retail & E-commerce Performance Capstone** | Python, SQL (SQLite), pandas, SciPy, Looker Studio, Excel | github.com/Chala-prog/plp-capstone-retail-and-E-commerce-performance-chala-wakshuma
- Cleaned and reconciled **1.07M** transaction lines in Python (pandas) with a reusable cleaning function and audit log, removing **34,335** duplicates and netting **1,331** order/cancellation reversals that would have inflated revenue by an 80,995-unit phantom sale.
- Segmented **5,851** customers with RFM scoring in Python and SQL, showing **25%** of customers generate **70%** of spend and identifying **344** high-value customers whose annual spend fell from **£951k to £179k**; sized a win-back campaign at **£34k-£128k** net gain.
- Wrote **10** SQL queries (JOIN, GROUP BY ... HAVING, window functions) and tested growth with a paired t-test, showing the **+1.5%** revenue rise was not significant (**p = 0.65**); delivered a Looker Studio dashboard and filterable Excel summary.

**Student EDA & Board Report (Week 4)** | Python, pandas, SciPy, Matplotlib, Looker Studio | github.com/Chala-prog/plp-da-a4-student-eda-and-board-report
- Analysed **1,200** student records with a structured EDA framework, finding study hours the strongest driver of scores (**r = 0.70**, about **2.1 points** per extra weekly hour) and a persistent **5.5-point** school-type gap (p < 0.001); built a two-factor rule that flags **490** learners and captures **88.9%** of the at-risk group.
- Built a one-page, phone-friendly board report and Looker Studio dashboard from **1,000** sales orders (**KES 71.8M**), showing Q2 revenue flat (**-0.3%**), **85%** of revenue from two products, and Mombasa and Nakuru down about a quarter (**KES 3.9M**).

**QuickNotes System Design & API Integration** | PostgreSQL, SQL, REST, JavaScript | github.com/Chala-prog/quicknotes-system-design
- Designed a normalised PostgreSQL schema (4 tables, 1:N and N:M relations with foreign keys and a composite index), an 8-endpoint REST API specification (bearer-token authentication, pagination, error codes, 100 requests/minute limit) and a load estimate (about 40 average / 200 peak reads per second, 180 GB/year) for a notes service for 1M users (200,000 daily active); built a JavaScript client performing GET, POST and DELETE requests with loading, error and empty states.

## Extended capstone bullets (use if space allows)
- Built a Looker Studio dashboard (6 KPI scorecards, trend, 3 breakdowns, filters) and a filterable Excel summary for a non-technical stakeholder; **pseudonymised** customer IDs (salted HMAC-SHA256) and suppressed small groups to protect privacy.
- Delivered a fully reproducible repository (one-command pipeline, 3 executed notebooks, pytest tests, Colab runner) so another analyst can re-create every number and chart.

## Remaining assignments (A1-A3)
You pinned A4 and QuickNotes; if A1-A3 contain strong work, add one bullet each using this row format and only numbers from the repo:
| Assignment | Verb + task | Tool(s) | Number | Bullet |
|---|---|---|---|---|
| A1 | | | | |
| A2 | | | | |
| A3 | | | | |

## Skills line (ATS-friendly)
**Technical:** Python (pandas, NumPy, SciPy, Matplotlib), SQL (SQLite, PostgreSQL; JOINs, window functions, CTEs, schema design), Excel, Looker Studio, REST APIs, JavaScript (basic), Git/GitHub, Jupyter
**Analytics:** data cleaning and quality audits, exploratory data analysis, RFM segmentation, hypothesis testing, KPI design, dashboarding, stakeholder reporting

## CV rules of thumb
1. One page, one column, no photo or graphics. 2. Links as plain text. 3. Every bullet starts with a past-tense verb. 4. Never claim what you cannot explain: see `04_interview/`. 5. Tailor 3-5 keywords from each job advert into the skills line and top bullets.
