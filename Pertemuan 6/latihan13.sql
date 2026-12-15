SELECT OrderDate, DATENAME(MONTH, OrderDate) AS MonthName,
YEAR(OrderDate) AS OrderYear
FROM Sales.SalesOrderHeader;