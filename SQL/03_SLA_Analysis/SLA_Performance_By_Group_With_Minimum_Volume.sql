-- SLA performance by assignment group; exclude groups with fewer than 100 incidents
SELECT
    assignment_group,
    COUNT(DISTINCT number) AS Total_Incidents,
    COUNT(DISTINCT CASE WHEN made_sla = 1 THEN number END) AS SLA_Met,
    COUNT(DISTINCT CASE WHEN made_sla = 0 THEN number END) AS SLA_Failed,
    CAST(100.0 * COUNT(DISTINCT CASE WHEN made_sla = 1 THEN number END)
        / NULLIF(COUNT(DISTINCT number), 0) AS DECIMAL(10,2)) AS SLA_Compliance_Percentage,
    CAST(100.0 * COUNT(DISTINCT CASE WHEN made_sla = 0 THEN number END)
        / NULLIF(COUNT(DISTINCT number), 0) AS DECIMAL(10,2)) AS SLA_Failure_Percentage
FROM dbo.Incident_Analytics
WHERE made_sla IN (0,1)
GROUP BY assignment_group
HAVING COUNT(DISTINCT number) >= 100
ORDER BY SLA_Failure_Percentage DESC;
