SELECT SalesOrderID,
       TotalDue,
       LAG(TotalDue, 1, 0) OVER (
           ORDER BY SalesOrderID
       ) AS PreviousOrderAmt,
       TotalDue - LAG(TotalDue, 1, 0) OVER (
           ORDER BY SalesOrderID
       ) AS Diff
FROM SalesOrder
ORDER BY SalesOrderID;