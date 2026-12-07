# Portfolio Assets & Release Checklist

## Dashboard assets

- [x] Add an aggregate-only dashboard screenshot to the repository
- [x] Embed the dashboard screenshot in the README
- [ ] Add a second screenshot only if it helps show a distinct analysis view
- [ ] Review the PBIX file before considering publication; it is currently kept local
- [x] Ensure the public screenshot shows aggregate visuals rather than incident-level records

## Repository release

- [x] README describes the project and dataset provenance
- [x] SQL analysis folders are organized into nine phases
- [x] SQL guide and project status documentation added
- [x] Raw CSV excluded from repository
- [x] .gitignore protects common data exports
- [x] Data-quality scripts updated to return aggregate checks
- [ ] Review all SQL scripts for consistency, assumptions and dependencies
- [ ] Complete separate SQL-to-Power BI metric validation
- [ ] Add final portfolio case study link when available

## Screenshot guidance

Use screenshots of aggregate charts and KPI cards only. Avoid showing Data view, Power Query previews, incident ticket numbers, assignee/resolver fields, or raw records.
