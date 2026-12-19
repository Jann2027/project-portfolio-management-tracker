USE ProjectPortfolioTracker;
-- Project progress and status
SELECT ProjectID, ProjectName, ProjectStatus, CompletionPercentage, DueDate FROM dbo.Projects ORDER BY DueDate;
SELECT ProjectStatus, COUNT(*) AS Projects, AVG(CAST(CompletionPercentage AS decimal(5,2))) AS AvgCompletion
FROM dbo.Projects GROUP BY ProjectStatus;
-- Budget variance: positive means under budget; negative means overspend.
SELECT ProjectID, ProjectName, ProjectBudget, ActualSpend,
 ProjectBudget-ActualSpend AS BudgetVariance,
 CAST(100.0*(ProjectBudget-ActualSpend)/NULLIF(ProjectBudget,0) AS decimal(6,2)) AS VariancePercent
FROM dbo.Projects;
-- Milestone completion
SELECT MilestoneStatus, COUNT(*) AS Milestones,
 CAST(100.0*SUM(CASE WHEN MilestoneStatus='Completed' THEN 1 ELSE 0 END)/COUNT(*) AS decimal(6,2)) AS CompletionRate
FROM dbo.Milestones GROUP BY MilestoneStatus;
-- Delayed projects: unfinished after due date, or completed after due date.
SELECT ProjectID, ProjectName, ProjectStatus, DueDate, ActualCompletionDate,
 CASE WHEN ActualCompletionDate IS NOT NULL THEN DATEDIFF(day,DueDate,ActualCompletionDate)
 ELSE DATEDIFF(day,DueDate,CAST(GETDATE() AS date)) END AS DaysLate
FROM dbo.Projects WHERE (ProjectStatus<>'Completed' AND DueDate<CAST(GETDATE() AS date))
 OR ActualCompletionDate>DueDate;
-- Risk analysis
SELECT RiskSeverity, RiskStatus, COUNT(*) AS RiskCount FROM dbo.Risks GROUP BY RiskSeverity,RiskStatus;
SELECT p.ProjectID,p.ProjectName,COUNT(r.RiskID) AS HighOrCriticalRisks
FROM dbo.Projects p JOIN dbo.Risks r ON p.ProjectID=r.ProjectID
WHERE r.RiskSeverity IN ('High','Critical') AND r.RiskStatus<>'Closed'
GROUP BY p.ProjectID,p.ProjectName ORDER BY HighOrCriticalRisks DESC;
-- Department performance
SELECT Department,COUNT(*) AS ProjectCount,
 SUM(ProjectBudget) AS TotalBudget,SUM(ActualSpend) AS ActualSpend,
 AVG(CAST(CompletionPercentage AS decimal(5,2))) AS AvgCompletion,
 SUM(CASE WHEN ProjectStatus='Completed' THEN 1 ELSE 0 END) AS CompletedProjects
FROM dbo.Projects GROUP BY Department ORDER BY Department;
-- Manager performance
SELECT ProjectManager,COUNT(*) AS ProjectCount,
 AVG(CAST(CompletionPercentage AS decimal(5,2))) AS AvgCompletion,
 SUM(CASE WHEN ProjectStatus='Completed' THEN 1 ELSE 0 END) AS CompletedProjects,
 SUM(ProjectBudget-ActualSpend) AS TotalBudgetVariance
FROM dbo.Projects GROUP BY ProjectManager ORDER BY ProjectCount DESC;
-- KPI definitions: completion rate = completed / all; milestone rate = completed / all;
-- delayed rate = overdue unfinished / all; high-risk projects = projects with open high/critical risk.
SELECT COUNT(*) AS TotalProjects,
 SUM(CASE WHEN ProjectStatus='Completed' THEN 1 ELSE 0 END) AS CompletedProjects,
 SUM(CASE WHEN ProjectStatus='In Progress' THEN 1 ELSE 0 END) AS InProgressProjects,
 SUM(CASE WHEN ProjectStatus<>'Completed' AND DueDate<CAST(GETDATE() AS date) THEN 1 ELSE 0 END) AS DelayedProjects,
 CAST(100.0*SUM(CASE WHEN ProjectStatus='Completed' THEN 1 ELSE 0 END)/COUNT(*) AS decimal(6,2)) AS ProjectCompletionRate,
 SUM(ProjectBudget) AS TotalBudget,SUM(ActualSpend) AS ActualSpending,SUM(ProjectBudget-ActualSpend) AS BudgetVariance
FROM dbo.Projects;
