SELECT
	c.CustomerID,
	soh.SalesOrderID
FROM Sales.Customer AS c
LEFT JOIN Sales.SalesOrderHeader AS soh ON c.CustomerID =
soh.CustomerID;