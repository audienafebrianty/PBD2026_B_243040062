SELECT ProductID
FROM Product

EXCEPT

SELECT ProductID
FROM SalesOrderDetail;