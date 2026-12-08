SELECT CustomerID
FROM SalesOrder
WHERE YEAR(OrderDate) = 2022

INTERSECT

SELECT CustomerID
FROM SalesOrder
WHERE YEAR(OrderDate) = 2023;