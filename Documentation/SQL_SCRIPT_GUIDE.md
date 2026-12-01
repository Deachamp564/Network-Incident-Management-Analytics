# SQL Script Guide

The SQL analysis is organized by phase. Scripts should be run against the local project database, not any employer or production system.

## Database
`NetworkOperationsAnalytics`

## Main table
`dbo.Incident_Analytics`

## Analysis phases
1. Data Exploration
2. Data Quality
3. SLA Analysis
4. Resolution Time
5. Reassignment Analysis
6. Assignment Group Analysis
7. Reopened Incident Analysis
8. Subcategory Analysis
9. Temporal Analysis

## Public-release note
Aggregate scripts are appropriate for publication. Do not publish individual-incident investigation queries that select ticket numbers, assigned/resolved user names, or other potentially identifying fields. The original raw data file is excluded.
