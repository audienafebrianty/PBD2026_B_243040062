DECLARE @Total MONEY, @Count INT, @Avg MONEY;
SELECT @Total = SUM(TotalDue), @Count = COUNT(*) FROM
Sales.SalesOrderHeader;
SET @Avg = @Total / @Count;
SELECT @Avg AS AverageSales;