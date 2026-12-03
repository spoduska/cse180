DROP SCHEMA IF EXISTS week3 CASCADE;
CREATE SCHEMA week3;
SET search_path TO week3;

CREATE TABLE Astronaut (
    astronautID     INTEGER PRIMARY KEY,
    astronautName   VARCHAR(40) NOT NULL,
    agency          VARCHAR(40),
    UNIQUE (astronautName)
);

CREATE TABLE Contract (
    contractID      INTEGER PRIMARY KEY,
    missionID       INTEGER,
    signedDate      DATE,
    paymentMethod   VARCHAR(40),
    UNIQUE (signedDate, paymentMethod, missionID)
);

-- c. duplicate key, alice exists
-- e. null value violates not-null constraint
-- f. duplicate key value
-- h. null value in astronautname
-- j. duplicate key already



-- SELECT s.bar
-- FROM Sells s, Beers b
-- WHERE s.beer = b.beer AND s.bar <> 'Joes'
-- GROUP BY s.bar, b.manf
-- HAVING COUNT(*) >= 2;


-- (*) < for each row