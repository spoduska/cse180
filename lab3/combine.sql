-- combine.sql

BEGIN TRANSACTION;

UPDATE Contract c
SET priority = u.priority,
    price = u.price,
    paymentMethod = 'WireTransfer'
FROM UpdateContract u
WHERE c.contractID = u.contractID;

INSERT INTO Contract (contractID, missionID, signedDate, priority, price,
                      paymentMethod)
SELECT u.contractID, NULL, CURRENT_DATE, u.priority, u.price, 'WireTransfer'
FROM UpdateContract u
WHERE NOT EXISTS (SELECT *
                  FROM Contract c
                  WHERE c.contractID = u.contractID);

COMMIT;
