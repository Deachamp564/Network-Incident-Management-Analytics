-- Resolution time by incident state
SELECT
    incident_state,
    COUNT(DISTINCT number) AS Resolved_Incident_Count,
    CAST(AVG(DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 60.0) AS DECIMAL(18,2)) AS Average_Resolution_Hours,
    CAST(AVG(DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 1440.0) AS DECIMAL(18,2)) AS Average_Resolution_Days
FROM dbo.Incident_Analytics
WHERE Opened_Date IS NOT NULL
  AND Resolved_Date IS NOT NULL
  AND Resolved_Date > Opened_Date
GROUP BY incident_state
ORDER BY Average_Resolution_Hours DESC;