SELECT OrderDate, DATEADD(DAY, 3, OrderDate) AS EstDelivery
FROM Sales.SalesOrderHeader;