# Project Documentation

This folder contains the project brief, dataset reference, SQL usage guide, Power BI guide, and verified sample findings. The root [`README.md`](../README.md) provides the project overview and links to the dashboard screenshots.

## Project at a glance

The datasets contain 100 Projects, 500 Milestones (five per project), and 200 Risks (two per project), for 800 fictional records total. The completed Power BI report is stored at `../powerbi/Project_Portfolio_Management_Dashboard.pbix` and contains these four pages: Project Overview, Financial Performance, Milestone & Delivery, and Risk Analysis.

## Documents

- [Project objectives](Project_Objectives.md) — business question, scope, intended users, and assumptions.
- [Dataset dictionary](Dataset_Dictionary.md) — CSV fields, meanings, and dataset counts.
- [SQL analysis guide](SQL_Analysis_Guide.md) — setup, validation checks, and the queries in `../sql/`.
- [Power BI dashboard guide](PowerBI_Dashboard_Guide.md) — completed report pages, model, and KPI definitions.
- [Business insights](Business_Insights.md) — findings checked against the CSV data and dashboard screenshots.

## Reproducing the analysis

1. From the project root, use `data/generate_data.py` if you need to regenerate the fictional CSVs.
2. Follow the [SQL analysis guide](SQL_Analysis_Guide.md) to create the database, import the tables, and run validation and analysis queries in SSMS.
3. Open the included PBIX in Power BI Desktop and configure its SQL Server connection for your local database if prompted.

The repository includes SQL query scripts but no saved SQL result exports. Date-sensitive overdue results depend on the date of refresh or query execution.
