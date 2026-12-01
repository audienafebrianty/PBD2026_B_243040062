SELECT ProductID,
       PriceType,
       Amount
FROM (
    SELECT ProductID,
           StandardCost,
           ListPrice
    FROM Production.Product
) AS p
UNPIVOT (
    Amount
    FOR PriceType IN (StandardCost, ListPrice)
) AS unpvt;