# SQL Script Guide

## Database
Local project database: `NetworkOperationsAnalytics`

## Main analytics table
`dbo.Incident_Analytics`

## Analysis folders
1. Data Exploration
2. Data Quality
3. SLA Analysis
4. Resolution Time
5. Reassignment Analysis
6. Assignment Group Analysis
7. Reopened Incident Analysis
8. Subcategory Analysis
9. Temporal Analysis

## Usage
Run the scripts against your local project database. Most scripts are aggregate queries intended to support portfolio analysis and Power BI visuals.

## Publishing and privacy
- Raw source CSV is not included in this public repository.
- Avoid publishing individual incident identifiers, resolver/assignee names, or detailed row-level incident investigation outputs.
- Use aggregate query outputs for portfolio screenshots and written findings.

## Interpretation notes
- Group and subcategory results can be affected by population size.
- Reassignment and reopening patterns are associations, not proof of causation.
- The source dataset covers a limited time window; do not interpret changes outside that period.
- Confirm calculations against the local SQL results before publishing metric claims.
