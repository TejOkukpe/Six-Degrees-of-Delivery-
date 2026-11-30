# Six-Degrees-of-Delivery-BAN 5003
Business Analytics & AI Final Project — UTSA Fall 2026

### Putting this here for Tej. Will remove afterwards.


## Title & Summary
What Factors Best Predict Negative Reviews?

This project analyzes Olist order and shipping data using logistic regression to identify the strongest predictors of negative reviews (1–2 stars) so at-risk orders can be flagged for proactive customer support.


### Option 1: One-Click in Browser (GitHub Codespaces)
1. Click the green **<> Code** button -> **Codespaces** -> **Create codespace on main**.
2. Wait ~1 minute for the environment to build. PostgreSQL will start automatically with `olist_db` pre-loaded.
3. Open any `.sql` file and run queries using the built-in PostgreSQL extension, or run in the terminal:
   ```bash
   psql -h localhost -U postgres -d olist_db -f your_query.sql
   ```

### Option 2: Run Locally
1. Ensure PostgreSQL is installed on your machine.
2. Create the database and restore the dump from `data/olist_postgres.dump`:
   ```bash
   createdb -U postgres olist_db
   pg_restore -U postgres -d olist_db --no-owner --exit-on-error data/olist_postgres.dump
   ```
3. Verify the restore. The query should return `99441`:
   ```bash
   psql -U postgres -d olist_db -c 'SELECT COUNT(*) FROM olist.orders;'
   ```
  
## Install
Clone the repository and open in VS code.

Create a virtual environment:
```bash
python -m venv .venv
```
Activate the virtual environment in Windows PowerShell:
```powershell
.\.venv\Scripts\Activate.ps1
```
Install the required Python libraries in the terminal using:
```bash
pip install -r requirements.txt
```
## Data Load

For the local run, open [`notebooks/logistic_regression.ipynb`](notebooks/logistic_regression.ipynb) in VS Code, select the Python 3.12 `.venv` kernel, and choose **Restart & Run All**. The notebook connects to PostgreSQL at `localhost:5432` and defaults to the course database `BAN5003` and your local PostgreSQL username. PostgreSQL must be running and the database must contain the `olist` schema.

If you used `olist_db` in Codespaces or Option 2, set `PGDATABASE=olist_db` in the environment that launches VS Code. If your PostgreSQL login differs from your local username, also set `PGUSER` to your own database username. Keep any password in your local PostgreSQL settings.

The notebook runs [`sql/olist_analysis_data.sql`](sql/olist_analysis_data.sql) directly against PostgreSQL. The verified local run returned **95,824 orders**, **0 duplicate orders**, and **12,272 negative reviews (12.81%)**.

## Run the Analysis
  Open the Jupyter notebook in notebooks/
  Select the appropriate Python kernal
  Run all cells in order
  Review generated results in outputs/
>
A random seed of 42 is used in the analysis to make random results identical everytime.
```python
import numpy as np
np.random.seed(42)
```
 The parameter random_state= 42 is used

 Python dependencies were generated using:
```bash
pip freeze > requirements.txt
```
## Where the Results Live
  data/ — raw inputs (gitignored if >50MB)
  src/ or notebooks/ — all analysis code
  outputs/ — generated results and charts
