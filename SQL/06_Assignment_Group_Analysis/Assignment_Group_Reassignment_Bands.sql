-- Assignment Group 70: SLA failure and resolution duration by reassignment band
SELECT
    CASE
        WHEN COALESCE(reassignment_count,0) = 0 THEN '0'
        WHEN COALESCE(reassignment_count,0) = 1 THEN '1'
        WHEN COALESCE(reassignment_count,0) BETWEEN 2 AND 3 THEN '2-3'
        ELSE '4+'
    END AS Reassignment_Band,
    COUNT(DISTINCT number) AS Total_Incidents,
    COUNT(DISTINCT CASE WHEN made_sla = 0 THEN number END) AS SLA_Failed,
    CAST(100.0 * COUNT(DISTINCT CASE WHEN made_sla = 0 THEN number END)
        / NULLIF(COUNT(DISTINCT number),0) AS DECIMAL(10,2)) AS SLA_Failure_Percentage,
    CAST(AVG(CASE WHEN Resolved_Date > Opened_Date
        THEN DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 60.0 END) AS DECIMAL(18,2)) AS Average_Resolution_Hours
FROM dbo.Incident_Analytics
WHERE assignment_group = 'Group 70'
  AND made_sla IN (0,1)
GROUP BY
    CASE
        WHEN COALESCE(reassignment_count,0) = 0 THEN '0'
        WHEN COALESCE(reassignment_count,0) = 1 THEN '1'
        WHEN COALESCE(reassignment_count,0) BETWEEN 2 AND 3 THEN '2-3'
        ELSE '4+'
    END
ORDER BY Reassignment_Band;