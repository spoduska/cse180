SELECT m.missionID, m.rocketType,
       COUNT(*) AS numPremium,
       AVG(c.price) AS avgPremiumPrice
FROM Mission m, Contract c
WHERE m.missionID = c.missionID
  AND c.priority = 'H'
  AND c.price >= 90000.00
GROUP BY m.missionID, m.rocketType
ORDER BY m.missionID;

--  missionid | rockettype | numpremium |  avgpremiumprice
-- -----------+------------+------------+--------------------
--        101 | Falcon 9   |         32 | 94942.187500000000
--        102 | Falcon 9   |         31 | 95182.258064516129
--        103 | Ariane 6   |         31 | 94846.774193548387
--        104 | Starship   |         31 | 94953.225806451613
--        105 | Soyuz 2    |         30 | 94775.000000000000
--        106 | H3         |         31 | 95016.129032258065
--        107 | PSLV       |         30 | 94935.000000000000
--        108 | New Glenn  |         33 | 95045.454545454545
--        109 | Starship   |         29 | 94958.620689655172
--        110 | Falcon 9   |         32 | 94900.000000000000
--        111 | Falcon 9   |         28 | 95016.071428571429
--        112 | Ariane 6   |         32 | 94907.812500000000
--        113 | Falcon 9   |         30 | 95200.000000000000

EXPLAIN ANALYZE
SELECT m.missionID, m.rocketType,
       COUNT(*) AS numPremium,
       AVG(c.price) AS avgPremiumPrice
FROM Mission m, Contract c
WHERE m.missionID = c.missionID
  AND c.priority = 'H'
  AND c.price >= 90000.00
GROUP BY m.missionID, m.rocketType
ORDER BY m.missionID;

-- Parallel Seq Scan on contract, Execution Time: 37.209 ms

CREATE INDEX ContractIndex ON Contract(priority, price);

SELECT m.missionID, m.rocketType,
       COUNT(*) AS numPremium,
       AVG(c.price) AS avgPremiumPrice
FROM Mission m, Contract c
WHERE m.missionID = c.missionID
  AND c.priority = 'H'
  AND c.price >= 90000.00
GROUP BY m.missionID, m.rocketType
ORDER BY m.missionID;

--  missionid | rockettype | numpremium |  avgpremiumprice
-- -----------+------------+------------+--------------------
--        101 | Falcon 9   |         32 | 94942.187500000000
--        102 | Falcon 9   |         31 | 95182.258064516129
--        103 | Ariane 6   |         31 | 94846.774193548387
--        104 | Starship   |         31 | 94953.225806451613
--        105 | Soyuz 2    |         30 | 94775.000000000000
--        106 | H3         |         31 | 95016.129032258065
--        107 | PSLV       |         30 | 94935.000000000000
--        108 | New Glenn  |         33 | 95045.454545454545
--        109 | Starship   |         29 | 94958.620689655172
--        110 | Falcon 9   |         32 | 94900.000000000000
--        111 | Falcon 9   |         28 | 95016.071428571429
--        112 | Ariane 6   |         32 | 94907.812500000000
--        113 | Falcon 9   |         30 | 95200.000000000000

EXPLAIN ANALYZE
SELECT m.missionID, m.rocketType,
       COUNT(*) AS numPremium,
       AVG(c.price) AS avgPremiumPrice
FROM Mission m, Contract c
WHERE m.missionID = c.missionID
  AND c.priority = 'H'
  AND c.price >= 90000.00
GROUP BY m.missionID, m.rocketType
ORDER BY m.missionID;

-- Bitmap Index Scan on contractindex, Execution Time: 1.794 ms

-- The result did not change, because an index only changes how matching rows
-- are found, not which rows match. The Execution Time decreased because the
-- index lets PostgreSQL go directly to the ~2% of contracts with priority 'H'
-- instead of scanning the whole Contract table.
