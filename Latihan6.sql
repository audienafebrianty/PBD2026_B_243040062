SELECT
	p.Name,
	od.OrderQty,
	c.Category
FROM Sales.SalesOrderDetail AS od
JOIN Production.Product AS p ON od.ProductID = p.ProductID
JOIN (VALUES (1, 10, 'Small'), (11, 100, 'Large')) AS c(MinQ, MaxQ,
Category)
	ON od.OrderQty BETWEEN c.MinQ AND c.MaxQ
WHERE od.SalesOrderID = 43659;