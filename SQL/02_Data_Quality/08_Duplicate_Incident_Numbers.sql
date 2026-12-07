-- Query 08: Summarise duplicate incident-number records without exposing identifiers
-- Purpose: Quantify possible duplicate rows for data-quality assessment.

SELECT
    COUNT(*) AS Duplicate_Incident_Numbers,
    SUM(record_count - 1) AS Possible_Duplicate_Rows
FROM (
    SELECT number, COUNT(*) AS record_count
    FROM dbo.Incident_Analytics
    WHERE number IS NOT NULL
    GROUP BY number
    HAVING COUNT(*) > 1
) AS DuplicateSummary;
