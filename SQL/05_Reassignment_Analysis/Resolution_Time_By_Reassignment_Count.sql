-- Resolution duration and SLA failure rate by reassignment count
SELECT
    COALESCE(reassignment_count, 0) AS Reassignment_Count,
    COUNT(DISTINCT number) AS Total_Incidents,
    CAST(AVG(CAST(DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) AS DECIMAL(18,2))) / 60.0
        AS DECIMAL(18,2)) AS Average_Resolution_Hours,
    MAX(DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date)) / 60.0 AS Maximum_Resolution_Hours,
    CAST(100.0 * COUNT(DISTINCT CASE WHEN made_sla = 0 THEN number END)
        / NULLIF(COUNT(DISTINCT number), 0) AS DECIMAL(10,2)) AS SLA_Failure_Percentage
FROM dbo.Incident_Analytics
WHERE Opened_Date IS NOT NULL
  AND Resolved_Date IS NOT NULL
  AND Resolved_Date > Opened_Date
  AND made_sla IN (0,1)
GROUP BY COALESCE(reassignment_count, 0)
ORDER BY Reassignment_Count;
