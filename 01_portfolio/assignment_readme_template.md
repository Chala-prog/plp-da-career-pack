# README template for assignment repositories (A1-A5)

Copy everything below into the repo's `README.md` and replace the [brackets]. Keep it to one screen of scrolling where possible.

---

# [Project title: say what it does, e.g. "Mobile-Money Transaction Cleaning and Conversion Analysis"]

> **In one line:** [Question you answered] using [tools]. **Result:** [one headline number or finding].

![chart or screenshot](images/headline_chart.png)

## Business problem
[2-3 sentences: who needed what decision, and why it mattered.]

## Data
- **Source:** [name + link]  | **Licence:** [e.g. CC BY 4.0]  | **Date accessed:** [date]
- **Size / grain:** [rows x columns; one row per ...]
- **Privacy:** [personal fields removed or pseudonymised, or "no personal data"]

## Approach
1. **Clean:** [what you fixed, with counts, e.g. "removed 3,412 duplicates; filled 5% missing ages with the median"]
2. **Analyse:** [SQL/Python techniques used]
3. **Communicate:** [chart/dashboard/report]

## Key findings
- [Finding 1 with a number]
- [Finding 2 with a number]
- [Finding 3 with a number]

## Tools
Python (pandas, NumPy, Matplotlib), SQL ([SQLite/MySQL/PostgreSQL]), [Excel / Looker Studio / Power BI], Git/GitHub

## How to run
```bash
git clone [repo-url] && cd [repo]
pip install -r requirements.txt
python [main script]    # or: jupyter notebook notebooks/01_....ipynb
```

## Repository structure
```
data/        [raw is git-ignored if > 50 MB; see data/README.md]
notebooks/   [01_cleaning, 02_analysis]
sql/         [queries.sql]
reports/     [summary, charts]
```

## Limitations and next steps
- [One honest limitation]
- [One thing you would do with more time]

## Author
[Your name] - [LinkedIn URL] - [email]

---

## Quality checklist before you commit
- [ ] A stranger can say what the project does after reading the first two lines
- [ ] At least one number in the first screen
- [ ] A chart or screenshot renders on GitHub
- [ ] The "How to run" steps work from a fresh clone
- [ ] No secrets, passwords, personal data or giant files committed
- [ ] Spell-check done; no "TODO" text left
