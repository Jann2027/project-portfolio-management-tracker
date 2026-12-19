-- Run in SQL Server Management Studio. Create an empty database first if needed.
CREATE DATABASE ProjectPortfolioTracker;
GO
USE ProjectPortfolioTracker;
GO
CREATE TABLE dbo.Projects (
 ProjectID varchar(10) NOT NULL PRIMARY KEY, ProjectName varchar(150) NOT NULL,
 Department varchar(60) NOT NULL, ProjectManager varchar(80) NOT NULL,
 StartDate date NOT NULL, DueDate date NOT NULL, ActualCompletionDate date NULL,
 ProjectStatus varchar(20) NOT NULL, CompletionPercentage int NOT NULL,
 ProjectBudget decimal(12,2) NOT NULL, ActualSpend decimal(12,2) NOT NULL,
 CONSTRAINT CK_Projects_Dates CHECK (DueDate >= StartDate),
 CONSTRAINT CK_Projects_Pct CHECK (CompletionPercentage BETWEEN 0 AND 100),
 CONSTRAINT CK_Projects_Status CHECK (ProjectStatus IN ('Completed','In Progress','Not Started','On Hold'))
);
CREATE TABLE dbo.Milestones (
 MilestoneID varchar(12) NOT NULL PRIMARY KEY, ProjectID varchar(10) NOT NULL,
 MilestoneName varchar(100) NOT NULL, MilestoneDueDate date NOT NULL,
 MilestoneStatus varchar(20) NOT NULL, ActualCompletionDate date NULL,
 CONSTRAINT FK_Milestones_Projects FOREIGN KEY (ProjectID) REFERENCES dbo.Projects(ProjectID)
);
CREATE TABLE dbo.Risks (
 RiskID varchar(12) NOT NULL PRIMARY KEY, ProjectID varchar(10) NOT NULL,
 RiskCategory varchar(40) NOT NULL, RiskDescription varchar(250) NOT NULL,
 RiskSeverity varchar(20) NOT NULL, RiskStatus varchar(20) NOT NULL,
 MitigationPlan varchar(250) NOT NULL, RiskOwner varchar(80) NOT NULL,
 CONSTRAINT FK_Risks_Projects FOREIGN KEY (ProjectID) REFERENCES dbo.Projects(ProjectID)
);
-- Import CSVs using SSMS: database > Tasks > Import Flat File. Import Projects first,
-- then Milestones and Risks. Map empty date values to NULL and preserve column types.
