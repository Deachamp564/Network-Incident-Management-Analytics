-- Query 09: Check selected columns for missing values
-- Purpose: Quantify missing values in key incident fields.

SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN number IS NULL THEN 1 ELSE 0 END) AS missing_number,
    SUM(CASE WHEN Opened_Date IS NULL THEN 1 ELSE 0 END) AS missing_opened_date,
    SUM(CASE WHEN Resolved_Date IS NULL THEN 1 ELSE 0 END) AS missing_resolved_date,
    SUM(CASE WHEN Closed_Date IS NULL THEN 1 ELSE 0 END) AS missing_closed_date,
    SUM(CASE WHEN assignment_group IS NULL THEN 1 ELSE 0 END) AS missing_assignment_group,
    SUM(CASE WHEN assigned_to IS NULL THEN 1 ELSE 0 END) AS missing_assigned_to
FROM dbo.Incident_Analytics;
