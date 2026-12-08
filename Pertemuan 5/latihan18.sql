SELECT SalesOrderID,
       OrderDate,
       TotalDue,
       SUM(TotalDue) OVER (
           PARTITION BY YEAR(OrderDate)
           ORDER BY OrderDate, SalesOrderID
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS RunningTotal
FROM SalesOrder
ORDER BY OrderDate, SalesOrderID;