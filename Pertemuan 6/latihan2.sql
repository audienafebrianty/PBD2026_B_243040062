DECLARE @ProductName NVARCHAR(50);
SELECT @ProductName = Name FROM Production.Product WHERE ProductID =
707;
PRINT 'Produk yang dicari adalah: ' + @ProductName;