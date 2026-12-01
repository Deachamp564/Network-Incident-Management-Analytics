-- Reopened incident overview
SELECT
    COUNT(DISTINCT number) AS Total_Incidents,
    COUNT(DISTINCT CASE WHEN COALESCE(reopen_count,0) > 0 THEN number END) AS Reopened_Incidents,
    CAST(100.0 * COUNT(DISTINCT CASE WHEN COALESCE(reopen_count,0) > 0 THEN number END)
        / NULLIF(COUNT(DISTINCT number),0) AS DECIMAL(10,2)) AS Reopened_Incident_Percentage,
    COUNT(DISTINCT CASE WHEN COALESCE(reopen_count,0) = 0 THEN number END) AS Not_Reopened_Incidents
FROM dbo.Incident_Analytics;