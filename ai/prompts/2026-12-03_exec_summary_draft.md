# Executive Summary Draft
- **Model:** ChatGPT (GPT-6.2)
- **Run date:** 2026-12-03
- **Data source:** outputs/logistic_results.csv, outputs/negative_review_summary.csv, notebook late-vs-on-time rates

## Prompt to the AI
ROLE
You are a business writer who drafts one-page executive summaries for operations leaders. You write in plain language for a reader skimming on a phone.

CONTEXT
These are verified results from our team's analysis of Olist e-commerce orders. They came from our SQL query and a logistic regression model. Treat them as the only facts available.

- Population: 95,824 delivered Olist orders, purchased Sept 15, 2016 to Aug 29, 2018, one review per order.
- Baseline: 12,272 of those orders (12.8%) received a 1–2-star review.
- Late vs. on-time: 62.4% of late orders received a 1–2-star review, compared with 9.3% of on-time orders.
- Model: logistic regression with three predictors: late delivery, item count, and total freight.
- Late delivery: odds ratio 17.40 (95% CI 16.4–18.4). Late orders have 17 times the odds of a 1–2-star review.
- Item count: odds ratio 1.71 per additional item (95% CI 1.65–1.77).
- Total freight: odds ratio about 1.00 per unit of freight (negligible).
- Model accuracy, measured on the training data only, at a 0.5 cutoff: precision 0.61, recall 0.33, AUC 0.71. The model has not been tested on new orders.
- Lateness is only known once the promised delivery date has passed, so this approach cannot flag orders at the time of purchase.
- Proposed pilot: the VP of Customer Experience approves and the Customer Experience lead runs it. Select up to 100 recently delivered late orders with no review yet. Randomly assign half to proactive outreach (an agent acknowledges the delay and offers help) and half to usual support. Compare negative-review rates after the same review window. Estimated cost: 7 staff hours (up to 50 contacts at 6 minutes each, plus 2 hours of setup and review).
- What would change our direction: (1) the contacted group's negative-review rate is not lower than the usual-support group's; (2) the model is less accurate on newer orders it has not seen; (3) seller or product data explains the gap, meaning lateness stands in for a different cause.

TASK
Draft a one-page executive summary for Olist's VP of Customer Experience recommending the late-order outreach pilot.

CONSTRAINTS
- Use only the facts listed above. Copy every number exactly as given.
- Do not calculate any new numbers, percentages, ratios, or projections.
- Say "17 times the odds." Do not say "17 times more likely."
- Do not claim that late delivery causes negative reviews. Describe it as an association.
- Keep the model accuracy figures out of the summary unless you label them as measured on training data.
- Keep the method section short. The reader cares about the result and the action.
- Total length: 350 words or fewer, including the headline.
- If you need a fact, number, or result that is not listed above, do not guess. Write "[NEED VERIFIED RESULT: describe what is missing]" in that spot and continue.

OUTPUT FORMAT
1. Headline: one sentence that names (a) the action, (b) the audience, and (c) the 17-times-the-odds number.
2. Then five short labeled sections, in this order: Decision, Method, Result, Recommendation, What would change our direction.
3. Plain text, with no bullet points inside sections.
4. After the summary, on a separate line: "Word count: [number]".

## Original AI response
Launch a late-order outreach pilot: Olist orders with late delivery have 17 times the odds of a negative review

Decision

Approve a small proactive outreach pilot targeting recently delivered late orders. The analysis identifies a strong association between late delivery and negative customer reviews, making delayed orders a practical group to test for customer experience improvements.

Method

We analyzed 95,824 delivered Olist orders purchased Sept 15, 2016 to Aug 29, 2018, with one review per order. A logistic regression examined the association between late delivery, item count, total freight, and 1–2-star reviews.

Result

Overall, 12,272 orders (12.8%) received a 1–2-star review. Among late orders, 62.4% received a 1–2-star review, compared with 9.3% of on-time orders.

After accounting for item count and total freight, late delivery was associated with 17 times the odds of a 1–2-star review (odds ratio 17.40; 95% CI 16.4–18.4). Item count also had an association (odds ratio 1.71 per additional item; 95% CI 1.65–1.77). Total freight had a negligible association.

Recommendation

The VP of Customer Experience should approve a pilot, run by the Customer Experience lead. Select up to 100 recently delivered late orders with no review yet. Randomly assign half to proactive outreach, where an agent acknowledges the delay and offers help, and half to usual support.

Compare negative-review rates after the same review window. Estimated cost: 7 staff hours, including up to 50 contacts at 6 minutes each, plus 2 hours of setup and review.

Lateness is only known after the promised delivery date has passed, so this approach cannot flag orders at purchase.

What would change our direction

Reconsider the approach if the contacted group's negative-review rate is not lower than the usual-support group's, if the model performs less accurately on newer orders it has not seen, or if seller or product data explains the gap and lateness is standing in for another cause.

## Edited version
Customer support should contact customers on late Olist orders before they review: late orders have 17 times the odds of a 1–2 star review 

Decision 

Olist's VP of Customer Experience needs to decide which orders should get extra customer support before a negative review is submitted. Today, 12.8% of orders end in a 1–2 star review; for late orders, it's 62.4%. Late orders have 17 times the odds of a bad review, which makes lateness the clearest signal for where support should step in first. 

Method 

We analyzed 95,824 delivered Olist orders (Sept 2016 – Aug 2018) with logistic regression examining the association between item count, freight cost, and 1-2 star reviews. 

Result 

Late orders have 17 times the odds of a 1–2 star review (95% CI: 16.4-18.4). 62.4% of late orders got one, vs. 9.3% of on-time orders. 

Recommendation 

This week, the VP approves the direction, and the Customer Experience lead runs the pilot. Take up to 100 recently delivered late orders with no review, have agents contact half to acknowledge the delay; compare the negative review rates. Estimated cost: 7 staff hours, including up to 50 contacts at 6 minutes each, plus 2 hours of setup and review. 

Limits (what would change our mind):  

If the contacted group’s negative-review rate isn’t lower than usual support’s, or if the model is less accurate on later orders it hasn’t seen. We’d also add product category and seller data. Lateness is only known after delivery, so this targets delivered orders; flagging orders at purchase would need purchase-time data such as customer state and product weight. 

## AI changes, keeps and corrections

What changed: Formatting was changed to make the titles and descriptions stand out better. The method was adjusted to more clearly state the descriptors of the logistic regression model. Expanded the recommendation to fully describe the estimated cost. Expanded on the limitation direction with team input.

What was kept: Initial direction and wording used to generate the context for the AI prompt guided the individual component descriptions. Layout and format improved. All numbers generated were checked against output created by the team.

What was corrected: Expanded information from our original draft to be more descriptive as seen in the AI prompt.
