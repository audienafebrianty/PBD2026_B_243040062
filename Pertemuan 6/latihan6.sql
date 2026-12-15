SELECT TOP 5 SalesOrderNumber,
'ADV-2023-' + RIGHT(SalesOrderNumber, 4) AS CustomID
FROM Sales.SalesOrderHeader;