-- OUTPUT4
-- Database creation

CREATE DATABASE EarthquakeEmergencyInfoSystem;
GO

USE EarthquakeEmergencyInfoSystem;
GO


--HW 3 output6,7

CREATE TABLE Earthquake (
    EarthquakeID INT PRIMARY KEY,
    Magnitude DECIMAL(3,1) NOT NULL CHECK (Magnitude >= 0 AND Magnitude <= 10),
    EarthquakeDate DATE NOT NULL,
    EarthquakeTime TIME NOT NULL,
    DepthKM DECIMAL(5,2) CHECK (DepthKM >= 0),
    Epicenter VARCHAR(100) NOT NULL
);

CREATE TABLE Location (
    LocationID INT PRIMARY KEY,
    City VARCHAR(50) NOT NULL,
    District VARCHAR(50) NOT NULL,
    Street VARCHAR(100),
    Latitude DECIMAL(9,6),
    Longitude DECIMAL(9,6)
);

CREATE TABLE AffectedArea (
    AreaID INT PRIMARY KEY,
    EarthquakeID INT NOT NULL,
    LocationID INT NOT NULL,
    AreaName VARCHAR(100) NOT NULL,
    DamageLevel VARCHAR(20) DEFAULT 'Medium',
    Population INT CHECK (Population >= 0),
    RiskLevel VARCHAR(20) DEFAULT 'Moderate',
    FOREIGN KEY (EarthquakeID) REFERENCES Earthquake(EarthquakeID),
    FOREIGN KEY (LocationID) REFERENCES Location(LocationID)
);

CREATE TABLE EmergencyTeam (
    TeamID INT PRIMARY KEY,
    TeamName VARCHAR(100) NOT NULL,
    TeamType VARCHAR(30) NOT NULL,
    MemberCount INT CHECK (MemberCount > 0),
    Phone VARCHAR(20),
    CurrentLocation VARCHAR(100),
    SupervisorTeamID INT NULL,
    FOREIGN KEY (SupervisorTeamID) REFERENCES EmergencyTeam(TeamID)
);

CREATE TABLE RescueTeam (
    TeamID INT PRIMARY KEY,
    EquipmentType VARCHAR(100),
    VehicleCount INT DEFAULT 1 CHECK (VehicleCount >= 0),
    HasSearchDog BIT DEFAULT 0,
    FOREIGN KEY (TeamID) REFERENCES EmergencyTeam(TeamID)
);

CREATE TABLE MedicalTeam (
    TeamID INT PRIMARY KEY,
    DoctorCount INT CHECK (DoctorCount >= 0),
    NurseCount INT CHECK (NurseCount >= 0),
    AmbulanceCount INT DEFAULT 1,
    MedicalSpecialty VARCHAR(100),
    FOREIGN KEY (TeamID) REFERENCES EmergencyTeam(TeamID)
);

CREATE TABLE PoliceTeam (
    TeamID INT PRIMARY KEY,
    OfficerCount INT CHECK (OfficerCount >= 0),
    PatrolVehicleCount INT DEFAULT 1,
    DutyArea VARCHAR(100),
    FOREIGN KEY (TeamID) REFERENCES EmergencyTeam(TeamID)
);

CREATE TABLE Shelter (
    ShelterID INT PRIMARY KEY,
    ShelterName VARCHAR(100) NOT NULL,
    LocationID INT NOT NULL,
    Capacity INT CHECK (Capacity > 0),
    CurrentPeople INT DEFAULT 0 CHECK (CurrentPeople >= 0),
    ContactPhone VARCHAR(20),
    FOREIGN KEY (LocationID) REFERENCES Location(LocationID)
);

CREATE TABLE Citizen (
    CitizenID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Phone VARCHAR(20),
    Status VARCHAR(20) DEFAULT 'Unknown',
    Age INT CHECK (Age >= 0),
    LocationID INT,
    ShelterID INT NULL,
    FOREIGN KEY (LocationID) REFERENCES Location(LocationID),
    FOREIGN KEY (ShelterID) REFERENCES Shelter(ShelterID)
);

CREATE TABLE Supply (
    SupplyID INT PRIMARY KEY,
    ShelterID INT NOT NULL,
    SupplyName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Quantity INT DEFAULT 0 CHECK (Quantity >= 0),
    ExpiryDate DATE NULL,
    FOREIGN KEY (ShelterID) REFERENCES Shelter(ShelterID)
);

CREATE TABLE Report (
    EarthquakeID INT NOT NULL,
    ReportNo INT NOT NULL,
    TeamID INT NOT NULL,
    CitizenID INT NULL,
    ReportDate DATE NOT NULL,
    ReportTime TIME NOT NULL,
    Description VARCHAR(255),
    ReportStatus VARCHAR(30) DEFAULT 'Open',
    PRIMARY KEY (EarthquakeID, ReportNo),
    FOREIGN KEY (EarthquakeID) REFERENCES Earthquake(EarthquakeID),
    FOREIGN KEY (TeamID) REFERENCES EmergencyTeam(TeamID),
    FOREIGN KEY (CitizenID) REFERENCES Citizen(CitizenID)
);

