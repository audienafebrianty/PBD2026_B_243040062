DECLARE @TopCustomer TABLE (CustomerID INT, TotalDue MONEY);
INSERT INTO @TopCustomer
SELECT TOP 5 CustomerID, TotalDue FROM Sales.SalesOrderHeader ORDER
BY TotalDue DESC;
SELECT * FROM @TopCustomer;