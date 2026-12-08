WITH Sales23 AS (
    SELECT SUM(TotalDue) AS Total
    FROM SalesOrder
    WHERE YEAR(OrderDate) = 2023
),
Sales24 AS (
    SELECT SUM(TotalDue) AS Total
    FROM SalesOrder
    WHERE YEAR(OrderDate) = 2024
)
SELECT ISNULL(Sales23.Total, 0) AS Sales2023,
       ISNULL(Sales24.Total, 0) AS Sales2024
FROM Sales23
CROSS JOIN Sales24;