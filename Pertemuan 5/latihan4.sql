SELECT AVG(OrderTotal) AS AvgOrderTotal
FROM (
    SELECT SalesOrderID, SUM(LineTotal) AS OrderTotal
    FROM SalesOrderDetail
    GROUP BY SalesOrderID
) AS SubTable;