USE ProjectPortfolioTracker;
-- Expect 100 projects, 500 milestones and 200 risks.
SELECT 'Projects' AS TableName, COUNT(*) AS RowCount FROM dbo.Projects
UNION ALL SELECT 'Milestones', COUNT(*) FROM dbo.Milestones
UNION ALL SELECT 'Risks', COUNT(*) FROM dbo.Risks;
-- Duplicate key checks: each query should return zero rows.
SELECT ProjectID, COUNT(*) FROM dbo.Projects GROUP BY ProjectID HAVING COUNT(*) > 1;
SELECT MilestoneID, COUNT(*) FROM dbo.Milestones GROUP BY MilestoneID HAVING COUNT(*) > 1;
SELECT RiskID, COUNT(*) FROM dbo.Risks GROUP BY RiskID HAVING COUNT(*) > 1;
-- Foreign key checks (should return zero rows).
SELECT m.* FROM dbo.Milestones m LEFT JOIN dbo.Projects p ON p.ProjectID=m.ProjectID WHERE p.ProjectID IS NULL;
SELECT r.* FROM dbo.Risks r LEFT JOIN dbo.Projects p ON p.ProjectID=r.ProjectID WHERE p.ProjectID IS NULL;
-- Logical checks (should return zero rows).
SELECT * FROM dbo.Projects WHERE DueDate < StartDate OR CompletionPercentage NOT BETWEEN 0 AND 100
 OR ProjectBudget < 0 OR ActualSpend < 0
 OR (ProjectStatus='Completed' AND (CompletionPercentage<>100 OR ActualCompletionDate IS NULL))
 OR (ProjectStatus='Not Started' AND CompletionPercentage<>0);
SELECT * FROM dbo.Milestones WHERE (MilestoneStatus='Completed' AND ActualCompletionDate IS NULL)
 OR (MilestoneStatus<>'Completed' AND ActualCompletionDate IS NOT NULL);
