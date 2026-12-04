# Meeting Minutes – Nov 29, 2026 – Notebook Troubleshooting

Nov 29, 2026 · 7:29 PM · Minutes by Glenda

**Team:** 6 Degrees of Delivery (BAN 5003)

**Attendees:** Karina, Michelle; Josh, Tejiri, Glenda

## Purpose

Get notebooks/logistic\_regression.ipynb running in VS Code before the Stage 2 deadline (Sun 11/29, 11:59 PM).

## Discussion

* A teammate created a branch named "fix all connection" with edits to the logistic regression notebook.
* Run All in VS Code was very slow. The team asked whether that was normal.
* Screen share was blurry, which made it hard to follow along.
* Steps walked through: clone the repo, open it in VS Code, trust the workspace, select the base Python kernel, restart, then Run All.
* The notebook stopped with a Runtime Error because DATABASE\_URL was not set.
* The databases for Dr. B's and Dr. Zu's classes differ, so a local connection from one class may not match.
* Josh's suggestion: put the Olist data file in the repo's data folder so no one has to connect to Postgres or use a password.
* The data file was added, but to the main folder. It needs to be moved into data.

## Open items at end of meeting

* ☐ Move the Olist data file into the data folder - Karina
* ☐ Resolve the DATABASE\_URL error so the notebook runs end to end - Josh
* ☐ Confirm which branch the final notebook edits belong on - Josh