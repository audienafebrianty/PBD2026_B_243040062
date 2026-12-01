SELECT TerritoryID,
       [North America],
       [Europe],
       [Pacific]
INTO #SalesSummary
FROM (
    SELECT soh.TerritoryID,
           st.[Group] AS Region,
           soh.TotalDue
    FROM Sales.SalesOrderHeader AS soh
    JOIN Sales.SalesTerritory AS st
      ON soh.TerritoryID = st.TerritoryID
) AS Src
PIVOT (
    SUM(TotalDue)
    FOR Region IN ([North America], [Europe], [Pacific])
) AS Pvt;

SELECT * FROM #SalesSummary;