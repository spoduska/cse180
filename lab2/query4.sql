-- Finds all contracts for which payloads have been integrated and for which
-- all of the following are true:
--  contract priority is high
--  date of integrationTime is May 1, 2026 or later
--  name of launch site that the contract's mission launches from has 'an'
--      appearing anywhere in it (siteName), with that capitalization
--  numTechnicians >= 5
--  payment method used for the contract is NULL

SELECT DISTINCT Contract.missionID AS theMissionID, integrationTime AS theIntegrationTime
FROM Contract, PayloadIntegration, Mission, LaunchSite
WHERE Contract.contractID = PayloadIntegration.contractID
  AND Contract.missionID = Mission.missionID
  AND launchSiteCode = siteCode
  AND priority = 'H'
  AND DATE(integrationTime) >= '2026-05-01'
  AND siteName LIKE '%an%'
  AND numTechnicians >= 5
  AND paymentMethod IS NULL;

