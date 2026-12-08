SELECT TerritoryID,
       SalesPersonID,
       SalesYTD,
       RANK() OVER (
           PARTITION BY TerritoryID
           ORDER BY SalesYTD DESC
       ) AS RankWilayah
FROM SalesPerson;