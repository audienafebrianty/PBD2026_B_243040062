SELECT pc.Name AS CategoryName,
       CatStats.GrandTotalSales,
       TopProds.ProductName,
       TopProds.TotalQty
FROM Production.ProductCategory AS pc
JOIN (
    SELECT pc.ProductCategoryID,
           SUM(od.LineTotal) AS GrandTotalSales
    FROM Production.ProductCategory AS pc
    JOIN Production.ProductSubcategory AS ps
      ON pc.ProductCategoryID = ps.ProductCategoryID
    JOIN Production.Product AS p
      ON ps.ProductSubcategoryID = p.ProductSubcategoryID
    JOIN Sales.SalesOrderDetail AS od
      ON p.ProductID = od.ProductID
    GROUP BY pc.ProductCategoryID
) AS CatStats
  ON pc.ProductCategoryID = CatStats.ProductCategoryID
CROSS APPLY (
    SELECT TOP (2) p.Name AS ProductName,
                   SUM(od.OrderQty) AS TotalQty
    FROM Production.ProductSubcategory AS ps
    JOIN Production.Product AS p
      ON ps.ProductSubcategoryID = p.ProductSubcategoryID
    JOIN Sales.SalesOrderDetail AS od
      ON p.ProductID = od.ProductID
    WHERE ps.ProductCategoryID = pc.ProductCategoryID
    GROUP BY p.Name
    ORDER BY TotalQty DESC
) AS TopProds;