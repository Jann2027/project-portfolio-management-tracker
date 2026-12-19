# Power BI Dashboard Guide

The Power BI report is complete and saved as [`powerbi/Project_Portfolio_Management_Dashboard.pbix`](../powerbi/Project_Portfolio_Management_Dashboard.pbix). It uses the 100 Projects, 500 Milestones, and 200 Risks in the project datasets. Configure the SQL Server data source for your local `ProjectPortfolioTracker` database if Power BI prompts for a connection, then refresh as needed.

## Completed report pages

The report has four pages:

1. **Project Overview** — project status and completion, department comparison, open critical risks, and overdue milestones. [Screenshot](../screenshots/Project%20Overview.png)
2. **Financial Performance** — portfolio budget, spending, utilization, remaining budget, and spending by department. [Screenshot](../screenshots/Financial%20Performance.png)
3. **Milestone & Delivery** — milestone status and counts, overdue milestones, and milestone timing by year. [Screenshot](../screenshots/Milestone%20and%20Delivery.png)
4. **Risk Analysis** — risk counts by severity and status, with project-level risk details. [Screenshot](../screenshots/Risk%20Analysis.png)

## Data model

Load Projects, Milestones, and Risks as separate tables. Use one-to-many relationships from `Projects[ProjectID]` to `Milestones[ProjectID]` and `Risks[ProjectID]`, with Projects as the central table. These relationships are also defined by the SQL foreign keys in `sql/01_create_tables.sql`.

## KPI definitions

The following DAX definitions document the project's core measures and can be used to review or reproduce the calculations. They describe the intended calculations; the PBIX is the source for the report's implementation and visual configuration.

```DAX
Total Projects = DISTINCTCOUNT(Projects[ProjectID])
Completed Projects = CALCULATE([Total Projects], Projects[ProjectStatus] = "Completed")
In Progress Projects = CALCULATE([Total Projects], Projects[ProjectStatus] = "In Progress")
Project Completion Rate = DIVIDE([Completed Projects], [Total Projects], 0)
Delayed Projects = CALCULATE([Total Projects], FILTER(Projects, Projects[ProjectStatus] <> "Completed" && Projects[DueDate] < TODAY()))
Total Project Budget = SUM(Projects[ProjectBudget])
Actual Project Spending = SUM(Projects[ActualSpend])
Budget Variance = [Total Project Budget] - [Actual Project Spending]
Milestones Completed = CALCULATE(DISTINCTCOUNT(Milestones[MilestoneID]), Milestones[MilestoneStatus] = "Completed")
Milestone Completion Rate = DIVIDE([Milestones Completed], DISTINCTCOUNT(Milestones[MilestoneID]), 0)
High-Risk Projects = CALCULATE(DISTINCTCOUNT(Risks[ProjectID]), Risks[RiskSeverity] IN {"High", "Critical"}, Risks[RiskStatus] <> "Closed")
```

Format rates as percentages and budget figures consistently. Positive budget variance means underspend; negative variance means overspend. The SQL portfolio delayed-project KPI and the DAX `Delayed Projects` definition both count overdue unfinished projects. The separate SQL detail query also returns completed projects finished after their due dates.

The Project Overview screenshot's **Open Critical Risks** card uses the narrower Critical severity plus Open status combination. It is different from **High-Risk Projects**, which includes unresolved High or Critical risks, including those in Mitigating status.

## Using the report

Open the PBIX in Power BI Desktop. If prompted, update the SQL Server connection to your local server and database, then refresh. Review the four report pages and interact with the visuals to explore the portfolio. Overdue measures depend on the report date and can change after refresh.
