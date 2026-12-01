-- Query 12: Missing resolution dates by incident state
-- Purpose: Understand how missing resolution dates are distributed across states.

SELECT
    incident_state,
    COUNT(*) AS incident_count,
    SUM(CASE WHEN Resolved_Date IS NULL THEN 1 ELSE 0 END) AS missing_resolution_date
FROM dbo.Incident_Analytics
GROUP BY incident_state
ORDER BY incident_count DESC;
