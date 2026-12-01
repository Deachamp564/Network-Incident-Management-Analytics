-- Query 04: Incident count by category
-- Purpose: Identify the categories with the highest incident volumes.

SELECT category, COUNT(DISTINCT number) AS incident_count
FROM dbo.Incident_Analytics
GROUP BY category
ORDER BY incident_count DESC;
