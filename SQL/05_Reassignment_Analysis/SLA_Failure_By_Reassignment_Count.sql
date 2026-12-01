-- SLA failure rate by exact reassignment count
SELECT
    COALESCE(reassignment_count, 0) AS Reassignment_Count,
    COUNT(DISTINCT number) AS Total_Incidents,
    COUNT(DISTINCT CASE WHEN made_sla = 1 THEN number END) AS SLA_Met,
    COUNT(DISTINCT CASE WHEN made_sla = 0 THEN number END) AS SLA_Failed,
    CAST(100.0 * COUNT(DISTINCT CASE WHEN made_sla = 0 THEN number END)
        / NULLIF(COUNT(DISTINCT number), 0) AS DECIMAL(10,2)) AS SLA_Failure_Percentage
FROM dbo.Incident_Analytics
WHERE made_sla IN (0,1)
GROUP BY COALESCE(reassignment_count, 0)
ORDER BY Reassignment_Count;
