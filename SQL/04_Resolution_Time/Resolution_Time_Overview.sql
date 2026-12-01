-- Resolution-time overview for valid resolved incidents
SELECT
    COUNT(DISTINCT number) AS Resolved_Incidents_With_Valid_Dates,
    CAST(AVG(DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 60.0) AS DECIMAL(18,2)) AS Average_Resolution_Hours,
    CAST(AVG(DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 1440.0) AS DECIMAL(18,2)) AS Average_Resolution_Days,
    CAST(AVG(CASE WHEN DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) <= 1440 THEN 1.0 ELSE 0.0 END) * 100 AS DECIMAL(10,2)) AS Resolved_Within_24_Hours_Percentage
FROM dbo.Incident_Analytics
WHERE Opened_Date IS NOT NULL
  AND Resolved_Date IS NOT NULL
  AND Resolved_Date > Opened_Date;