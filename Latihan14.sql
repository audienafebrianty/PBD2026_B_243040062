SELECT TerritoryID,
       ISNULL([2011], 0) AS Sales2011,
       ISNULL([2012], 0) AS Sales2012
FROM (
    SELECT TerritoryID,
           YEAR(OrderDate) AS OrderYear,
           TotalDue
    FROM Sales.SalesOrderHeader
) AS Src
PIVOT (
    SUM(TotalDue)
    FOR OrderYear IN ([2011], [2012])
) AS Pvt;