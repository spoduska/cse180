-- if minSuccessfulMissions <= 0 or maxRewarded <= 0, return -1
-- an astronaut is eligible if both of these hold
-- - they crewed at least minSuccessfulMissions missions with outcome = 'S'
-- - every compensation value of theirs in MissionCrew is < 120000.00, across all missions
-- sort by yearsExperience (highest first), breaking ties with smaller astronautID. Reward the first maxRewarded
-- return how many astronauts were rewarded

CREATE OR REPLACE FUNCTION
rewardCrewFunction(minSuccessfulMissions INTEGER, maxRewarded INTEGER)
RETURNS INTEGER AS $$

    DECLARE
        numRewarded     INTEGER;    -- Num astronauts rewarded, the value returned
        theAstronautID  INTEGER;    -- The astronaut being rewarded

    DECLARE rewardCursor CURSOR FOR
        SELECT a.astronautID
        FROM Astronaut a, MissionCrew mc, Mission m
        WHERE a.astronautID = mc.astronautID
        AND mc.missionID = m.missionID
        AND m.outcome = 'S'
        AND a.astronautID NOT IN (SELECT mc2.astronautID
                                    FROM MissionCrew mc2
                                    WHERE mc2.compensation >= 120000.00)
        GROUP BY a.astronautID, a.yearsExperience
        HAVING COUNT(*) >= minSuccessfulMissions
        ORDER BY a.yearsExperience DESC, a.astronautID ASC;

    BEGIN

        -- Input Validation
        IF minSuccessfulMissions <= 0 OR maxRewarded <= 0 THEN
            RETURN -1;  -- Illegal param value
        END IF;

        numRewarded := 0;

        OPEN rewardCursor;

        LOOP

            FETCH rewardCursor INTO theAstronautID;

            -- Exit when there are no more astronauts or when maxRewarded is met
            EXIT WHEN NOT FOUND OR numRewarded >= maxRewarded;

            -- 10% raise on every mission this astronaut was on
            UPDATE MissionCrew
            SET compensation = compensation * 1.10
            WHERE astronautID = theAstronautID;

            numRewarded := numRewarded + 1;

        END LOOP;
        CLOSE rewardCursor;

        RETURN numRewarded;

    END

$$ LANGUAGE plpgsql;
