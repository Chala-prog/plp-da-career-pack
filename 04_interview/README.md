# Interview preparation: written answers at a glance

All answers are written out in full in this folder. This page lets a reviewer verify them in one minute.

## Five technical questions (full answers: [`technical_answers.md`](technical_answers.md))
| # | Question | Core of my answer (30 seconds) | Evidence from my projects |
|---|---|---|---|
| 1 | Explain a LEFT JOIN | Keeps every row of the left table; unmatched right-hand columns are NULL. INNER JOIN keeps only matches. Gotcha: a WHERE filter on the right table turns it into an INNER JOIN. | RFM build and cohort retention in the capstone (`sql/queries.sql` q5, `src/rfm.py`); runnable demo in [`sql_examples.sql`](sql_examples.sql) Part A |
| 2 | How do you handle missing data? | Measure it, ask why it is missing, then flag, recover, impute or drop, and never impute silently. Never invent identifiers. | 22.8% of capstone rows had no Customer ID: flagged `has_customer = 0`, kept for product and country analysis, excluded from RFM |
| 3 | Mean vs median | Mean is pulled by extreme values; median is robust. For skewed data report the median. | Capstone order value: mean £489 vs median £301, so medians, log charts and Mann-Whitney |
| 4 | What does a p-value mean? | Probability of a result at least this extreme if the null hypothesis were true. Not the chance the null is true, and not the effect size. | Growth +1.5%, p = 0.65, CI spans zero: "flat"; lapse by region p = 0.022 but Cramér's V = 0.03: negligible |
| 5 | Sudden drop in sales: how do you investigate? | Validate the data first, then locate (time, product, region, channel), decompose (orders x order value), then explain (seasonality, promotions, stock, price) and recommend. | December 2011 looked 69% lower but revenue per trading day was £55,050 vs £54,889: a partial month. Query: `sql_examples.sql` Part C |

## Two behavioural questions in STAR format (full answers: [`behavioural_star_answers.md`](behavioural_star_answers.md))
| Question | Situation | Task | Action | Result |
|---|---|---|---|---|
| A time you found a problem in data that would have led to a wrong conclusion | Capstone, 1.07M lines: two orders of 80,995 and 74,215 units looked almost fully returned | Decide whether it was real demand or an error, before KPIs went to a stakeholder | Traced invoices (order and cancellation 12 and 16 minutes apart); wrote a rule netting same customer/product/quantity pairs within 24h; logged 1,331 pairs; added reconciliation check and unit test | Revenue and return rate (1.9%) no longer distorted; every raw row accounted for |
| A mistake I made and how I handled it | Reviewing my chi-square results before writing the summary | Make sure every published conclusion was correct | Found UK and International labels swapped in the cross-tab; fixed the line, re-ran, re-verified every other number against the generated tables | Direction reversed (UK lapsed 40.5% vs 35.2%); effect negligible (V = 0.03); nothing wrong published |

## More in this folder
- [`hiring_manager_lens.md`](hiring_manager_lens.md): the three things senior analysts look for, with a plain-language 90-second capstone walkthrough.
- [`number_to_code_map.md`](number_to_code_map.md): for every headline number in my CV, the exact file, notebook section or query that produces it.
- [`sql_examples.sql`](sql_examples.sql): runnable SQL used in the answers.
