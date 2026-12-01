-- Average and median resolution time by priority
SELECT
    priority,
    COUNT(DISTINCT number) AS Resolved_Incident_Count,
    CAST(AVG(DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 60.0) AS DECIMAL(18,2)) AS Average_Resolution_Hours,
    CAST(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 60.0)
        OVER (PARTITION BY priority) AS DECIMAL(18,2)) AS Median_Resolution_Hours
FROM dbo.Incident_Analytics
WHERE Opened_Date IS NOT NULL
  AND Resolved_Date IS NOT NULL
  AND Resolved_Date > Opened_Date
GROUP BY priority;