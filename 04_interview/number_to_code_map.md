# From CV number to code: where each headline figure comes from

Capstone repo: https://github.com/Chala-prog/plp-capstone-retail-and-E-commerce-performance-chala-wakshuma (`python run_all.py` regenerates everything).

## Capstone: Retail & E-commerce Performance
| Number on my CV | File / query that produces it | How to re-check |
|---|---|---|
| 1.07M transaction lines (1,067,371) | `outputs/tables/cleaning_log.csv`, step 12 (reconciliation) | `notebooks/01_cleaning.ipynb`, section 3 "Reconciliation" cell |
| 34,335 duplicates removed | `cleaning_log.csv`, step 2; `src/cleaning.py` ("# 2. Exact duplicates") | `data_quality_audit.csv`, check "Exact duplicate rows" |
| 1,331 order/cancellation reversals netted | `cleaning_log.csv`, step 7; `src/cleaning.py` ("# 7. Reversed orders") | `tests/test_cleaning.py`, `test_reconciliation_and_routing` |
| 22.8% of rows without Customer ID | `outputs/tables/data_quality_audit.csv`, "Missing Customer ID" | `notebooks/01_cleaning.ipynb`, section 2 |
| 5,851 customers segmented | `outputs/tables/rfm_segment_summary.csv` (sum of `customers`) | `notebooks/02_eda.ipynb`, section 3; rules in `src/rfm.py` |
| 25% of customers = 70% of spend | `rfm_segment_summary.csv`, row "Champions" (`pct_customers`, `pct_spend`) | `notebooks/02_eda.ipynb`, section 5; SQL q6 in `sql/queries.sql` |
| Net revenue £9.16m to £9.29m (+1.5%) | `outputs/tables/kpi_scorecard.csv`, row "Net revenue (£)"; SQL q1 | `notebooks/03_analysis.ipynb`, section 2 |
| p = 0.65 (growth not significant) | `outputs/tables/statistical_tests.json`, key `T1_yoy_paired` | `notebooks/03_analysis.ipynb`, section 3 |
| 344 lapsing high-value customers | `outputs/tables/scenario_winback.csv` (`pool_customers`); SQL q10 | `notebooks/03_analysis.ipynb`, section 4 |
| £951k to £179k a year | `scenario_winback.csv` (`pool_year1_net_spend`, `pool_year2_net_spend`) | same cell |
| £34k-£128k net gain | `scenario_winback.csv` (`net_gain_after_discount`, low/base/high) | Excel sheet "Win-back Scenarios" (editable assumptions) |
| Sep-Nov about 37% of sales | SQL q9 (`sql/queries.sql`) | `outputs/tables/sql/q9_seasonality.csv` |
| Mean order £489 vs median £301 | `outputs/tables/eda_univariate_summary.csv` | `notebooks/02_eda.ipynb`, section 1 |
| 10 SQL queries (JOIN, HAVING, windows) | `sql/queries.sql` | `tests/test_queries.py` checks the techniques are present |

## A4: Student EDA & Duka Board Report
Repo: https://github.com/Chala-prog/plp-da-a4-student-eda-and-board-report
| Number | Where |
|---|---|
| 1,200 students; study hours r = 0.70; about 2.1 points per hour; R² = 0.50 | `student_eda.ipynb`, section 3 "Correlations" and "Trend line" |
| School-type gap 5.5 points (p < 0.001) | `student_eda.ipynb`, section 3 "Group comparisons", section 4 pivot tables |
| Rule flags 490 learners, captures 88.9% of the At Risk group | `student_eda.ipynb`, section 4 "Two-way view" and section 5 |
| KES 71.8M from 1,000 orders; Q2 flat (-0.3%) | `board_report.ipynb`, "Data preparation" and header numbers; `duka_sales_clean.csv` (sum of `revenue` = 71,792,500) |
| 85% of revenue from two products; Mombasa and Nakuru down about a quarter | `board_report.ipynb`, charts 2 and 3 |

## QuickNotes System Design
Repo: https://github.com/Chala-prog/quicknotes-system-design
| Number or claim on my CV | Where |
|---|---|
| 1M users, 200,000 daily active (20%) | `docs/architecture.md`, section 2 "Load estimate" |
| About 40 average / 200 peak reads per second; about 10 / 50 writes per second; read-heavy 4:1 | `docs/architecture.md`, section 2 |
| 500 MB/day, about 180 GB/year | `docs/architecture.md`, section 2 |
| 99.9% availability target; note lists under 300 ms | `docs/architecture.md`, section 1 "Requirements" |
| 4 tables (`users`, `notes`, `tags`, `note_tags`); 1:N and N:M relations; foreign keys with `ON DELETE CASCADE` | `docs/data-model.md`, "Entities", "Relationships" and "SQL schema" |
| Composite index `(user_id, created_at DESC)` | `docs/data-model.md`, "Indexes" |
| 8 documented endpoints; bearer-token auth; pages of 20; error codes 400/401/403/404/429; 100 requests/minute | `docs/api-design.md`, "Endpoints", "Errors" |
| GET, POST and DELETE client with loading, error and empty states | `api.js`, `index.html` |
