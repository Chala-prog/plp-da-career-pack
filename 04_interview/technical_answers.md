# Task 4a - Five technical interview questions (answers tied to your capstone)

**How to use:** say the *30-second answer* out loud, then give the *example*. Interviewers value a clear definition, one concrete example and an awareness of the pitfall. All SQL is in `sql_examples.sql` and was run before being included. Only quote capstone numbers you can explain; you can open the repo during the interview to check any of them.

---
## 1. Explain a LEFT JOIN
**30-second answer.** A LEFT JOIN returns every row from the left table and the matching rows from the right table; where there is no match, the right-hand columns are NULL. An INNER JOIN returns only rows that match in both tables. I use LEFT JOIN when I must not lose rows from the main table, for example "all customers, including those who never ordered".

**Example** (`sql_examples.sql`, Part A). With customers Amina, Brian and Chidi, where Chidi has no orders: INNER JOIN returns 3 rows and Chidi disappears; LEFT JOIN returns 4 rows with Chidi's `order_id` and `amount` as NULL. To find customers who never ordered, add `WHERE o.order_id IS NULL` (an anti-join).

**In my capstone.** When I built the RFM table I joined each customer's sales to their returns with a LEFT JOIN, `COALESCE(returned, 0)`, so customers with no returns were kept instead of silently dropped. For cohort retention I LEFT JOINed customers to those who repeat-purchased within 90 days, so non-repeaters counted in the denominator.

**Pitfalls to mention.** (1) A `WHERE` condition on the right table (`WHERE o.amount > 40`) turns the LEFT JOIN into an INNER JOIN; put it in the `ON` clause instead. (2) `COUNT(*)` counts the NULL row; use `COUNT(o.order_id)`. (3) Duplicate keys on the right side multiply rows.

---
## 2. How do you handle missing data?
**30-second answer.** First I measure it and ask *why* it is missing: completely at random, related to other variables, or related to the value itself. Then I choose: leave it and flag it, recover it from a reliable source, impute it, or drop the rows. I never impute silently, and I document the effect on the results.

**Decision guide**
| Situation | Action |
|---|---|
| Missing identifiers (IDs) | Do not impute; flag the rows and exclude them from analyses that need the ID |
| Text field with a reliable lookup | Recover from the lookup |
| Numeric field, few missing, roughly random | Median imputation or drop, and report how many |
| Large share missing, or missing for a reason | Keep a "missing" category; analyse whether it differs; avoid imputing |

**In my capstone.** 22.8% of the 1.07M transaction lines had no Customer ID (guest checkouts). I did **not** invent IDs. I flagged them (`has_customer = 0`), kept them for product and country revenue, and excluded them from customer analyses such as RFM. I stated the consequence: customer analysis covers about 87% of revenue, and the guest share was rising (11.4% to 14.9%), which became a recommendation (capture accounts at checkout). Missing product descriptions I *recovered* from the other rows with the same stock code.

**Follow-up you may get:** "Why not just delete them?" Because it removes 13% of revenue from product and region analysis and hides a business trend.

---
## 3. Mean versus median
**30-second answer.** The mean is the arithmetic average and is pulled by extreme values; the median is the middle value and is robust to them. For skewed data such as order values, income or response times, the median describes a "typical" case better. When the two differ a lot, the distribution is skewed, and that is itself a finding.

**In my capstone.** The mean order was £489 but the median only £301: a few very large trade orders pull the mean up. So I reported medians, used log-scale charts, and used a rank-based test (Mann-Whitney U) rather than a t-test to compare international and UK order values (median £422 vs £299).

**When I'd still use the mean:** for totals and forecasts (revenue = orders x mean order value), or when the data are roughly symmetric.

---
## 4. What does a p-value mean?
**30-second answer.** The p-value is the probability of seeing a result at least as extreme as the one observed *if the null hypothesis were true* (for example, no real change). A small p-value (conventionally below 0.05) means the data would be surprising under "no effect", so we reject it. It is **not** the probability that the null is true, and it says nothing about how big or important the effect is.

**In my capstone.** Revenue grew +1.5% year on year. A paired t-test on 12 matched months gave p = 0.65, and the 95% confidence interval for the monthly change was -£43k to +£66k, which includes zero. So I could **not** claim growth; I called it flat. A second test showed the opposite problem: lapse rates by region (UK 40.5% vs international 35.2%) gave p = 0.022, but Cramér's V = 0.03, a negligible effect. With large samples tiny differences become "significant", so I always report an effect size and a confidence interval next to the p-value.

**Pitfalls to mention.** p-hacking (testing many things until one is below 0.05), confusing "not significant" with "no effect" (with n = 12 my test has low power), and confusing statistical with practical significance.

---
## 5. How would you investigate a sudden drop in sales?
**30-second answer.** I would first check whether the drop is real, then locate it, then explain it. (1) **Validate the data:** is it a pipeline problem, missing days, duplicates, a partial period, or a definition change? (2) **Locate it:** when exactly did it start, and is it everywhere or concentrated? Break it down by time, product, region, channel and customer type. (3) **Decompose the metric:** revenue = orders x average order value; orders = traffic x conversion; see which factor moved. (4) **Explain it:** compare with the same period last year (seasonality), promotions that ended, price changes, stock-outs, competitors, outages, holidays. (5) **Recommend and monitor:** state the likely cause with the evidence, what to test, and set an alert.

**Worked example from my capstone** (`sql_examples.sql`, Part C). My monthly series showed December 2011 revenue **down 69%** month on month (£1.43m to £0.44m). Before raising an alarm I checked the data: the file ends on 9 December, so December had only 8 trading days. Revenue per trading day was **£55,050 in December vs £54,889 in November: flat**. The "drop" was an artefact of a partial month, so I excluded the month from year-on-year comparisons and flagged it on every chart.

**If it were real, I would decompose.** For example, comparing November 2011 with November 2010 by product family showed Candles & fragrance falling £15k while Home decor and Storage rose; a query like this points to *where* to dig.

**Close with:** "I'd also confirm the metric definition has not changed, and talk to the people closest to the business (sales, ops) because the data show *what* changed, not always *why*."

---
## Bonus: 60-second "walk me through your capstone"
"A retailer wanted to know where to aim its next promotion. I took 1.07 million transaction lines, audited them on six data-quality dimensions and cleaned them with a reusable function that returns a log, so every row is accounted for. In SQL and Python I found revenue was flat, +1.5% and not significant, but that 25% of customers drive 70% of spend and 344 high-value customers had lapsed, from £951k to £179k a year. I recommended a targeted win-back before the autumn peak with a hold-out group to measure uplift, modelled at £34k to £128k net gain, and delivered a dashboard, an Excel summary and a reproducible repository."
