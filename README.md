# Network Incident Management Analytics

SQL-based analysis of incident management performance, SLA compliance, resolution time, reassignment patterns, and operational trends.

## Project Overview

This independent portfolio project explores an incident management dataset to understand where incidents are concentrated, how SLA performance varies, and how reassignment and reopening relate to resolution outcomes.

The analysis uses SQL Server for querying and Power BI for dashboarding and visualization.

## Objectives

- Examine incident volume across states, priorities, categories, subcategories, and time periods.
- Assess SLA compliance and failure patterns.
- Explore resolution time and long-running incidents.
- Analyze reassignment patterns and their relationship with SLA performance.
- Compare outcomes across assignment groups and subcategories.
- Investigate reopened incidents.

## Dataset

**Incident Management Process Enriched Event Log** — sourced from the UCI Machine Learning Repository.

- 141,712 event records
- 24,918 unique incidents in the source dataset
- Anonymized ServiceNow incident-management data

**Source:** [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/498/incident+management+process+enriched+event+log)  
**DOI:** [10.24432/C57S4H](https://doi.org/10.24432/C57S4H)  
**License:** CC BY 4.0

This is an independent portfolio project and is not connected to my employer's live network or operational systems. Raw data is not included in this repository.

## Analysis Areas

1. Data exploration
2. Data quality checks
3. SLA analysis
4. Resolution-time analysis
5. Reassignment analysis
6. Assignment-group analysis
7. Reopened incident analysis
8. Subcategory analysis
9. Temporal analysis

## Tools

- Microsoft SQL Server
- SQL
- Power BI

## Repository Structure

```text
.
├── SQL/
│   ├── 01_Data_Exploration/
│   ├── 02_Data_Quality/
│   ├── 03_SLA_Analysis/
│   ├── 04_Resolution_Time/
│   ├── 05_Reassignment_Analysis/
│   ├── 06_Assignment_Group_Analysis/
│   ├── 07_Reopened_Incidents/
│   ├── 08_Subcategory_Analysis/
│   └── 09_Temporal_Analysis/
├── Documentation/
│   ├── ASSETS_AND_RELEASE_CHECKLIST.md
│   ├── POWER_BI_DASHBOARD.md
│   ├── PROJECT_STATUS.md
│   └── SQL_SCRIPT_GUIDE.md
├── .gitignore
├── README.md
└── Screenshot 2026-12-02 012040.png
```

## Power BI Dashboard

The report includes incident volume and headline KPIs, SLA performance, assignment-group and priority comparisons, reopened incident analysis, monthly trends, and reassignment/subcategory analysis.

![Incident Management Dashboard](Screenshot%202026-12-02%20012040.png)

See [dashboard documentation](Documentation/POWER_BI_DASHBOARD.md) for the report outline and current validation status.

## SQL Notes

The repository contains 45 SQL analysis scripts, including aggregate analysis queries and data-quality checks. They are intended to run against the local project database described in [the SQL Script Guide](Documentation/SQL_SCRIPT_GUIDE.md).

Public scripts are designed to return aggregate results rather than individual incident investigation records. Raw incident data and individual ticket-level outputs are excluded.

## Author

**Caleb Hope Oluwayemi**  
Telecom Operations | Incident Management | Data Analytics
