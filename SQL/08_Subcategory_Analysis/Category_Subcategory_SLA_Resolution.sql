-- Category and subcategory SLA and resolution performance
SELECT
    category,
    subcategory,
    COUNT(DISTINCT number) AS Total_Incidents,
    COUNT(DISTINCT CASE WHEN made_sla = 0 THEN number END) AS SLA_Failed,
    CAST(100.0 * COUNT(DISTINCT CASE WHEN made_sla = 0 THEN number END)
        / NULLIF(COUNT(DISTINCT number),0) AS DECIMAL(10,2)) AS SLA_Failure_Percentage,
    CAST(AVG(CASE WHEN Resolved_Date > Opened_Date
        THEN DATEDIFF_BIG(MINUTE, Opened_Date, Resolved_Date) / 60.0 END) AS DECIMAL(18,2)) AS Average_Resolution_Hours
FROM dbo.Incident_Analytics
WHERE made_sla IN (0,1)
GROUP BY category, subcategory
ORDER BY Total_Incidents DESC;