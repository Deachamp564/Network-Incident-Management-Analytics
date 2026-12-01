-- Delayed incident share by assignment group; delay threshold is seven days
SELECT
    assignment_group,
    COUNT(DISTINCT number) AS Total_Incidents,
    COUNT(DISTINCT CASE WHEN DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) > 10080 THEN number END) AS Delayed_Incidents,
    CAST(100.0 * COUNT(DISTINCT CASE WHEN DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) > 10080 THEN number END)
        / NULLIF(COUNT(DISTINCT number), 0) AS DECIMAL(10,2)) AS Delayed_Percentage
FROM dbo.Incident_Analytics
WHERE Opened_Date IS NOT NULL
  AND Resolved_Date IS NOT NULL
  AND Resolved_Date > Opened_Date
GROUP BY assignment_group
ORDER BY Delayed_Percentage DESC;
