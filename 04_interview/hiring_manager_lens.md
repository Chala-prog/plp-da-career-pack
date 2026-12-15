# What hiring managers actually look for, and where my evidence is

> **SENIOR ANALYST INSIGHT · What hiring managers actually look for**
>
> When I review junior analyst candidates, I look for three things. First, can they frame a problem? A project that starts with a clear business question beats a technically impressive project with no purpose. Second, can they be trusted with data? A cleaning log and honest limitations tell me they will not embarrass the team in front of leadership. Third, can they explain their work simply? If you can walk me through your capstone in plain language, then show me the code behind any number I point at, you are ready. Tools change every few years; these three habits will carry your whole career.



## 1. Can they frame a problem?
A project that starts with a clear business question beats a technically impressive project with no purpose.
| Evidence | Where |
|---|---|
| Capstone brief: stakeholder (Commercial Director), the decision (how to allocate the next promotion), five analytical questions, how success is measured | [`capstone docs/01_project_brief.md`](https://github.com/Chala-prog/plp-capstone-retail-and-E-commerce-performance-chala-wakshuma/blob/main/docs/01_project_brief.md) |
| A4: the storyboard was written **before any plotting**; one question per engagement ("Who needs learner support?", "Why did momentum stall?") | `board_report.ipynb`, "Storyboard (written before any plotting)" |
| One-sentence business question in every README | each pinned repo's first screen |

**Habit to show in interviews:** begin every answer with the decision it informs ("The Director had to decide where to aim the next promotion, so I asked...").

## 2. Can they be trusted with data?
A cleaning log and honest limitations tell a manager you will not embarrass the team in front of leadership.
| Evidence | Where |
|---|---|
| Six-dimension data-quality audit and a cleaning log in which **every raw row is accounted for** (1,067,371 = sales + returns + service + rejected + reversed + duplicates) | `notebooks/01_cleaning.ipynb`, `outputs/tables/cleaning_log.csv` (step 12) |
| Extreme values investigated, not deleted: the 80,995-unit order was an order/cancellation pair | cleaning step 7; STAR story 1 |
| Privacy: customer IDs pseudonymised, aggregates only, small groups suppressed | capstone `data/README.md` (Ethics and Privacy Statement) |
| Honest statistics: growth +1.5% reported as **not significant** (p = 0.65); a significant but negligible effect (V = 0.03) is called negligible | `outputs/tables/statistical_tests.json`; `notebooks/03_analysis.ipynb` |
| Limitations stated in every report (data are 2009-2011; 23% of lines lack a customer ID; inferred product families) | executive summary, README |
| A mistake I caught and corrected before publishing | STAR story 2 |

## 3. Can they explain their work simply?
If you can walk a manager through your capstone in plain language, then show the code behind any number they point at, you are ready.

### The 90-second plain-language walkthrough (no jargon; read it aloud, aim for 90 seconds)
> "A gift retailer wanted to know where to spend its next promotion budget. I took two years of its sales records, over a million lines, and first checked them for mistakes: duplicates, missing customer numbers, and orders that were entered and cancelled minutes later. Every line is accounted for.
>
> Then I grouped customers by how recently, how often and how much they buy. One in four customers brings in seven of every ten pounds. And about 340 of the best customers have stopped buying: they used to spend about £950,000 a year, and now spend about £180,000.
>
> Overall sales grew only 1.5%, and I tested whether that is real. It is not distinguishable from no growth. So my recommendation is a targeted win-back offer to those 344 customers before autumn, when over a third of the year's sales happen, and to hold back a small group without the offer so we can measure whether it works. If it reactivates fifteen in a hundred, that is worth about £64,000 after the discount.
>
> The limits: the data are from 2009 to 2011, and about a quarter of purchases have no customer number, so I could not include those buyers."

### The "point at any number" drill
A hiring manager may point at any figure on your CV. [`number_to_code_map.md`](number_to_code_map.md) lists the file, notebook section or SQL query behind each one. Practise opening three of them in under 30 seconds each.

## Self-check before an interview
- [ ] I can state the business question and the decision in one sentence
- [ ] I can say, without jargon, what I found and what I recommend
- [ ] I can open the file that produces any CV number
- [ ] I can name two limitations and one mistake I caught

## Closing note

> Congratulations on reaching the end of the programme. Six weeks ago many of you had never written a line of code. Now you can take raw, messy data and turn it into decisions. Keep practising, keep building and keep sharing your work. Africa's digital economy needs exactly the skills you now have.
