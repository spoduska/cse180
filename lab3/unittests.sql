-- unittests.sql

-- Foreign Key 1: missionID 999 does not exist in Mission
INSERT INTO Contract (contractID, missionID, signedDate, priority, price, paymentMethod)
VALUES (250, 999, '2026-01-01', 'H', 10000.0, 'WireTransfer');

-- Foreign Key 2: payloadID 999 does not exist in Payload
INSERT INTO PayloadIntegration (contractID, payloadID, integrationTime, numTechnicians, baySlot)
VALUES (201, 999, '2026-02-26 10:00:00', 5, 'A3');

-- Foreign Key 3: contractID 999 does not exist in Contract
INSERT INTO PayloadIntegration (contractID, payloadID, integrationTime, numTechnicians, baySlot)
VALUES (999, 1, '2026-02-26 10:00:00', 5, 'A3');

-- siteLaunchPadsPositive: meets constraint
UPDATE LaunchSite SET numLaunchPads = 4 WHERE siteCode = 'KSC';

-- siteLaunchPadsPositive: violates constraint
UPDATE LaunchSite SET numLaunchPads = 0 WHERE siteCode = 'KSC';

-- validMissionOutcome: meets constraint
UPDATE Mission SET outcome = 'P' WHERE missionID = 104;

-- validMissionOutcome: violates constraint
UPDATE Mission SET outcome = 'X' WHERE missionID = 104;

-- ifNullPriceThenNullMethod: meets constraint (contract 212's paymentMethod is already NULL)
UPDATE Contract SET price = NULL WHERE contractID = 212;

-- ifNullPriceThenNullMethod: violates constraint (contract 201's paymentMethod is 'WireTransfer')
UPDATE Contract SET price = NULL WHERE contractID = 201;
