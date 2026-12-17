USE EarthquakeEmergencyInfoSystem;
GO




--output 18
-- UDF1: Scalar-valued function
-- Purpose: Calculate the occupancy rate of a shelter
-- Input: @ShelterID
-- Output: Occupancy rate as a decimal percentage


CREATE FUNCTION dbo.GetShelterOccupancyRate
(
    @ShelterID INT
)
RETURNS DECIMAL(5,2)
AS
BEGIN
    -- Declare a variable to store the result
    DECLARE @Rate DECIMAL(5,2);

    -- Calculate occupancy rate using CurrentPeople and Capacity
    SELECT @Rate =
        CASE
            WHEN Capacity = 0 THEN 0
            ELSE CAST(CurrentPeople AS DECIMAL(10,2)) / Capacity * 100
        END
    FROM Shelter
    WHERE ShelterID = @ShelterID;

    -- Return 0 if no shelter is found
    RETURN ISNULL(@Rate, 0);
END;
GO



-- UDF2: Inline table-valued function
-- Purpose: List shelters located in a selected city
-- Input: @City
-- Output: A table containing shelter information


CREATE FUNCTION dbo.GetSheltersByCity
(
    @City VARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    -- Return shelters with their location information
    SELECT 
        S.ShelterID,
        S.ShelterName,
        L.City,
        L.District,
        S.Capacity,
        S.CurrentPeople
    FROM Shelter S
    JOIN Location L ON S.LocationID = L.LocationID
    WHERE L.City = @City
);
GO



EXEC sp_helptext 'dbo.GetShelterOccupancyRate';
EXEC sp_helptext 'dbo.GetSheltersByCity';
GO




--output19
USE EarthquakeEmergencyInfoSystem;
GO


-- QUERIES THAT CALL USER DEFINED FUNCTIONS


-- Query1: Call scalar-valued function for one shelter
SELECT dbo.GetShelterOccupancyRate(1) AS Shelter1OccupancyRate;

-- Query2: Call scalar-valued function for all shelters
SELECT 
    ShelterID,
    ShelterName,
    dbo.GetShelterOccupancyRate(ShelterID) AS OccupancyRate
FROM Shelter;

-- Query3: Call inline table-valued function for Kahramanmaras
SELECT *
FROM dbo.GetSheltersByCity('Kahramanmaras');

-- Query4: Call inline table-valued function for Hatay
SELECT *
FROM dbo.GetSheltersByCity('Hatay');
GO


