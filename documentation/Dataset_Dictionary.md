# Dataset Dictionary

All data is fictional. Dates use ISO `YYYY-MM-DD`; blank completion dates mean not completed. Currency is an illustrative generic unit (no currency conversion is intended).

The datasets contain 100 Projects, 500 Milestones (five per project), and 200 Risks (two per project), for 800 records total.

## Projects (`data/projects.csv`)

| Column | Meaning |
|---|---|
| ProjectID | Unique project key (P001–P100) |
| ProjectName | Fictional descriptive project title |
| Department | Owning business department |
| ProjectManager | Fictional manager name |
| StartDate / DueDate | Planned project boundaries |
| ActualCompletionDate | Actual finish date; blank until finished |
| ProjectStatus | Completed, In Progress, Not Started, or On Hold |
| CompletionPercentage | Whole-number progress from 0 to 100 |
| ProjectBudget / ActualSpend | Approved budget and recorded spend |

## Milestones (`data/milestones.csv`)

| Column | Meaning |
|---|---|
| MilestoneID | Unique milestone key |
| ProjectID | Parent project foreign key |
| MilestoneName | One of five standard delivery checkpoints |
| MilestoneDueDate | Planned checkpoint date |
| MilestoneStatus | Completed, In Progress, or Not Started |
| ActualCompletionDate | Actual finish date for completed checkpoints |

## Risks (`data/risks.csv`)

| Column | Meaning |
|---|---|
| RiskID | Unique risk key |
| ProjectID | Parent project foreign key |
| RiskCategory / RiskDescription | Risk type and plain-language example |
| RiskSeverity | Low, Medium, High, or Critical |
| RiskStatus | Open, Mitigating, or Closed |
| MitigationPlan | Suggested fictional response |
| RiskOwner | Fictional person accountable for follow-up |
