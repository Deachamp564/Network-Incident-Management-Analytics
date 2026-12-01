-- Query 10: Check for invalid date sequences
-- Purpose: Identify records where incident dates are not chronologically consistent.

SELECT number, Opened_Date, Resolved_Date, Closed_Date
FROM dbo.Incident_Analytics
WHERE Resolved_Date < Opened_Date
   OR Closed_Date < Opened_Date
   OR Resolved_Date > Closed_Date;
