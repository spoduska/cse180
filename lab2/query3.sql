-- Astronauts, excluding the astronaut whose name (astronautName) is
-- 'Sophia Kim', who were assigned to the exact same rocket type on at least
-- 2 different missions

SELECT DISTINCT MissionCrew.astronautID AS theAstronautID
FROM MissionCrew, Mission, Astronaut
WHERE MissionCrew.missionID = Mission.missionID
  AND MissionCrew.astronautID = Astronaut.astronautID
  AND astronautName <> 'Sophia Kim'
GROUP BY MissionCrew.astronautID, rocketType
HAVING COUNT(*) >= 2;
