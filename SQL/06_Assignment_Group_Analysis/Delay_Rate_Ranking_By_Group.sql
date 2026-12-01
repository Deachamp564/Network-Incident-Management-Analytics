-- Rank assignment groups by incidents resolved after 24 hours.
-- Minimum group volume is 100 incidents to reduce small-sample distortion.
SELECT
    assignment_group,
    COUNT(DISTINCT number) AS Total_Incidents,
    COUNT(DISTINCT CASE WHEN DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) > 1440 THEN number END) AS Delayed_Incidents,
    CAST(100.0 * COUNT(DISTINCT CASE WHEN DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) > 1440 THEN number END)
        / NULLIF(COUNT(DISTINCT number), 0) AS DECIMAL(10,2)) AS Delayed_Percentage,
    CAST(AVG(DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 60.0) AS DECIMAL(18,2)) AS Average_Resolution_Hours
FROM dbo.Incident_Analytics
WHERE Opened_Date IS NOT NULL
  AND Resolved_Date IS NOT NULL
  AND Resolved_Date > Opened_Date
GROUP BY assignment_group
HAVING COUNT(DISTINCT number) >= 100
ORDER BY Delayed_Percentage DESC;
