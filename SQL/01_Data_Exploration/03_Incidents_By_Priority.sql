-- Query 03: Incident count by priority
-- Purpose: Examine the distribution of incidents by priority.

SELECT priority, COUNT(DISTINCT number) AS incident_count
FROM dbo.Incident_Analytics
GROUP BY priority
ORDER BY incident_count DESC;
