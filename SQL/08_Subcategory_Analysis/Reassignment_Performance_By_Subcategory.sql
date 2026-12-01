-- Reassignment metrics by subcategory
SELECT
    subcategory,
    COUNT(DISTINCT number) AS Total_Incidents,
    COUNT(DISTINCT CASE WHEN COALESCE(reassignment_count,0) > 0 THEN number END) AS Reassigned_Incidents,
    CAST(100.0 * COUNT(DISTINCT CASE WHEN COALESCE(reassignment_count,0) > 0 THEN number END)
        / NULLIF(COUNT(DISTINCT number),0) AS DECIMAL(10,2)) AS Reassignment_Percentage,
    CAST(AVG(COALESCE(reassignment_count,0) * 1.0) AS DECIMAL(10,2)) AS Average_Reassignments
FROM dbo.Incident_Analytics
GROUP BY subcategory
ORDER BY Reassignment_Percentage DESC;