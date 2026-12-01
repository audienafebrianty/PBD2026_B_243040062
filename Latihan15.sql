SELECT 
    TerritoryID,
    ISNULL([2011], 0) AS Sales2011
FROM (
    SELECT 
        TerritoryID, 
        YEAR(OrderDate) AS OrderYear, 
        TotalDue 
    FROM Sales.SalesOrderHeader
) AS SourceData
PIVOT (
    SUM(TotalDue) 
    FOR OrderYear IN ([2011])
) AS PivotTable;