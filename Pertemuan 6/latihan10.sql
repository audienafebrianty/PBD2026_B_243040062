SELECT OrderDate, CONVERT(VARCHAR, OrderDate, 103) AS UKFormat
FROM Sales.SalesOrderHeader;