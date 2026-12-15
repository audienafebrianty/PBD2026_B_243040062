SELECT SalesOrderID, DATEDIFF(DAY, OrderDate, GETDATE()) AS
DaysSinceOrder
FROM Sales.SalesOrderHeader;