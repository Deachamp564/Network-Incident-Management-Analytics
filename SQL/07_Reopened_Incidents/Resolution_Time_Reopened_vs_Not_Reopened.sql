-- Resolution time comparison for reopened and not-reopened incidents
SELECT
    CASE WHEN COALESCE(reopen_count,0) > 0 THEN 'Reopened' ELSE 'Not Reopened' END AS Reopen_Status,
    COUNT(DISTINCT number) AS Incident_Count,
    CAST(AVG(DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 60.0) AS DECIMAL(18,2)) AS Average_Resolution_Hours,
    CAST(AVG(DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 1440.0) AS DECIMAL(18,2)) AS Average_Resolution_Days
FROM dbo.Incident_Analytics
WHERE Opened_Date IS NOT NULL
  AND Resolved_Date IS NOT NULL
  AND Resolved_Date > Opened_Date
GROUP BY CASE WHEN COALESCE(reopen_count,0) > 0 THEN 'Reopened' ELSE 'Not Reopened' END
ORDER BY Reopen_Status;