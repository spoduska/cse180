-- Find missionID and astronautID for all assignments whose associated mission
-- has the earliest actual launch date.

SELECT MissionCrew.missionID AS theMissionID, astronautID AS theAstronautID
FROM MissionCrew, Mission
WHERE MissionCrew.missionID = Mission.missionID
  AND DATE(actualLaunch) = (SELECT MIN(DATE(actualLaunch))
                            FROM MissionCrew, Mission
                            WHERE MissionCrew.missionID = Mission.missionID);
