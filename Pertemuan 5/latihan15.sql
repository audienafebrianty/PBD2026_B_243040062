WITH Sales2023 AS (
    SELECT YEAR(OrderDate) AS Year,
           CustomerID,
           TotalDue
    FROM SalesOrder
    WHERE YEAR(OrderDate) = 2023
)
SELECT Year,
       CustomerID,
       SUM(TotalDue) AS Total
FROM Sales2023
GROUP BY GROUPING SETS (
    (Year),
    (CustomerID)
);