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
GO

SELECT s.TerritoryID,
       v.RegionName,
       v.SalesAmount
FROM #SalesSummary AS s
CROSS APPLY (VALUES
    ('North America', s.[North America]),
    ('Europe',        s.[Europe]),
    ('Pacific',       s.[Pacific])
) AS v(RegionName, SalesAmount);