--PART 2 // SELECT Queries

SELECT * FROM House WHERE OwnerId = 1;

SELECT * FROM Heater WHERE HouseId = 2;

SELECT * FROM DailyUsage WHERE HoursWorked > 8;

SELECT * FROM DailyUsage WHERE MONTH(UsageDate) = 1;

SELECT H.Id AS HouseId, SUM(DU.HeaterValue) AS TotalCost FROM House H 
JOIN Heater HT ON H.Id = HT.HouseId
JOIN DailyUsage DU ON HT.Id = DU.HeaterId 
GROUP BY H.Id 
ORDER BY TotalCost DESC;

SELECT * FROM Heater ORDER BY PowerInKw DESC;

SELECT 
    HT.HouseId,
    YEAR(DU.UsageDate) AS Year,
    MONTH(DU.UsageDate) AS Month,
    SUM(DU.HoursWorked) AS TotalHours
FROM Heater HT
JOIN DailyUsage DU
ON HT.Id = DU.HeaterId
GROUP BY 
    HT.HouseId,
    YEAR(DU.UsageDate),
    MONTH(DU.UsageDate);

SELECT 
    HeaterId,
    AVG(HoursWorked) AS AvgHours
FROM DailyUsage
GROUP BY HeaterId;

SELECT 
    HT.HouseId,
    MAX(DU.HeaterValue) AS MaxValue
FROM Heater HT
JOIN DailyUsage DU
ON HT.Id = DU.HeaterId
GROUP BY HT.HouseId;

SELECT 
    HT.HouseId,
    COUNT(*) AS UsageCount,
    SUM(DU.HoursWorked) AS TotalHours
FROM Heater HT
JOIN DailyUsage DU
ON HT.Id = DU.HeaterId
GROUP BY HT.HouseId;

SELECT 
    HO.FullName,
    SUM(DU.HeaterValue) AS TotalUsage
FROM HouseOwner HO
JOIN House H ON HO.Id = H.OwnerId
JOIN Heater HT ON H.Id = HT.HouseId
JOIN DailyUsage DU ON HT.Id = DU.HeaterId
GROUP BY HO.FullName;

SELECT 
    HO.FullName,
    H.Id AS HouseId
FROM HouseOwner HO
JOIN House H
ON HO.Id = H.OwnerId;

SELECT 
    H.Id AS HouseId,
    HT.ModelName,
    HT.PowerInKw
FROM House H
JOIN Heater HT
ON H.Id = HT.HouseId;

SELECT 
    HT.Id AS HeaterId,
    DU.UsageDate,
    DU.HoursWorked
FROM Heater HT
JOIN DailyUsage DU
ON HT.Id = DU.HeaterId;

SELECT 
    HT.HouseId,
    YEAR(DU.UsageDate) AS Year,
    MONTH(DU.UsageDate) AS Month,
    SUM(DU.HeaterValue) AS MonthlyCost,
    SUM(DU.HoursWorked) AS MonthlyHours
FROM Heater HT
JOIN DailyUsage DU
ON HT.Id = DU.HeaterId
GROUP BY
    HT.HouseId,
    YEAR(DU.UsageDate),
    MONTH(DU.UsageDate);