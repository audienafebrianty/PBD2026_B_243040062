WITH SalesStats AS (
    SELECT SalesPersonID,
           SUM(TotalDue) AS TotalSales
    FROM SalesOrder
    WHERE SalesPersonID IS NOT NULL
    GROUP BY SalesPersonID
)
SELECT SalesPersonID, TotalSales
FROM SalesStats
WHERE TotalSales > 1000000
ORDER BY TotalSales DESC;