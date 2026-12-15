DECLARE @SalesAmount MONEY = 7500;
DECLARE @Category VARCHAR(20);
IF @SalesAmount > 10000
 SET @Category = 'Platinum';
ELSE
 IF @SalesAmount > 5000
 SET @Category = 'Gold';
 ELSE
 SET @Category = 'Silver';
PRINT @Category;
