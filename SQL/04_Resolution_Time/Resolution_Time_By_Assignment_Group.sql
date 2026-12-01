-- Average resolution time by assignment group, with minimum population of 100
SELECT
    assignment_group,
    COUNT(DISTINCT number) AS Resolved_Incident_Count,
    CAST(AVG(DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 60.0) AS DECIMAL(18,2)) AS Average_Resolution_Hours,
    CAST(AVG(DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 1440.0) AS DECIMAL(18,2)) AS Average_Resolution_Days
FROM dbo.Incident_Analytics
WHERE Opened_Date IS NOT NULL
  AND Resolved_Date IS NOT NULL
  AND Resolved_Date > Opened_Date
GROUP BY assignment_group
HAVING COUNT(DISTINCT number) >= 100
ORDER BY Average_Resolution_Hours DESC;