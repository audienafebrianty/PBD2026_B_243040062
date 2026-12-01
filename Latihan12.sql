SELECT TerritoryID,
       [2011],
       [2012],
       [2013]
FROM (
    SELECT TerritoryID,
           YEAR(OrderDate) AS OrderYear,
           TotalDue
    FROM Sales.SalesOrderHeader
) AS SourceTable
PIVOT (
    SUM(TotalDue)
    FOR OrderYear IN ([2011], [2012], [2013])
) AS PivotTable;