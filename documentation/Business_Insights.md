# Business Insights

The checked-in data is fictional and contains 100 projects, 500 milestones, and 200 risks. The repository includes SQL analysis queries but no saved SQL result exports. Figures below were calculated from the CSV files using the matching definitions in `sql/03_business_analysis.sql`; values visible in the report were cross-checked against the four Power BI screenshots. Monetary values are illustrative generic units.

## Project status and completion

- The portfolio contains 100 projects: 25 Completed, 55 In Progress, 12 Not Started, and 8 On Hold.
- The project completion rate is 25% (25 completed projects out of 100), matching the Project Overview screenshot.
- Of 500 milestones, 334 are Completed (66.8%), 158 are Not Started (31.6%), and 8 are In Progress (1.6%).
- The Milestone & Delivery screenshot shows 127 overdue milestones. This matches the CSV when counting unfinished milestones due before 2026-11-05. The count changes with the reporting date.

## Budget utilization and overruns

- Total project budget is 47,990,950 units and actual spending is 22,537,974.04 units. This gives 46.96% budget utilization, matching the rounded totals shown on the Financial Performance screenshot.
- Overall budget variance (budget minus actual spend) is positive 25,452,975.96 units, so the portfolio is under budget in aggregate.
- At the individual-project level, 11 projects have actual spending above budget. Their combined overrun is 134,682.46 units. This uses the variance definition in the SQL analysis query; portfolio-wide underspend does not mean every project is under budget.

## Risk severity and status

- The 200 risks are evenly distributed across the four severity levels: 50 each for Critical, High, Medium, and Low. This matches the Risk Analysis screenshot.
- The Project Overview screenshot shows 17 Open Critical risks. This is specifically the Critical severity and Open status combination.
- The SQL high-risk analysis uses a broader definition: a project is counted when it has a High or Critical risk whose status is not Closed. Applying that rule to the CSV identifies 59 projects with 67 such risk records. This includes Mitigating risks and is not the same measure as the dashboard's 17 Open Critical risks.

## Interpretation notes

- The overdue milestone figure is date-sensitive and should be refreshed with its reporting date stated.
- The SQL delayed-project KPI counts overdue unfinished projects, while a separate query also returns completed projects finished after their due date. These are different delay definitions.
- SQL and dashboard values describe generated training data only; they are not evidence about a real organization.
