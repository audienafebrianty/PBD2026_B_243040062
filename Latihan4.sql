SELECT
	c.CustomerID,
	soh.SalesOrderID,
	soh.OrderDate
FROM Sales.Customer AS c
LEFT JOIN Sales.SalesOrderHeader AS soh
	ON c.CustomerID = soh.CustomerID AND YEAR(soh.OrderDate) = 2011;