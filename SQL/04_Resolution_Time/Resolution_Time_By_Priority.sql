-- Average and median resolution time by priority
-- Calculate incident-level durations first, then aggregate by priority.

WITH ResolvedIncidents AS (
    SELECT DISTINCT
        number,
        priority,
        DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 60.0 AS Resolution_Hours
    FROM dbo.Incident_Analytics
    WHERE Opened_Date IS NOT NULL
      AND Resolved_Date IS NOT NULL
      AND Resolved_Date > Opened_Date
),
PriorityMetrics AS (
    SELECT
        priority,
        number,
        Resolution_Hours,
        PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY Resolution_Hours)
            OVER (PARTITION BY priority) AS Median_Resolution_Hours
    FROM ResolvedIncidents
)
SELECT
    priority,
    COUNT(*) AS Resolved_Incident_Count,
    CAST(AVG(Resolution_Hours) AS DECIMAL(18,2)) AS Average_Resolution_Hours,
    CAST(MAX(Median_Resolution_Hours) AS DECIMAL(18,2)) AS Median_Resolution_Hours
FROM PriorityMetrics
GROUP BY priority
ORDER BY priority;
