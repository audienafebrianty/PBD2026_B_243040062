SELECT SalesOrderID, OrderDate
FROM Sales.SalesOrderHeader
WHERE DAY(OrderDate) = 1;