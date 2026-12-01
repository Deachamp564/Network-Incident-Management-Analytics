-- Aggregate data-quality summary (no incident identifiers)
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT number) AS Unique_Incidents,
    COUNT(*) - COUNT(DISTINCT number) AS Possible_Duplicate_Rows,
    SUM(CASE WHEN number IS NULL THEN 1 ELSE 0 END) AS Missing_Incident_Numbers,
    SUM(CASE WHEN Opened_Date IS NULL THEN 1 ELSE 0 END) AS Missing_Opened_Dates,
    SUM(CASE WHEN Resolved_Date IS NULL THEN 1 ELSE 0 END) AS Missing_Resolved_Dates,
    SUM(CASE WHEN Closed_Date IS NULL THEN 1 ELSE 0 END) AS Missing_Closed_Dates,
    SUM(CASE WHEN Resolved_Date < Opened_Date THEN 1 ELSE 0 END) AS Invalid_Resolution_Date_Sequences,
    SUM(CASE WHEN reassignment_count < 0 THEN 1 ELSE 0 END) AS Negative_Reassignment_Counts,
    SUM(CASE WHEN reopen_count < 0 THEN 1 ELSE 0 END) AS Negative_Reopen_Counts
FROM dbo.Incident_Analytics;
