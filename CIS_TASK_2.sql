CREATE DATABASE ICE_CITY_CIS
GO

USE ICE_CITY_CIS

----------------------------------------------------------
-- PART 0 // CREATE TABLES

CREATE TABLE HouseOwner (
Id int identity(1,1) primary key not null,
FullName varchar(100),
PhoneNumber varchar(11),
Email varchar(255)
);

CREATE TABLE House (
Id int identity(1,1) primary key not null,
OwnerId int ,
OutsideTemp float ,
CreatedAt DateTime ,

foreign Key(OwnerId)
references HouseOwner(Id)
);

CREATE TABLE Heater (
Id int identity(1,1) primary key not null,
HouseId int ,
ModelName varchar(20),
PowerInKw float ,
Effeciency float ,

foreign key(HouseId)
references House(Id) 
);

CREATE TABLE DailyUsage
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    HeaterId INT NOT NULL,
    UsageDate DATE NOT NULL,
    HoursWorked FLOAT NOT NULL,
    HeaterValue FLOAT,

    FOREIGN KEY (HeaterId)
    REFERENCES Heater(Id)
);
-- PART 1 // Dummy Data Insertion

INSERT INTO HouseOwner (FullName, Email, PhoneNumber)
VALUES
('Ahmed Mohammed Ali','ahmed@gmail.com','01011111111'),
('Mohammed Ahmed Ali','mohammed@gmail.com','01022222222'),
('Ali Ahmed Mohammed','ali@gmail.com','01033333333');

INSERT INTO House(OwnerId,OutsideTemp,CreatedAt) 
VALUES
(1,3,'2025-12-14 02:30:00'), --1
(1,4,'2025-01-18 02:30:00'), --2
(2,5,'2025-04-14 03:50:00'), --3
(2,1.3,'2025-07-14 03:50:00'), --4
(3,6,'2025-03-06 12:20:00'), -- 5
(3,2,'2025-01-23 02:30:00'); --6

INSERT INTO Heater(HouseId,ModelName,PowerInKw,Effeciency)
VALUES 
(1,'M1',120,0.04),
(1,'M1',100,0.05),
(2,'M2',80,0.04),
(2,'M2',69,0.05),
(3,'M3',100,0.04),
(3,'M3',53,0.05),
(4,'M4',79,0.04),
(4,'M4',19,0.05),
(5,'M5',120,0.04),
(5,'M5',37,0.05),
(6,'M6',187,0.04),
(6,'M6',29,0.05);

-- insert data in DailyUsage 

DECLARE @HeaterId INT = 1;
WHILE @HeaterId <= (SELECT MAX(Id) FROM Heater)
BEGIN

    DECLARE @i INT = 1;

    WHILE @i <= 30
    BEGIN
        INSERT INTO DailyUsage
        (HeaterId, UsageDate, HoursWorked, HeaterValue)
        VALUES
        (
            @HeaterId,
            DATEADD(DAY, -@i, GETDATE()),
            RAND()*23,
            RAND()*100
        );

        SET @i = @i + 1;
    END

    SET @HeaterId = @HeaterId + 1;
END