-- Missions that have at least one contract funded by a government grant, and
-- have never (in any contract, using any payment method) had a contract whose
-- price is greater than 50000.

SELECT missionID AS theMissionID, rocketType AS theRocketType
FROM Mission
WHERE EXISTS (SELECT * FROM Contract
              WHERE Contract.missionID = Mission.missionID
              AND paymentMethod = 'GovernmentGrant')
  AND NOT EXISTS (SELECT * FROM Contract
                WHERE Contract.missionID = Mission.missionID AND price > 50000)
ORDER BY theRocketType DESC, theMissionID;
