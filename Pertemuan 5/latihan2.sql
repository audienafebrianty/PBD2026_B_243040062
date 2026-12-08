SELECT c.CustomerID
FROM Customer c
WHERE NOT EXISTS (
    SELECT 1
    FROM SalesOrder s
    WHERE s.CustomerID = c.CustomerID
);