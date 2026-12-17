USE EarthquakeEmergencyInfoSystem;
GO

--hw 6 output12,13
-- (a) a Subquery


-- Query1a: Citizens staying in shelters with capacity > 500
SELECT FirstName, LastName
FROM Citizen
WHERE ShelterID IN (
    SELECT ShelterID
    FROM Shelter
    WHERE Capacity > 500
);

-- Query2a: Earthquakes that affected high risk areas
SELECT *
FROM Earthquake
WHERE EarthquakeID IN (
    SELECT EarthquakeID
    FROM AffectedArea
    WHERE RiskLevel = 'High'
);



-- (b) a Corelated Subquery


-- Query1b: Citizens older than average age
SELECT *
FROM Citizen C
WHERE Age > (
    SELECT AVG(Age)
    FROM Citizen
    WHERE LocationID = C.LocationID
);

-- Query2b: Shelters with above average population
SELECT *
FROM Shelter S
WHERE CurrentPeople > (
    SELECT AVG(CurrentPeople)
    FROM Shelter
    WHERE LocationID = S.LocationID
);



-- (c) UNION


-- Query1c: All cities from Location and shelter addresses (no duplicates)
SELECT City FROM Location
UNION
SELECT ShelterName FROM Shelter;

-- Query2c: Names of rescue and medical teams
SELECT TeamName FROM EmergencyTeam WHERE TeamType = 'Rescue'
UNION
SELECT TeamName FROM EmergencyTeam WHERE TeamType = 'Medical';



-- (d) UNION ALL


-- Query1d: All team names (including duplicates)
SELECT TeamName FROM EmergencyTeam
UNION ALL
SELECT TeamName FROM EmergencyTeam;

-- Query2d: All citizen and shelter names together
SELECT FirstName FROM Citizen
UNION ALL
SELECT ShelterName FROM Shelter;



-- (e) INTERSECT


-- Query1e: Cities that also appear as shelter names
SELECT City FROM Location
INTERSECT
SELECT ShelterName FROM Shelter;

-- Query2e: Teams that are both Rescue and Medical (logical test)
SELECT TeamName FROM EmergencyTeam WHERE TeamType = 'Rescue'
INTERSECT
SELECT TeamName FROM EmergencyTeam WHERE TeamType = 'Medical';



-- (f) EXCEPT


-- Query1f: Cities that are not shelter names
SELECT City FROM Location
EXCEPT
SELECT ShelterName FROM Shelter;

-- Query2f: Citizens who are not in shelters
SELECT CitizenID FROM Citizen
EXCEPT
SELECT CitizenID FROM Citizen WHERE ShelterID IS NOT NULL;



-- (g1) ISNULL


-- Query: Replace NULL shelter with 'No Shelter'
SELECT FirstName, ISNULL(CAST(ShelterID AS VARCHAR), 'No Shelter') AS ShelterInfo
FROM Citizen;


-- (g2) COALESCE


-- Query: Replace NULL phone with default text
SELECT FirstName, COALESCE(Phone, 'No Phone') AS PhoneInfo
FROM Citizen;


-- (g3) CASE


-- Query: Show readable citizen status
SELECT FirstName,
       CASE 
           WHEN Status = 'Safe' THEN 'No Danger'
           WHEN Status = 'Injured' THEN 'Needs Help'
           WHEN Status = 'Missing' THEN 'Search Needed'
           ELSE 'Unknown'
       END AS StatusDescription
FROM Citizen;
