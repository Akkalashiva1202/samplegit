# databricks-platform-practice

Practice repo for Git workflows (branch, commit, pull request, merge, conflicts)
using realistic Databricks platform files.

## Structure
- `terraform/`  - Databricks cluster and Unity Catalog configuration
- `notebooks/`  - PySpark notebook for the daily sales ETL
- `sql/`        - Reporting SQL
- `docs/`       - Runbook for failed job tickets

## Workflow
1. Create a branch: `git checkout -b feature/<short-description>`
2. Make changes and commit with a clear message
3. Push and open a pull request
4. Get a review, resolve any conflicts, then merge into `main`
