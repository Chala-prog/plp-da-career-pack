# Task 4b - Two behavioural questions (STAR method)

**STAR = Situation, Task, Action, Result.** Aim for 90-120 seconds each (about 250 words). Spend most of the time on **Action** (what *you* did, "I" not "we") and end with a **quantified Result** and a **lesson**.

> **Important:** Both stories below come from the capstone work. Before using them, make them yours: change any detail that does not match what *you* personally did, and be ready for follow-up questions ("Show me the code", "What would you do differently?"). Interviewers can tell when a story is rehearsed but not lived.

---
## Q1. "Tell me about a time you found a problem in data that would have led to a wrong conclusion."

**Situation.** In my retail capstone I was analysing 1.07 million transaction lines for a stakeholder deciding where to target a promotion. My first SQL pass showed two single orders of 80,995 and 74,215 units, and the same products appeared as almost completely returned.

**Task.** I had to decide whether this was real demand or a data problem, because it would inflate gross revenue and the return rate, and both were KPIs the stakeholder would rely on.

**Action.** I looked at the individual invoices and found each was an order and a cancellation for the same customer, product and quantity, entered 12 and 16 minutes apart: a data-entry correction, not a sale. I wrote a rule in my cleaning function that nets out an order and cancellation with the same customer, product and quantity within 24 hours, moved those lines to their own table, and logged the count (1,331 pairs). I added a check that every raw row is accounted for in exactly one output table, and a unit test for the rule.

**Result.** Gross revenue and the return rate were no longer distorted (the overall return rate settled at 1.9%), the return-hotspot list showed genuine products, and the reconciliation check proved nothing was silently lost. The lesson I took: when a number looks extreme, trace it to the raw rows before building anything on it, and make the fix reusable and visible in a log.

---
## Q2. "Tell me about a mistake you made and how you handled it."

**Situation.** In the same project I ran a chi-square test to see whether UK customers were more likely than international customers to have lapsed. I was reviewing the results table against the underlying counts before writing the summary.

**Task.** Make sure every conclusion I published was correct, since a stakeholder would act on it.

**Action.** While checking the cross-tab against the raw counts I saw the UK and International labels were swapped: my conditional assignment had inverted them, so the output said international customers lapsed *more*. I traced it to that one line, fixed it, re-ran the test, and then re-verified every other figure in the summary against the generated tables. I also documented the check and added tests around the cleaning function so similar slips are caught earlier.

**Result.** The corrected result was the opposite direction: 40.5% of UK customers lapsed vs 35.2% of international (chi-square p = 0.022), but with Cramér's V of 0.03, a negligible effect, so I concluded region is not a useful targeting variable and said so. Nothing wrong was published. The lesson: I now check each result against an independent calculation before I write it down, and I tell the stakeholder when I have corrected something.

---
## Story bank from your pinned repos (facts you can cite)
| Theme | Source | Facts |
|---|---|---|
| Explaining results to a non-technical audience | A4 board report | Turned EDA and sales data into a one-page, phone-friendly report with a Big Idea, an SCR storyline and a before/after chart makeover; 150-word board summary: revenue KES 71.8M, Q2 flat (-0.3%), 85% from two products, Mombasa and Nakuru down about a quarter |
| Finding the pattern, not just the average | A4 student EDA | Study hours strongest driver (r = 0.70); county and gender barely matter (chi-square p = 0.92; gender gap 0.2 points, p = 0.73); a simple rule captures 88.9% of the at-risk group |
| Designing for scale and failure | QuickNotes | Load estimate (about 40 / 200 reads per second, 180 GB/year; read-heavy 4:1), single-point-of-failure table with mitigations, cache-vs-stale-read trade-off |
| Honesty about limits | A4 and capstone | A4: "branch changes rest on small order counts, so treat them as signals, not proof"; capstone: growth +1.5% not significant (p = 0.65) |

## Reserve STAR prompts (prepare one real story for each from your own experience)
| Question | Where to look in your story bank |
|---|---|
| A time you explained technical results to a non-technical person | A4 board report (one page for a board) or the capstone executive summary: you turned a t-test into "flat, not growth" |
| A time you worked under a tight deadline | The capstone's six-week timeline, weekly assignments |
| A time you disagreed or received critical feedback | Mock-interview feedback; reviewer comments on your repos |
| A time you learned a new tool fast | Looker Studio, SQL window functions, Git |

## STAR checklist
- [ ] Situation + Task together: under 25% of the answer
- [ ] Action uses "I" and names tools or methods
- [ ] Result has a number or a clear outcome
- [ ] Ends with what you learned
- [ ] Under two minutes when spoken aloud
