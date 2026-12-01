-- Query 08: Check for duplicate incident numbers
-- Purpose: Identify incident numbers appearing in more than one row.

SELECT number, COUNT(*) AS record_count
FROM dbo.Incident_Analytics
GROUP BY number
HAVING COUNT(*) > 1
ORDER BY record_count DESC;
