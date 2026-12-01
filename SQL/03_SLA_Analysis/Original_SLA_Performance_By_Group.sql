-- Original aggregate analysis: SLA performance by assignment group
SELECT
    assignment_group,
    COUNT(DISTINCT number) AS Total_Incidents,
    COUNT(DISTINCT CASE WHEN made_sla = 1 THEN number END) AS SLA_Met,
    COUNT(DISTINCT CASE WHEN made_sla = 0 THEN number END) AS SLA_Failed,
    CAST(100.0 * COUNT(DISTINCT CASE WHEN made_sla = 0 THEN number END)
        / NULLIF(COUNT(DISTINCT number), 0) AS DECIMAL(10,2)) AS SLA_Failure_Percentage
FROM dbo.Incident_Analytics
GROUP BY assignment_group
ORDER BY SLA_Failed DESC;
