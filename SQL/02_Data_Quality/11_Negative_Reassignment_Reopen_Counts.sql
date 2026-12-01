-- Query 11: Check for negative reassignment or reopen counts
-- Purpose: Identify invalid negative count values.

SELECT *
FROM dbo.Incident_Analytics
WHERE reassignment_count < 0
   OR reopen_count < 0;
