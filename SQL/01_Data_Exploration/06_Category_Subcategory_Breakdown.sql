-- Query 06: Incident count by category and subcategory
-- Purpose: Explore the combined distribution of categories and subcategories.

SELECT category, subcategory, COUNT(DISTINCT number) AS total_incidents
FROM dbo.Incident_Analytics
GROUP BY category, subcategory
ORDER BY total_incidents DESC;