CREATE TABLE TeamAssignment (
    AssignmentID INT PRIMARY KEY,
    TeamID INT NOT NULL,
    AreaID INT NOT NULL,
    StartTime DATETIME NOT NULL,
    EndTime DATETIME NULL,
    PriorityLevel VARCHAR(20) DEFAULT 'Normal',
    TaskStatus VARCHAR(30) DEFAULT 'Assigned',
    FOREIGN KEY (TeamID) REFERENCES EmergencyTeam(TeamID),
    FOREIGN KEY (AreaID) REFERENCES AffectedArea(AreaID)
);
GO

INSERT INTO Earthquake VALUES
(1, 7.8, '2026-02-10', '04:17', 10.20, 'Kahramanmaras'),
(2, 6.4, '2026-02-20', '20:04', 8.50, 'Hatay'),
(3, 5.9, '2026-03-02', '13:22', 7.10, 'Malatya'),
(4, 6.1, '2026-03-15', '09:40', 11.30, 'Adiyaman'),
(5, 5.5, '2026-03-22', '18:10', 6.40, 'Gaziantep'),
(6, 4.9, '2026-04-01', '11:05', 5.90, 'Adana'),
(7, 5.2, '2026-04-06', '01:30', 9.20, 'Osmaniye'),
(8, 6.0, '2026-04-12', '07:50', 12.00, 'Elazig'),
(9, 4.7, '2026-04-18', '15:25', 4.80, 'Diyarbakir'),
(10, 5.8, '2026-04-25', '23:13', 10.70, 'Sanliurfa');

INSERT INTO Location VALUES
(1, 'Kahramanmaras', 'Onikisubat', 'Ataturk Street', 37.5753, 36.9228),
(2, 'Hatay', 'Antakya', 'Cumhuriyet Street', 36.2023, 36.1613),
(3, 'Malatya', 'Battalgazi', 'Inonu Street', 38.3552, 38.3095),
(4, 'Adiyaman', 'Merkez', 'Park Street', 37.7648, 38.2786),
(5, 'Gaziantep', 'Sahinbey', 'Gazi Street', 37.0662, 37.3833),
(6, 'Adana', 'Seyhan', 'Baraj Road', 37.0000, 35.3213),
(7, 'Osmaniye', 'Merkez', 'Istasyon Street', 37.0742, 36.2478),
(8, 'Elazig', 'Merkez', 'Harput Road', 38.6748, 39.2225),
(9, 'Diyarbakir', 'Kayapinar', 'Dicle Street', 37.9144, 40.2306),
(10, 'Sanliurfa', 'Haliliye', 'Balikligol Road', 37.1674, 38.7955);

INSERT INTO AffectedArea VALUES
(1, 1, 1, 'Onikisubat Center', 'Severe', 250000, 'High'),
(2, 2, 2, 'Antakya Center', 'Severe', 210000, 'High'),
(3, 3, 3, 'Battalgazi Area', 'Medium', 160000, 'Moderate'),
(4, 4, 4, 'Adiyaman Center', 'High', 180000, 'High'),
(5, 5, 5, 'Sahinbey Area', 'Medium', 300000, 'Moderate'),
(6, 6, 6, 'Seyhan Area', 'Low', 400000, 'Low'),
(7, 7, 7, 'Osmaniye Center', 'Medium', 120000, 'Moderate'),
(8, 8, 8, 'Elazig Center', 'High', 200000, 'High'),
(9, 9, 9, 'Kayapinar Area', 'Low', 250000, 'Low'),
(10, 10, 10, 'Haliliye Area', 'Medium', 170000, 'Moderate');

INSERT INTO EmergencyTeam VALUES
(1, 'Alpha Rescue', 'Rescue', 12, '05551110001', 'Kahramanmaras', NULL),
(2, 'Bravo Rescue', 'Rescue', 10, '05551110002', 'Hatay', 1),
(3, 'Medic One', 'Medical', 8, '05551110003', 'Malatya', NULL),
(4, 'Medic Two', 'Medical', 9, '05551110004', 'Adiyaman', 3),
(5, 'Police North', 'Police', 15, '05551110005', 'Gaziantep', NULL),
(6, 'Police South', 'Police', 14, '05551110006', 'Adana', 5),
(7, 'Rapid Rescue', 'Rescue', 11, '05551110007', 'Osmaniye', 1),
(8, 'Health Support', 'Medical', 7, '05551110008', 'Elazig', 3),
(9, 'Security Unit A', 'Police', 13, '05551110009', 'Diyarbakir', 5),
(10, 'Search Team X', 'Rescue', 9, '05551110010', 'Sanliurfa', 1);

INSERT INTO RescueTeam VALUES
(1, 'Cutting tools', 3, 1),
(2, 'Search cameras', 2, 0),
(7, 'Lifting equipment', 2, 1),
(10, 'Thermal camera', 1, 1);

INSERT INTO MedicalTeam VALUES
(3, 3, 5, 2, 'Emergency Medicine'),
(4, 4, 5, 2, 'Trauma Care'),
(8, 2, 5, 1, 'First Aid');

