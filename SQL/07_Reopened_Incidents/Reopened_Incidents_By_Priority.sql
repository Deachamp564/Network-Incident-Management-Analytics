-- Reopened incidents by priority
SELECT
    priority,
    COUNT(DISTINCT number) AS Reopened_Incident_Count
FROM dbo.Incident_Analytics
WHERE COALESCE(reopen_count,0) > 0
GROUP BY priority
ORDER BY Reopened_Incident_Count DESC;