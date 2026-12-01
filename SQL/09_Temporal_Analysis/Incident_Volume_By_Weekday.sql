-- Incident volume by day of week
SELECT
    DATENAME(WEEKDAY, Opened_Date) AS Day_Name,
    DATEPART(WEEKDAY, Opened_Date) AS Day_Number,
    COUNT(DISTINCT number) AS Incident_Count
FROM dbo.Incident_Analytics
WHERE Opened_Date IS NOT NULL
GROUP BY DATENAME(WEEKDAY, Opened_Date), DATEPART(WEEKDAY, Opened_Date)
ORDER BY Day_Number;