-- PART 4 / Database Views

CREATE VIEW vw_HouseHeaterSummary AS 
    SELECT Id,HouseId ,ModelName AS [Heater Type] ,PowerInKw FROM Heater;
    GO

CREATE VIEW vw_MonthlyCostSummary AS
    SELECT
    HT.HouseId                                      AS HouseId,

    FORMAT(DU.UsageDate, 'yyyy-MM')                 AS ReportMonth,

    SUM(DU.HoursWorked)                             AS TotalWorkingHours,

    AVG(HT.PowerInKw * DU.HoursWorked * 0.75)       AS MonthlyAverageCost

    FROM Heater HT
    INNER JOIN DailyUsage DU
    ON HT.Id = DU.HeaterId

    GROUP BY
    HT.HouseId,
    FORMAT(DU.UsageDate, 'yyyy-MM');
GO
