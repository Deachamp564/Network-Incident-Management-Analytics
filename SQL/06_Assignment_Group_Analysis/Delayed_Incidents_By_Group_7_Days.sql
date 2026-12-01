-- Incidents with resolution duration greater than seven days, grouped by assignment group
SELECT
    assignment_group,
    COUNT(DISTINCT number) AS Delayed_Incidents,
    CAST(AVG(DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 60.0) AS DECIMAL(18,2)) AS Average_Resolution_Hours
FROM dbo.Incident_Analytics
WHERE Opened_Date IS NOT NULL
  AND Resolved_Date IS NOT NULL
  AND Resolved_Date > Opened_Date
  AND DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) > 10080
GROUP BY assignment_group
ORDER BY Delayed_Incidents DESC;
