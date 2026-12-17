USE EarthquakeEmergencyInfoSystem;
GO

--HW4 output8,9

-- (a)retrieveallthetuplesofarelation.Displayalltheattributevalues.


-- Query1a: Display all citizens
SELECT * FROM Citizen;

-- Query2a: Display all shelters
SELECT * FROM Shelter;



-- (b)retrieveallthetuplesofarelation.Displaysomebutnotallattributevalues.


-- Query1b: Display citizen names and status
SELECT FirstName, LastName, Status
FROM Citizen;

-- Query2b: Display shelter name and capacity
SELECT ShelterName, Capacity
FROM Shelter;



-- (c)retrievethetuplesthatsatisfysomecondition.


-- Query1c: Citizens who are injured
SELECT *
FROM Citizen
WHERE Status = 'Injured';

-- Query2c: Earthquakes with magnitude greater than 6
SELECT *
FROM Earthquake
WHERE Magnitude > 6;



-- (d)retrievethetuplesthatsatisfysomecondition.QueryshouldincludetheLIKEoperator.


-- Query1d: Citizens whose name starts with 'A'
SELECT *
FROM Citizen
WHERE FirstName LIKE 'A%';

-- Query2d: Shelters containing 'Center' in name
SELECT *
FROM Shelter
WHERE ShelterName LIKE '%Center%';



-- (e)retrievethetuplesthatsatisfysomecondition.
--Outputshouldbesorted–sortingonasingleattribute.


-- Query1e: Citizens ordered by age
SELECT *
FROM Citizen
ORDER BY Age DESC;

-- Query2e: Earthquakes ordered by magnitude
SELECT *
FROM Earthquake
ORDER BY Magnitude DESC;



-- (f)retrievethetuplesthatsatisfysomecondition.
--Outputshouldbesorted–sortingonmorethanoneattribute.


-- Query1f: Citizens sorted by status then age
SELECT *
FROM Citizen
ORDER BY Status, Age DESC;

-- Query2f: Shelters sorted by capacity and current people
SELECT *
FROM Shelter
ORDER BY Capacity DESC, CurrentPeople DESC;



-- (g)retrievethefirst5tuplesofarelation.


-- Query1g: First 5 citizens
SELECT TOP 5 *
FROM Citizen;

-- Query2g: First 5 shelters
SELECT TOP 5 *
FROM Shelter;



-- (h)retrieve20%ofthetuplesofarelation.


-- Query1h: 20% of citizens
SELECT TOP 20 PERCENT *
FROM Citizen;

-- Query2h: 20% of shelters
SELECT TOP 20 PERCENT *
FROM Shelter;



-- (i)implementaquerythatgroupsarelationonaspecificattribute,
--andappliesSUM,COUNT,MIN,MAXaggregatefunctionsoneachgroup.


-- Query1i: Count citizens by status
SELECT Status, COUNT(*) AS Total
FROM Citizen
GROUP BY Status;

-- Query2i: Total supply quantity per category
SELECT Category,
       SUM(Quantity) AS TotalQuantity,
       COUNT(*) AS ItemCount,
       MIN(Quantity) AS MinQuantity,
       MAX(Quantity) AS MaxQuantity
FROM Supply
GROUP BY Category;



-- (j)Listalltherelationsyouhavecreatedinyourdatabaseusingall
--threetechniquesyouhavelearned.


-- Query1j: List tables using INFORMATION_SCHEMA
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

-- Query2j: List tables using sys.tables
SELECT name
FROM sys.tables;

-- Query3j: List tables using sp_help
EXEC sp_help;