# What Factors Best Predict Negative Reviews?

**Six Degrees of Delivery · BAN 5003 · UTSA Fall 2026**

We use logistic regression to examine how late delivery, item count, and shipping charges relate to 1- or 2-star reviews on Olist. In the fitted model, late deliveries had **17.4 times the odds** of a negative review compared with on-time deliveries, accounting for item count and shipping charges.

## Install

Clone this repository, open it in VS Code with the Python and Jupyter extensions, and run the commands below from the repository root. Use Python 3.12.

**macOS or Linux**

```bash
python3.12 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
```

**Windows PowerShell**

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

## Data Load

Use a running PostgreSQL database with the course Olist schema. If you already query `olist.orders` in DBeaver, use that same database. Otherwise, set up the course dataset in PostgreSQL first. The repository includes a file at [`data/olist_postgres.dump`](data/olist_postgres.dump). If `pg_restore --list data/olist_postgres.dump` recognizes it as a PostgreSQL archive, you can restore it into an empty local database with `pg_restore --no-owner --dbname=BAN5003 data/olist_postgres.dump` using your PostgreSQL account.

The notebook defaults to `localhost`, port `5432`, database `BAN5003`, and the local PostgreSQL login defaults. If your database settings differ, set `PGHOST`, `PGPORT`, `PGDATABASE`, and/or `PGUSER` in the environment that launches VS Code. For example, if your database is named `olist_db`, set `PGDATABASE` to `olist_db`. You can also supply a custom connection through `OLIST_DATABASE_URL` using the `postgresql+psycopg2://` format. Keep credentials in your local environment.

The notebook reads and runs [`sql/olist_analysis_data.sql`](sql/olist_analysis_data.sql). The query keeps the most recently answered review for each eligible delivered order. The verified run returned **95,824 rows**, **0 duplicate orders**, and **12,272 negative reviews (12.81%)**.

## Run the Analysis

1. Open [`notebooks/logistic_regression.ipynb`](notebooks/logistic_regression.ipynb) in VS Code.
2. Select the Python 3.12 kernel from `.venv`.
3. Restart the kernel and choose **Run All**. The connection cell should print `Connected to PostgreSQL.` and the validation cells should show the counts above.
4. Check that the final cell writes the three results CSVs to `outputs/`. The notebook sets the NumPy seed to `42`.

## Where Results Live

| Result | Notebook step | Generated file |
| --- | --- | --- |
| Order count, negative-review count, and rate | Steps 4–5 | `outputs/negative_review_summary.csv` |
| Model coefficients, odds ratios, and confidence intervals | Steps 10–12 | `outputs/logistic_results.csv` |
| Precision and recall at the 0.50 threshold, measured on the fitted data | Step 13 | `outputs/precision_recall.csv` |

The final cell also exports the order-level dataset to `data/olist_abt.csv`.
