USE EarthquakeEmergencyInfoSystem;
GO

--hw7 output14,15
-- (a)query/queriesthatmakeuseofthefollowingStringfunctions
--(youneedtouseallthefunctionsatleastonce):
--ASCII,CHAR,LTRIM,TRIM,LOWER,UPPER,REVERSE,LEN,LEFT,RIGHT,CHARINDEX,SUBSTRING,
--REPLICATE,SPACE,PATINDEX,REPLACE,STUFF.


-- Query1: Use ASCII and CHAR functions on citizen names
SELECT 
    FirstName,
    ASCII(FirstName) AS FirstLetterASCII,
    CHAR(65) AS CharacterA
FROM Citizen;

-- Query2: Use LTRIM, TRIM, LOWER, and UPPER
SELECT 
    FirstName,
    LTRIM('     Emergency') AS LtrimExample,
    TRIM('     Shelter     ') AS TrimExample,
    LOWER(FirstName) AS LowerName,
    UPPER(LastName) AS UpperSurname
FROM Citizen;

-- Query3: Use REVERSE and LEN
SELECT 
    ShelterName,
    REVERSE(ShelterName) AS ReversedShelterName,
    LEN(ShelterName) AS ShelterNameLength
FROM Shelter;

-- Query4: Use LEFT, RIGHT, CHARINDEX, and SUBSTRING
SELECT 
    ShelterName,
    LEFT(ShelterName, 5) AS FirstFiveLetters,
    RIGHT(ShelterName, 5) AS LastFiveLetters,
    CHARINDEX('Center', ShelterName) AS CenterPosition,
    SUBSTRING(ShelterName, 1, 7) AS FirstSevenCharacters
FROM Shelter;

-- Query5: Use REPLICATE and SPACE
SELECT 
    FirstName + SPACE(3) + LastName AS FullNameWithSpace,
    REPLICATE('*', 5) + FirstName AS NameWithStars
FROM Citizen;

-- Query6: Use PATINDEX, REPLACE, and STUFF
SELECT 
    ShelterName,
    PATINDEX('%Center%', ShelterName) AS CenterPatternPosition,
    REPLACE(ShelterName, 'Center', 'Emergency Center') AS ReplacedName,
    STUFF(ShelterName, 1, 3, 'NEW') AS StuffedName
FROM Shelter;


-- (b)query/queriesthatmakeuseofthefollowingDate/Timefunctions
--(youneedtouseallthefunctionsatleastonce):
--ISDATE,DAY,MONTH,YEAR,DATENAME,DATEADD,DATEDIFF.


-- Query7: Use ISDATE to check whether a value is a valid date
SELECT 
    ISDATE('2026-05-05') AS ValidDateCheck,
    ISDATE('Not a date') AS InvalidDateCheck;

-- Query8: Use DAY, MONTH, YEAR on earthquake dates
SELECT 
    EarthquakeID,
    EarthquakeDate,
    DAY(EarthquakeDate) AS EarthquakeDay,
    MONTH(EarthquakeDate) AS EarthquakeMonth,
    YEAR(EarthquakeDate) AS EarthquakeYear
FROM Earthquake;

-- Query9: Use DATENAME to display month and weekday names
SELECT 
    EarthquakeID,
    EarthquakeDate,
    DATENAME(MONTH, EarthquakeDate) AS MonthName,
    DATENAME(WEEKDAY, EarthquakeDate) AS WeekDayName
FROM Earthquake;

-- Query10: Use DATEADD to calculate one week after earthquake date
SELECT 
    EarthquakeID,
    EarthquakeDate,
    DATEADD(DAY, 7, EarthquakeDate) AS OneWeekAfter
FROM Earthquake;

-- Query11: Use DATEDIFF to calculate days passed after earthquake
SELECT 
    EarthquakeID,
    EarthquakeDate,
    DATEDIFF(DAY, EarthquakeDate, GETDATE()) AS DaysPassed
FROM Earthquake;


-- (c)query/queriesthatmakeuseofthefollowingMathfunctions
--(youneedtouseallthefunctionsatleastonce):
--ABS,CEILING,FLOOR,POWER,SQUARE,SQRT,RANDOM,ROUND.


-- Query12: Use ABS, CEILING, FLOOR, and ROUND on earthquake magnitudes
SELECT 
    EarthquakeID,
    Magnitude,
    ABS(Magnitude) AS AbsoluteMagnitude,
    CEILING(Magnitude) AS CeilingMagnitude,
    FLOOR(Magnitude) AS FloorMagnitude,
    ROUND(Magnitude, 0) AS RoundedMagnitude
FROM Earthquake;

-- Query13: Use POWER and SQUARE on earthquake magnitude
SELECT 
    EarthquakeID,
    Magnitude,
    POWER(Magnitude, 2) AS MagnitudePowerTwo,
    SQUARE(Magnitude) AS MagnitudeSquare
FROM Earthquake;

-- Query14: Use SQRT on shelter capacity
SELECT 
    ShelterID,
    ShelterName,
    Capacity,
    SQRT(Capacity) AS SquareRootOfCapacity
FROM Shelter;

-- Query15: Use RAND to generate random emergency priority value
SELECT 
    TeamID,
    TeamName,
    RAND() AS RandomValue
FROM EmergencyTeam;