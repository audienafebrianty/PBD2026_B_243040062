SELECT YEAR(OrderDate) as Year, MONTH(OrderDate) as Month,
SUM(TotalDue) as Total
FROM SalesOrder
GROUP BY ROLLUP(YEAR(OrderDate), MONTH(OrderDate));