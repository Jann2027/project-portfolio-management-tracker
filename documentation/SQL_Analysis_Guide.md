# SQL Analysis Guide

The project includes three SQL Server scripts in `sql/`. The datasets contain 100 Projects, 500 Milestones, and 200 Risks.

## Setup and validation

Use SQL Server Management Studio (SSMS) and run the scripts in numeric order:

1. Run `sql/01_create_tables.sql` to create the `ProjectPortfolioTracker` database and its three tables.
2. Import `data/projects.csv` first, followed by `data/milestones.csv` and `data/risks.csv`. Map blank completion dates to `NULL`.
3. Run `sql/02_validation.sql`. It returns table row counts and result sets for duplicate keys, orphaned milestone or risk records, and project or milestone logical checks. Empty exception result sets indicate no rows were found by those checks; the script itself does not store a validation report.
4. Run `sql/03_business_analysis.sql` to review portfolio measures.

The expected table counts are 100, 500, and 200, respectively. The create script defines primary keys, the two child-table foreign keys, and project date, percentage, and status checks.

## Analysis in `03_business_analysis.sql`

The script contains queries for:

- Project records, status counts, and average completion by status.
- Project-level budget variance and variance percentage. Variance is budget minus actual spend; positive is under budget and negative is over budget.
- Milestone counts grouped by status. Its `CompletionRate` column is calculated within each status group, so it is 100% for the Completed group and 0% for other groups; it is not an overall milestone completion rate.
- Projects that are overdue and unfinished, plus projects completed after their due date, with days late.
- Risk counts by severity and status, and project-level counts of unresolved High or Critical risks (risk status is not Closed).
- Department and project manager comparisons, plus portfolio-level project, budget, spending, and variance totals.

The script does not query overdue milestones. The dashboard screenshot reports 127 overdue milestones for its displayed report state; see [`Business_Insights.md`](Business_Insights.md) for the date used to verify that figure against the CSV.

## Interpreting date-sensitive results

The detailed project delay query includes overdue unfinished projects and completed-late projects. The final portfolio KPI query counts only overdue unfinished projects as delayed. Keep those definitions distinct when reporting a headline delay measure. The queries use SQL Server `GETDATE()`, so overdue results depend on the date the query is run.

Run one query at a time when reviewing results. The repository contains the query scripts, not saved SQL result exports; compare the output with the documented CSV and dashboard findings where appropriate.
