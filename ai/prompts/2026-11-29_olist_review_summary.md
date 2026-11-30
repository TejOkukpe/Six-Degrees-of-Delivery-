# Olist Review Summary

**Six Degrees of Delivery · BAN 5003 · Stage 2**

- **Model:** ChatGPT (GPT-6–based Codex assistant)
- **Run date:** November 29, 2026
- **Data source:** `sql/olist_analysis_data.sql`

We used SQL to count delivered orders and identify which ones received a 1- or 2-star review. We checked the counts in DBeaver and reproduced them in Python. Both runs returned 95,824 orders, with 12,272 negative reviews. We used the rate rounded to one decimal place (12.8%) in the prompt.

## Prompt

**Role:** You write plain-language summaries for Olist’s customer experience team.

**Context:** Our SQL pull contains 95,824 eligible delivered orders, one row per order. Of those, 12,272 received a 1–2 star review (12.8%). These figures describe the orders in this SQL pull.

**Task:** Draft a brief paragraph for the VP of Customer Experience explaining how common low ratings were in this dataset.

**Constraints:** Use only the verified facts provided. Copy the numbers as given. Do not calculate any new figures, infer the strongest predictor, or claim that anything caused the low reviews. If you need a fact or result that was not provided, respond: “I need the verified result before I can include that claim.”

**Output format:** One paragraph of two or three plain-language sentences.

## Original AI response

Of the 95,824 eligible delivered orders in the dataset, 12,272 received a 1–2 star review (12.8%). This gives the customer experience team a baseline for how common low ratings were among the delivered orders included in the analysis.

## Edited summary for team review

Of the 95,824 delivered orders we analyzed, 12,272 received a 1- or 2-star review. That’s 12.8% of the orders in our dataset. Olist’s customer experience team can use this rate as a starting point when comparing low ratings in future groups of delivered orders.

## What changed

The revision gives the percentage its own sentence and explains how the team could use it. The counts and percentage match the verified results. The summary describes how common low ratings were in the dataset.

## Four questions about our AI use

- **Input:** The order count, negative-review count, and percentage from our analysis.
- **Output:** A short summary for Olist’s customer experience team.
- **Precision:** The figures in the summary must match the figures supplied in the prompt.
- **Review:** Our team checks the wording and compares the figures with the verified results before submitting.
