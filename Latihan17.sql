SELECT TerritoryID, [North America], [Europe], [Pacific]
INTO #SalesSummary
FROM (
    SELECT soh.TerritoryID, st.[Group] AS Region, soh.TotalDue
    FROM Sales.SalesOrderHeader soh
    JOIN Sales.SalesTerritory st ON soh.TerritoryID = st.TerritoryID
) AS Src
PIVOT (
    SUM(TotalDue) FOR Region IN ([North America], [Europe], [Pacific])
) AS Pvt;
SELECT TerritoryID, RegionName, SalesAmount
FROM #SalesSummary
UNPIVOT (
    SalesAmount FOR RegionName IN ([North America], [Europe], [Pacific])
) AS Unpvt;