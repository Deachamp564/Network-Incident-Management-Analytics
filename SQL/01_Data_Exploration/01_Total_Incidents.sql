-- Query 01: Total number of incidents
-- Purpose: Establish the overall incident volume.

SELECT COUNT(DISTINCT number) AS total_incidents
FROM dbo.Incident_Analytics;
