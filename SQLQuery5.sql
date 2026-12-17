USE EarthquakeEmergencyInfoSystem;
GO

-- HW 5 output10,11
-- (a)aJOINcombining2relations.


-- Query1a: List citizens with their shelter names
SELECT C.FirstName, C.LastName, S.ShelterName
FROM Citizen C
JOIN Shelter S ON C.ShelterID = S.ShelterID;

-- Query2a: List supplies with shelter names
SELECT S.SupplyName, S.Quantity, SH.ShelterName
FROM Supply S
JOIN Shelter SH ON S.ShelterID = SH.ShelterID;



-- (b)aJOINcombining3relations.


-- Query1b: Citizens, their shelters, and location info
SELECT C.FirstName, C.LastName, SH.ShelterName, L.City
FROM Citizen C
JOIN Shelter SH ON C.ShelterID = SH.ShelterID
JOIN Location L ON SH.LocationID = L.LocationID;

-- Query2b: Teams assigned to areas and earthquake info
SELECT ET.TeamName, AA.AreaName, EQ.Magnitude
FROM EmergencyTeam ET
JOIN TeamAssignment TA ON ET.TeamID = TA.TeamID
JOIN AffectedArea AA ON TA.AreaID = AA.AreaID
JOIN Earthquake EQ ON AA.EarthquakeID = EQ.EarthquakeID;



-- (c)aLEFTOUTERJOIN.


-- Query1c: All citizens and their shelters (including those without shelter)
SELECT C.FirstName, C.LastName, S.ShelterName
FROM Citizen C
LEFT JOIN Shelter S ON C.ShelterID = S.ShelterID;

-- Query2c: All emergency teams and their assignments
SELECT ET.TeamName, TA.TaskStatus
FROM EmergencyTeam ET
LEFT JOIN TeamAssignment TA ON ET.TeamID = TA.TeamID;



-- (d)aRIGHTOUTERJOIN.


-- Query1d: All shelters and citizens staying there
SELECT S.ShelterName, C.FirstName
FROM Citizen C
RIGHT JOIN Shelter S ON C.ShelterID = S.ShelterID;

-- Query2d: All areas and assigned teams
SELECT AA.AreaName, ET.TeamName
FROM EmergencyTeam ET
RIGHT JOIN TeamAssignment TA ON ET.TeamID = TA.TeamID
RIGHT JOIN AffectedArea AA ON TA.AreaID = AA.AreaID;



-- (e)aFULLOUTERJOIN.


-- Query1e: All citizens and shelters (matching or not)
SELECT C.FirstName, S.ShelterName
FROM Citizen C
FULL OUTER JOIN Shelter S ON C.ShelterID = S.ShelterID;

-- Query2e: All teams and assignments (matching or not)
SELECT ET.TeamName, TA.TaskStatus
FROM EmergencyTeam ET
FULL OUTER JOIN TeamAssignment TA ON ET.TeamID = TA.TeamID;



-- (f)aCROSSJOIN.


-- Query1f: All combinations of citizens and shelters
SELECT C.FirstName, S.ShelterName
FROM Citizen C
CROSS JOIN Shelter S;

-- Query2f: All combinations of teams and areas
SELECT ET.TeamName, AA.AreaName
FROM EmergencyTeam ET
CROSS JOIN AffectedArea AA;



-- (g)aSELFJOIN(ifitmakessenseforyourdatabase).


-- Query1g: Teams and their supervisors
SELECT T1.TeamName AS Team, T2.TeamName AS Supervisor
FROM EmergencyTeam T1
LEFT JOIN EmergencyTeam T2 ON T1.SupervisorTeamID = T2.TeamID;

-- Query2g: Show teams supervised by same supervisor
SELECT T1.TeamName, T2.TeamName AS SameSupervisorTeam
FROM EmergencyTeam T1
JOIN EmergencyTeam T2 
ON T1.SupervisorTeamID = T2.SupervisorTeamID
WHERE T1.TeamID <> T2.TeamID;