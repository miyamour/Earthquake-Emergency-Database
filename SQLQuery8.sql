USE EarthquakeEmergencyInfoSystem;
GO

--hw 8 output16,17


-- STORED PROCEDURE 1
-- Purpose: Count number of citizens in a shelter
-- Input: @ShelterID (which shelter to check)
-- Output: @CitizenCount (number of citizens)


CREATE PROCEDURE GetCitizenCountByShelter
    @ShelterID INT,
    @CitizenCount INT OUTPUT
AS
BEGIN
    -- Count citizens in the given shelter
    SELECT @CitizenCount = COUNT(*)
    FROM Citizen
    WHERE ShelterID = @ShelterID;
END;
GO



-- STORED PROCEDURE 2
-- Purpose: Assign an emergency team to an affected area
-- Input: @TeamID, @AreaID
-- Output: @ResultMessage (status message)


CREATE PROCEDURE AssignTeamToArea
    @TeamID INT,
    @AreaID INT,
    @ResultMessage VARCHAR(100) OUTPUT
AS
BEGIN
    -- Insert a new assignment into TeamAssignment table
    INSERT INTO TeamAssignment (AssignmentID, TeamID, AreaID, StartTime, PriorityLevel, TaskStatus)
    VALUES (
        (SELECT ISNULL(MAX(AssignmentID), 0) + 1 FROM TeamAssignment),
        @TeamID,
        @AreaID,
        GETDATE(),
        'High',
        'Assigned'
    );

    -- Return success message
    SET @ResultMessage = 'Team assigned successfully';
END;
GO



-- Display stored procedure definitions


-- Show definition of first procedure
EXEC sp_helptext 'GetCitizenCountByShelter';

-- Show definition of second procedure
EXEC sp_helptext 'AssignTeamToArea';
GO