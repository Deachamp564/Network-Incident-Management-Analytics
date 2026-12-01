-- Overall incident state and resolution-date coverage
SELECT
    COUNT(DISTINCT number) AS Total_Incidents,
    COUNT(DISTINCT CASE WHEN incident_state = 'Closed' THEN number END) AS Closed_Incidents,
    COUNT(DISTINCT CASE WHEN incident_state = 'Resolved' THEN number END) AS Resolved_Incidents,
    COUNT(DISTINCT CASE WHEN incident_state = 'New' THEN number END) AS New_Incidents,
    COUNT(DISTINCT CASE WHEN Resolved_Date IS NOT NULL THEN number END) AS Incidents_With_Resolution_Date,
    CAST(100.0 * COUNT(DISTINCT CASE WHEN Resolved_Date IS NOT NULL THEN number END)
        / NULLIF(COUNT(DISTINCT number), 0) AS DECIMAL(10,2)) AS Resolution_Rate_Percentage
FROM dbo.Incident_Analytics;
