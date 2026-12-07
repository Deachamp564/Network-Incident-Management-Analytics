-- Query 11: Summarise negative reassignment or reopen counts without exposing incident-level records
-- Purpose: Quantify invalid negative count values.

SELECT
    COUNT(*) AS Invalid_Count_Rows,
    COUNT(DISTINCT number) AS Affected_Incidents,
    SUM(CASE WHEN reassignment_count < 0 THEN 1 ELSE 0 END) AS Negative_Reassignment_Counts,
    SUM(CASE WHEN reopen_count < 0 THEN 1 ELSE 0 END) AS Negative_Reopen_Counts
FROM dbo.Incident_Analytics
WHERE reassignment_count < 0
   OR reopen_count < 0;
