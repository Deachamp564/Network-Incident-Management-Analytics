-- SLA failure rate comparison: reopened vs. never-reopened incidents
SELECT
    CASE WHEN COALESCE(reopen_count,0) > 0 THEN 'Reopened' ELSE 'Not Reopened' END AS Reopen_Status,
    COUNT(DISTINCT number) AS Incident_Count,
    COUNT(DISTINCT CASE WHEN made_sla = 1 THEN number END) AS SLA_Met,
    COUNT(DISTINCT CASE WHEN made_sla = 0 THEN number END) AS SLA_Failed,
    CAST(100.0 * COUNT(DISTINCT CASE WHEN made_sla = 0 THEN number END)
        / NULLIF(COUNT(DISTINCT number),0) AS DECIMAL(10,2)) AS SLA_Failure_Percentage
FROM dbo.Incident_Analytics
WHERE made_sla IN (0,1)
GROUP BY CASE WHEN COALESCE(reopen_count,0) > 0 THEN 'Reopened' ELSE 'Not Reopened' END
ORDER BY Reopen_Status;