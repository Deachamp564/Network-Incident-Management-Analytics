-- Incident volume by hour of day
SELECT
    DATEPART(HOUR, Opened_Date) AS Opened_Hour,
    COUNT(DISTINCT number) AS Incident_Count
FROM dbo.Incident_Analytics
WHERE Opened_Date IS NOT NULL
GROUP BY DATEPART(HOUR, Opened_Date)
ORDER BY Opened_Hour;