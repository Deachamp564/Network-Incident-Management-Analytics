-- Long-duration incidents (>30 days) by assignment group
SELECT
    assignment_group,
    COUNT(DISTINCT number) AS Total_Resolved_Incidents,
    COUNT(DISTINCT CASE WHEN DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) > 43200 THEN number END) AS Above_30_Days,
    CAST(100.0 * COUNT(DISTINCT CASE WHEN DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) > 43200 THEN number END)
        / NULLIF(COUNT(DISTINCT number), 0) AS DECIMAL(10,2)) AS Above_30_Days_Percentage,
    COUNT(DISTINCT CASE WHEN DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) > 43200 AND made_sla = 0 THEN number END) AS SLA_Failed_Above_30_Days,
    CAST(AVG(CASE WHEN DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) > 43200
        THEN DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 60.0 END) AS DECIMAL(18,2)) AS Average_Long_Resolution_Hours
FROM dbo.Incident_Analytics
WHERE Opened_Date IS NOT NULL
  AND Resolved_Date IS NOT NULL
  AND Resolved_Date > Opened_Date
  AND made_sla IN (0,1)
GROUP BY assignment_group
HAVING COUNT(DISTINCT number) >= 20
ORDER BY Above_30_Days DESC;
