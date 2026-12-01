-- Query 05: Incident count by subcategory
-- Purpose: Examine incident volume across subcategories.

SELECT subcategory, COUNT(DISTINCT number) AS incident_count
FROM dbo.Incident_Analytics
GROUP BY subcategory
ORDER BY incident_count DESC;
