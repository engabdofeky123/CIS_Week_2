-- PART 3 / STORED PROCEDURE

CREATE PROCEDURE CalculateDailyHeaterUsageCost ( @HeaterId int , @UsageDate date )
AS
BEGIN 

DECLARE
    @Power FLOAT,
    @Hours FLOAT,
    @Cost FLOAT;

SELECT @Power = PowerInKw
FROM Heater
WHERE Id = @HeaterId;

SELECT @Hours = HoursWorked
FROM DailyUsage
WHERE @HeaterId = HeaterId AND @UsageDate = UsageDate ;

SET @Cost = @Power * @Hours * 0.75;

SELECT
    @HeaterId AS HeaterId,
    @Hours AS DailyWorkingHours,
    @Power AS HeaterPower,
    @Cost AS CalculatedDailyCost;
END

-- Call
EXEC CalculateDailyHeaterUsageCost @HeaterId = 1, @UsageDate = '2025/01/23'
