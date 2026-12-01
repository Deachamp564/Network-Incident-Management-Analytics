-- Distribution of resolved incidents across duration bands
WITH Resolved AS (
    SELECT DISTINCT
        number,
        DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 60.0 AS Resolution_Hours
    FROM dbo.Incident_Analytics
    WHERE Opened_Date IS NOT NULL
      AND Resolved_Date IS NOT NULL
      AND Resolved_Date > Opened_Date
)
SELECT
    CASE
        WHEN Resolution_Hours <= 24 THEN '0-24 Hours'
        WHEN Resolution_Hours <= 168 THEN '1-7 Days'
        WHEN Resolution_Hours <= 720 THEN '8-30 Days'
        ELSE 'Over 30 Days'
    END AS Resolution_Duration_Band,
    COUNT(*) AS Incident_Count,
    CAST(100.0 * COUNT(*) / NULLIF((SELECT COUNT(*) FROM Resolved),0) AS DECIMAL(10,2)) AS Percentage
FROM Resolved
GROUP BY
    CASE
        WHEN Resolution_Hours <= 24 THEN '0-24 Hours'
        WHEN Resolution_Hours <= 168 THEN '1-7 Days'
        WHEN Resolution_Hours <= 720 THEN '8-30 Days'
        ELSE 'Over 30 Days'
    END
ORDER BY Incident_Count DESC;