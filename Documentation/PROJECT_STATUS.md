# Project Status

## Project

Network Incident Management Analytics — an independent portfolio project using the UCI Incident Management Process Enriched Event Log (anonymized ServiceNow incident records).

## Scope

- SQL Server analysis and data-quality checks
- SLA performance analysis
- Resolution-time analysis
- Reassignment and reopened incident analysis
- Assignment-group and subcategory comparisons
- Temporal trends
- Power BI dashboard

## Dataset

- Source: UCI Machine Learning Repository
- Dataset: Incident Management Process Enriched Event Log
- DOI: 10.24432/C57S4H
- License: CC BY 4.0
- Raw data is intentionally not stored in this public repository.

## Repository status

- Nine SQL analysis folders are present.
- 45 SQL scripts are currently published.
- Four supporting Markdown documents are present.
- Dashboard screenshot is stored in the repository root and embedded in the README.
- The raw source CSV and Power BI PBIX file are not published.

## Publication safeguards

- Public data-quality scripts return aggregate checks rather than incident-level rows.
- Do not publish raw CSV files, individual incident identifiers, assignee/resolver names, or detailed row-level incident outputs.
- Use aggregate query outputs for portfolio screenshots and written findings.

## Validation status

The dashboard visuals have been built. SQL-to-Power BI metric validation and final dashboard QA have intentionally not been completed yet and remain separate from this repository-structure and publication-safety review.

## Remaining release tasks

1. Complete a consistency and dependency review of the SQL scripts.
2. Confirm that the scripts' assumptions match the documented local database schema.
3. Review the dashboard metrics separately before making new metric claims.
4. Add the final Notion case study link when the case study is ready.
