-- Query 02: Incident count by state
-- Purpose: Understand how incidents are distributed across their current states.

SELECT incident_state, COUNT(DISTINCT number) AS incident_count
FROM dbo.Incident_Analytics
GROUP BY incident_state
ORDER BY incident_count DESC;
