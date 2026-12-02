# Runbook: Failed Daily Sales Workflow

## Symptoms
- Databricks Workflow `daily_sales_etl` shows a failed run
- Dashboard has no fresh data

## Steps
1. Open the failed run and note which task failed and the error message.
2. Open Spark UI for the failed stage. Check for skewed tasks and spill.
3. Check driver and executor logs for OutOfMemoryError, missing files, or permission errors.
4. Quick fix: rerun the task, on a larger cluster if memory related.
5. Verify row counts in `sales_catalog.gold.daily_sales`.
6. Notify the stakeholder that data is refreshed.

## Escalation
- Code or logic bug: send logs and findings to the data engineer.
- Platform outage: share status updates and expected recovery time.

## Prevent repeats
- Add an alert for runs that take much longer than normal.
- Record root cause in the Jira ticket and update this runbook.
