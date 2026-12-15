SELECT SalesOrderID, DueDate, ShipDate,
 CASE WHEN ShipDate > DueDate THEN 'LATE' ELSE 'ON TIME' END AS
Status
FROM Sales.SalesOrderHeader;