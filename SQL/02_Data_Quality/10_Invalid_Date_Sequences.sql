-- Query 10: Summarise invalid date sequences without exposing incident-level records
-- Purpose: Quantify records where incident dates are not chronologically consistent.

SELECT
    COUNT(*) AS Invalid_Date_Sequence_Rows,
    COUNT(DISTINCT number) AS Affected_Incidents,
    SUM(CASE WHEN Resolved_Date < Opened_Date THEN 1 ELSE 0 END) AS Resolution_Before_Opening,
    SUM(CASE WHEN Closed_Date < Opened_Date THEN 1 ELSE 0 END) AS Closure_Before_Opening,
    SUM(CASE WHEN Resolved_Date > Closed_Date THEN 1 ELSE 0 END) AS Resolution_After_Closure
FROM dbo.Incident_Analytics
WHERE (Resolved_Date IS NOT NULL AND Opened_Date IS NOT NULL AND Resolved_Date < Opened_Date)
   OR (Closed_Date IS NOT NULL AND Opened_Date IS NOT NULL AND Closed_Date < Opened_Date)
   OR (Resolved_Date IS NOT NULL AND Closed_Date IS NOT NULL AND Resolved_Date > Closed_Date);
