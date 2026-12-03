-- Payloads whose name starts with 'S' which are integrated under a contract
-- whose price is greater than 20000, where mission of that contract launches
-- from a launch site that has exactly 2 launch pads

SELECT DISTINCT payloadName AS thePayloadName, launchSiteCode AS theLaunchSiteCode, price AS thePrice
FROM Payload, PayloadIntegration, Contract, Mission, LaunchSite
WHERE Payload.payloadID = PayloadIntegration.payloadID
  AND PayloadIntegration.contractID = Contract.contractID
  AND Contract.missionID = Mission.missionID
  AND launchSiteCode = siteCode
  AND payloadName LIKE 'S%'
  AND price > 20000
  AND numLaunchPads = 2;
