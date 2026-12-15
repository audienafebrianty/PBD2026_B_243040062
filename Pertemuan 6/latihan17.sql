IF EXISTS(SELECT 1 FROM Sales.SalesOrderHeader WHERE SalesOrderID =
99999)
BEGIN
 DELETE FROM Sales.SalesOrderHeader WHERE SalesOrderID = 99999;
 PRINT 'Deleted';
END
ELSE
BEGIN
 PRINT 'Data not found';
END
