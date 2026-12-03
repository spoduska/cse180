-- createview.sql

CREATE VIEW RideshareMissionView AS
SELECT m.missionID, m.rocketType,
    COUNT(*) AS totalContracts,
    SUM(c.price) AS totalRevenue
FROM Mission m, Contract c
WHERE m.missionID = c.missionID
GROUP BY m.missionID, m.rocketType
HAVING COUNT (*) >= 2;