INSERT INTO PoliceTeam VALUES
(5, 15, 4, 'Gaziantep Center'),
(6, 14, 3, 'Adana Center'),
(9, 13, 3, 'Diyarbakir Center');

INSERT INTO Shelter VALUES
(1, 'Central School Shelter', 1, 500, 320, '03441110001'),
(2, 'Antakya Sports Hall', 2, 700, 610, '03261110002'),
(3, 'Battalgazi Dormitory', 3, 400, 250, '04221110003'),
(4, 'Adiyaman Tent Area', 4, 600, 480, '04161110004'),
(5, 'Sahinbey Public Hall', 5, 800, 500, '03421110005'),
(6, 'Seyhan Youth Center', 6, 350, 120, '03221110006'),
(7, 'Osmaniye Camp', 7, 450, 330, '03281110007'),
(8, 'Elazig University Hall', 8, 550, 410, '04241110008'),
(9, 'Kayapinar Shelter', 9, 300, 150, '04121110009'),
(10, 'Haliliye Safe Area', 10, 500, 275, '04141110010');

INSERT INTO Citizen VALUES
(1, 'Ali', 'Yilmaz', '05320000001', 'Safe', 34, 1, 1),
(2, 'Ayse', 'Demir', '05320000002', 'Injured', 28, 2, 2),
(3, 'Mehmet', 'Kaya', '05320000003', 'Missing', 45, 3, NULL),
(4, 'Fatma', 'Celik', '05320000004', 'Safe', 39, 4, 4),
(5, 'Hasan', 'Sahin', '05320000005', 'Safe', 22, 5, 5),
(6, 'Zeynep', 'Aydin', '05320000006', 'Injured', 31, 6, 6),
(7, 'Emre', 'Arslan', '05320000007', 'Safe', 19, 7, 7),
(8, 'Elif', 'Koc', '05320000008', 'Missing', 52, 8, NULL),
(9, 'Murat', 'Aksoy', '05320000009', 'Safe', 41, 9, 9),
(10, 'Deniz', 'Ozturk', '05320000010', 'Injured', 26, 10, 10);

INSERT INTO Supply VALUES
(1, 1, 'Water', 'Food', 1000, '2027-01-01'),
(2, 2, 'Blanket', 'Clothing', 600, NULL),
(3, 3, 'Medicine Box', 'Medical', 120, '2026-12-15'),
(4, 4, 'Baby Food', 'Food', 300, '2026-09-20'),
(5, 5, 'Tent', 'Shelter', 80, NULL),
(6, 6, 'Bread', 'Food', 500, '2026-05-10'),
(7, 7, 'First Aid Kit', 'Medical', 90, '2027-03-01'),
(8, 8, 'Heater', 'Equipment', 70, NULL),
(9, 9, 'Milk', 'Food', 250, '2026-06-01'),
(10, 10, 'Hygiene Kit', 'Health', 400, '2027-02-10');

INSERT INTO Report VALUES
(1, 1, 1, 1, '2026-02-10', '06:00', 'Citizen rescued from damaged building.', 'Closed'),
(2, 1, 2, 2, '2026-02-20', '21:00', 'Injured citizen transferred to hospital.', 'Closed'),
(3, 1, 3, 3, '2026-03-02', '14:20', 'Missing citizen report created.', 'Open'),
(4, 1, 4, 4, '2026-03-15', '10:30', 'Medical support sent to area.', 'Open'),
(5, 1, 5, 5, '2026-03-22', '19:10', 'Security control completed.', 'Closed'),
(6, 1, 6, 6, '2026-04-01', '12:15', 'Traffic control started.', 'Open'),
(7, 1, 7, 7, '2026-04-06', '03:00', 'Search operation started.', 'Open'),
(8, 1, 8, 8, '2026-04-12', '09:15', 'Medical tent established.', 'Closed'),
(9, 1, 9, 9, '2026-04-18', '16:00', 'Shelter security checked.', 'Closed'),
(10, 1, 10, 10, '2026-04-25', '23:50', 'Emergency supply request created.', 'Open');

INSERT INTO TeamAssignment VALUES
(1, 1, 1, '2026-02-10 05:00', '2026-02-10 18:00', 'High', 'Completed'),
(2, 2, 2, '2026-02-20 20:30', NULL, 'High', 'In Progress'),
(3, 3, 3, '2026-03-02 14:00', '2026-03-02 22:00', 'Normal', 'Completed'),
(4, 4, 4, '2026-03-15 10:00', NULL, 'High', 'Assigned'),
(5, 5, 5, '2026-03-22 19:00', '2026-03-23 04:00', 'Normal', 'Completed'),
(6, 6, 6, '2026-04-01 11:30', NULL, 'Low', 'In Progress'),
(7, 7, 7, '2026-04-06 02:00', NULL, 'High', 'In Progress'),
(8, 8, 8, '2026-04-12 08:30', '2026-04-12 20:00', 'High', 'Completed'),
(9, 9, 9, '2026-04-18 15:45', NULL, 'Low', 'Assigned'),
(10, 10, 10, '2026-04-25 23:30', NULL, 'Normal', 'In Progress');
GO