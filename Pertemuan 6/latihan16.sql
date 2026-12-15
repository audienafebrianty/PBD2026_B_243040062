DECLARE @Stock INT;
SELECT @Stock = SUM(Quantity) FROM Production.ProductInventory WHERE
ProductID = 707;
IF @Stock > 0
 PRINT 'Available: ' + CAST(@Stock AS VARCHAR);
ELSE
 PRINT 'Out of Stock';