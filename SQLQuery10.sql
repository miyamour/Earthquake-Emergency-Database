USE EarthquakeEmergencyInfoSystem;
GO

-- OUTPUT21
-- LOCAL TEMPORARY RELATION FOR JOIN RESULT


-- If the temporary table already exists, delete it first
DROP TABLE IF EXISTS #EmergencyJoinResult;

-- Create a local temporary table from a JOIN query
-- This table combines team, assignment, affected area,
-- earthquake, and location information.
SELECT
    ET.TeamID,
    ET.TeamName,
    ET.TeamType,
    TA.AssignmentID,
    TA.PriorityLevel,
    TA.TaskStatus,
    AA.AreaName,
    AA.DamageLevel,
    EQ.Magnitude,
    L.City,
    L.District
INTO #EmergencyJoinResult
FROM EmergencyTeam ET
JOIN TeamAssignment TA ON ET.TeamID = TA.TeamID
JOIN AffectedArea AA ON TA.AreaID = AA.AreaID
JOIN Earthquake EQ ON AA.EarthquakeID = EQ.EarthquakeID
JOIN Location L ON AA.LocationID = L.LocationID;
GO




-- Output 23
-- QUERIES ON LOCAL TEMPORARY RELATION


-- Query1: Display all rows in the temporary relation
SELECT *
FROM #EmergencyJoinResult;

-- Query2: List only high priority assignments
SELECT 
    TeamName,
    TeamType,
    AreaName,
    City,
    PriorityLevel,
    TaskStatus
FROM #EmergencyJoinResult
WHERE PriorityLevel = 'High';

-- Query3: Count assignments by team type
SELECT 
    TeamType,
    COUNT(*) AS TotalAssignments
FROM #EmergencyJoinResult
GROUP BY TeamType;

-- Query4: List assignments related to earthquakes greater than magnitude 6
SELECT 
    TeamName,
    AreaName,
    City,
    Magnitude
FROM #EmergencyJoinResult
WHERE Magnitude > 6
ORDER BY Magnitude DESC;
GO