-- Query 07: Dataset date range
-- Purpose: Identify the earliest and latest incident opening dates.

SELECT
    MIN(Opened_Date) AS earliest_incident,
    MAX(Opened_Date) AS latest_incident,
    COUNT(DISTINCT number) AS total_incidents
FROM dbo.Incident_Analytics;
